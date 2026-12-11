Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0420A606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgB5sBPn
Received: from list by lists.xenproject.org with outflank-mailman.1523019.1709963 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xboHU-000116-Tw; Fri, 11 Dec 2026 00:14:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523019.1709963; Fri, 11 Dec 2026 00:14:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xboHU-00010z-Qe; Fri, 11 Dec 2026 00:14:36 +0000
Received: by outflank-mailman (input) for mailman id 1523019;
 Fri, 11 Dec 2026 00:14:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xboHU-00010t-3I
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 00:14:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xboHS-003OpX-U4
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 01:14:34 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b4064-8faa-0a2a0a5109dd-0a2a450c88de-8
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:14:34 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b4069-f479-0a2a450c0019-aceafc1f99de-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:14:34 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3161A41976;
 Fri, 11 Dec 2026 00:14:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C191F0093B;
 Fri, 11 Dec 2026 00:14:30 +0000 (UTC)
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
	s=k20260515; t=1796948072;
	bh=kHq+SA0Yp0qESmD+9c6jZH8HzfKyNswiuxtSL0MuBIQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NgB5sBPnIzJRQelSVP5CZ7x9sjcgb4kB7kiFT+hu/cjB7tKHj6A/27WxtJb4cx7k8
	 +yzXMOPDF8ddNNcfMHoRzt96H1ZTRX4flU+nZ+1M+NxvSOK+Sa1ZaZ7Aeq6qGvyb4W
	 Eqd7bkn9t6Tmh3DGDjVTdxST6wlq0H7MOl9ZMyZkL0OFddIIkOCKQ5Lo4xA7bfdo6T
	 pZRnbfhr5xdHYyygV9F6ki/FBWIIyia7zHG+gAvgqnOcychlFCA3MLkFnUnK0ojNLg
	 tLyARcNmFB2P48+wQ4wsnZkW+kDXFT175ixj2xT7i1cXiy3jhGeIkez3oIFE8js2Ml
	 Njg0ejVtVgKxA==
Date: Thu, 10 Dec 2026 16:14:29 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, Haseeb Ashraf <haseeb.ashraf@siemens.com>, 
    sstabellini@kernel.org, julien@xen.org, bertrand.marquis@arm.com, 
    michal.orzel@amd.com, Volodymyr_Babchuk@epam.com, 
    andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com, 
    roger@xenproject.org
Subject: Re: [XEN][PATCH v5 6/8] xen/arm: batch stage-2 removal with range
 flushes
In-Reply-To: <4dbfc8f1332054d9883d2b6632741f5ee99aa6d1.1795336377.git.haseebashraf091@gmail.com>
Message-ID: <365fa124-d2d4-913e-74e3-f881df43719f@kernel.org>
References: <cover.1795336377.git.haseebashraf091@gmail.com> <4dbfc8f1332054d9883d2b6632741f5ee99aa6d1.1795336377.git.haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1796948074-774D7A5B-E1F4D7D5/0/0
X-purgate-type: clean
X-purgate-size: 2425
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> Removing pages from a guest p2m requires TLB invalidation. The cost is
> particularly high when Xen runs under another hypervisor, where each
> invalidation can trap to the outer hypervisor.
> 
> Add guest_physmap_remove_page_batch() to remove a list of pages under a
> single p2m write lock and invalidate each contiguous run of changed GFNs
> with one range-flush call. The range helper selects the TLBI method and
> uses a full-VMID flush when a range exceeds the supported limit. Patch 7
> adds the public hypercall that calls this helper.
> 
> An entry is checked at removal time, so a duplicate or missing GFN is
> reported as -ENOENT, like single-page removal. Entries that were not
> changed are excluded from invalidation; a removal that fails after
> changing an entry is included.
> 
> The caller must hold a reference on each page until the invalidation is
> complete. HAS_PHYSMAP_REMOVE_BATCH is selected for Arm MMU only; the MPU
> p2m has no TLB invalidation by range.
> 
> Linux reference:
> - KVM: arm64: Use TLBI range-based instructions for unmap, which
>   similarly defers the stage-2 invalidation and coalesces it into
>   ranges:
>   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=7657ea920c54218f123ddc1b572821695b669c13
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
  
xen_pfn_t is 64 bits on Arm, but gfn_t is unsigned long, 32 bits on
Arm32. The removal uses _gfn(gpfns[i]), which truncates, while the
flush uses pfn_to_paddr(gpfns[first]) on the full value. With a gpfn
of 2^32 or more, one page is removed and a different IPA is flushed,
leaving a stale translation to the removed page.

Please use the same gfn_t for the run detection and the flush:

  while ( i + 1 < count && removal_touched_p2m(errs[i + 1]) &&
          gfn_eq(_gfn(gpfns[i + 1]), gfn_add(_gfn(gpfns[i]), 1)) )
      i++;
  
  p2m_force_tlb_flush_range_sync(p2m,
                                 gfn_to_gaddr(_gfn(gpfns[first])),
                                 i - first + 1);

With the gfn_t fix:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


I haven't made this change on commit because this helper has no user
until patch 7, so it is better committed together with it but I saw Jan
has outstanding comments.


