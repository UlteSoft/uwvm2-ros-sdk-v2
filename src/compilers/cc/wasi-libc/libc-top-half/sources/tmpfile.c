/* SPDX-License-Identifier: MIT */
#include "stdio_impl.h"
#include <errno.h>
#include <fcntl.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <wasi/api.h>
#include <wasi/libc-find-relpath.h>

/** Resolve the guest scratch directory and report whether its descriptor
 * must be closed. An exact preopen can grant file-only rights to its children.
 */
static int scratch_directory(int *owned)
{
	const char *directory = getenv("TMPDIR");
	if (!directory || !*directory) directory = "/scratch";
	if (*directory == '/') {
		const char *prefix, *relative;
		int fd = __wasilibc_find_abspath(directory, &prefix, &relative);
		if (fd < 0) return -1;
		if (strcmp(relative, ".") == 0) return fd;
	}
	*owned = 1;
	return open(directory, O_RDONLY | O_DIRECTORY);
}

/** Create an exclusive regular file and unlink it before returning the stream. */
static FILE *open_temporary_stream(int directory)
{
	const __wasi_rights_t file_rights = __WASI_RIGHTS_FD_READ | __WASI_RIGHTS_FD_WRITE |
		__WASI_RIGHTS_FD_SEEK | __WASI_RIGHTS_FD_TELL;
	const __wasi_rights_t directory_rights = __WASI_RIGHTS_PATH_OPEN |
		__WASI_RIGHTS_PATH_CREATE_FILE | __WASI_RIGHTS_PATH_UNLINK_FILE;
	__wasi_fdstat_t status;
	__wasi_errno_t error = __wasi_fd_fdstat_get(directory, &status);
	if (error) {
		errno = error;
		return NULL;
	}
	if ((status.fs_rights_base & directory_rights) != directory_rights ||
	    (status.fs_rights_inheriting & file_rights) != file_rights) {
		errno = ENOTCAPABLE;
		return NULL;
	}

	static const char hex[] = "0123456789abcdef";
	char name[] = ".wros-00000000000000000000000000000000";
	char *digits = name + sizeof ".wros-" - 1;
	for (unsigned attempt = 0; attempt < 100; ++attempt) {
		unsigned char random[16];
		error = __wasi_random_get(random, sizeof random);
		if (error) break;
		for (size_t i = 0; i < sizeof random; ++i) {
			digits[2*i] = hex[random[i] >> 4];
			digits[2*i+1] = hex[random[i] & 15];
		}
		__wasi_fd_t fd;
		error = __wasi_path_open(directory, 0, name,
			__WASI_OFLAGS_CREAT | __WASI_OFLAGS_EXCL, file_rights, 0, 0, &fd);
		if (error == __WASI_ERRNO_EXIST) continue;
		if (error) break;
		error = __wasi_path_unlink_file(directory, name);
		if (error) {
			close(fd);
			break;
		}
		FILE *stream = __fdopen(fd, "w+");
		if (!stream) {
			int saved = errno;
			close(fd);
			errno = saved;
		}
		return stream;
	}
	errno = error;
	return NULL;
}

/** Open an anonymous binary update stream under guest TMPDIR or /scratch. */
FILE *tmpfile(void)
{
	int owned = 0;
	int directory = scratch_directory(&owned);
	if (directory < 0) return NULL;
	FILE *stream = open_temporary_stream(directory);
	if (owned) {
		int saved = errno;
		close(directory);
		errno = saved;
	}
	return stream;
}

weak_alias(tmpfile, tmpfile64);
