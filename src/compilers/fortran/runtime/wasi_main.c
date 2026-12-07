extern char **environ;
int __wros_flang_main(int argc, char **argv, char **envp);

int main(int argc, char **argv) {
    return __wros_flang_main(argc, argv, environ);
}
