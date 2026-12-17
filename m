Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C579606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Di9BNd2x
Received: from list by lists.xenproject.org with outflank-mailman.1535810.1716429 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe13U-0007f1-To; Thu, 17 Dec 2026 02:17:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535810.1716429; Thu, 17 Dec 2026 02:17:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe13U-0007et-Qa; Thu, 17 Dec 2026 02:17:16 +0000
Received: by outflank-mailman (input) for mailman id 1535810;
 Thu, 17 Dec 2026 02:17:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xe13T-0007en-HE
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 02:17:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe13S-005Qm7-Qu
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 03:17:14 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b23460a-bab6-0a2a0a5309dd-0a2a4507e804-18
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:17:14 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b234629-b4ea-0a2a45070019-ac6904fe8b92-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 03:17:14 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DB93660A4D;
 Thu, 17 Dec 2026 02:17:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 036DE1F00936;
 Thu, 17 Dec 2026 02:17:10 +0000 (UTC)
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
	s=k20260515; t=1797473832;
	bh=msg7BifNW/t1h2eduEFe9qLLgTG2Uu3IfxjbDyQfHZ8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Di9BNd2xckvraRxrZUl0yCZdeyroo6sR+ktDtJganK0Ue8ZEtRXTEgJel9KKvvJr4
	 UDkNAVQ9xTM2mvMbTBSZNiFGJSPv1cUk90FsBbvS5ZTWu5j45Hx/kQb7AH3wX0y6Ww
	 dGhZK87qmFLnYpaalFF+0FIo37443cM9q7PQldfip1ErNnrQ+I++G3iFqW4RzIOB1w
	 HOXnFLED0aE9ZzX33e8q7c4pQdxvnDSJXnzSZ1Ni78CxJ3aihjwJxHdUmUd9HiWr+t
	 jrc3agOq2fcvl2yKoKahCfE3vY7i1QjKrtmDadjK1NDPwKcIDMVKFRUvRKf/5HBfnn
	 z8PJskuUdCzdA==
Date: Wed, 16 Dec 2026 18:17:10 -0800 (PST)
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
Subject: Re: [PATCH 6/8] docs: Move the unsorted documents to the hypervisor
 guide
In-Reply-To: <20261216-claims-docs-v8-v1-6-1bd2471c83f7@bernhard.kaindl.dev>
Message-ID: <3c847960-0b54-3257-424b-750262ad1370@kernel.org>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev> <20261216-claims-docs-v8-v1-6-1bd2471c83f7@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1797473834-A7ED6AE4-BB92EB56/0/0
X-purgate-type: clean
X-purgate-size: 3823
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
> The docs have a few misc documents that aren't sorted yet.
> Group these documents into the sections they belong to.
> 
> Assisted-by: Copilot:claude-sonnet, Copilot:claude-haiku # updates for v8, review

please remove


> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
>  docs/{misc => designs}/cache-coloring.rst |  4 ++--
>  docs/designs/index.rst                    |  1 +
>  docs/hypervisor-guide/index.rst           |  6 +++++-
>  docs/index.rst                            | 16 ----------------
>  docs/{ => misc/xen-makefiles}/faq.rst     |  0
>  docs/misc/xen-makefiles/makefiles.rst     |  2 ++
>  6 files changed, 10 insertions(+), 19 deletions(-)
> 
> diff --git a/docs/misc/cache-coloring.rst b/docs/designs/cache-coloring.rst
> similarity index 99%
> rename from docs/misc/cache-coloring.rst
> rename to docs/designs/cache-coloring.rst
> index e156062aa2..0c078e2946 100644
> --- a/docs/misc/cache-coloring.rst
> +++ b/docs/designs/cache-coloring.rst
> @@ -1,7 +1,7 @@
>  .. SPDX-License-Identifier: CC-BY-4.0
>  
> -Xen cache coloring user guide
> -=============================
> +Cache Coloring
> +==============
>  
>  The cache coloring support in Xen allows to reserve Last Level Cache (LLC)
>  partitions for Dom0, DomUs and Xen itself. Currently only ARM64 is supported.
> diff --git a/docs/designs/index.rst b/docs/designs/index.rst
> index 58dceb359c..6813983619 100644
> --- a/docs/designs/index.rst
> +++ b/docs/designs/index.rst
> @@ -17,3 +17,4 @@ and for those interested in the internal workings of Xen.
>     non-cooperative-migration
>     qemu-deprivilege
>     xenstore-migration
> +   cache-coloring
> diff --git a/docs/hypervisor-guide/index.rst b/docs/hypervisor-guide/index.rst
> index 9c80333055..e6644e5951 100644
> --- a/docs/hypervisor-guide/index.rst
> +++ b/docs/hypervisor-guide/index.rst
> @@ -14,7 +14,11 @@ in understanding the inner workings of the Xen hypervisor.
>     :maxdepth: 2
>  
>     ../designs/index
> +   ../misc/xen-makefiles/makefiles
> +   ../misc/ci
>     code-coverage
>  
>     x86/index
> -   arm/index
> \ No newline at end of file
> +   arm/index
> +   ../misra/index
> +   ../fusa/index
> diff --git a/docs/index.rst b/docs/index.rst
> index 32c4dcdcae..bf8fafaced 100644
> --- a/docs/index.rst
> +++ b/docs/index.rst
> @@ -51,21 +51,6 @@ kind of development environment.
>     :maxdepth: 2
>  
>     hypervisor-guide/index
> -   misc/ci
> -
> -
> -Unsorted documents
> -------------------
> -
> -Documents in need of some rearranging.
> -
> -.. toctree::
> -   :maxdepth: 2
> -
> -   misc/xen-makefiles/makefiles
> -   misra/index
> -   fusa/index
> -   misc/cache-coloring
>  
>  
>  Miscellanea
> @@ -73,5 +58,4 @@ Miscellanea
>  
>  .. toctree::
>  
> -   faq
>     glossary
> diff --git a/docs/faq.rst b/docs/misc/xen-makefiles/faq.rst
> similarity index 100%
> rename from docs/faq.rst
> rename to docs/misc/xen-makefiles/faq.rst
> diff --git a/docs/misc/xen-makefiles/makefiles.rst b/docs/misc/xen-makefiles/makefiles.rst
> index bc2f932fbc..f5f1444b09 100644
> --- a/docs/misc/xen-makefiles/makefiles.rst
> +++ b/docs/misc/xen-makefiles/makefiles.rst
> @@ -183,3 +183,5 @@ Custom commands
>  		MKFLASK include/flask.h
>  
>  	will be displayed with "make V=0". (V=0 is the default)
> +
> +.. include:: faq.rst

The FAQ is a general FAQ (Kconfig, CET), not part of the Makefiles
doc. Also, Sphinx still builds faq.rst as its own page, so it now
appears twice.

Please drop the FAQ changes from this patch: keep docs/faq.rst where
it is, in the Miscellanea toctree, and don't include it in
makefiles.rst

