/*
 *  R : A Computer Language for Statistical Data Analysis
 *  Copyright (C) 1995, 1996  Robert Gentleman and Ross Ihaka
 *  Copyright (C) 1997--2005  The R Core Team
 *
 *  This program is free software; you can redistribute it and/or modify
 *  it under the terms of the GNU General Public License as published by
 *  the Free Software Foundation; either version 2 of the License, or
 *  (at your option) any later version.
 *
 *  This program is distributed in the hope that it will be useful,
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of
 *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *  GNU General Public License for more details.
 *
 *  You should have received a copy of the GNU General Public License
 *  along with this program; if not, a copy is available at
 *  https://www.R-project.org/Licenses/
 */

int Rf_initialize_R(int ac, char **av); /* in ../unix/system.c */

#include <Rinterface.h>
#ifdef __wasi__
# include <stdio.h>
# include <stdlib.h>
extern int wros_r_prepare_project(int *, char ***);
#endif

int main(int ac, char **av)
{
#ifdef __wasi__
    if (setenv("R_HOME", "/wros/R", 0) || setenv("TMPDIR", "/scratch", 0) ||
	setenv("R_DEFAULT_PACKAGES", "NULL", 0) || setenv("R_ENABLE_JIT", "0", 0))
	return 1;
    if (wros_r_prepare_project(&ac, &av)) {
	perror("cannot open embedded R project");
	return 1;
    }
#endif
    R_running_as_main_program = 1;
    Rf_initialize_R(ac, av);
    Rf_mainloop(); /* does not return */
    return 0;
}

	/* Declarations to keep f77 happy */

int MAIN_(int ac, char **av)  {return 0;}
int MAIN__(int ac, char **av) {return 0;}
int __main(int ac, char **av) {return 0;}
