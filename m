Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10EF606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 15:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=c3WxJoeu
Received: from list by lists.xenproject.org with outflank-mailman.1551765.1723560 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiCQW-0000Lb-3M; Mon, 28 Dec 2026 15:14:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551765.1723560; Mon, 28 Dec 2026 15:14:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiCQW-0000LU-09; Mon, 28 Dec 2026 15:14:20 +0000
Received: by outflank-mailman (input) for mailman id 1551765;
 Mon, 28 Dec 2026 15:14:18 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bd375f4c000eb57@swg.vates.tech>)
 id 1xiCQU-0000LO-Ls
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 15:14:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiCQT-006Ryd-HS
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 16:14:17 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bd375f4c000eb57@swg.vates.tech>)
 id 6b327caf-02d0-0a2a0a5309dd-0a2a450ba3ac-24
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 16:14:17 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bd375f4c000eb57@swg.vates.tech>)
 id 6b327cc9-c87a-0a2a450b0019-b9ff1c12b165-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 16:14:17 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bd375f4c000eb57.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 15:14:12 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 9B2E0920043;
 Mon, 28 Dec 2026 15:14:11 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=2dSjFGKSf8v54Wixjm7d0ZWUrvXKXt99j4nmOngHKC8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=c3WxJoeue+AUMixzhM8QKnYmBVfKOwhivcQbLqrU6qwez4UBh+h2ZCIHmmEyab9fAuif5d2+5
 4J31tTlYz1xxpFPIcFt9S/D7u8eXSs5E3JTSbl7bbGgB0748k/IhsUWfqYzO3uHEvcsLas85EJZ
 hZoapRfnRGferRsbafFZ5w/SrR2fcyLuk0IfxetL+06y91tM+kBEOaRsrE88hI5dAyj1dBdtoOV
 dhMsvNoq2B4d4D1hva8kfd8nMolD637hNEmuNCjFpLDpwMNMfHWFPaw1xyqmHmKXEitZe5rXnfd
 OUK6xM4KNLswQMuYAlNtd7bSLNHfzLQFur3GpCCwGTZQ==
X-Zone-Loop: c02c28a470e9c95ab6c809bb42634752d5dc6660314c
x-campaign-type: default
x-transaction-id: 572ca1df-4e25-46a5-a2c3-862ebcf25ee8
x-swg-uid: 01-3cc29954-f16d-4836-9c2f-3013dc3d2542
X-Mailer: Sweego
Message-ID:
 <1798470852.8631fc262581453bbf619ec5b2062170.1a2bd375f4c000eb57@vates.tech>
x-swg-bid: 1798470852.8631fc262581453bbf619ec5b2062170.1a2bd375f4c000eb57
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 03/39] xen/riscv: distinguish h/w and virtual vINTC
 sources
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <7cb527e958f95108e9b46e84027bc104126cfb6d.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <7cb527e958f95108e9b46e84027bc104126cfb6d.1798106449.git.oleksii.kurochko@gmail.com>
Date: Mon, 28 Dec 2026 16:14:03 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798470846; l=4230;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=eAdCAQlQI8YjxVEsaw5TERxZ4Y/6iLTU7TYjNOyrMeA=;
 b=7NpKoIyFzQ7YEtc+7be9LyiD+SWGLL/XGHQaKly45y4Hb58Ksy3EGNR/qtL7HBz8Q/cN6Q9lP
 tXKt3x2IQvTDAS0OiRPuKwlb0w05iL3BiO1EWgNcmZeoGrsFJZqoXZM
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798470851841
X-purgate-ID: tlsNG-42698a/1798470857-7396664D-4669C254/0/0
X-purgate-type: clean
X-purgate-size: 4230
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 6 lines skipped ... ]
>   - map_irq_to_domain() accepts -EEXIST from vintc_reserve_virq() and
>     goes on calling route_irq_to_guest(). That is expected for an IRQ
>     shared between h/w sources, but would be wrong for a vIRQ reserved for
>     a virtual source, as the h/w IRQ would then get routed to it.

