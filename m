Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0F1606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8dj3qWC
Received: from list by lists.xenproject.org with outflank-mailman.1545489.1720471 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7Go-0004Z5-8s; Tue, 22 Dec 2026 21:19:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545489.1720471; Tue, 22 Dec 2026 21:19:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7Go-0004Yx-5r; Tue, 22 Dec 2026 21:19:42 +0000
Received: by outflank-mailman (input) for mailman id 1545489;
 Tue, 22 Dec 2026 21:19:41 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg7Gn-0004Yr-H9
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 21:19:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg7Gm-0081fv-34
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:19:40 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2ae95e-2eae-0a2a0a5409dd-0a2a4509de6c-12
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:19:40 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2ae96a-be1a-0a2a45090019-aceafc1fe978-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:19:39 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7C6BF4040A;
 Tue, 22 Dec 2026 21:19:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2101F000D9;
 Tue, 22 Dec 2026 21:19:36 +0000 (UTC)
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
	s=k20260515; t=1797974377;
	bh=L28jvF9C3GazOUvzh/60jNCte7/ygLTv4m6W4RokJ1Y=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=a8dj3qWCqb4MbkEm2K7uXg1Lcfl25awc5BjAdJp/J2lXxWU1r2eT/j0udVFCN9Um1
	 rp2QOIb7UX0nMdLOpinLW9KiOF4ZUCDa1v7VBGk2L1q7pVFvabOIbiB8krnLAbne6t
	 i8K7PSwSrXjBJ9KaoXiMlxI9j8sTXI8kNBDUCzmPR48fOfxAfJxe9T9RAC8Cbw4TUd
	 yQvbD4wxTiSDQSm4vZWAAbK/1XFvS4K4TjgCiF5QbkAKyz+v1O+ntlTxkMTEWx3tcb
	 bzuKHdrrL+mobxwjtOO++c7iDKsRmgKvnQhT2scMjd4/F9u1qBB/UcD3a598PPyM9K
	 FBOa9oIKukXeQ==
Date: Tue, 22 Dec 2026 13:19:35 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 2/3] xen/arm: gic: protect desc->affinity with GIC lock
 in irq_set_affinity()
In-Reply-To: <20261221124603.131497-3-mykola_kvach@epam.com>
Message-ID: <94e20231-a3a0-3d57-da8e-f248c349c1ac@kernel.org>
References: <20261221124603.131497-1-mykola_kvach@epam.com> <20261221124603.131497-3-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-bad1c0/1797974380-3BCD7034-C468EB5E/0/0
X-purgate-type: clean
X-purgate-size: 2963
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Mykola Kvach wrote:
> Commit 99e102b06d8c ("arm/irq: Keep track of irq affinities") required
> desc->lock in irq_set_affinity() to update desc->affinity, and added
> spin_lock(&p->desc->lock) around irq_set_affinity() in classic vGIC.
> This introduces a lock inversion in classic vGIC and a potential
> recursive acquisition of desc->lock on hardware-mapped SPIs:
> 
> - ABBA deadlock between two CPUs (desc->lock <-> v->arch.vgic.lock):
>   * CPU A: do_IRQ() takes desc->lock and calls vgic_inject_irq(),
>     which takes v->arch.vgic.lock.
>   * CPU B: GICD_ITARGETSR / GICD_IROUTER writes call
>     vgic_migrate_irq() before updating rank->vcpu[offset].
>     vgic_migrate_irq() takes old->arch.vgic.lock and then takes
>     p->desc->lock in both the empty-inflight and lr_queue paths.
>     Because rank->vcpu[offset] still points to old, a physical SPI on
>     old's pCPU deadlocks both CPUs with IRQs off.
> 
> - Potential recursive desc->lock in gic_update_one_lr():
>   * gic_update_one_lr() runs with v->arch.vgic.lock held and can be
>     reached from do_IRQ() -> vgic_inject_irq() ->
>     gic_raise_inflight_irq() while do_IRQ() already holds desc->lock.
>     Dropping desc->lock here avoids recursive locking of the same
>     descriptor.
> 
> Move cpumask_copy(desc->affinity, ...) into gicv2_irq_set_affinity()
> and gicv3_irq_set_affinity() under the existing leaf locks gicv2.lock
> and gicv3.lock (keeping the desc->affinity update for per-CPU local
> IRQs on GICv3 under desc->lock so GICv2 and GICv3 stay consistent).
> Also switch both functions to spin_lock_irqsave() /
> spin_unlock_irqrestore() so they do not depend on the caller's IRQ
> state, matching gicv{2,3}_irq_{enable,disable}().
> 
> Drop desc->lock from vgic_migrate_irq() and gic_update_one_lr(), and
> replace desc->lock with vgic_lock_rank() in classic vGIC's
> arch_move_irqs():
> - vgic_connect_hw_irq() (bind/unbind), vgic_store_itargetsr(),
>   vgic_store_irouter() (now also asserting rank->lock), and
>   arch_move_irqs() all serialize on rank->lock. This keeps the
>   p->desc mapping, target vCPU, and desc->handler valid across
>   irq_set_affinity(), preventing both NULL handler calls and stale
>   affinity writes if an IRQ is unbound and reassigned (for example
>   when XEN_DOMCTL_setvcpuaffinity races with XEN_DOMCTL_unbind_pt_irq
>   on a dying domain).
> - gic_update_one_lr() only runs when v == current, while
>   gic_remove_irq_from_guest() requires d->is_dying, which domain_kill()
>   sets only after domain_pause(d).
> 
> The only reader of desc->affinity is balance_irq(), which skips
> _IRQ_GUEST IRQs. For Xen-owned IRQs, both setup_irq() and balance_irq()
> already hold desc->lock.
> 
> Fixes: 99e102b06d8c ("arm/irq: Keep track of irq affinities")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


