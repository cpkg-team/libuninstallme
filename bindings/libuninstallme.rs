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

#![allow(non_upper_case_globals)]
#![allow(non_camel_case_types)]
#![allow(non_snake_case)]
#![allow(suspicious_runtime_symbol_definitions)]

use std::ffi::{CStr, CString};
use std::os::raw::c_char;
use std::process::exit;

pub mod sys {
    include!(concat!(env!("OUT_DIR"), "/bindings.rs"));
}

// pub use sys::*;

pub fn get_process_name() -> String {
    unsafe {
        let ptr: *mut c_char = sys::get_process_name();

        if ptr.is_null() {
            return String::new();
        }

        CStr::from_ptr(ptr).to_string_lossy().into_owned()
    }
}

pub fn check_if_root() -> i32 {
    unsafe { sys::check_if_root() }
}
