Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8E1606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvcDxWC6
Received: from list by lists.xenproject.org with outflank-mailman.1535803.1716420 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe0vn-0005dw-6C; Thu, 17 Dec 2026 02:09:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535803.1716420; Thu, 17 Dec 2026 02:09:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe0vn-0005dp-3F; Thu, 17 Dec 2026 02:09:19 +0000
Received: by outflank-mailman (input) for mailman id 1535803;
 Thu, 17 Dec 2026 02:09:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xe0vl-0005di-HN
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 02:09:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe0vk-005PeB-Q8
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 03:09:16 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b234449-e002-0a2a0a5209dd-0a2a4505a498-6
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:09:16 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b23444a-4cb1-0a2a45050019-aceafc1fa924-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:09:16 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 42248409CD;
 Thu, 17 Dec 2026 02:09:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4AF1F01564;
 Thu, 17 Dec 2026 02:09:12 +0000 (UTC)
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
	s=k20260515; t=1797473354;
	bh=ao2otEtI6XYbM3Y0Zxnq9rLS2jLkjidNjsAHh5o3CS4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=DvcDxWC6YZESAGbxszBTPHBvIILWv8cI5maTAZAp/laWSX44s3L37kpTsMINKLllO
	 rmuhPurgy/QEUAAWP6tQ5jj3sKh6Auv5Cyli8axMpd5qwMi/sUGl/tqWnjAjJoNMKW
	 ewvQPjDGgsM/rMKWpS9n6CFB0ZFQ6BP+uGSkCFGk1KigHJhwqL/rd4OwIRyI8i626D
	 BieeePMA20RDkdAPbmcdke5ftvd/7EX0Ulv8QImrrF/4NJHeWpE/mRK4gbvEOFP0XA
	 k0kr+2oGpEpevGh1r9WSWx4xWZmN9apRFBbtNwOPZdMO2Dv7ermYDmEmB5TE6a1PV+
	 UJvhhzhhG2NEg==
Date: Wed, 16 Dec 2026 18:09:11 -0800 (PST)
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
Subject: Re: [PATCH 5/8] docs: Enable autosectionlabels and Mermaid support
In-Reply-To: <20261216-claims-docs-v8-v1-5-1bd2471c83f7@bernhard.kaindl.dev>
Message-ID: <4bee191e-c017-3810-0d47-cbc1d8aba84b@kernel.org>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev> <20261216-claims-docs-v8-v1-5-1bd2471c83f7@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797473356-71EA92A1-6B1C8A29/0/0
X-purgate-type: clean
X-purgate-size: 2320
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Bernhard Kaindl wrote:
> From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
> 
> Enable sphinx.ext.autosectionlabel which allows referencing sections
> using their title, without needing to add explicit labels to each section,
> and enable support for Mermaid diagrams for design documents.
> 
> Assisted-by: Copilot:claude-sonnet, Copilot:claude-haiku # updates for v8, review

please remove

> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
>  docs/conf.py          | 19 +++++++++++++++++++
>  docs/requirements.txt |  1 +
>  2 files changed, 20 insertions(+)
> 
> diff --git a/docs/conf.py b/docs/conf.py
> index 53b7f28b09..9ff834c2fa 100644
> --- a/docs/conf.py
> +++ b/docs/conf.py
> @@ -180,6 +180,25 @@ try:
>  except ImportError:
>      pass
>  
> +# autosectionlabel allows referencing sections using their title, without
> +# needing to add explicit labels to each section. Used by design documents.
> +extensions.append("sphinx.ext.autosectionlabel")
> +# Setting autosectionlabel_prefix_document to True allows disambiguating
> +# between sections with the same title in different documents by prefixing
> +# the label with the document path.
> +autosectionlabel_prefix_document = True
> +
> +# Mermaid diagrams are used in the design documents, so we try to
> +# load the extension if it's available, but don't fail if it's not:
> +try:
> +    import sphinxcontrib.mermaid
> +
> +    extensions.append("sphinxcontrib.mermaid")
> +    # For included Mermaid diagram files, init the extension explicitly.
> +    mermaid_init_js = "mermaid.initialize({ startOnLoad: true });"

sphinxcontrib-mermaid 2.1.1 has no mermaid_init_js option, I think this
line should be removed




> +except ImportError:
> +    pass

it would be good to have a warning

>  # Add any paths that contain templates here, relative to this directory.
>  templates_path = ['_templates']
>  
> diff --git a/docs/requirements.txt b/docs/requirements.txt
> index d72880f32e..dd639e6c02 100644
> --- a/docs/requirements.txt
> +++ b/docs/requirements.txt
> @@ -2,3 +2,4 @@ gitpython==3.1.49
>  m2r2==2.1.0
>  pydata-sphinx-theme==0.23.0
>  sphinx-autobuild==2025.08.25
> +sphinxcontrib-mermaid==2.1.1
> 
> -- 
> 2.43.0
> 
> 
> 

