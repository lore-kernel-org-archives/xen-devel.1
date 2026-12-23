Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F0A606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddUkdL5t
Received: from list by lists.xenproject.org with outflank-mailman.1545871.1720973 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBHu-0005o5-MR; Wed, 23 Dec 2026 01:37:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545871.1720973; Wed, 23 Dec 2026 01:37:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBHu-0005nw-Jf; Wed, 23 Dec 2026 01:37:06 +0000
Received: by outflank-mailman (input) for mailman id 1545871;
 Wed, 23 Dec 2026 01:37:05 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBHt-0005nP-Bw
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:37:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBHs-00913a-9q
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:37:04 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2589-e002-0a2a0a5209dd-0a2a4506df9c-10
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:37:04 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b25be-195a-0a2a45060019-aceafc1f8d6c-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:37:03 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2D7844325E;
 Wed, 23 Dec 2026 01:37:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854E31F000D9;
 Wed, 23 Dec 2026 01:37:00 +0000 (UTC)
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
	s=k20260515; t=1797989822;
	bh=WMgO9TSm+F7gP8mRzOzEq1mhyr6n31dME/fruIM2jxI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ddUkdL5tTPpoofdANMbbGAIuNHoXraYY7RuTm5c7kO7mYPPvGZrto1YqyAT15QXgf
	 tykTWlsoS331nfc/hEk06b2I7KnWkTEKUJI2UJ1LVxTbkFAe6hxJ0kQenfsyC27tJk
	 XGVo2EHrizpEM8X8EhHjD4MI+XYQpeEs2nHtNf8YOLPlC6tjZc2hsTpOVwSCA24mIE
	 xfXN79RCLQTMhyMwG7+czchtorDaUlW1I+fLajmtIzIvICsGXs9EW8Y8jEJ33rbj/z
	 n2egH6Ysla/yJrYn7CS3AE128U+ffamDiRCmlNK5fPkljvLSZYipwpAf26nS6SVHX9
	 YjFv1JhNjhd8Q==
Date: Tue, 22 Dec 2026 17:36:58 -0800 (PST)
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
Subject: Re: [PATCH v2 5/7] docs: Enable autosectionlabels and pre-endered
 Mermaid support
In-Reply-To: <20261221-claims-docs-v8-v2-5-e941685ace3d@bernhard.kaindl.dev>
Message-ID: <1b4dfe86-2d73-ea59-e7db-b9f40887f9f3@kernel.org>
References: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev> <20261221-claims-docs-v8-v2-5-e941685ace3d@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797989824-FEA7477B-055902B8/0/0
X-purgate-type: clean
X-purgate-size: 2852
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Bernhard Kaindl wrote:
> Enable sphinx.ext.autosectionlabel which allows referencing sections
> using their title, without needing to add explicit labels to each section.
> 
> Add generating Mermaid diagrams as SVG using mermaidx during docs build.
> This avoids downloading Mermaid.js and its dependencies as users visit
> the Sphix site. It solves data privacy issues and issues with privacy
> laws and prevents extra traffic loading the Sphinx documentation site.
> 
> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
> v2:
> - Added pre-endering Mermaid diagrams into SVG during the docs build.

Typo in the subject: "pre-rendered". The pre-rendered SVGs have
transparent backgrounds with dark lines, so they are unreadable in dark
mode. I think the dark-mode CSS for them belongs in this patch.



> ---
>  docs/conf.py          | 22 ++++++++++++++++++++++
>  docs/requirements.txt |  2 ++
>  2 files changed, 24 insertions(+)
> 
> diff --git a/docs/conf.py b/docs/conf.py
> index 58f471d6ab..957ff5a1d6 100644
> --- a/docs/conf.py
> +++ b/docs/conf.py
> @@ -207,6 +207,28 @@ try:
>  except ImportError:
>      logger.warning("m2r2 not found, Markdown files will not be converted.")
>  
> +# autosectionlabel allows referencing sections using their title, without
> +# needing to add explicit labels to each section. Used by design documents.
> +extensions.append("sphinx.ext.autosectionlabel")
> +# Setting autosectionlabel_prefix_document to True allows disambiguating
> +# between sections with the same title in different documents by prefixing
> +# the label with the document path.
> +autosectionlabel_prefix_document = True
> +
> +# Mermaid diagrams may be used in design documents.
> +try:
> +    import sphinxcontrib.mermaid
> +
> +    # Generate Mermaid diagrams as SVG using mermaidx during docs build
> +    # to avoid downloading Mermaid.js and its dependencies from the web
> +    # when viewing the documentation (as the diagrams are pre-rendered),
> +    # avoiding security risks and data privacy issues (law compliance).
> +    extensions.append("sphinxcontrib.mermaid")
> +    mermaid_output_format = "svg"
> +    mermaid_cmd = "mermaidx"
> +except ImportError:
> +    logger.warning("Mermaid plugin missing, diagrams will not be rendered.")
> +
>  # Add any paths that contain templates here, relative to this directory.
>  templates_path = ['_templates']
>  
> diff --git a/docs/requirements.txt b/docs/requirements.txt
> index d72880f32e..8cd719483b 100644
> --- a/docs/requirements.txt
> +++ b/docs/requirements.txt
> @@ -2,3 +2,5 @@ gitpython==3.1.49
>  m2r2==2.1.0
>  pydata-sphinx-theme==0.23.0
>  sphinx-autobuild==2025.08.25
> +sphinxcontrib-mermaid==2.1.1
> +mermaidx==0.11.4
> 
> -- 
> 2.43.0
> 
> 
> 

