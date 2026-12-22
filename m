Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A381A606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 02:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMHnnylk
Received: from list by lists.xenproject.org with outflank-mailman.1544714.1719890 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfpj6-0000R7-6L; Tue, 22 Dec 2026 02:35:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544714.1719890; Tue, 22 Dec 2026 02:35:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfpj6-0000R0-3n; Tue, 22 Dec 2026 02:35:44 +0000
Received: by outflank-mailman (input) for mailman id 1544714;
 Tue, 22 Dec 2026 02:35:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xfpj4-0000Qu-4O
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 02:35:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfpj3-00EdIK-AH
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 03:35:41 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29e186-e002-0a2a0a5209dd-0a2a450bdbae-38
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 03:35:41 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29e1fc-b7e8-0a2a450b0019-ac6904fe9d72-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 03:35:40 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3C9FD61421;
 Tue, 22 Dec 2026 02:35:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815541F000E4;
 Tue, 22 Dec 2026 02:35:36 +0000 (UTC)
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
	s=k20260515; t=1797906938;
	bh=ETjPHQnhLPQC0yXGY/ZoJ2vRWdML1Io3nyUlAcuHh/Y=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=nMHnnylkuEF4aYrzBaT5s96aYdsiMymXt6nneGqhjx3rNwFgrzTo/XU2Jar6bfdBu
	 G7Te1O0kqOAwnUfWqc9s6pFzgPGW/roqguhe/Z9ATpsqCif7Fm6O1onKZGKSZNP00W
	 hAonjx71qHSMGjoRsgmId5VB04PEF2alUv1GssssHpRJLo3nXu2pQ7JROOCOuhnAmZ
	 Qkz33u5M1CUhrMilL7+k3xrMrGlaV9u9FrL/gO36edogSOCvcVKqDd6yqYVKiqZY48
	 ei0sVYFRsw2K9TsNVq2o2sZAXdILw6xOR0h37Mt1nAmlXvRKNQD/Fd7M/M1hh3IP4F
	 aG5ZyadD7LgJA==
Date: Mon, 21 Dec 2026 18:35:35 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, haseeb.ashraf@siemens.com, 
    jbeulich@aol.com, sstabellini@kernel.org, julien@xen.org, 
    bertrand.marquis@arm.com, michal.orzel@amd.com, Volodymyr_Babchuk@epam.com, 
    andrew.cooper3@citrix.com, anthony.perard@vates.tech, roger@xenproject.org, 
    oleksii.kurochko@gmail.com, community.manager@xenproject.org, 
    dpsmith@apertussolutions.com
Subject: Re: [XEN][PATCH v9 1/1] xen/memory: add
 XENMEM_remove_from_physmap_batch
In-Reply-To: <20261220145229.482298-2-haseebashraf091@gmail.com>
Message-ID: <d23f50ac-ffaa-0029-c1a8-cf6e977fa855@kernel.org>
References: <20261220145229.482298-1-haseebashraf091@gmail.com> <20261220145229.482298-2-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797906941-AB8D19EA-B9949F47/0/0
X-purgate-type: clean
X-purgate-size: 2317
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> Removing guest pages one per hypercall costs a p2m lock round trip and
> a TLB invalidation per page. This is expensive when Xen runs under
> another hypervisor, where invalidations trap, and it prevents use of
> range TLBI.
> 
> Add XENMEM_remove_from_physmap_batch to remove several pages from a
> domain with one hypercall. Each entry receives the result of
> XENMEM_remove_from_physmap. As with XENMEM_add_to_physmap_batch,
> errors are reported per entry in errs[] and the operation is not
> transactional, so -EFAULT can follow removals that completed. Entries
> are staged on the stack in chunks of up to 128, and the hypercall can
> be preempted between chunks.
> 
> On Arm, each chunk is looked up, referenced and unmapped under one p2m
> write lock; a missing or duplicate GFN gives -ENOENT. If the removed
> pages fill at least a quarter of the GFNs from the lowest to the
> highest removed one, or on Arm32, that range is invalidated with one
> call of the range helper. With FEAT_TLBIRANGE that is one stage-1
> invalidation and at most four range operations. The 128-entry chunk and
> density limits cap the range at 512 pages, below the helper's 8 GiB
> whole-VMID threshold. On Arm32 the helper flushes the whole VMID.
> 
> In a sparser batch, and without FEAT_TLBIRANGE, where a range costs a
> TLBI per page including the pages that were not removed, invalidate
> the stage-2 entries of the removed pages one by one and the stage-1
> entries once, with one VTTBR switch. A batch of N pages then issues
> N+1 TLBIs, where N removals with one hypercall each issue 2N, so a
> batch never costs more than the same number of single removals. Arm32
> never takes this path, as its range helper flushes the whole VMID; its
> version of p2m_force_tlb_flush_pages_sync() only exists to build, and
> asserts that it is not reached.
> 
> The interface includes a zero-required padding field. Architectures
> that do not select HAS_PHYSMAP_REMOVE_BATCH return -EOPNOTSUPP; older
> hypervisors return -ENOSYS. The XSM check matches single-page removal.
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