Very small nit, and my own wording from v4 (sorry): "as a h/w IRQ would
then get routed to it" reads better, as no specific h/w IRQ has been
mentioned before.

> [ ... 49 lines skipped ... ]
> diff --git a/xen/arch/riscv/device.c b/xen/arch/riscv/device.c
> index fc41c075c7..902ca11e4c 100644
> --- a/xen/arch/riscv/device.c
> +++ b/xen/arch/riscv/device.c
> @@ -24,15 +24,22 @@ int __overlay_init map_irq_to_domain(struct domain *d, unsigned int irq,
>      if ( need_mapping )
>      {
>          /*
> -         * -EEXIST merely means that the IRQ has already been reserved, which
> -         * legitimately happens when the IRQ is shared between devices. Any
> -         * other failure has to be fatal: the IRQ would otherwise be routed to
> -         * the domain without domain_vintc_deinit() ever releasing it again.
> +         * An IRQ shared between devices is mapped once per device: for the
> +         * first of them, vintc_reserve_virq() reserved the vIRQ and
> +         * route_irq_to_guest() connected it to the IRQ, so for the next ones
> +         * -EEXIST on a h/w source is expected and harmless. A vIRQ reserved
> +         * for a virtual source, whose line an emulator in Xen drives, mustn't
> +         * be taken over by a h/w IRQ, though. Any other failure has to be
> +         * fatal too: the IRQ would otherwise be routed to the domain without
> +         * domain_vintc_deinit() ever releasing it again.
>           */
>          res = vintc_reserve_virq(d, irq);
> -        if ( res && (res != -EEXIST) )
> +        if ( res == -EEXIST && test_bit(irq, d->arch.vintc->hw_irqs) )
> +            res = 0;
> +        if ( res )
>          {
> -            printk(XENLOG_ERR "Unable to reserve vIRQ %u for %pd\n", irq, d);
> +            printk(XENLOG_ERR "Unable to reserve vIRQ %u for %pd: %d\n",
> +                   irq, d, res);
>              return res;

Shouldn't vintc_reserve_virq() do this check itself? Having the caller look
into hw_irqs and turn an error back into 0 reads a bit odd.

It already has both bitmaps at hand, so it could return -EEXIST only for a
real conflict, i.e. when the vIRQ is already reserved for a virtual source:

    if ( test_and_set_bit(virq, d->arch.vintc->used_irqs) &&
         !test_bit(virq, d->arch.vintc->hw_irqs) )
        return -EEXIST;

    return 0;

The caller would then only need a plain "if ( res )", and the
explanation about shared IRQs could move next to the check. It would
also simplify the comment above vintc_reserve_virq(), which currently
has to say that -EEXIST "legitimately happens when an IRQ is shared
between devices" but is a failure for a virtual source. With the check
moved, -EEXIST would always be a failure.

> [ ... 2 lines skipped ... ]
> diff --git a/xen/arch/riscv/include/asm/intc.h b/xen/arch/riscv/include/asm/intc.h
> index 9093173357..7a31c6a298 100644
> --- a/xen/arch/riscv/include/asm/intc.h
> +++ b/xen/arch/riscv/include/asm/intc.h
> @@ -69,6 +69,8 @@ struct vintc_ops {
>  struct vintc {
>      unsigned int nr_virqs;
>      unsigned long *used_irqs;
> +    /* Sources of used_irqs a h/w IRQ is routed to; the rest are virtual. */
> +    unsigned long *hw_irqs;
>      /* Callbacks invoked during domain construction only. */
>      const struct vintc_init_ops *init_ops;
>      /* Runtime callbacks used for the lifetime of the guest. */
> @@ -82,7 +84,8 @@ void register_intc_ops(const struct intc_hw_init_ops *init_ops);
>  void intc_init(void);
>  
>  void intc_route_irq_to_xen(struct irq_desc *desc, unsigned int priority);
> -int intc_route_irq_to_guest(struct irq_desc *desc, unsigned int priority);
> +int intc_route_irq_to_guest(const struct domain *d, unsigned int virq,

Nit: this sets a bit in d's hw_irqs, so d isn't logically const.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

