Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DD5606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmVFBGhi
Received: from list by lists.xenproject.org with outflank-mailman.1545666.1720684 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9eR-0000l3-6E; Tue, 22 Dec 2026 23:52:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545666.1720684; Tue, 22 Dec 2026 23:52:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9eR-0000kw-3g; Tue, 22 Dec 2026 23:52:15 +0000
Received: by outflank-mailman (input) for mailman id 1545666;
 Tue, 22 Dec 2026 23:52:14 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9eQ-0000kq-Fh
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:52:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9eP-004X3m-I8
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:52:13 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0d22-e002-0a2a0a5209dd-0a2a450c97c6-6
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:52:13 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0d2c-f479-0a2a450c0019-ac6904fed2ac-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:52:13 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D122660E11;
 Tue, 22 Dec 2026 23:52:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF461F000D9;
 Tue, 22 Dec 2026 23:52:09 +0000 (UTC)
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
	s=k20260515; t=1797983531;
	bh=M7zIWR3ALdR84P3M1s11oCR/KoQJb4dYxjGKep33Kt0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ZmVFBGhij/S8kGcSM+2wHsJST9cRDl/VMhCs6A1epj2HQDBMoi22i0ImqnT2eQ00O
	 IirwYmjZ4pTggHVKLcyUaC1pKZlVrT/bICujYdprUnFzo2SiPv8NHbTCQ1g3OEiQhj
	 0gFjpBc6Bd6fxgE3r8/AVzevwGr10vXfQxSWC1te8oGZa6cG7G6krifVMderFu09Vl
	 +z2wTcoNKCX9+uhUVqQTwAT8N5GCtDaegag1VhBdh5gpAOgpN9jcSsCg8bpiobXYbN
	 jv4fFgnAG+F6HXn//oXNuFtnCvvaLwfMIZIEIo5soeJEZ/FIloIaN+ME2TL5R8Rdbh
	 AA7ZuuxEOyevw==
Date: Tue, 22 Dec 2026 15:52:07 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v4 04/30] xen/xvmalloc: Extend xvmalloc_array() to support
 3D arrays
In-Reply-To: <20261221112107.338468-5-taka@valinux.co.jp>
Message-ID: <35865a6b-5b4c-84dd-ad76-f4f55c50fa35@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-5-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797983533-038D5A5B-DE186F0A/0/0
X-purgate-type: clean
X-purgate-size: 1326
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Extend xvmalloc_array() and xvzalloc_array() to allow memory allocation
> for 3-dimensional arrays.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
> Changes in v4:
> - Extend `xvmalloc_array()` to allocate 3D arrays, and use it to
>   allocate 8-bit-per-element memory for the NUMA distance-map table.
> 
>  xen/include/xen/xvmalloc.h | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/xen/include/xen/xvmalloc.h b/xen/include/xen/xvmalloc.h
> index 83c9d4dea2..cf1f4a6473 100644
> --- a/xen/include/xen/xvmalloc.h
> +++ b/xen/include/xen/xvmalloc.h
> @@ -27,6 +27,11 @@
>      unsigned long res_;                                         \
>      __builtin_umull_overflow(n1, n2, &res_) ? ULONG_MAX : res_; \
>  })
> +#define DIM_MUL3(n1, n2, n3) ({                                         \
> +    unsigned long res1_, res2_;                                         \
> +    (__builtin_umull_overflow(n1, n2, &res1_) ||                        \
> +     __builtin_umull_overflow(res1_, n3, &res2_)) ? ULONG_MAX : res2_;  \
> +})
>  #define DIM_MUL_(n, nums...) DIM_MUL##n(nums)
>  #define DIM_MUL(n, nums...) DIM_MUL_(n, ## nums)
>  
> -- 
> 2.43.0
> 

