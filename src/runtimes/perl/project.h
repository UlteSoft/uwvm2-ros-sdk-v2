/* Read-only, command-local source roots used by upstream Perl's lexer and require. */
#define WROS_PERL_APP "/wros/perl/app/"
#define WROS_PERL_CORE "/wros/perl/core/"

extern PerlIO *wros_perl_open_source(pTHX_ const char *path, size_t length);
