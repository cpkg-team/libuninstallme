<<<<<<< HEAD
=======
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

>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])
use std::env;
use std::fs;
use std::path::PathBuf;

fn main() {
    let out_dir = PathBuf::from(env::var("OUT_DIR").unwrap());

    cc::Build::new()
<<<<<<< HEAD
        .file("src/uninstall-me.c")
        .file("src/open.c")
        .include("src/include")
        .out_dir(&out_dir)
        .compile("uninstall-me");
=======
        .files(["src/main.c", "src/process.c"])
        .include("include")
        .out_dir(&out_dir)
        .compile("libuninstallme");
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])

    println!("cargo:rerun-if-changed=src/");

    println!("cargo:rustc-link-search=native={}", out_dir.display());
<<<<<<< HEAD
    println!("cargo:rustc-link-lib=static=uninstall-me");

    println!("cargo:rerun-if-changed=Makefile");
    println!("cargo:rerun-if-changed=src/include/uninstall-me.h");
=======
    println!("cargo:rustc-link-lib=static=libuninstallme");

    println!("cargo:rerun-if-changed=Makefile");
    println!("cargo:rerun-if-changed=include/libuninstallme.h");
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])

    let bindings = bindgen::Builder::default()
        .blocklist_item("malloc")
        .blocklist_item("realloc")
<<<<<<< HEAD
        .header("src/include/uninstall-me.h")
=======
        .header("include/libuninstallme.h")
>>>>>>> e991fdf (Working on remaking uninstall-me into libuninstallme [Working])
        .parse_callbacks(Box::new(bindgen::CargoCallbacks::new()))
        .default_enum_style(bindgen::EnumVariation::Rust {
            non_exhaustive: true,
        })
        .generate()
        .expect("Unable to generate bindings");

    let bindings_str = bindings.to_string();
    let patched_bindings = bindings_str.replace("extern \"C\" {", "unsafe extern \"C\" {");

    fs::write(out_dir.join("bindings.rs"), patched_bindings).expect("Couldn't write bindings!");
}
