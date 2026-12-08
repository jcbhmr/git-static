import os
import tarfile
import pathlib
import conan
import conan.errors
import conan.tools.files
import conan.tools.layout
import conan.tools.gnu

required_conan_version = ">=2.35"

class GitConan(conan.ConanFile):
    name = "git"
    version = "2.56.1"
    package_type = "application"
    win_bash = True
    settings = "os", "compiler", "build_type", "arch"
    options = {
        "static": [True, False],
        "runtime_prefix": [True, False],
    }
    default_options = {
        "static": False,
        "runtime_prefix": False,
    }

    
    def validate(self):
        if self.settings.os == "Windows":
            raise conan.errors.ConanInvalidConfiguration("Windows not supported")

    def source(self):
        conan.tools.files.get(self, **self.conan_data["sources"][self.version], strip_root=True, filter="data")

    def layout(self):
        conan.tools.layout.basic_layout(self, src_folder="src", build_folder="build")

    def requirements(self):
        self.requires("libcurl/[>=8.23.0]")
        self.requires("expat/[>=2.11.0]")
        self.requires("libgettext/[>=1.0]")
        self.requires("zlib/[>=1.4]")

    def build(self):
        autotools = Autotools(self)
        autotools.make()

    def package(self):
        autotools = Autotools(self)
        autotools.install()
