Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146D2606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vnlvdn/b
Received: from list by lists.xenproject.org with outflank-mailman.1545494.1720480 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7Jg-00062D-Lp; Tue, 22 Dec 2026 21:22:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545494.1720480; Tue, 22 Dec 2026 21:22:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7Jg-000626-ID; Tue, 22 Dec 2026 21:22:40 +0000
Received: by outflank-mailman (input) for mailman id 1545494;
 Tue, 22 Dec 2026 21:22:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg7Jg-000620-16
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 21:22:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg7Jf-006UaL-EO
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:22:39 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2aea04-e002-0a2a0a5209dd-0a2a4504ad64-14
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:22:39 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2aea1d-b57f-0a2a45040019-aceafc1fc5bc-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:22:39 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3883C41867;
 Tue, 22 Dec 2026 21:22:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1AC1F000DE;
 Tue, 22 Dec 2026 21:22:35 +0000 (UTC)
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
	s=k20260515; t=1797974557;
	bh=iprzyT0hjtZkdIyiMK5ISYNJR9eo1sr3S2jJLsQBU8o=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Vnlvdn/bvzQgy2pXEawh8QK15uC2HTFWBlmDIEWLljFMIVulf+0GN+IN62Z+Xi73p
	 bxUGCQsxTnxwUowLP1KpDeFd5p2I8hCaxQi7Zbm7H6Ivy6mF4FWJhwmUdD0TH2N8R1
	 gfYsslyWRvKyrdrq07DJU5RmNDmMOVg6QfVNuNErfKZnEy8c0KzLfPZB90pKBKPzE8
	 NUZ2IpF0dGi17jQe+ul/ozPhI69Nu1EBSQ9WQAPWGBtguAjOyQ/w62Y9n2xUrDxeQL
	 MscpITbzkGFvbL7Cf/pZ+BuXCT7Vo9Bvg0dKMoJj0K9vo2ESWoDnWATMVvF8UZAEx4
	 ubX3WnxptSo5g==
Date: Tue, 22 Dec 2026 13:22:35 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 3/3] xen/arm: new-vgic: drop desc->lock around
 irq_set_affinity() calls
In-Reply-To: <20261221124603.131497-4-mykola_kvach@epam.com>
Message-ID: <1d4091fe-fa1b-2de0-af10-e3e0b3831e0a@kernel.org>
References: <20261221124603.131497-1-mykola_kvach@epam.com> <20261221124603.131497-4-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797974559-C1ED6B50-716F3FD3/0/0
X-purgate-type: clean
X-purgate-size: 1379
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Mykola Kvach wrote:
> irq_set_affinity() now updates desc->affinity under the GIC lock and no
> longer needs desc->lock. Remove the desc->lock locking that commit
> 99e102b06d8c ("arm/irq: Keep track of irq affinities") added to
> new-vgic's vgic_mmio_write_target() and arch_move_irqs().
> 
> Because vgic_connect_hw_irq() updates irq->hw and irq->hwintid under
> irq->irq_lock (after desc->handler is set on bind, and before
> desc->handler is reset to &no_irq_type on unbind), holding irq->irq_lock
> across irq_set_affinity() keeps the IRQ mapping and handler valid.
> 
> This also fixes two bugs added by 99e102b06d8c in new-vgic:
> - vgic_mmio_write_target() read irq->hwintid without irq->irq_lock and
>   called irq_to_desc(irq->hwintid) even for virtual SPIs (irq->hw is
>   false and hwintid is 0, so it locked the per-CPU SGI 0 descriptor).
> - arch_move_irqs() read irq->hw and irq->hwintid without irq->irq_lock.
> 
> Also restore the matching vgic_put_irq() on the hardware-backed IRQ
> path in arch_move_irqs(). Although SPI references are not currently
> counted, callers of vgic_get_irq() are expected to pair it with
> vgic_put_irq().
> 
> Fixes: 99e102b06d8c ("arm/irq: Keep track of irq affinities")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

