import conan
import conan.errors
import conan.tools.files
import conan.tools.layout
import conan.tools.meson


class Git(conan.ConanFile):
    user = "jcbhmr"
    name = "git"
    version = "2.98.0"
    package_type = "application"
    settings = "os", "arch", "compiler", "build_type"

    def validate(self):
        if self.settings.os == "Windows":
            raise conan.errors.ConanInvalidConfiguration("Windows not supported")

    def source(self):
        conan.tools.files.get(self, f"https://www.kernel.org/pub/software/scm/git/git-{self.version}.tar.gz", strip_root=True)

    def build_requirements(self):
        self.tool_requires("meson")
        self.tool_requires("ninja")
        self.tool_requires("pkgconf")

    def requirements(self):
        self.requires("zlib")
        self.requires("openssl")
        self.requires("libcurl")
        self.requires("expat")
        self.requires("pcre2")

    def build(self):
        meson = conan.tools.meson.Meson(self)
        meson.configure()
        meson.build()

    def package(self):
        meson = conan.tools.meson.Meson(self)
        meson.install()
