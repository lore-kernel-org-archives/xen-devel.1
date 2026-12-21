Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFF7606A641
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=bjG5LkoC
Received: from list by lists.xenproject.org with outflank-mailman.1544374.1719640 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfhio-0008Jh-Lj; Mon, 21 Dec 2026 18:02:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544374.1719640; Mon, 21 Dec 2026 18:02:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfhio-0008HE-Fr; Mon, 21 Dec 2026 18:02:54 +0000
Received: by outflank-mailman (input) for mailman id 1544374;
 Mon, 21 Dec 2026 18:02:53 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xfhin-0008EK-Hu
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 18:02:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfhim-003w3K-Uq
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 19:02:52 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2969cb-bab6-0a2a0a5309dd-0a2a450cdf52-2
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:02:52 +0100
Received: from [213.182.54.11] (helo=mailo.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2969cc-f479-0a2a450c0019-d5b6360bcb9c-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:02:52 +0100
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 19:02:52 +0100 (CET)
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
	s=mailo; t=1797876172;
	bh=P59lvT8NJ5bwARMSJy6puobgR+hA2klIGixSjSq8yCU=;
	h=X-EA-Auth:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	b=bjG5LkoCTDHc+uHM0l9thxwEQ2cizIkEZG8Txo0Fh2YRTAUnI5pjlmWmK661Ihd3g
	 6cavIkJMgGxqiSNG0pfqePWmLpO2HqA6QIqcmc76tl6VDeg/rU5GH3yVugMjryQ98+
	 E/VU+T/ZJwwLmhc43klfZTWdC6PKXOlNE7Wpw64c=
X-EA-Auth: s2Ysp822C+nX9TrVMUf1yjl8OPzU3jdt8JsJLQtbAkW3ye9QDJoDwAT2TGHjMrs67QZbILmQRywb5aQ/J6TQ8b8mVEVg5oa9sR01K931eQ458oPzBouadw==
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
Date: Mon, 21 Dec 2026 19:02:29 +0100
Subject: [PATCH v2 2/7] docs: Add sphinx-autobuild and support selecting
 the theme
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-claims-docs-v8-v2-2-e941685ace3d@bernhard.kaindl.dev>
References: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev>
In-Reply-To: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev>
To: xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 "Daniel P. Smith" <dpsmith@apertussolutions.com>, 
 Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797876168; l=7230;
 i=xen-devel@bernhard.kaindl.dev; s=20261024; h=from:subject:message-id;
 bh=noPSuTHH8BFsjdpOG81p/E8r4pLQRUUchUQ5Jc2lw/4=;
 b=kZMk+a+PIm6uZLpcoZiK75Mc2wMe+19BbgtDF9j6B2XUug8YAgi2kjMh4Vbbh42S6hsrI+ALo
 52jzmhlzIbtD+5imJ6q7H0WLLi7iMuLvupj1IGCHTZ8QlNgvrej0Swk
X-Developer-Key: i=xen-devel@bernhard.kaindl.dev; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-purgate-ID: tlsNG-d25034/1797876172-03CD3A5B-F668D8B8/0/0
X-purgate-type: clean
X-purgate-size: 7236
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NUMERIC_HTTP_ADDR,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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

Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
---
v2:
- Use $(PYTHON) instead of `python`.
- Moved venv creation to docs/sphinx/.venv to avoid gitignore changes
---
 docs/Makefile         | 19 ++++++++++++-
 docs/conf.py          | 78 +++++++++++++++++++++++++++++++++++++++++++--------
 docs/requirements.txt |  1 +
 3 files changed, 86 insertions(+), 12 deletions(-)

diff --git a/docs/Makefile b/docs/Makefile
index 8e68300e3b..036a3682f1 100644
--- a/docs/Makefile
+++ b/docs/Makefile
@@ -55,6 +55,23 @@ build: html txt pdf man-pages figs
 sphinx-html:
 	sphinx-build -b html . sphinx/html
 
+.PHONY: sphinx/.venv
+sphinx/.venv:
+	if [ ! -d sphinx/.venv ]; then python -m venv sphinx/.venv; fi
+	. sphinx/.venv/bin/activate && pip install -r requirements.txt
+
+.PHONY: sphinx-build
+sphinx-build: sphinx/.venv
+	. sphinx/.venv/bin/activate && $(MAKE) sphinx-html
+
+.PHONY: sphinx-autobuild
+# Target for running sphinx-autobuild to automatically rebuild HTML on changes
+# The re-ingore option tells sphinx-autobuild which files or directories to
+# ignore when watching for changes as they are not part of Sphinx HTML output.
+sphinx-autobuild: sphinx/.venv
+	. sphinx/.venv/bin/activate && sphinx-autobuild \
+		--re-ignore '(^|/)(html|man[0-9]|pdf|txt|Makefile)(/|$$)' . sphinx/html
+
 .PHONY: html
 html: $(DOC_HTML) html/index.html
 
@@ -77,7 +94,7 @@ clean: clean-man-pages
 	$(MAKE) -C figs clean
 	rm -rf .word_count *.aux *.dvi *.bbl *.blg *.glo *.idx *~
 	rm -rf *.ilg *.log *.ind *.toc *.bak *.tmp core
-	rm -rf html txt pdf sphinx/html
+	rm -rf html txt pdf sphinx/html sphinx/.venv
 
 .PHONY: distclean
 distclean: clean
diff --git a/docs/conf.py b/docs/conf.py
index cd3941b494..70955fe0a9 100644
--- a/docs/conf.py
+++ b/docs/conf.py
@@ -6,6 +6,8 @@
 # For the full list of built-in configuration values, see the documentation:
 # https://www.sphinx-doc.org/en/master/usage/configuration.html
 
+import importlib
+import os
 import sys
 
 # -- Path setup --------------------------------------------------------------
@@ -28,6 +30,7 @@ logger = sphinx.util.logging.getLogger(__name__)
 project = u'Xen'
 copyright = u'2019-%Y, The Xen development community'
 author = u'The Xen development community'
+theme = os.environ.get("XEN_SPHINX_THEME", "rtd")
 
 if sphinx.version_info < (8, 1):
     from datetime import datetime
@@ -58,7 +61,7 @@ finally:
 
 # If your documentation needs a minimal Sphinx version, state it here.
 #
-needs_sphinx = '1.4'
+needs_sphinx = "1.4"
 
 # Add any Sphinx extension module names here, as strings. They can be
 # extensions coming with Sphinx (named 'sphinx.ext.*') or your custom
@@ -105,16 +108,6 @@ highlight_language = 'none'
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
@@ -136,6 +129,69 @@ html_static_path = []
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
+try:
+    importlib.import_module(theme_mod)
+    html_theme = theme_mod
+except ImportError:
+    logger.warning(f"{theme_mod} not found, falling back to the default.")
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
+        extras in an isolated environment with:\n
+            pipx install sphinx
+            pipx runpip sphinx install -r docs/requirements.txt {theme_pip}\n
+        Alternatively, `make -C docs sphinx-build` builds the docs
+        in a suitable Python environment with all dependencies.\n"""
+
+    # See https://sphinx-book-theme.readthedocs.io for more info:
+    if sys.modules.get(theme_mod):
+        print(f"Using the `{html_theme}` HTML theme for rendering the docs.")
+    else:
+        logger.warning(f"""To fix rendering the theme, install `{theme_pip}`.
+        On Debian-based systems, you can install it with:\n
+            sudo apt install {theme_deb}""" + common_install)
+
+    # See https://github.com/sphinx-doc/sphinx-autobuild#readme for more info:
+    try:
+        import sphinx_autobuild
+    except ImportError:
+        logger.info(f"""The generated documentation is available at:\n
+            file://{app.outdir}/index.html\n
+            To auto-rebuild and auto-refresh on changes, install
+            `sphinx-autobuild` in your Python venv and run:
+            sphinx-autobuild docs {app.outdir}\nor use
+            `make -C docs sphinx-autobuild` to build & serve the documentation
+            with auto-rebuild and auto-refresh on changes.""")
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




