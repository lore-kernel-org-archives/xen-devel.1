Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE82D606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+I45Urd
Received: from list by lists.xenproject.org with outflank-mailman.1535794.1716411 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe0qz-0004xY-Iu; Thu, 17 Dec 2026 02:04:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535794.1716411; Thu, 17 Dec 2026 02:04:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe0qz-0004xR-Fu; Thu, 17 Dec 2026 02:04:21 +0000
Received: by outflank-mailman (input) for mailman id 1535794;
 Thu, 17 Dec 2026 02:04:20 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xe0qy-0004xL-39
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 02:04:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe0qx-00C53E-G3
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 03:04:19 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2342fb-2eae-0a2a0a5409dd-0a2a45019052-28
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:04:19 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b234321-5bcc-0a2a45010019-aceafc1f9012-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:04:19 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0F2D445D1B;
 Thu, 17 Dec 2026 02:04:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547081F00936;
 Thu, 17 Dec 2026 02:04:15 +0000 (UTC)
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
	s=k20260515; t=1797473056;
	bh=0a2Kv7NIMy2mIGQNh6lwKq0Txe68lCa3GgP1sALvgVE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Z+I45Urd3LDehsI6Szs2KWndu0Zfxrnx4l5aytNiV0Wn/t58AFUKPui9FUrnujFOr
	 1Pt3TjSsOlhHYp/yobFHe3xKEkLa3BsfGvySuRWGaqGtXLdR+AOkh+aG0OHbzjeU1I
	 YpsnoeP3ImbivslGTbJGsFWq/gaPITwxJCXAlNZmJHnO8/RxaZjcNhYaqDxAxodORg
	 U2O4rlR4fLgu0e0tuzmdXKZ4Tf8Hsd8RbDDCweGAcUroW0AnBN63hk2GBjr3nr8eYg
	 HS90Od63ZxqTe6PKdFwEkUvYzt+JNTsxUTquOd3jxx+FLw+BC6uuai3M11v+EzSpjW
	 BnRAFSKa7quhA==
Date: Wed, 16 Dec 2026 18:04:14 -0800 (PST)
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
Subject: Re: [PATCH 4/8] docs: Switch to the PyData theme with light and dark
 mode
In-Reply-To: <20261216-claims-docs-v8-v1-4-1bd2471c83f7@bernhard.kaindl.dev>
Message-ID: <d2fd1950-f60f-bbb3-91df-e7739964f8ca@kernel.org>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev> <20261216-claims-docs-v8-v1-4-1bd2471c83f7@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797473059-4D95F5FD-6701B644/0/0
X-purgate-type: clean
X-purgate-size: 17397
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Bernhard Kaindl wrote:
> From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
> 
> Enable a modern Sphinx theme with light and dark mode using a
> clean design based on the widely used PyData theme:
> https://pydata-sphinx-theme.readthedocs.io

the patch does a lot more than this (e.g. the theme switch) please
expand the commit message


> Assisted-by: Copilot:claude-sonnet, Copilot:claude-haiku # updates for v8, review

please remove


> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
>  docs/_static/pydata-custom.css     |  32 ++++++
>  docs/_static/rtd-versions.js       |  79 +++++++++++++
>  docs/_static/version-switcher.json |   1 +
>  docs/conf.py                       | 229 ++++++++++++++++++++++++++++++++++++-
>  docs/requirements.txt              |   3 +-
>  5 files changed, 340 insertions(+), 4 deletions(-)
> 
> diff --git a/docs/_static/pydata-custom.css b/docs/_static/pydata-custom.css
> new file mode 100644
> index 0000000000..59f7ccb00f
> --- /dev/null
> +++ b/docs/_static/pydata-custom.css
> @@ -0,0 +1,32 @@
> +/* Customisations for the PyData theme. */
> +
> +/* Disable default header spacing */
> +.bd-header .bd-header__inner {
> +    padding-top: 0;
> +    padding-bottom: 0;
> +}
> +
> +/* Xen logo revision styling below the main Xen version string */
> +.xen-logo-revision {
> +    display: block;
> +    font-size: 0.6em;
> +    line-height: 1.1;
> +}
> +
> +/* Center the Xen revision (git hash) below the Xen version string */
> +.navbar-brand .logo__title {
> +    text-align: center;
> +    line-height: 1.1;
> +}
> +
> +/* Disable the automatic hyperlink underline decoration on logo hover */
> +a.navbar-brand.logo:hover {
> +    text-decoration: none;
> +}
> +
> +/* Update the currently active version's background color */
> +.bd-header .dropdown-menu .dropdown-item.active,
> +.bd-header .dropdown-menu .dropdown-item[aria-current="true"] {
> +    background-color: #444 !important; /* Use dark gray background */
> +    color: #fff !important; /* Ensure the text remains white */
> +}
> diff --git a/docs/_static/rtd-versions.js b/docs/_static/rtd-versions.js
> new file mode 100644
> index 0000000000..2160d8e841
> --- /dev/null
> +++ b/docs/_static/rtd-versions.js
> @@ -0,0 +1,79 @@
> +/*
> + * Populate the version switcher in the PyData Sphinx Theme
> + * when hosted on Read the Docs. It reads the documentation versions
> + * and updates the Theme's dropdown menu with the provided versions.
> + *
> + * It subscribes for the "readthedocs-addons-data-ready" event emitted by
> + * the readthedocs-addon and dynamically populates the version switcher
> + * dropdown with the correct versions and URLs provided by Read the Docs.
> + */
> +(function () {
> +    const ADDONS_API_VERSION = "1";
> +
> +    const updateSwitcher = (data) => {
> +        if (!data) return;
> +
> +        const versions = data.versions?.active || [];
> +        const currentVersion = data.versions?.current?.slug;
> +        const switcherMenus = document.querySelectorAll(".version-switcher__menu");
> +
> +        if (!switcherMenus.length) return;
> +
> +        switcherMenus.forEach(menu => menu.replaceChildren());
> +        versions.forEach(v => {
> +            const item = document.createElement("a");
> +            item.classList.add("dropdown-item");
> +
> +            if (v.slug === currentVersion) {
> +                item.classList.add("active");
> +                /* Update the main button text with the active version */
> +                document.querySelectorAll(".version-switcher__button").forEach(btn => {
> +                    const textCont = btn.querySelector(".btn__text-container");
> +                    if (textCont) textCont.textContent = v.slug;
> +                    else btn.textContent = v.slug;
> +                });
> +            }
> +            item.href = v.urls.documentation;
> +            item.textContent = v.slug;
> +            switcherMenus.forEach(menu => menu.appendChild(item.cloneNode(true)));
> +        });
> +    };
> +
> +    const init = () => {
> +        /* 1. Add the API meta tag */
> +        if (!document.querySelector('meta[name="readthedocs-addons-api-version"]')) {
> +            const meta = document.createElement('meta');
> +            meta.name = "readthedocs-addons-api-version";
> +            meta.content = ADDONS_API_VERSION;
> +            document.head.appendChild(meta);
> +        }
> +
> +        /* 2. Listen for the dynamic event */
> +        document.addEventListener("readthedocs-addons-data-ready", (event) => {
> +            try {
> +                const data = event.detail.data();
> +                updateSwitcher(data);
> +            } catch (err) {
> +                console.error("[RTD-Switcher] Error calling event.detail.data():", err);
> +            }
> +        });
> +
> +        /* 3. In case RTD fired the event before this script loaded, catch up */
> +        const addonsDataConfig = document.querySelector('#readthedocs-addons-data');
> +        if (addonsDataConfig) {
> +            try {
> +                const data = JSON.parse(addonsDataConfig.textContent);
> +                updateSwitcher(data);
> +            } catch (err) {
> +                /* Ignore parsing errors, the event listener handles it later */
> +            }
> +        }
> +    };
> +
> +    /* 4. Run safely when DOM is ready */
> +    if (document.readyState === "loading") {
> +        document.addEventListener("DOMContentLoaded", init);
> +    } else {
> +        init();
> +    }
> +})();
> diff --git a/docs/_static/version-switcher.json b/docs/_static/version-switcher.json
> new file mode 100644
> index 0000000000..0967ef424b
> --- /dev/null
> +++ b/docs/_static/version-switcher.json
> @@ -0,0 +1 @@
> +{}
> diff --git a/docs/conf.py b/docs/conf.py
> index c5c249626f..53b7f28b09 100644
> --- a/docs/conf.py
> +++ b/docs/conf.py
> @@ -7,8 +7,11 @@
>  # https://www.sphinx-doc.org/en/master/usage/configuration.html
>  
>  import importlib
> +import json
>  import os
>  import sys
> +from html import escape
> +from urllib.parse import quote, urlsplit
>  
>  # -- Path setup --------------------------------------------------------------
>  
> @@ -28,7 +31,7 @@ import sphinx
>  project = u'Xen'
>  copyright = u'2019-%Y, The Xen development community'
>  author = u'The Xen development community'
> -theme = os.environ.get("XEN_SPHINX_THEME", "rtd")
> +theme = os.environ.get("XEN_SPHINX_THEME", "pydata")
>  
>  if sphinx.version_info < (8, 1):
>      from datetime import datetime
> @@ -54,6 +57,108 @@ finally:
>      else:
>          version = release = u"unknown version"
>  
> +
> +def git_branch():
> +    identifier = os.environ.get("READTHEDOCS_GIT_IDENTIFIER")
> +    if identifier:
> +        return identifier
> +
> +    try:
> +        import git
> +    except ImportError:
> +        sys.stderr.write("Warning: Could not load the git module.\n")
> +        return "master"
> +
> +    try:
> +        repo = git.Repo(search_parent_directories=True)
> +        return repo.active_branch.name
> +    except git.InvalidGitRepositoryError:
> +        return "master"
> +    except TypeError:
> +        sys.stderr.write("Warning: Git HEAD is in a detached state.\n")
> +        return "master"
> +
> +
> +def source_repository():
> +    """Get the source repository URL for the edit button on Read the Docs."""
> +    url = os.environ.get("READTHEDOCS_GIT_CLONE_URL")
> +    if not url:
> +        try:
> +            import git
> +        except ImportError:
> +            return None
> +
> +        else:
> +            try:
> +                repo = git.Repo(search_parent_directories=True)
> +                tracking = repo.active_branch.tracking_branch()
> +                if tracking and tracking.remote_name != ".":
> +                    url = repo.remote(tracking.remote_name).url
> +            except (git.InvalidGitRepositoryError, ValueError, TypeError):
> +                pass
> +
> +    if not url:
> +        return None
> +
> +    if "://" not in url and "@" in url and ":" in url:
> +        host, path = url.split(":", 1)
> +        url = f"ssh://{host}/{path}"
> +
> +    parsed = urlsplit(url)
> +    if parsed.scheme not in ("https", "ssh"):
> +        return None
> +
> +    parts = parsed.path.strip("/").removesuffix(".git").split("/")
> +    provider = None
> +    prefix = ""
> +    for candidate in ("github", "gitlab"):
> +        if parsed.hostname and candidate in parsed.hostname.split("."):
> +            provider = candidate
> +            break
> +        if candidate in parts[:-2]:
> +            index = parts.index(candidate) + 1
> +            prefix = "/" + "/".join(parts[:index])
> +            parts = parts[index:]
> +            provider = candidate
> +            break
> +
> +    if (
> +        provider in ("github", "gitlab")
> +        and parsed.hostname
> +        and len(parts) >= 2
> +        and all(parts)
> +    ):
> +        port = (
> +            f":{parsed.port}"
> +            if parsed.port and parsed.scheme == "https"
> +            else ""
> +        )
> +        return {
> +            "provider": provider,
> +            "url": f"https://{parsed.hostname}{port}{prefix}",
> +            "user": "/".join(parts[:-1]),
> +            "repo": parts[-1],
> +        }
> +
> +    return None
> +
> +
> +def git_commit():
> +    commit = os.environ.get("READTHEDOCS_GIT_COMMIT_HASH")
> +    if commit:
> +        return commit[:7]
> +
> +    try:
> +        import git
> +    except ImportError:
> +        return None
> +
> +    try:
> +        return git.Repo(search_parent_directories=True).head.commit.hexsha[:7]
> +    except (git.InvalidGitRepositoryError, ValueError):
> +        return None
> +
> +
>  # -- General configuration ---------------------------------------------------
>  # https://www.sphinx-doc.org/en/master/usage/configuration.html#general-configuration
>  
> @@ -131,6 +236,7 @@ html_static_path = []
>  html_logo_bright_mode = "_static/logo-xen.svg"
>  html_logo_dark_mode = "_static/logo-xen-reverse.svg"
>  html_favicon = "_static/favicon-xen-32x32.png"
> +html_js_files = []
>  
>  # The theme to use for HTML and HTML Help pages.  See the documentation for
>  # a list of builtin themes.
> @@ -155,9 +261,111 @@ try:
>      # see the documentation of that theme. e.g. for sphinx_book_theme, see
>      # https://sphinx-book-theme.readthedocs.io/en/latest/configure.html#options
>  
> +    # Include custom CSS and JS files for the version switcher
> +    if html_theme in ("sphinx_book_theme", "pydata_sphinx_theme"):
> +        html_css_files = ['pydata-custom.css']
> +        html_js_files.extend(["rtd-versions.js"])
> +        html_static_path.append("_static")
> +
> +    version_switcher_json = "version-switcher.json"
> +    docs_version = os.environ.get("READTHEDOCS_VERSION") or git_branch()
> +    xen_release = f"Xen {escape(release.removesuffix('-unstable'))}"
> +    commit = git_commit()
> +    if commit:
> +        xen_release += (
> +            f'<span class="xen-logo-revision">(git{escape(commit)})</span>')
> +    pydata_common_options = {
> +        "logo": {
> +            "text": xen_release,
> +            "image_light": html_logo_bright_mode,
> +            "image_dark": html_logo_dark_mode,
> +        },
> +        "icon_links": [
> +            {
> +                "name": "Xen Project",
> +                "url": "https://xenproject.org/",
> +                "icon": html_favicon,
> +                "type": "local"
> +            },
> +            {
> +                "name": "GitHub",
> +                "url": "https://github.com/xen-project/xen",
> +                "icon": "fa-brands fa-square-github",
> +                "type": "fontawesome",
> +            },
> +            {
> +                "name": "GitLab",
> +                "url": "https://gitlab.com/xen-project/xen",
> +                "icon": "fa-brands fa-square-gitlab",
> +                "type": "fontawesome",
> +            },
> +        ],
> +        "switcher": {
> +            "json_url": "data:application/json," + quote(json.dumps([
> +                {"name": docs_version, "version": docs_version, "url": "/"}
> +            ])),
> +            "version_match": docs_version
> +        },
> +        "show_toc_level": 3,
> +        "check_switcher": False,
> +        "use_edit_page_button": True,
> +    }
> +    if os.environ.get("READTHEDOCS_VERSION"):
> +        pydata_common_options.pop("switcher")
> +
> +    repository = source_repository()
> +    repository_url = (
> +        f"{repository['url']}/{repository['user']}/{repository['repo']}"
> +        if repository
> +        else None
> +    )
> +    pydata_common_options["use_edit_page_button"] = (
> +        repository is not None and
> +        os.environ.get("READTHEDOCS_VERSION_TYPE") != "external")
>      if html_theme == "sphinx_rtd_theme":
>          html_logo = html_logo_dark_mode  # Logo is on a darker background in rtd
> -
> +    elif html_theme == 'sphinx_book_theme':
> +        html_theme_options = {
> +            "home_page_in_toc": True,
> +            "path_to_docs": "docs",
> +            "repository_url": repository_url,
> +            "repository_branch": git_branch(),
> +            "use_repository_button": repository is not None,
> +            "use_source_button": repository is not None,
> +            "navbar_center": ["navbar-nav.html"],
> +            "navbar_end": [
> +                "version-switcher.html",
> +                "navbar-icon-links",
> +            ],
> +            "navbar_persistent": [],
> +        }
> +        html_theme_options.update(pydata_common_options)
> +        html_sidebars = {
> +            "**": [
> +                "navbar-logo",
> +                "sbt-sidebar-nav",
> +                "indices"
> +            ],
> +        }
> +    elif html_theme == "pydata_sphinx_theme":
> +        html_theme_options = {
> +            "navbar_center": ["navbar-nav"],
> +            "navbar_end": [
> +                "search-button",
> +                "version-switcher",
> +                "theme-switcher"
> +            ],
> +        }
> +        html_theme_options.update(pydata_common_options)
> +        if repository:
> +            provider = repository["provider"]
> +            html_context = {  # Edit button
> +                f"{provider}_url": repository["url"],
> +                f"{provider}_user": repository["user"],
> +                f"{provider}_repo": repository["repo"],
> +                f"{provider}_version": git_branch(),

This uses the local branch name with the remote's URL. Use the remote
branch name?



> +                "doc_path": "docs"
> +            }
>  except ImportError:
>      sys.stderr.write(
>          f"{theme_mod} was not found, falling back to the default theme.\n"
> @@ -177,7 +385,7 @@ def on_build_finished(app, exception):
>      theme_pip = theme_mod.replace('_', '-')
>      common_install = f"""\n
>          Alternatively, you can use pipx to install sphinx and the needed
> -        extras in an isolated environment with:{theme_mod}\n
> +        extras in an isolated environment with:\n

this should be in patch 2


>              pipx install sphinx
>              pipx runpip sphinx install -r docs/requirements.txt {theme_pip}\n
>          Or, use `make -C docs sphinx-build` to build the documentation
> @@ -186,6 +394,21 @@ def on_build_finished(app, exception):
>      # See https://sphinx-book-theme.readthedocs.io for more info:
>      if sys.modules.get(theme_mod):
>          print(f"Using the `{html_theme}` HTML theme for rendering the docs.")
> +        if (app.builder.format == "html" and
> +                html_theme in ("pydata_sphinx_theme", "sphinx_book_theme")):
> +            switcher_data = [
> +                {
> +                    "name": (os.environ.get("READTHEDOCS_VERSION_NAME") or
> +                             docs_version),
> +                    "version": docs_version,
> +                    # Local autobuild serves at /; RTD replaces this URL.
> +                    # Other deployment roots are not known at build time.
> +                    "url": "/"
> +                }
> +            ]
> +            out = os.path.join(app.outdir, "_static", version_switcher_json)

nothign seems to read this file, can it be dropped?


> +            with open(out, "w") as f:
> +                json.dump(switcher_data, f)
>      else:
>          sys.stderr.write(f"""
>          To fix rendering the HTML theme, install `{theme_pip}` in
> diff --git a/docs/requirements.txt b/docs/requirements.txt
> index 243d89a306..d72880f32e 100644
> --- a/docs/requirements.txt
> +++ b/docs/requirements.txt
> @@ -1,3 +1,4 @@
> +gitpython==3.1.49
>  m2r2==2.1.0
> -sphinx-rtd-theme==3.1.0
> +pydata-sphinx-theme==0.23.0
>  sphinx-autobuild==2025.08.25
> 
> -- 
> 2.43.0
> 
> 
> 

