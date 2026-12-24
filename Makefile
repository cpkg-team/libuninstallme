<<<<<<< HEAD
# miamore - A terminal user interface library
# Copyright (C) 2026 Ametrine Foundation
#
# SPDX-License-Identifier: LGPL-3.0-or-later
#
# This library is free software; you can redistribute it and/or modify it
# under the terms of the GNU Lesser General Public License as published
# by the Free Software Foundation; either version 3 of the License, or
# any later version.
#
# This library is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU Lesser General Public License for more details.
#
# You should have received a copy of the GNU Lesser General Public License
# along with this library. If not, see <https://www.gnu.org/licenses/>.

# --- Compilers & Flags ---
CC       ?= clang
CFLAGS   ?= -Wall -Wextra -O2 -fPIC
CPPFLAGS ?= -I$(LIB_SRC)
AR       ?= ar
ARFLAGS  ?= rcs
LDFLAGS  ?= -lm
CARGO    ?= cargo

# --- Versioning ---
VERSION   := 1.0.0
=======
# libuninstallme: uninstalling apps with --uninstall made easy
# Copyright (C) 2026 cpkg-team

# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.

# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.

# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

# --- Compilers & Flags ---

detect_tool = $(firstword $(foreach tool,$(1),$(if $(shell command -v $(tool) 2>/dev/null),$(tool))))

ifeq ($(origin CC),default)
  CC := $(call detect_tool,clang gcc cc)
  ifeq ($(CC),)
    $(error No C compiler found. Install clang or gcc, or set CC=...)
  endif
endif

CFLAGS   ?= -Wall -Wextra -O2 -fPIC
CXXFLAGS ?= -I$(LIB_SRC)
AR       ?= ar
ARFLAGS  ?= rcs
CARGO    ?= cargo

# --- Versioning ---
VERSION   := 0.1.0
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])
SOVERSION := 1

# --- Install Paths ---
PREFIX      ?= /usr/local
EXEC_PREFIX ?= $(PREFIX)
LIB_DIR     ?= $(EXEC_PREFIX)/lib
INCLUDE_DIR ?= $(PREFIX)/include
DATAROOTDIR ?= $(PREFIX)/share
<<<<<<< HEAD
LICENSE_DIR ?= $(DATAROOTDIR)/licenses/uninstall-me
=======
LICENSE_DIR ?= $(DATAROOTDIR)/licenses/libuninstallme
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])

INSTALL         := install
INSTALL_PROGRAM := $(INSTALL) -m 755
INSTALL_DATA    := $(INSTALL) -m 644

<<<<<<< HEAD
# --- Source & Object Layout ---
RS_TARGET     := target
LIB_SRC       := src
OBJ_DIR       := obj
BUILD_DIR     := build

LIB_SRC_FILES := $(LIB_SRC)/uninstall-me.c
# LIB_SRC_FILES := $(LIB_SRC)/uninstall-me.c \
                 # $(LIB_SRC)/open.c

# --- Output File Names & Relative Paths ---
LIB_NAME      := libuninstall-me
=======
# --- Source, Header & Object Layout ---
RS_TARGET     := target
LIB_SRC       := src
INC_DIR       := include
OBJ_DIR       := obj
BUILD_DIR     := build
TEST_DIR      := tests

HEADER_FILE   ?= $(INC_DIR)/libuninstallme.h
HEADER_NAME   := $(notdir $(HEADER_FILE))

LIB_SRC_FILES := $(LIB_SRC)/main.c \
                 # $(LIB_SRC)/process.c

LIB_OBJS      := $(patsubst $(LIB_SRC)/%.c,$(OBJ_DIR)/%.o,$(filter-out \#,$(LIB_SRC_FILES)))

# --- Output File Names & Relative Paths ---
LIB_NAME      := liblibuninstallme
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])
STATIC_LIB    := $(LIB_NAME).a
SO_LIB        := $(LIB_NAME).so
SO_REAL       := $(LIB_NAME).so.$(VERSION)
SO_SONAME     := $(LIB_NAME).so.$(SOVERSION)

STATIC_OUT    := $(BUILD_DIR)/$(STATIC_LIB)
REAL_SO_OUT   := $(BUILD_DIR)/$(SO_REAL)
SO_NAME_OUT   := $(BUILD_DIR)/$(SO_SONAME)
DYNAMIC_OUT   := $(BUILD_DIR)/$(SO_LIB)

<<<<<<< HEAD
# --- Example Layout ---
TEST_SRC       := test
EXAMPLE_FILE   := $(TEST_SRC)/c_test.c
C_TEST       := c_example

# --- Targets ---
.PHONY: all static dynamic rust-build c-test rust-test-all rust-test-basic rust-test-multiple install uninstall clean

all: static dynamic rust-build

rust-test-all: $(STATIC_OUT)
	$(CARGO) test -- --nocapture

