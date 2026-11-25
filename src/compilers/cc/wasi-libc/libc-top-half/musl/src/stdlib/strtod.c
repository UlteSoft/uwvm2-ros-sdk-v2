#include <stdlib.h>
#include <ctype.h>
#ifdef __wasilibc_unmodified_upstream // Changes to optimize printf/scanf when long double isn't needed
#else
#include "printscan.h"
#define __NEED_locale_t
#include <bits/alltypes.h>
#endif
#include "shgetc.h"
#include "floatscan.h"
#include "stdio_impl.h"

#if defined(__wasilibc_printscan_no_long_double)
static long_double strtox(const char *s, char **p, int prec)
#else
static long double strtox(const char *s, char **p, int prec)
#endif
{
	FILE f;
	sh_fromstring(&f, s);
	shlim(&f, 0);
#if defined(__wasilibc_printscan_no_long_double)
	long_double y = __floatscan(&f, prec, 1);
#else
	long double y = __floatscan(&f, prec, 1);
#endif
	off_t cnt = shcnt(&f);
	if (p) *p = cnt ? (char *)s + cnt : (char *)s;
	return y;
}

float strtof(const char *restrict s, char **restrict p)
{
	return strtox(s, p, 0);
}

/* Only the general scanner needs an addressable FILE on the Wasm stack. */
static __attribute__((__noinline__)) double strtod_slow(const char *s, char **p)
{
	return strtox(s, p, 1);
}

double strtod(const char *restrict s, char **restrict p)
{
	const unsigned char *q = (const unsigned char *)s;
	int neg = *q == '-';
	if (neg || *q == '+') q++;

#ifdef __WASM_MEMTAG__
	/* Thirteen digits fit in an integer local and in binary64. With a
	 * decimal exponent of magnitude at most nine the largest possible
	 * divisor is 10^22, still exact in binary64 (5^22 fits in 53 bits). */
	enum { digit_limit = 13 };
	long long significand = 0, divisor = 1;
#else
	enum { digit_limit = 9 };
	unsigned significand = 0, divisor = 1;
#endif
	unsigned digits = 0;
	while (isdigit(*q) && digits < digit_limit) {
		significand = significand * 10 + (*q++ - '0');
		digits++;
	}
	if (*q == '.') {
		q++;
		while (isdigit(*q) && digits < digit_limit) {
			significand = significand * 10 + (*q++ - '0');
			divisor *= 10;
			digits++;
		}
	}
#ifdef __WASM_MEMTAG__
	if (digits && (*q|32) == 'e') {
		const unsigned char *exp = q + 1;
		int expneg = *exp == '-';
		if (expneg || *exp == '+') exp++;
		if (!isdigit(*exp)) return strtod_slow(s, p);

		unsigned exponent = 0;
		do {
			exponent = 10 * exponent + (*exp++ - '0');
			if (exponent > 9) return strtod_slow(s, p);
		} while (isdigit(*exp));
		unsigned factor = 1;
		for (; exponent; exponent--) factor *= 10;

		/* Combine powers of ten exactly before scaling the signed
		 * significand. Only the final multiplication or division rounds. */
		double value = neg ? -(double)significand : (double)significand;
		if (p) *p = (char *)exp;
		if (expneg) return value / ((double)divisor * factor);
		if (factor >= divisor) return value * (factor / divisor);
		return value / (divisor / factor);
	}
#endif
	if (!digits || isdigit(*q) || (*q|32) == 'e' || (*q|32) == 'x')
		return strtod_slow(s, p);

	if (p) *p = (char *)q;
	double value = neg ? -(double)significand : (double)significand;
	return value / divisor;
}

long double strtold(const char *restrict s, char **restrict p)
{
#if defined(__wasilibc_printscan_no_long_double)
	long_double_not_supported();
#else
	return strtox(s, p, 2);
#endif
}
