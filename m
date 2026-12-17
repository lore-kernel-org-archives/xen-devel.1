Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F96606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 01:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7kC7am6
Received: from list by lists.xenproject.org with outflank-mailman.1535684.1716393 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe04M-0003GM-OM; Thu, 17 Dec 2026 01:14:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535684.1716393; Thu, 17 Dec 2026 01:14:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe04M-0003GF-LV; Thu, 17 Dec 2026 01:14:06 +0000
Received: by outflank-mailman (input) for mailman id 1535684;
 Thu, 17 Dec 2026 01:14:05 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xe04L-0003F4-0k
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 01:14:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe04J-0072TE-UW
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 02:14:03 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2336e2-8faa-0a2a0a5109dd-0a2a450c96cc-34
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 02:14:03 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b23375a-f479-0a2a450c0019-aceafc1fd9ee-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 02:14:03 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8480845022;
 Thu, 17 Dec 2026 01:14:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FC901F00936;
 Thu, 17 Dec 2026 01:13:59 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797470041;
	bh=Pm2ki4okcRJnxi8C95h8Zw1eC0dy2iC6KSlwRPYRJis=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=g7kC7am6CoSl802z+v2KW/Xm7Eo8HWmNZAqH83XdcOh8nuai8/TkEPZ/jubnScBq3
	 y7oXo3vPuby0eOKh8B11DLDjbq8I1n1MZ1H26JK8Ra+s67+RROVdrcNN5aDOCBQYDU
	 bQ3H8MF3ps+UJrIBOs/gHdEeC/4EJcsvTRajp9aTVKQfgXcu73u7Z7zgbrhbI05A9t
	 fND6iVSID0SbqudOkk59iP+vD2kLBqX0EMuMr+Elz5RqzEHpys43r0K3U5SYabYdlJ
	 jWY/wggM/G2xOdLjUjQ7qP18D8OMjYriH+PROo63dRRrgLDpn73ew3osbPu3+kWXp5
	 wLDtGMcZZ7J4A==
Date: Wed, 16 Dec 2026 17:13:58 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
cc: xen-devel@lists.xenproject.org, Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    "Daniel P. Smith" <dpsmith@apertussolutions.com>, 
    Bernhard Kaindl <bernhard.kaindl@citrix.com>
Subject: Re: [PATCH 2/8] docs: Add autobuild and support selecting the
 theme
In-Reply-To: <20261216-claims-docs-v8-v1-2-1bd2471c83f7@bernhard.kaindl.dev>
Message-ID: <28c31d37-e57d-b1d7-f480-91675afe38c8@kernel.org>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev> <20261216-claims-docs-v8-v1-2-1bd2471c83f7@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797470043-768DDA5B-3C46C029/0/0
X-purgate-type: clean
X-purgate-size: 8820
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NUMERIC_HTTP_ADDR,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Bernhard Kaindl wrote:
> From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
> 
> Add support for building the docs with sphinx-autobuild.
> 
> It auto-renders the docs site on each change and also refreshes
> the web browser on each change, so you can edit docs and see
> the effect within seconds in the browser window:
> 
>     https://github.com/sphinx-doc/sphinx-autobuild#readme
> 
> Command:
> 
>     $ make -C docs sphinx-autobuild
>     [Sphinx build output as usual]
>     Serving on http://127.0.0.1:8000
> 
> While at it, support changing the Sphinx theme in an easy way.
> 
> Assisted-by: Copilot:claude-sonnet, Copilot:claude-haiku # updates for v8, review

please remove


> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
>  docs/.gitignore       |  1 +
>  docs/Makefile         | 16 +++++++++-
>  docs/conf.py          | 87 ++++++++++++++++++++++++++++++++++++++++++++-------
>  docs/requirements.txt |  1 +
>  4 files changed, 92 insertions(+), 13 deletions(-)
> 
> diff --git a/docs/.gitignore b/docs/.gitignore
> index c3ce50335a..80c3d14ede 100644
> --- a/docs/.gitignore
> +++ b/docs/.gitignore
> @@ -1,3 +1,4 @@
> +/.sphinx/
>  /figs/*.png
>  /html/
>  /man/xl.cfg.5.pod
> diff --git a/docs/Makefile b/docs/Makefile
> index 8e68300e3b..6aa5f7131b 100644
> --- a/docs/Makefile
> +++ b/docs/Makefile
> @@ -55,6 +55,20 @@ build: html txt pdf man-pages figs
>  sphinx-html:
>  	sphinx-build -b html . sphinx/html
>  
> +.PHONY: .sphinx
> +.sphinx:
> +	if [ ! -d .sphinx ]; then python -m venv .sphinx; fi

You should be able to use $(PYTHON)


> +	. .sphinx/bin/activate && pip install -r requirements.txt
> +
> +.PHONY: sphinx-build
> +sphinx-build: .sphinx
> +	. .sphinx/bin/activate && $(MAKE) sphinx-html
> +
> +.PHONY: sphinx-autobuild
> +sphinx-autobuild: .sphinx
> +	. .sphinx/bin/activate && sphinx-autobuild \
> +		--re-ignore '(^|/)(html|man[0-9]|pdf|txt|Makefile)(/|$$)' . sphinx/html

The venv is created inside docs/, and sphinx-autobuild watches all of
docs/. It skips .venv/ and venv/ by default, but not .sphinx/, so any
change in the venv (e.g. "make sphinx-build" in another terminal
re-running pip install) triggers a full rebuild Adding .sphinx to
the --re-ignore pattern, or naming the venv .venv, avoids it.


>  .PHONY: html
>  html: $(DOC_HTML) html/index.html
>  
> @@ -76,7 +90,7 @@ pdf: $(DOC_PDF)
>  clean: clean-man-pages
>  	$(MAKE) -C figs clean
>  	rm -rf .word_count *.aux *.dvi *.bbl *.blg *.glo *.idx *~
> -	rm -rf *.ilg *.log *.ind *.toc *.bak *.tmp core
> +	rm -rf *.ilg *.log *.ind *.toc *.bak *.tmp core .sphinx
>  	rm -rf html txt pdf sphinx/html
>  
>  .PHONY: distclean
> diff --git a/docs/conf.py b/docs/conf.py
> index b8299d2203..c5a7162e55 100644
> --- a/docs/conf.py
> +++ b/docs/conf.py
> @@ -6,6 +6,8 @@
>  # For the full list of built-in configuration values, see the documentation:
>  # https://www.sphinx-doc.org/en/master/usage/configuration.html
>  
> +import importlib
> +import os
>  import sys
>  
>  # -- Path setup --------------------------------------------------------------
> @@ -26,6 +28,7 @@ import sphinx
>  project = u'Xen'
>  copyright = u'2019-%Y, The Xen development community'
>  author = u'The Xen development community'
> +theme = os.environ.get("XEN_SPHINX_THEME", "rtd")
>  
>  if sphinx.version_info < (8, 1):
>      from datetime import datetime
> @@ -56,7 +59,8 @@ finally:
>  
>  # If your documentation needs a minimal Sphinx version, state it here.
>  #
> -needs_sphinx = '1.4'
> +# Current Sphinx themes will soon depend on Sphinx >= 8.0 (released in 2024)
> +needs_sphinx = "8.0"

A follow up patch requires 8.2, why bumping to 8.0 now?


>  # Add any Sphinx extension module names here, as strings. They can be
>  # extensions coming with Sphinx (named 'sphinx.ext.*') or your custom
> @@ -90,7 +94,7 @@ language = 'en'
>  # List of patterns, relative to source directory, that match files and
>  # directories to ignore when looking for source files.
>  # This pattern also affects html_static_path and html_extra_path.
> -exclude_patterns = [u'sphinx/output', 'Thumbs.db', '.DS_Store']
> +exclude_patterns = ["sphinx/output", "Thumbs.db", ".DS_Store", ".sphinx"]
>  
>  # The name of the Pygments (syntax highlighting) style to use.
>  pygments_style = None
> @@ -101,16 +105,6 @@ highlight_language = 'none'
>  # -- Options for HTML output -------------------------------------------------
>  # https://www.sphinx-doc.org/en/master/usage/configuration.html#options-for-html-output
>  
> -# The theme to use for HTML and HTML Help pages.  See the documentation for
> -# a list of builtin themes.
> -#
> -try:
> -    import sphinx_rtd_theme
> -    html_theme = 'sphinx_rtd_theme'
> -    html_theme_path = [sphinx_rtd_theme.get_html_theme_path()]
> -except ImportError:
> -    sys.stderr.write('Warning: The Sphinx \'sphinx_rtd_theme\' HTML theme was not found. Make sure you have the theme installed to produce pretty HTML output. Falling back to the default theme.\n')
> -
>  # Theme options are theme-specific and customize the look and feel of a theme
>  # further.  For a list of options available for each theme, see the
>  # documentation.
> @@ -132,6 +126,75 @@ html_static_path = []
>  #
>  # html_sidebars = {}
>  
> +# The theme to use for HTML and HTML Help pages.  See the documentation for
> +# a list of builtin themes.
> +#
> +if theme == "rtd":  # RTD is the familiar theme by Read the Docs
> +    theme_mod = "sphinx_rtd_theme"
> +    theme_deb = "python3-sphinx-rtd-theme"
> +elif theme == "book":  # Theme with bright&dark modes based on the pydata theme
> +    theme_mod = "sphinx_book_theme"
> +    theme_deb = "python3-sphinx-book-theme"
> +else:  # pydata and other themes:
> +    theme_mod = f"{theme}_sphinx_theme"
> +    theme_deb = f"python3-{theme}-sphinx-theme"
> +
> +
> +try:
> +    importlib.import_module(theme_mod)
> +    html_theme = theme_mod
> +
> +except ImportError:
> +    sys.stderr.write(
> +        f"{theme_mod} was not found, falling back to the default theme.\n"
> +    )
> +
> +
> +# Notify users about missing dependencies and how to install them,
> +# and do so after the build is finished to be seen more easily:
> +def on_build_finished(app, exception):
> +    """
> +    Hook to run after the build is finished, to check for missing
> +    theme and extensions and print instructions for installing them.
> +    """
> +    if exception:  # If an exception don't add unrelated instructions
> +        return
> +
> +    theme_pip = theme_mod.replace('_', '-')
> +    common_install = f"""\n
> +        Alternatively, you can use pipx to install sphinx and the needed
> +        extras in an isolated environment with:{theme_mod}\n

Stray {theme_mod}: this prints "...environment with:sphinx_rtd_theme".


> +            pipx install sphinx
> +            pipx runpip sphinx install -r docs/requirements.txt {theme_pip}\n
> +        Or, use `make -C docs sphinx-build` to build the documentation
> +        in a suitable Python environment with all dependencies.\n"""
> +
> +    # See https://sphinx-book-theme.readthedocs.io for more info:
> +    if sys.modules.get(theme_mod):
> +        print(f"Using the `{html_theme}` HTML theme for rendering the docs.")
> +    else:
> +        sys.stderr.write(f"""
> +        To fix rendering the HTML theme, install `{theme_pip}` in
> +        your Python venv. On Debian-based systems, you can install it with:\n
> +            sudo apt install {theme_deb}""" + common_install)
> +
> +    # See https://github.com/sphinx-doc/sphinx-autobuild#readme for more info:
> +    try:
> +        import sphinx_autobuild
> +    except ImportError:
> +        print(f"""The generated documentation is available at:\n
> +        file://{app.outdir}/index.html\n
> +        To auto-rebuild and auto-refresh on changes, install
> +        `sphinx-autobuild` in your Python venv and run:
> +         sphinx-autobuild docs {app.outdir}\n
> +        Or simply use `make -C docs sphinx-autobuild` to build & serve
> +        the documentation with auto-rebuild and auto-refresh on changes.
> +        """)
> +
> +
> +def setup(app):
> +    app.connect("build-finished", on_build_finished)
> +
>  
>  # -- Options for HTMLHelp output ---------------------------------------------
>  
> diff --git a/docs/requirements.txt b/docs/requirements.txt
> index 46304f71c8..243d89a306 100644
> --- a/docs/requirements.txt
> +++ b/docs/requirements.txt
> @@ -1,2 +1,3 @@
>  m2r2==2.1.0
>  sphinx-rtd-theme==3.1.0
> +sphinx-autobuild==2025.08.25
> 
> -- 
> 2.43.0
> 
> 
> 

