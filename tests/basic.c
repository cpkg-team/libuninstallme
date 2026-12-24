/*
<<<<<<< HEAD
 * uninstall-me: uninstalling apps with --uninstall made easy
 * Copyright (C) 2026 Ametine Foundation
=======
 * libuninstallme: uninstalling apps with --uninstall made easy
 * Copyright (C) 2026 cpkg-team
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])

 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.

 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.

 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
*/

<<<<<<< HEAD
#include "../src/include/uninstall-me.h"
// #include <stdio.h>

int main(int argc, char *argv[]) {
  const char *file = "example";
  uninstall_me(file);

=======
#include "../include/libuninstallme.h"
#include <stdio.h>

int main(int argc, char *argv[]) {
  printf("%d\n", check_if_root());
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])
  return 0;
}
