import conan
import conan.errors
import conan.tools.files
import conan.tools.layout
import conan.tools.meson
import conan.tools.gnu
import conan.tools.system.package_manager
import os.path

class Git(conan.ConanFile):
    user = "jcbhmr"
    name = "git"
    version = "2.98.0"
    package_type = "application"
    settings = "os", "arch", "compiler", "build_type"

    def validate(self):
        if self.settings.os == "Windows":
            raise conan.errors.ConanInvalidConfiguration("Windows not supported")

    def build_system_requirements(self):
        apt = conan.tools.system.package_manager.Apt(self)
        apt.install(["rustup", "cmake", "perl", "python3"], update=True)

    def build_requirements(self):
        self.tool_requires("make/[*]")
        self.tool_requires("pkgconf/[*]")
        self.tool_requires("gettext/[*]")

    def requirements(self):
        self.requires("libcurl/[*]")
        self.requires("openssl/[>=3 <4]") # libcurl
        self.requires("expat/[*]")
        self.requires("libgettext/[*]")
        self.requires("pcre2/[*]")
        self.requires("zlib-ng/[*]")

    def source(self):
        conan.tools.files.get(self, f"https://www.kernel.org/pub/software/scm/git/git-{self.version}.tar.gz", strip_root=True)

    def generate(self):
        gnu = conan.tools.gnu.GnuToolchain(self, prefix="/invalid")
        gnu.make_args["ZLIB_NG"] = "YesPlease"
        gnu.make_args["USE_LIBPCRE"] = "YesPlease"
        gnu.make_args["RUNTIME_PREFIX"] = "YesPlease"
        
        gnu.make_args["NO_SVN_TESTS"] = "YesPlease"
        gnu.make_args["NO_REGEX"] = "YesPlease"
        gnu.make_args["INSTALL_SYMLINKS"] = "YesPlease"
        gnu.make_args["NO_GITWEB"] = "YesPlease"
        gnu.generate()
        pkg_config_deps = conan.tools.gnu.PkgConfigDeps(self)
        pkg_config_deps.generate()

    def build(self):
        autotools = conan.tools.gnu.Autotools(self)
        autotools.make()
        autotools.make(args=["-C", "Documentation"])
        autotools.make("all", ["-C", "contrib/subtree"])
        autotools.make("doc", ["-C", "contrib/subtree"])
        autotools.make(args=["-C", "contrib/diff-highlight"])

    def package(self):
        autotools = conan.tools.gnu.Autotools(self)
        autotools.install()
