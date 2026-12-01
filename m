Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D66C606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=P8Um/j0W
Received: from list by lists.xenproject.org with outflank-mailman.1508546.1701455 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYNO6-0000Hl-66; Tue, 01 Dec 2026 12:55:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508546.1701455; Tue, 01 Dec 2026 12:55:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYNO6-0000He-3G; Tue, 01 Dec 2026 12:55:14 +0000
Received: by outflank-mailman (input) for mailman id 1508546;
 Tue, 01 Dec 2026 12:55:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a231ac55330004629@swg.vates.tech>)
 id 1xYNO4-0000HX-Vy
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 12:55:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYNO4-00EFgU-BJ
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 13:55:12 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a231ac55330004629@swg.vates.tech>)
 id 6b0ec3a2-bab6-0a2a0a5309dd-0a2a4502b998-46
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 13:55:12 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a231ac55330004629@swg.vates.tech>)
 id 6b0ec3b0-4900-0a2a45020019-b9ff1c12accf-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 13:55:12 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a231ac55330004629.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 01 Dec 2026 12:55:07 +0000
Received: from [100.68.94.6] (lfbn-gre-1-56-253.w92-157.abo.wanadoo.fr
 [92.157.33.253]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 6AEFE82BEC;
 Tue,  1 Dec 2026 13:55:06 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=/MaQ1MM3YrL+ejIuqhdExk94+mRrUjLeC5NNWyCF31c=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=P8Um/j0W+OntfjDWupyEhzDikbFn4FOoz9f55W7eT+3FdrYRPIyd7O8tkjVG40btAIcRAr4jT
 YcrXNMFEzPQKvpbGrW+aX9d/5PAQJlI6t+5mtTABZcfuOxPMyyyemDj96FQPbLRpZK836Wc/NFE
 ZrKh0JjqU5L5uYM+zx5s9xCs0zQ6/k1gPGQ3Gm9gXcYA4xcZ1eeqNnUqDtjkCLO0iN81jLM26mu
 m3XjLTFTjzOK3FFiB+NzDfGCGo9WhXfK9ONuuBYqDgqd9ix61Dzqot16EjGS9jDvA9q34fnX5lk
 TYVUVjJgnTw3+QuRdGBtgDviviJyNjOmsEHEcSc90Veg==
X-Zone-Loop: 408a20ada5a407923eb26007b234d3183c635386c671
x-campaign-type: default
x-transaction-id: f03d0b19-6f4b-4517-b455-44cf87e879ba
x-swg-uid: 01-3b7bc868-5519-4ebf-8f0e-d1937b2aa118
X-Mailer: Sweego
Message-ID:
 <1796129707.8631fc262581453bbf619ec5b2062170.1a231ac55330004629@vates.tech>
x-swg-bid: 1796129707.8631fc262581453bbf619ec5b2062170.1a231ac55330004629
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 08/42] xen/riscv: distinguish h/w and virtual vINTC
 sources
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <9074e1ac1d1fcf89668681080bec771dce48209c.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <9074e1ac1d1fcf89668681080bec771dce48209c.1794562488.git.oleksii.kurochko@gmail.com>
Date: Tue, 01 Dec 2026 13:54:59 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129701; l=6688;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=4R+P6drYNe4txrX+yjSlKIiqNAx8j7a9ip4Hf56yPGM=;
 b=JNxEWcJpwnxCgd8m5RRPHTi4e27CltUZMQuyuA737Fq6yAXIl9cQWxFthBWYOHKDjFslbpcIo
 H7aEWkEJj72Bek6CDEJp8z7Ua3Y4UtqvFY+dbUcPRe5wtIDybTAQqXr
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796129706642
X-purgate-ID: tlsNG-720697/1796129712-F13836C6-E3B68007/0/0
X-purgate-type: clean
X-purgate-size: 6688
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> A vIRQ of a domain's vINTC is either a h/w source, one a physical IRQ is
> routed to by route_irq_to_guest(), or a virtual source, whose line is
> driven by the emulator of a device in Xen and whose state exists in the
> vINTC only. used_irqs only tells that a vIRQ is taken, not which of the
> two it is, whereas they have to be told apart: only a h/w source has a
> physical IRQ to release when the domain goes away, and h/w registers to
> keep in line with the guest's view.
> 
> Track the h/w sources in a new hw_irqs bitmap, the subset of used_irqs
> a h/w IRQ is routed to. intc_route_irq_to_guest() sets the vIRQ's bit
> there, so it now takes the domain and the vIRQ, and
> domain_vintc_deinit() releases the h/w sources only.
> 
> An IRQ shared between devices is routed to the domain once per device,
> so vintc_reserve_virq() legitimately fails with -EEXIST for all but the
> first of them. map_irq_to_domain() now accepts -EEXIST only for a vIRQ
> which is a h/w source already, so that a vIRQ reserved for a virtual
> source can't be taken over by a h/w IRQ.
>

The commit message says what the patch adds, but not why used_irqs alone
isn't enough, so I had to dig into the diff and the notes below the ---
to understand why hw_irqs is needed.

