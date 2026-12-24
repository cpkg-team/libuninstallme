# libuninstallme

Making uninstallation easy for everyone.

A library written in C allowing the use of --uninstall commmand-line argument to easily uninstall a application without the use of automated scripts or package managers.

### Installing libuninstallme

You need:

- A C compiler (clang, gcc, cc)
- Cargo (if you decide to build the Rust crate yourself)
- Make
- A Linux System (Other UNIX or UNIX-like systems haven't been tested currently but should be fully working, adapt install locations in `Makefile` if not)

### Building from source:

#### Building and installing with Make:

```sh
# Clone the repository
git clone https://github.com/cpkg-team/libuninstallme.git
cd libuninstallme

# Build libuninstallme
make all

# Install libuninstallme on your system
# Running as superuser with sudo, doas, etc
sudo make install

# Uninstall with superuser
sudo make remove
```

<br /> <br />

#### By the cpkg-team
