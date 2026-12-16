Name: remarkable
Version: %{pkgversion}
Release: 1%{?dist}
Summary: Markdown editor with live preview
License: GPL-3.0-or-later
BuildArch: noarch
AutoReqProv: no
%define __brp_mangle_shebangs %{nil}
%define __brp_python_bytecompile %{nil}
%if 0%{?suse_version}
Requires: python3-gobject, python3-beautifulsoup4, python3-Markdown, python3-lxml, python3-setuptools
Requires: typelib-1_0-Gtk-3_0, typelib-1_0-GtkSource-4, typelib-1_0-WebKit2-4_1
Requires: python3-gtkspellcheck
%else
Requires: python3-gobject, python3-beautifulsoup4, python3-markdown, python3-lxml, python3-setuptools
Requires: gtk3, gtksourceview4, webkit2gtk4.1, python3-gtkspellcheck
%endif
%description
Markdown editor with live preview.
%install
bash %{source_tree}/scripts/stage-linux.sh "%{buildroot}"
%post
/usr/bin/glib-compile-schemas /usr/share/glib-2.0/schemas || :
%postun
/usr/bin/glib-compile-schemas /usr/share/glib-2.0/schemas || :
%files
/usr/bin/remarkable
/usr/share/remarkable
/usr/share/applications/remarkable.desktop
/usr/share/icons/hicolor/scalable/apps/remarkable.svg
/usr/share/doc/remarkable
/usr/share/glib-2.0/schemas/*.xml