It turns out that the two problems it fixes are latent: map_irq_to_domain()
routing a h/w IRQ to a vIRQ reserved for a virtual source, and
domain_vintc_deinit() calling release_guest_irq() on a virtual source.
Neither can happen in this series, as no virtual source is ever reserved:
map_irq_to_domain() is the only caller of vintc_reserve_virq(), up to the
end of the series, and vintc_set_irq_level() has no caller at all.

So the message should state both problems, and that they only show up
once a device emulator in Xen reserves a vIRQ. Alternatively, the
map_irq_to_domain() hunk could come together with the first such
emulator.

Suggested wording:

xen/riscv: distinguish h/w and virtual vINTC sources

A vIRQ of a domain's vINTC is either a h/w source, to which a physical
IRQ is routed by route_irq_to_guest(), or a virtual source, whose line
is driven by a device emulator in Xen and whose state lives in the vINTC
only. used_irqs only tells that a vIRQ is taken, not which of the two it
is, whereas they have to be told apart:

    - map_irq_to_domain() accepts -EEXIST from vintc_reserve_virq() and
      goes on calling route_irq_to_guest(). That is expected for an IRQ
      shared between h/w sources, but would be wrong for a vIRQ reserved for
      a virtual source, as the h/w IRQ would then get routed to it.

    - domain_vintc_deinit() calls release_guest_irq() for every vIRQ in
      used_irqs, which would include virtual sources, while they have no
      physical IRQ routed to them.

No virtual source is reserved yet, so it can't happen currently.
They will once a device emulator in Xen reserves a vIRQ.

Track the h/w sources in a new hw_irqs bitmap, the subset of used_irqs a
physical IRQ is routed to. intc_route_irq_to_guest() sets the bit, which
requires passing it the domain and the vIRQ, as hw_irqs is per-domain
and indexed by vIRQ. On -EEXIST, map_irq_to_domain() now goes on only if
the vIRQ is already a h/w source and fails if it is a virtual one, and
domain_vintc_deinit() releases h/w sources only.

Suggested wording:

xen/riscv: distinguish h/w and virtual vINTC sources

A vIRQ of a domain's vINTC is either a h/w source, to which a physical
IRQ is routed by route_irq_to_guest(), or a virtual source, whose line
is driven by a device emulator in Xen and whose state lives in the vINTC
only. used_irqs only tells that a vIRQ is taken, not which of the two it
is, whereas they have to be told apart:

    - map_irq_to_domain() accepts -EEXIST from vintc_reserve_virq() and
      goes on calling route_irq_to_guest(). That is expected for an IRQ
      shared between h/w sources, but would be wrong for a vIRQ reserved for
      a virtual source, as the h/w IRQ would then get routed to it.

    - domain_vintc_deinit() calls release_guest_irq() for every vIRQ in
      used_irqs, which would include virtual sources, while they have no
      physical IRQ routed to them.

No virtual source is reserved yet, so it can't happen currently.
They will once a device emulator in Xen reserves a vIRQ.

Track the h/w sources in a new hw_irqs bitmap, the subset of used_irqs a
physical IRQ is routed to. intc_route_irq_to_guest() sets the bit, which
requires passing it the domain and the vIRQ, as hw_irqs is per-domain
and indexed by vIRQ. On -EEXIST, map_irq_to_domain() now goes on only if
the vIRQ is already a h/w source and fails if it is a virtual one, and
domain_vintc_deinit() releases h/w sources only.

> [ ... 29 lines skipped ... ]
> @@ -25,14 +25,21 @@ int __overlay_init map_irq_to_domain(struct domain *d, unsigned int irq,
>      {
>          /*
>           * -EEXIST merely means that the IRQ has already been reserved, which
> -         * legitimately happens when the IRQ is shared between devices. Any
> -         * other failure has to be fatal: the IRQ would otherwise be routed to
> -         * the domain without domain_vintc_deinit() ever releasing it again.
> +         * legitimately happens when the IRQ is shared between devices: the
> +         * vIRQ is then a h/w source already, route_irq_to_guest() having
> +         * connected it to the IRQ for the first of them. A vIRQ reserved for
> +         * a virtual source, whose line an emulator in Xen drives, mustn't be
> +         * taken over by a h/w IRQ, though. Any other failure has to be fatal
> +         * too: the IRQ would otherwise be routed to the domain without
> +         * domain_vintc_deinit() ever releasing it again.
>           */
The wording implicitly says "-EEXIST means the vIRQ is a h/w source",
while what you mean (and what the check below does) is "-EEXIST on a vIRQ
which is a h/w source already means the IRQ was mapped for an earlier
device".

Suggested rewording:

/*
 * An IRQ shared between devices is mapped once per device: for the first
 * of them, vintc_reserve_virq() reserved the vIRQ and route_irq_to_guest()
 * connected it to the IRQ, so for the next ones -EEXIST on a h/w source is
 * expected and harmless. A vIRQ reserved for a virtual source, whose line
 * an emulator in Xen drives, mustn't be taken over by a h/w IRQ, though.
 * Any other failure has to be fatal too: the IRQ would otherwise be routed
 * to the domain without domain_vintc_deinit() ever releasing it again.
 */

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

