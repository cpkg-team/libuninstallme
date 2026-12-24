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

# --- Compilers & Flags ---
CFLAGS   ?= -Wall -Wextra -O2 -fPIC
CXXFLAGS ?= -I$(LIB_SRC)
AR       ?= ar
ARFLAGS  ?= rcs
CARGO    ?= cargo

# --- Versioning ---
VERSION   := 0.1.0
SOVERSION := 1

# --- Install Paths ---
PREFIX      ?= /usr/local
EXEC_PREFIX ?= $(PREFIX)
LIB_DIR     ?= $(EXEC_PREFIX)/lib
INCLUDE_DIR ?= $(PREFIX)/include
DATAROOTDIR ?= $(PREFIX)/share
LICENSE_DIR ?= $(DATAROOTDIR)/licenses/libuninstallme

INSTALL         := install
INSTALL_PROGRAM := $(INSTALL) -m 755
INSTALL_DATA    := $(INSTALL) -m 644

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
                 $(LIB_SRC)/process_name.c

LIB_OBJS      := $(patsubst $(LIB_SRC)/%.c,$(OBJ_DIR)/%.o,$(filter-out \#,$(LIB_SRC_FILES)))

# --- Output File Names & Relative Paths ---
LIB_NAME      := liblibuninstallme
STATIC_LIB    := $(LIB_NAME).a
SO_LIB        := $(LIB_NAME).so
SO_REAL       := $(LIB_NAME).so.$(VERSION)
SO_SONAME     := $(LIB_NAME).so.$(SOVERSION)

STATIC_OUT    := $(BUILD_DIR)/$(STATIC_LIB)
REAL_SO_OUT   := $(BUILD_DIR)/$(SO_REAL)
SO_NAME_OUT   := $(BUILD_DIR)/$(SO_SONAME)
DYNAMIC_OUT   := $(BUILD_DIR)/$(SO_LIB)

# --- Targets ---
.PHONY: all static dynamic rust-build c-test rust-test test-basic install uninstall clean

all: static dynamic rust-build

c-test: $(STATIC_OUT)
	$(CC) $(BUILD_DIR)/liblibuninstallme.a $(TESTS_DIR)/basic.c -o $(BUILD_DIR)/test-basic
	./$(BUILD_DIR)/test-basic

rust-test: $(STATIC_OUT)
	$(CARGO) test -- --nocapture

test-basic: $(STATIC_OUT)
	$(CARGO) test -- basic --nocapture

	$(CC) $(BUILD_DIR)/liblibuninstallme.a $(TEST_DIR)/basic.c -o $(BUILD_DIR)/test-basic
	./$(BUILD_DIR)/test-basic

rust-build: $(STATIC_OUT)
	$(CARGO) build --release

# --- Directory Creation ---
$(OBJ_DIR) $(BUILD_DIR):
	mkdir -p $@

# --- Pattern Rule: Compiles src/%.c into obj/%.o ---
$(OBJ_DIR)/%.o: $(LIB_SRC)/%.c | $(OBJ_DIR)
	$(CC) $(CXXFLAGS) $(CFLAGS) -c $< -o $@

# --- Build Static Library ---
static: $(STATIC_OUT)

$(STATIC_OUT): $(LIB_OBJS) | $(BUILD_DIR)
	$(AR) $(ARFLAGS) $@ $^

# --- Build Dynamic Library ---
dynamic: $(REAL_SO_OUT)

$(REAL_SO_OUT): $(LIB_OBJS) | $(BUILD_DIR)
	$(CC) -shared -Wl,-soname,$(SO_SONAME) -o $@ $^
	ln -sf $(SO_REAL) $(SO_NAME_OUT)
	ln -sf $(SO_SONAME) $(DYNAMIC_OUT)

# --- Install ---
install: all
	# Directories
	$(INSTALL) -d $(DESTDIR)$(LIB_DIR)
	$(INSTALL) -d $(DESTDIR)$(INCLUDE_DIR)
	$(INSTALL) -d $(DESTDIR)$(LICENSE_DIR)

	# Header
	if [ -f $(HEADER_FILE) ]; then \
		$(INSTALL_DATA) $(HEADER_FILE) $(DESTDIR)$(INCLUDE_DIR)/$(HEADER_NAME); \
	fi

	# Static library
	$(INSTALL_DATA) $(STATIC_OUT) $(DESTDIR)$(LIB_DIR)/$(STATIC_LIB)

	# Dynamic library
	if [ -f $(REAL_SO_OUT) ]; then \
		$(INSTALL_PROGRAM) $(REAL_SO_OUT) $(DESTDIR)$(LIB_DIR)/$(SO_REAL); \
		ln -sf $(SO_REAL) $(DESTDIR)$(LIB_DIR)/$(SO_SONAME); \
		ln -sf $(SO_SONAME) $(DESTDIR)$(LIB_DIR)/$(SO_LIB); \
	fi

	# Licence
	if [ -f LICENSE ]; then $(INSTALL_DATA) LICENSE $(DESTDIR)$(LICENSE_DIR)/LICENSE; fi

# --- Uninstall ---
uninstall:
	rm -f $(DESTDIR)$(INCLUDE_DIR)/$(HEADER_NAME)
	rm -f $(DESTDIR)$(LIB_DIR)/$(STATIC_LIB)
	rm -f $(DESTDIR)$(LIB_DIR)/$(LIB_NAME).so*
	rm -rf $(DESTDIR)$(LICENSE_DIR)

# --- Clean ---
clean:
	rm -rf $(OBJ_DIR) $(BUILD_DIR)
	$(CARGO) clean
