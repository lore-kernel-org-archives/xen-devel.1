Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63924606A336
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiVHXUDV
Received: from list by lists.xenproject.org with outflank-mailman.1545857.1720945 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBFn-0004LN-RK; Wed, 23 Dec 2026 01:34:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545857.1720945; Wed, 23 Dec 2026 01:34:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBFn-0004LG-OP; Wed, 23 Dec 2026 01:34:55 +0000
Received: by outflank-mailman (input) for mailman id 1545857;
 Wed, 23 Dec 2026 01:34:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBFm-0004L4-G7
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:34:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBFl-00ArGr-TP
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:34:53 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b252c-8faa-0a2a0a5109dd-0a2a4503990c-4
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:34:53 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b253c-fae8-0a2a45030019-aceafc1f8d24-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:34:53 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1D4F04065F;
 Wed, 23 Dec 2026 01:34:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4052B1F000D9;
 Wed, 23 Dec 2026 01:34:50 +0000 (UTC)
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
	s=k20260515; t=1797989692;
	bh=dOh6RKdEH5hYbe7KNY2WKF9VytBL89qVPRZZFJsS8MQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=HiVHXUDV/14dCki+kt+CQF7FoUnSJmPQsP02SQ0abPVuXwUp8a8Ve4tjbLwqz+mUx
	 1k3PYmr9XoEZSCLBRXwGlbLxV84zNYU643t8/8c3XziVPYwUWDi8QFaY94vzEbg53L
	 p2AunzcjDzV8Wubmx9fZM3SWWWOTXe7XMoRuo0IXYkb5LTkS73n3n3VQWUomE/+JYI
	 X0dxILtth7i7zmmXByRjmBxeIcXpVcBIi+cTM3VE/GOjEkBm11MMBkf04vJq5gg4Ta
	 D0Mn7O3zdfblfDS1zicxYqXMoyGjk69I7Vsb8115p56hxp3/4yZylmCDaD09qa8KBE
	 HoQjhYxUK0UtQ==
Date: Tue, 22 Dec 2026 17:34:49 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    "Daniel P. Smith" <dpsmith@apertussolutions.com>
Subject: Re: [PATCH v2 2/7] docs: Add sphinx-autobuild and support selecting
 the theme
In-Reply-To: <20261221-claims-docs-v8-v2-2-e941685ace3d@bernhard.kaindl.dev>
Message-ID: <e698b03c-6082-64da-38ed-82f95950f7bb@kernel.org>
References: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev> <20261221-claims-docs-v8-v2-2-e941685ace3d@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-33051d/1797989693-75C804E9-1291E3B2/0/0
X-purgate-type: clean
X-purgate-size: 1834
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NUMERIC_HTTP_ADDR,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Bernhard Kaindl wrote:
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
> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
> v2:
> - Use $(PYTHON) instead of `python`.
> - Moved venv creation to docs/sphinx/.venv to avoid gitignore changes
> ---
>  docs/Makefile         | 19 ++++++++++++-
>  docs/conf.py          | 78 +++++++++++++++++++++++++++++++++++++++++++--------
>  docs/requirements.txt |  1 +
>  3 files changed, 86 insertions(+), 12 deletions(-)
> 
> diff --git a/docs/Makefile b/docs/Makefile
> index 8e68300e3b..036a3682f1 100644
> --- a/docs/Makefile
> +++ b/docs/Makefile
> @@ -55,6 +55,23 @@ build: html txt pdf man-pages figs
>  sphinx-html:
>  	sphinx-build -b html . sphinx/html
>  
> +.PHONY: sphinx/.venv
> +sphinx/.venv:
> +	if [ ! -d sphinx/.venv ]; then python -m venv sphinx/.venv; fi
> +	. sphinx/.venv/bin/activate && pip install -r requirements.txt

The venv holds third-party .rst files, and RST-SRC-y (docs/Makefile:20)
runs "find *" over everything, so a later "make html/pdf/install"
converts and installs them. Use
"find * -path sphinx -prune -o -type f -name '*.rst' -print".
Also, use python3 (plain "python" may not exist), and depend on a stamp
file (sphinx/.venv/.installed: requirements.txt) so the venv is
refreshed when requirements.txt changes

