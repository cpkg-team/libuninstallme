/*
 * libuninstallme: uninstalling apps with --uninstall made easy
 * Copyright (C) 2026 cpkg-team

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

#include "../include/libuninstallme.h"
#include <stdio.h>
#include <string.h>

char buffer[720];

char *get_process_name() {
  FILE *processfilePtr;

  processfilePtr = fopen("/proc/self/comm", "r");

  if (processfilePtr != NULL) {
    fgets(buffer, sizeof(buffer), processfilePtr);
  } else {
    printf("error");
  }

  fclose(processfilePtr);

  buffer[strcspn(buffer, "\r\n")] = 0;

  return buffer;
}
