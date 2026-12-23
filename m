Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668A2606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9mZ542t
Received: from list by lists.xenproject.org with outflank-mailman.1545875.1720981 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBIP-0006FR-TW; Wed, 23 Dec 2026 01:37:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545875.1720981; Wed, 23 Dec 2026 01:37:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBIP-0006FK-QE; Wed, 23 Dec 2026 01:37:37 +0000
Received: by outflank-mailman (input) for mailman id 1545875;
 Wed, 23 Dec 2026 01:37:36 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBIO-0006F5-Os
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:37:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBIO-00913a-5w
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:37:36 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2589-e002-0a2a0a5209dd-0a2a4506df9c-12
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:37:36 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b25de-195a-0a2a45060019-aceafc1f8254-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:37:36 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6513B40683;
 Wed, 23 Dec 2026 01:37:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB48A1F000D9;
 Wed, 23 Dec 2026 01:37:32 +0000 (UTC)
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
	s=k20260515; t=1797989854;
	bh=HMqlIScCMrBy5EfTM8RypaLTP/lMhtDDD3UA/io/AAs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=i9mZ542tmhuSHNLuZXZWcRbsB1Z7xdGWG/ukMwaXNQghL5wRa2P4e+t0VfG4a3MHT
	 zxW/16ENjuuscLXU3Rd64q7JacCw9hCXl1HjKtBVCAwRSNYoEgrOjljk9ztxeuN5q1
	 sq53+e8szRju4IVH7o8DMn/XpPRFV/scVp0qOSTafJRg33PdUi4Bpkg2hZGzKngfJT
	 9+jI9TQh916pzW2fgI9oOYzZUyx3+GbGgSlIndLppJ62OUIyp5buYLj/ESuch+7K0U
	 6BeXJO/nk7yqIgYKy6i77yBeoXUrX6v7kddC5bFhInLouYsUqgQp6wIl/MMl2z+tgK
	 wFqoJOaJG8KbQ==
Date: Tue, 22 Dec 2026 17:37:31 -0800 (PST)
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
Subject: Re: [PATCH v2 6/7] docs: Move the unsorted documents to the hypervisor
 guide
In-Reply-To: <20261221-claims-docs-v8-v2-6-e941685ace3d@bernhard.kaindl.dev>
Message-ID: <a706d060-56f6-be8a-fc96-a54a942c7707@kernel.org>
References: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev> <20261221-claims-docs-v8-v2-6-e941685ace3d@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797989856-F7CCD77B-29D013AE/0/0
X-purgate-type: clean
X-purgate-size: 1256
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Bernhard Kaindl wrote:
> The docs have a few misc documents that aren't sorted yet.
> Group these documents into the sections they belong to.
> 
> With the navbar-nav component in the header, the title
> of the FAQ page would fill a lot of space in the header,
> so abbreviate its title to FAQ and to not list all FAQ
> entries at the end of the site's start page, set the
> maxdepth of the Miscellanea TOC to 1.
> 
> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
> v2:
> - No longer move the FAQ from the misc area to the makefiles doc
> - To not fill the header' navbar, abbreviate the title of the FAQ
> - To not list all FAQ entries at the end of the site's start page,
>   set the maxdepth of the Miscellanea TOC to 1.
> ---
>  docs/{misc => designs}/cache-coloring.rst |  4 ++--

docs/misc/arm/device-tree/booting.txt still refers to the old cache
coloring path; please update it here.



>  docs/designs/index.rst                    |  1 +
>  docs/faq.rst                              |  4 ++--
>  docs/hypervisor-guide/index.rst           |  6 +++++-
>  docs/index.rst                            | 16 +---------------
>  5 files changed, 11 insertions(+), 20 deletions(-)


