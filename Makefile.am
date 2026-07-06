info_TEXINFOS = doc/cairog.texi

nodist_noinst_SCRIPTS = pre-inst-env

GOBJECTS = $(SOURCES:%.scm=%.go)

moddir=$(prefix)/share/guile/site/$(GUILE_EFFECTIVE_VERSION)
godir=$(libdir)/guile/$(GUILE_EFFECTIVE_VERSION)/site-ccache

nobase_dist_mod_DATA = $(SOURCES)
nobase_go_DATA = $(GOBJECTS)

guile_install_go_files = install-nobase_goDATA
$(guile_install_go_files): install-nobase_dist_modDATA

SUFFIXES = .scm .go
.scm.go:
	$(AM_V_GEN)$(top_builddir)/pre-inst-env $(GUILE_TOOLS) compile \
	  $(GUILE_TARGET) -o "$@" "$<"

SOURCES = \
  cairog.scm         \
  cairog/core.scm    \
  cairog/types.scm   \
  cairog/surface.scm \
  cairog/context.scm

TESTS = \
  tests/core-test.scm    \
  tests/types-test.scm   \
  tests/surface-test.scm \
  tests/context-test.scm

LOG_COMPILER = $(top_builddir)/pre-inst-env $(GUILE)

CLEANFILES = $(GOBJECTS)

clean-local:
	rm -f cairog-*.log

MAINTAINERCLEANFILES = \
  configure   \
  Makefile.in \
  aclocal.m4

maintainer-clean-local:
	rm -rf build-aux