rust-test-basic: $(STATIC_OUT)
	$(CARGO) test -- basic --nocapture

rust-test-multiple: $(STATIC_OUT)
	$(CARGO) test -- multiple --nocapture

rust-build: $(STATIC_OUT)
	$(CARGO) build --release
=======
# --- Targets ---
.PHONY: all static dynamic rust-build test-basic install uninstall clean

all: static dynamic rust-build

rust-test: $(STATIC_OUT)
	$(CARGO) test -- --nocapture

test-basic: $(STATIC_OUT)
	$(CARGO) test -- basic --nocapture

	$(CC) $(BUILD_DIR)/liblibuninstallme.a $(TEST_DIR)/basic.c -o $(BUILD_DIR)/test-basic
	./$(BUILD_DIR)/test-basic
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])

# --- Directory Creation ---
$(OBJ_DIR) $(BUILD_DIR):
	mkdir -p $@

# --- Pattern Rule: Compiles src/%.c into obj/%.o ---
$(OBJ_DIR)/%.o: $(LIB_SRC)/%.c | $(OBJ_DIR)
<<<<<<< HEAD
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@
=======
	$(CC) $(CXXFLAGS) $(CFLAGS) -c $< -o $@
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])

# --- Build Static Library ---
static: $(STATIC_OUT)

$(STATIC_OUT): $(LIB_OBJS) | $(BUILD_DIR)
	$(AR) $(ARFLAGS) $@ $^

# --- Build Dynamic Library ---
dynamic: $(REAL_SO_OUT)

$(REAL_SO_OUT): $(LIB_OBJS) | $(BUILD_DIR)
<<<<<<< HEAD
	$(CC) -shared -Wl,-soname,$(SO_SONAME) -o $@ $^ $(LDFLAGS)
	ln -sf $(SO_REAL) $(SO_NAME_OUT)
	ln -sf $(SO_SONAME) $(DYNAMIC_OUT)

# --- Make C Example ---
c-test: $(EXAMPLE_FILE) $(STATIC_OUT)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(C_TEST) $(STATIC_OUT) $(LDFLAGS) -o $(EXAMPLE_TARGET)

=======
	$(CC) -shared -Wl,-soname,$(SO_SONAME) -o $@ $^
	ln -sf $(SO_REAL) $(SO_NAME_OUT)
	ln -sf $(SO_SONAME) $(DYNAMIC_OUT)

>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])
# --- Install ---
install: all
	# Directories
	$(INSTALL) -d $(DESTDIR)$(LIB_DIR)
<<<<<<< HEAD
	$(INSTALL) -d $(DESTDIR)$(LICENSE_DIR)

=======
	$(INSTALL) -d $(DESTDIR)$(INCLUDE_DIR)
	$(INSTALL) -d $(DESTDIR)$(LICENSE_DIR)

	# Header
	if [ -f $(HEADER_FILE) ]; then \
		$(INSTALL_DATA) $(HEADER_FILE) $(DESTDIR)$(INCLUDE_DIR)/$(HEADER_NAME); \
	fi

>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])
	# Static library
	$(INSTALL_DATA) $(STATIC_OUT) $(DESTDIR)$(LIB_DIR)/$(STATIC_LIB)

	# Dynamic library
	if [ -f $(REAL_SO_OUT) ]; then \
		$(INSTALL_PROGRAM) $(REAL_SO_OUT) $(DESTDIR)$(LIB_DIR)/$(SO_REAL); \
		ln -sf $(SO_REAL) $(DESTDIR)$(LIB_DIR)/$(SO_SONAME); \
		ln -sf $(SO_SONAME) $(DESTDIR)$(LIB_DIR)/$(SO_LIB); \
	fi

<<<<<<< HEAD
	# LGPLv3 License Files
	if [ -f LICENSE ]; then $(INSTALL_DATA) LICENSE $(DESTDIR)$(LICENSE_DIR)/LICENSE; fi
	if [ -f LICENSE.LESSER ]; then $(INSTALL_DATA) LICENSE.LESSER $(DESTDIR)$(LICENSE_DIR)/LICENSE.LESSER; fi

# --- Uninstall ---
uninstall:
=======
	# Licence
	if [ -f LICENSE ]; then $(INSTALL_DATA) LICENSE $(DESTDIR)$(LICENSE_DIR)/LICENSE; fi

# --- Uninstall ---
uninstall:
	rm -f $(DESTDIR)$(INCLUDE_DIR)/$(HEADER_NAME)
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])
	rm -f $(DESTDIR)$(LIB_DIR)/$(STATIC_LIB)
	rm -f $(DESTDIR)$(LIB_DIR)/$(LIB_NAME).so*
	rm -rf $(DESTDIR)$(LICENSE_DIR)

# --- Clean ---
clean:
	rm -rf $(OBJ_DIR) $(BUILD_DIR) $(C_TEST)
	$(CARGO) clean
