Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70BD606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1rUJjnk
Received: from list by lists.xenproject.org with outflank-mailman.1531178.1713743 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHZp-0004Ll-CG; Tue, 15 Dec 2026 01:43:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531178.1713743; Tue, 15 Dec 2026 01:43:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHZp-0004Le-9B; Tue, 15 Dec 2026 01:43:37 +0000
Received: by outflank-mailman (input) for mailman id 1531178;
 Tue, 15 Dec 2026 01:43:36 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHZo-0004LY-6R
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:43:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHZn-004OZG-Jq
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:43:35 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209ae5-2eae-0a2a0a5409dd-0a2a4504e31e-30
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:43:35 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209b45-b57f-0a2a45040019-aceafc1feaf2-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:43:35 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 47CAD448EE;
 Tue, 15 Dec 2026 01:43:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FD591F00936;
 Tue, 15 Dec 2026 01:43:31 +0000 (UTC)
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
	s=k20260515; t=1797299013;
	bh=Rp+iNVhi0iUQtRFSCEYvb3GTWXv0IWGhieARPDPUyWU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=g1rUJjnkrL6KH8eeTqF6B9bQHfwJU7L3D4CyzpLIkBSvE8W2qs65pV56CCO3EfCzP
	 xsYKP/W4lFd6g2NgAzQ+TFUs+z6FH/Y/Q9On+mqPwPcvW9QzRB92Kf0NJ75wtH6ppo
	 2voU7pGd5RASge/npwJVUdwT5Twknt609dlk5KS7h9GNNszfsp1fvneWbijJyHqJ5F
	 Sl6CzCWwUGBN3XtWevICEphPhm5mAaoiBIqm/uJjE7J27xE2gkl24kML/Kky4rEThv
	 obEOOfWM9sAKI3XCihn+gu4+0qTV4eBEbXdP9LNGiAu4RnpipcsXg2hzojz8ppjVis
	 9v1x4uFCd+w/A==
Date: Mon, 14 Dec 2026 17:43:30 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Nicola Vetrini <nicola.vetrini@bugseng.com>, 
    Doug Goldstein <cardoe@cardoe.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Subject: Re: [PATCH 05/21] eclair: set the STD.macident limit
In-Reply-To: <1e035e95fe5fc2d042bcb4a372f125e65fadd3d3.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <31c494b2-4f6d-39c0-4bed-3d2f3085f33b@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <1e035e95fe5fc2d042bcb4a372f125e65fadd3d3.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797299015-C32CCB50-7DC7478D/0/0
X-purgate-type: clean
X-purgate-size: 2173
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Dmytro Prokopchuk1 wrote:
> From: Nicola Vetrini <nicola.vetrini@bugseng.com>
> 
> Give ARM64 and x86_64 an 8192 limit on macros defined in one
> translation unit, and document it. This replaces the placeholder
> STD.ppifnest entry.
> 
> Signed-off-by: Nicola Vetrini <nicola.vetrini@bugseng.com>
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  automation/eclair_analysis/ECLAIR/toolchain.ecl | 5 +++--
>  docs/misra/C-language-toolchain.rst             | 5 +++++
>  2 files changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/automation/eclair_analysis/ECLAIR/toolchain.ecl b/automation/eclair_analysis/ECLAIR/toolchain.ecl
> index 153e96f2b2..e4a54bac5f 100644
> --- a/automation/eclair_analysis/ECLAIR/toolchain.ecl
> +++ b/automation/eclair_analysis/ECLAIR/toolchain.ecl
> @@ -186,8 +186,9 @@ ext_sizeof_alignof_void_type"
>  -config=STD.inclnest,behavior+={c99, GCC_X86_64, 32}
>  -doc_end
>  
> --doc_begin="FIXME: why is C90 used?"
> --config=STD.ppifnest,behavior+={c90, GCC_X86_64, 32}
> +-doc_begin="See Section \"11.2 Implementation limits\" of "CPP_MANUAL"."
> +-config=STD.macident,behavior+={c99, GCC_ARM64, 8192}
> +-config=STD.macident,behavior+={c99, GCC_X86_64, 8192}
>  -doc_end
>  
>  -doc_begin="See Section \"4.12 Statements\" of "GCC_MANUAL"."
> diff --git a/docs/misra/C-language-toolchain.rst b/docs/misra/C-language-toolchain.rst
> index 982c5c6676..6ffd104437 100644
> --- a/docs/misra/C-language-toolchain.rst
> +++ b/docs/misra/C-language-toolchain.rst
> @@ -298,6 +298,11 @@ The table columns are as follows:
>       - 63
>       - See Section "4.3 Identifiers" of GCC_MANUAL.
>  
> +   * - Number of macros simultaneously defined in a single translation unit
> +     - ARM64, X86_64
> +     - 8192
> +     - As stated in Section "11.2 Implementation limits" of CPP_MANUAL the only limit is available memory, but an arbitrary threshold is established to avoid unchecked growth.
> +
>  
>  Implementation-Defined Behaviors
>  ________________________________
> -- 
> 2.43.0
> 

