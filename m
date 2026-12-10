Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D980E606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWAkf8p+
Received: from list by lists.xenproject.org with outflank-mailman.1522989.1709936 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbo1M-0004V5-E4; Thu, 10 Dec 2026 23:57:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522989.1709936; Thu, 10 Dec 2026 23:57:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbo1M-0004Uy-Ax; Thu, 10 Dec 2026 23:57:56 +0000
Received: by outflank-mailman (input) for mailman id 1522989;
 Thu, 10 Dec 2026 23:57:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbo1K-0004Us-U6
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 23:57:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbo1K-00552h-1w
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 00:57:54 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b3c14-8faa-0a2a0a5109dd-0a2a4504837c-30
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 00:57:54 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b3c80-b57f-0a2a45040019-ac6904fe9c08-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 00:57:53 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3B51860DB9;
 Thu, 10 Dec 2026 23:57:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9841F0092B;
 Thu, 10 Dec 2026 23:57:50 +0000 (UTC)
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
	s=k20260515; t=1796947071;
	bh=Np+0YNQCxV6Xnk3SvJnwgCKbddPEEdgaiqfDdtO7ZVM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=RWAkf8p+RcHTVFYpnewTZ7mBIahfFW7XMfSqc0tqEeSqeZUJ4LxuztqN7UT/5D2Oq
	 jWunNIJSw+1e/+n0paIZcYiGMEUFfOlrk0VJcztHGcEewuj+ecxPT0w0ul29YYtZq2
	 ngqQYJY93r8veooBZVjKiAs6Y4Of/pBMb9G+wb+PYAkVurSzgLDjtCXYnOD5ejTNEv
	 PEGVZxHa0Al9N4f7yHPYht/Gbldl/HhxFnhINOtAeIxAD8TCtYwmetA4iyYYTy/988
	 btKG4pnlgEDMKbhLKmK9G5VyF2L9czo8xpWUpI3EfBBbFhy290WmqBauuf0yjUqwfh
	 q2finjWz6Fs1Q==
Date: Thu, 10 Dec 2026 15:57:49 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, Haseeb Ashraf <haseeb.ashraf@siemens.com>, 
    sstabellini@kernel.org, julien@xen.org, bertrand.marquis@arm.com, 
    michal.orzel@amd.com, Volodymyr_Babchuk@epam.com
Subject: Re: [XEN][PATCH v5 1/8] xen/arm/p2m: perform IPA-based TLBI when
 IPA is known
In-Reply-To: <536b83c4b9b22c6be55aad4e3d1c9d13be2aa31a.1795336377.git.haseebashraf091@gmail.com>
Message-ID: <02f4e773-e5a1-813d-b844-4235c774b7f0@kernel.org>
References: <cover.1795336377.git.haseebashraf091@gmail.com> <536b83c4b9b22c6be55aad4e3d1c9d13be2aa31a.1795336377.git.haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1796947074-C2ECEB50-DCC21D65/0/0
X-purgate-type: clean
X-purgate-size: 2703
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
> VMALLS12E1IS invalidates all stage-1 and stage-2 translations for the
> current VMID across the inner-shareable domain, regardless of which
> mapping changed. This can be particularly costly when every TLBI is
> emulated by an outer hypervisor.
> 
> Narrow the invalidation where Xen knows what changed:
> 
> - When a pCPU switches between vCPUs of a domain, use a local flush to
> drop the prior vCPU's stage-1 translations. Arm64 uses a stage-1-only
> TLBI; on Arm32 the available local guest-TLB instruction can also
> invalidate stage-2 entries, depending on execution context.
> - When p2m_remove_mapping() removes a range, invalidate that IPA range
> instead of the whole VMID.
> - When a valid entry is replaced, invalidate its IPA range. When a
> superpage is split, invalidate the whole old block at its aligned base.
> 
> The IPA sequence issues one broadcast TLBI per page and is limited to
> fewer than TLBI_MAX_PAGE_OPS pages (512 with 4KB pages), following
> Linux's MAX_DVM_OPS limit. A larger range keeps the whole-VMID
> invalidation. The limit bounds the number of broadcast operations; it is
> not a performance crossover.
> 
> Existing deferred flushes remain unchanged: teardown of all mappings of
> a dying domain, permission-only memaccess changes, and removals by
> callers that do not know the range are still flushed by
> p2m_write_unlock().
> 
> Complete stage-2 invalidation before stage-1 invalidation, and complete
> the broadcast sequence before the repeat-TLBI workaround.
> 
> On Arm32, the range helper keeps the full flush; patch 3 adds the
> capability-gated IPA implementation.
> 
> Linux references:
> - arm64: KVM: Implement TLB handling, for the IPA TLBI followed by a
>   stage-1 invalidation:
>   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=5eec0a91e32a2862e86265532ae773820e0afd77
> - arm64: tlbi: Set MAX_TLBI_OPS to PTRS_PER_PTE, for the per-flush
>   operation limit:
>   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=3d65b6bbc01ecece8142e62a8a5f1d48ba41a240
> - The later rename of that limit to MAX_DVM_OPS:
>   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=ec1c3b9ff16082f880b304be40992568f4eee6a7
> 
> Suggested-by: Julien Grall <julien@xen.org>
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>


Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

with a small change to the in-code comment of tlbi_ipas2e1is() so that
it does not say it removes the entries that combine stage 1 and stage 2


