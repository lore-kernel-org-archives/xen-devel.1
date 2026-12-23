Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD0A606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqCVHYih
Received: from list by lists.xenproject.org with outflank-mailman.1545810.1720874 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAhR-0003re-Ni; Wed, 23 Dec 2026 00:59:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545810.1720874; Wed, 23 Dec 2026 00:59:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAhR-0003rW-K5; Wed, 23 Dec 2026 00:59:25 +0000
Received: by outflank-mailman (input) for mailman id 1545810;
 Wed, 23 Dec 2026 00:59:24 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAhQ-0003rM-Ap
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:59:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAhP-008U1p-O2
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:59:23 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1c4f-bab6-0a2a0a5309dd-0a2a45038f9a-42
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:59:23 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1cea-fae8-0a2a45030019-ac6904fede18-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:59:23 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7108560D2C;
 Wed, 23 Dec 2026 00:59:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569E11F000D9;
 Wed, 23 Dec 2026 00:59:21 +0000 (UTC)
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
	s=k20260515; t=1797987562;
	bh=rEVtFh2Z4apqGHKewpo5an5lF7Yh2IYwCrnORZCgkz0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=FqCVHYihgfL2PbwD+AaWZUjgLsC5URC6KE+d93/Z2lsW/8EAXKJ9REtxmzDgq162B
	 KpT+leqDSS3DI60OtJIhy7vOWCcTKUTd5qf7hMG9egnEppWxviVwWp4lSJhqWvefQ/
	 9UEgggzOtk+mm2PnzBr3cIu+J9A3jBCB1H87X8W7/njtOD42RNwqu7iW3cISPscjIG
	 xbyZDcHaioLtRqCTGg2crabN6ZEF9gQexC3E2kGUrTecR3aEtYECaTNtzN4SwflOga
	 PwaVVeM3Y2sjC41R4x+8pdpPl2gpjLunVYKkNiFemCC3DUbWPYgBkCKK4p3jpIqM2P
	 q5Dz2Ailgubww==
Date: Tue, 22 Dec 2026 16:59:20 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v4 26/30] tools/libxl: Fix vNUMA memory allocation
 algorithm to support ARM
In-Reply-To: <20261221112107.338468-27-taka@valinux.co.jp>
Message-ID: <06f301e6-5dc9-c60a-0776-ff0f900abf87@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-27-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-33051d/1797987563-7468B4E9-3D7B90E1/0/0
X-purgate-type: clean
X-purgate-size: 1794
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> When creating a domU with vNUMA enabled, the memory allocation
> algorithm was dependent on x86. Fix this logic to make it
> usable on ARM as well.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
>  tools/libs/light/libxl_vnuma.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/libs/light/libxl_vnuma.c b/tools/libs/light/libxl_vnuma.c
> index d181574782..70a92a7598 100644
> --- a/tools/libs/light/libxl_vnuma.c
> +++ b/tools/libs/light/libxl_vnuma.c
> @@ -259,8 +259,12 @@ int libxl__vnuma_build_vmemrange_hvm(libxl__gc *gc,
>      xen_vmemrange_t *vmemranges;
>      int rc;
>  
> -    /* Derive vmemranges from vnode size and memory hole.
> -     *
> +    /* Derive vmemranges from vnode size and memory hole. */
> +#if defined (__arm__) || defined(__aarch64__)
> +    hole_start = GUEST_RAM0_BASE + GUEST_RAM0_SIZE;
> +    hole_end = GUEST_RAM1_BASE;
> +#else
> +    /*
>       * Guest physical address space layout:
>       * [0, hole_start) [hole_start, hole_end) [hole_end, highmem_end)
>       */
> @@ -268,10 +272,15 @@ int libxl__vnuma_build_vmemrange_hvm(libxl__gc *gc,
>          dom->lowmem_end : dom->mmio_start;
>      hole_end = (dom->mmio_start + dom->mmio_size) > (1ULL << 32) ?
>          (dom->mmio_start + dom->mmio_size) : (1ULL << 32);
> +#endif
>  
>      assert(state->vmemranges == NULL);
>  
> +#if defined (__arm__) || defined(__aarch64__)
> +    next = GUEST_RAM0_BASE;
> +#else
>      next = 0;
> +#endif
>      nr_vmemrange = 0;
>      vmemranges = NULL;
>      for (nid = 0; nid < b_info->num_vnuma_nodes; nid++) {
> -- 
> 2.43.0
> 
> 

