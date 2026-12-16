Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D7D606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=80zwDlCR
Received: from list by lists.xenproject.org with outflank-mailman.1534670.1715947 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrXn-0007DE-C7; Wed, 16 Dec 2026 16:07:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534670.1715947; Wed, 16 Dec 2026 16:07:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrXn-0007D6-9B; Wed, 16 Dec 2026 16:07:55 +0000
Received: by outflank-mailman (input) for mailman id 1534670;
 Wed, 16 Dec 2026 15:58:28 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xdrOd-0003wK-Sz
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:58:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdrOd-0049bS-9W
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:58:27 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b22b51c-8faa-0a2a0a5109dd-0a2a450795c6-6
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:58:27 +0100
Received: from [213.182.54.12] (helo=mailo.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b22b522-b4ea-0a2a45070019-d5b6360cab28-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:58:27 +0100
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 16 Dec 2026 16:58:22 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=mailo header.d=bernhard.kaindl.dev header.i="@bernhard.kaindl.dev" header.h="X-EA-Auth:From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:X-Mailer"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bernhard.kaindl.dev;
	s=mailo; t=1797436702;
	bh=7uIRvubDRsJwPfs2jwn8wg9keweCTXyojwcQek4qJ1g=;
	h=X-EA-Auth:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	b=80zwDlCRzx5tPszAdg76qTcLGydDDoPeAp3gutG/m1OIbUuR0EWjYo2WADNKLtxkv
	 HKcrhZX3cYfQsYWdts/Xcu23FCBArItMwP2+8+n3uz75wluhMrqbuck55fchUN7dn0
	 LjikEymFMbMDKUS4S8lcCxO03kmElJqTNWc0hszw=
X-EA-Auth: P8fAcd5pkYINHra3q4Swua30lLB902UXXd3t6QoU2aAI/yq9hxC1pELaRr+3S8Dj/mpt+3X7KQVtYjnoE0sR5vNUBDLmxOHpxHSh4vxMnR6UOEtZBIXBHQ==
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
Date: Wed, 16 Dec 2026 16:58:05 +0100
Subject: [PATCH 2/8] docs: Add autobuild and support selecting the theme
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-claims-docs-v8-v1-2-1bd2471c83f7@bernhard.kaindl.dev>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev>
In-Reply-To: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev>
To: xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 "Daniel P. Smith" <dpsmith@apertussolutions.com>, 
 Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>, 
 Bernhard Kaindl <bernhard.kaindl@citrix.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436697; l=7742;
 i=xen-devel@bernhard.kaindl.dev; s=20261024; h=from:subject:message-id;
 bh=0DSmI1hGmmU0GDZIZm308nDAm9uT701bqug6m5fUoOc=;
 b=/mjnN/VZfSs7YlMsLOJNm/PzU1d9+9A77XURHCILKUZG22GLIY6jz277BEgpjjLCSYBPOI0IK
 wQOK8/Pd7CLCAj1Ee/ENCdujBcp1SnOz5Skctu1oXCgVF4tSB4Rm22u
X-Developer-Key: i=xen-devel@bernhard.kaindl.dev; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-purgate-ID: tlsNG-ef75cf/1797436707-36AD8AE4-02ADC6AF/0/0
X-purgate-type: clean
X-purgate-size: 7802
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NUMERIC_HTTP_ADDR,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bernhard Kaindl <bernhard.kaindl@citrix.com>

Add support for building the docs with sphinx-autobuild.

It auto-renders the docs site on each change and also refreshes
the web browser on each change, so you can edit docs and see
the effect within seconds in the browser window:

    https://github.com/sphinx-doc/sphinx-autobuild#readme

Command:

    $ make -C docs sphinx-autobuild
    [Sphinx build output as usual]
    Serving on http://127.0.0.1:8000

While at it, support changing the Sphinx theme in an easy way.

Assisted-by: Copilot:claude-sonnet, Copilot:claude-haiku # updates for v8, review
Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
---
 docs/.gitignore       |  1 +
 docs/Makefile         | 16 +++++++++-
 docs/conf.py          | 87 ++++++++++++++++++++++++++++++++++++++++++++-------
 docs/requirements.txt |  1 +
 4 files changed, 92 insertions(+), 13 deletions(-)

diff --git a/docs/.gitignore b/docs/.gitignore
index c3ce50335a..80c3d14ede 100644
--- a/docs/.gitignore
+++ b/docs/.gitignore
@@ -1,3 +1,4 @@
+/.sphinx/
 /figs/*.png
 /html/
 /man/xl.cfg.5.pod
diff --git a/docs/Makefile b/docs/Makefile
index 8e68300e3b..6aa5f7131b 100644
--- a/docs/Makefile
+++ b/docs/Makefile
@@ -55,6 +55,20 @@ build: html txt pdf man-pages figs
 sphinx-html:
 	sphinx-build -b html . sphinx/html
 
+.PHONY: .sphinx
+.sphinx:
+	if [ ! -d .sphinx ]; then python -m venv .sphinx; fi
+	. .sphinx/bin/activate && pip install -r requirements.txt
+
+.PHONY: sphinx-build
+sphinx-build: .sphinx
+	. .sphinx/bin/activate && $(MAKE) sphinx-html
+
+.PHONY: sphinx-autobuild
+sphinx-autobuild: .sphinx
+	. .sphinx/bin/activate && sphinx-autobuild \
+		--re-ignore '(^|/)(html|man[0-9]|pdf|txt|Makefile)(/|$$)' . sphinx/html
+
 .PHONY: html
 html: $(DOC_HTML) html/index.html
 
@@ -76,7 +90,7 @@ pdf: $(DOC_PDF)
 clean: clean-man-pages
 	$(MAKE) -C figs clean
 	rm -rf .word_count *.aux *.dvi *.bbl *.blg *.glo *.idx *~
-	rm -rf *.ilg *.log *.ind *.toc *.bak *.tmp core
+	rm -rf *.ilg *.log *.ind *.toc *.bak *.tmp core .sphinx
 	rm -rf html txt pdf sphinx/html
 
 .PHONY: distclean
diff --git a/docs/conf.py b/docs/conf.py
index b8299d2203..c5a7162e55 100644
--- a/docs/conf.py
+++ b/docs/conf.py
@@ -6,6 +6,8 @@
 # For the full list of built-in configuration values, see the documentation:
 # https://www.sphinx-doc.org/en/master/usage/configuration.html
 
+import importlib
+import os
 import sys
 
 # -- Path setup --------------------------------------------------------------
@@ -26,6 +28,7 @@ import sphinx
 project = u'Xen'
 copyright = u'2019-%Y, The Xen development community'
 author = u'The Xen development community'
+theme = os.environ.get("XEN_SPHINX_THEME", "rtd")
 
 if sphinx.version_info < (8, 1):
     from datetime import datetime
@@ -56,7 +59,8 @@ finally:
 
 # If your documentation needs a minimal Sphinx version, state it here.
 #
-needs_sphinx = '1.4'
+# Current Sphinx themes will soon depend on Sphinx >= 8.0 (released in 2024)
+needs_sphinx = "8.0"
 
 # Add any Sphinx extension module names here, as strings. They can be
 # extensions coming with Sphinx (named 'sphinx.ext.*') or your custom
@@ -90,7 +94,7 @@ language = 'en'
 # List of patterns, relative to source directory, that match files and
 # directories to ignore when looking for source files.
 # This pattern also affects html_static_path and html_extra_path.
-exclude_patterns = [u'sphinx/output', 'Thumbs.db', '.DS_Store']
+exclude_patterns = ["sphinx/output", "Thumbs.db", ".DS_Store", ".sphinx"]
 
 # The name of the Pygments (syntax highlighting) style to use.
 pygments_style = None
@@ -101,16 +105,6 @@ highlight_language = 'none'
 # -- Options for HTML output -------------------------------------------------
 # https://www.sphinx-doc.org/en/master/usage/configuration.html#options-for-html-output
 
-# The theme to use for HTML and HTML Help pages.  See the documentation for
-# a list of builtin themes.
-#
-try:
-    import sphinx_rtd_theme
-    html_theme = 'sphinx_rtd_theme'
-    html_theme_path = [sphinx_rtd_theme.get_html_theme_path()]
-except ImportError:
-    sys.stderr.write('Warning: The Sphinx \'sphinx_rtd_theme\' HTML theme was not found. Make sure you have the theme installed to produce pretty HTML output. Falling back to the default theme.\n')
-
 # Theme options are theme-specific and customize the look and feel of a theme
 # further.  For a list of options available for each theme, see the
 # documentation.
@@ -132,6 +126,75 @@ html_static_path = []
 #
 # html_sidebars = {}
 
+# The theme to use for HTML and HTML Help pages.  See the documentation for
+# a list of builtin themes.
+#
+if theme == "rtd":  # RTD is the familiar theme by Read the Docs
+    theme_mod = "sphinx_rtd_theme"
+    theme_deb = "python3-sphinx-rtd-theme"
+elif theme == "book":  # Theme with bright&dark modes based on the pydata theme
+    theme_mod = "sphinx_book_theme"
+    theme_deb = "python3-sphinx-book-theme"
+else:  # pydata and other themes:
+    theme_mod = f"{theme}_sphinx_theme"
+    theme_deb = f"python3-{theme}-sphinx-theme"
+
+
+try:
+    importlib.import_module(theme_mod)
+    html_theme = theme_mod
+
+except ImportError:
+    sys.stderr.write(
+        f"{theme_mod} was not found, falling back to the default theme.\n"
+    )
+
+
+# Notify users about missing dependencies and how to install them,
+# and do so after the build is finished to be seen more easily:
+def on_build_finished(app, exception):
+    """
+    Hook to run after the build is finished, to check for missing
+    theme and extensions and print instructions for installing them.
+    """
+    if exception:  # If an exception don't add unrelated instructions
+        return
+
+    theme_pip = theme_mod.replace('_', '-')
+    common_install = f"""\n
+        Alternatively, you can use pipx to install sphinx and the needed
+        extras in an isolated environment with:{theme_mod}\n
+            pipx install sphinx
+            pipx runpip sphinx install -r docs/requirements.txt {theme_pip}\n
+        Or, use `make -C docs sphinx-build` to build the documentation
+        in a suitable Python environment with all dependencies.\n"""
+
+    # See https://sphinx-book-theme.readthedocs.io for more info:
+    if sys.modules.get(theme_mod):
+        print(f"Using the `{html_theme}` HTML theme for rendering the docs.")
+    else:
+        sys.stderr.write(f"""
+        To fix rendering the HTML theme, install `{theme_pip}` in
+        your Python venv. On Debian-based systems, you can install it with:\n
+            sudo apt install {theme_deb}""" + common_install)
+
+    # See https://github.com/sphinx-doc/sphinx-autobuild#readme for more info:
+    try:
+        import sphinx_autobuild
+    except ImportError:
+        print(f"""The generated documentation is available at:\n
+        file://{app.outdir}/index.html\n
+        To auto-rebuild and auto-refresh on changes, install
+        `sphinx-autobuild` in your Python venv and run:
+         sphinx-autobuild docs {app.outdir}\n
+        Or simply use `make -C docs sphinx-autobuild` to build & serve
+        the documentation with auto-rebuild and auto-refresh on changes.
+        """)
+
+
+def setup(app):
+    app.connect("build-finished", on_build_finished)
+
 
 # -- Options for HTMLHelp output ---------------------------------------------
 
diff --git a/docs/requirements.txt b/docs/requirements.txt
index 46304f71c8..243d89a306 100644
--- a/docs/requirements.txt
+++ b/docs/requirements.txt
@@ -1,2 +1,3 @@
 m2r2==2.1.0
 sphinx-rtd-theme==3.1.0
+sphinx-autobuild==2025.08.25

-- 
2.43.0




