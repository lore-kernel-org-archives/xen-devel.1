Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8A4606A332
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=XA1A09oE
Received: from list by lists.xenproject.org with outflank-mailman.1540262.1718033 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeYhS-0002mX-Jt; Fri, 18 Dec 2026 14:12:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540262.1718033; Fri, 18 Dec 2026 14:12:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeYhS-0002mQ-GZ; Fri, 18 Dec 2026 14:12:46 +0000
Received: by outflank-mailman (input) for mailman id 1540262;
 Fri, 18 Dec 2026 14:12:45 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2897f6e33000b203@swg.vates.tech>)
 id 1xeYhR-0002mK-3b
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 14:12:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeYhQ-00FBUr-Gf
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 15:12:44 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2897f6e33000b203@swg.vates.tech>)
 id 6b253f54-8faa-0a2a0a5109dd-0a2a4507c3b4-24
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:12:44 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2897f6e33000b203@swg.vates.tech>)
 id 6b253f5c-b4ea-0a2a45070019-b9ff1c238c01-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:12:44 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2897f6e33000b203.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 14:12:39 +0000
Received: from leducb.local (213.40.31.93.rev.sfr.net [93.31.40.213])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id C983F9201DA;
 Fri, 18 Dec 2026 14:12:38 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=e90buno0VBy8prrb9WW4TCAWX8CqGdv2zmdpWvPtKkM=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=XA1A09oEaqeuUb3eFPAJhQx1BHIjAC8bs0x7BeHKcVEFRk6yVHZpTFQpxrGUFhLz8dMIjdtJ+
 Pvr1tD1E2onejuAqjHNCwn+R2BxKjjmfhTQ1KIOnz3JLT6ZDdXScVxV9GqvRuO5IUJz3jMBwJeV
 jFAuWI1sDUhp5DOvsDEx23PZriXHSPQVG3t5mulDrdvIA87jxqoRRdwKWbllPJ6iQJWUEn/2/cR
 Cooj7rzKs4rrQCT2UeZC77l1nM/vivE/aS04yyS87vtMbQJDEObbYoauaQKBnKDfstbA0xoYLRr
 O77p4Q1p7TQwmbmn+ROZA8CZIY1GvTwrSEdptGDipf7g==
X-Zone-Loop: bd7e2717f192971ba04b948af2a00c173155cf4b9009
x-campaign-type: default
x-transaction-id: d1338247-f7f9-4878-b93c-67d99e6b052d
x-swg-uid: 01-cbc59df8-0353-4f7e-bbae-ada2d7ecb25b
X-Mailer: Sweego
Message-ID:
 <1797603159.8631fc262581453bbf619ec5b2062170.1a2897f6e33000b203@vates.tech>
x-swg-bid: 1797603159.8631fc262581453bbf619ec5b2062170.1a2897f6e33000b203
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 35/42] xen/riscv: move a vCPU's guest interrupt file
 on its way to the guest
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
In-Reply-To: <ee4f883ece499ca810c1f0a339e2a6bbae751cea.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <ee4f883ece499ca810c1f0a339e2a6bbae751cea.1794562488.git.oleksii.kurochko@gmail.com>
Date: Fri, 18 Dec 2026 15:12:36 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797603158; l=3529;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=NY6Y0erhx1fOfTCG6pwUShhBGuFQ0Dtxvdw0eTE3lPE=;
 b=MwzUP4bKaYU1zYIIolG1zkrEdTMpvPh4m89CJJZT/OnnqzpFd3A/x8fkFgzU8crRLRkuJw5gV
 hOcGwWm5MwtDt1MwqrmaktBsUBOw5+kFKsFTeJJiToFyVaWuLftSMs5
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797603159011
X-purgate-ID: tlsNG-ef75cf/1797603164-A72DCAE4-76DBED82/0/0
X-purgate-type: clean
X-purgate-size: 3529
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I think the commit naming could be confusing, as it gives the feeling it
implements what we already introduced in previous patches. What about:

    xen/riscv: hook IMSIC VS-file migration into guest entry

?

> [ ... 20 lines skipped ... ]
> With a and b being the old and the new interrupt file of v:
>

Nit: please use A/B or "1"/"2" instead of a/b, which doesn't read well.
Like:

    With A and B being, respectively, the old and the new interrupt file
    of v:

> 
>     pCPU migrating v                  new pCPU of v
>     ----------------                  -------------
>     sched_unit_migrate_finish():
>       move v to the new pCPU,
>       drop the scheduler locks
>                                       vcpu_wake(v)
>     arch_move_irqs(v):                v switched in, enters the guest
>       take, clear and map file b      with hstatus.VGEIN still naming
>       retarget the APLIC to file b    file a, i.e. a file of this

Nit: could you also add "-" to make clear where each sentence starts and ends?
Like:

    arch_move_irqs(v):
        - take, clear and map file B
        - retarget the APLIC to file B
        - sync, save and clear file A
        - [...]
        - hstatus.VGEIN = B

>       sync, save and clear file a     pCPU's IMSIC
>       fill file b
>       hstatus.VGEIN = b  ---------->  lost: the next trap from the
>                                       guest overwrites the frame

Btw, this type of schema fits very well to explain migration stuff.
Wouldn't it be worth having a dedicated place in the doc to explain the
migration? I could help do so if you want.

> [ ... 8 lines skipped ... ]
>     old pCPU of v                     new pCPU of v
>     -------------                     -------------
>     v switched out: HGEIE[a] = 1
>     v moved to the new pCPU,
>     arch_move_irqs(v): no .move_irqs
>

Nothing in this patch series uses .move_irqs, so why couldn't we drop it
and keep arch_move_irqs() an empty static inline, as PPC does, with a
comment pointing to vintc_enter_guest()? It can come back with its first
real user.

Anyway, the approach itself looks fine to me, as x86 seems to also move
posted-interrupt state from the new pCPU.

> [ ... 116 lines skipped ... ]
> diff --git a/xen/arch/riscv/intc.c b/xen/arch/riscv/intc.c
> index 70dfe6cd6f..449f6b2524 100644
> --- a/xen/arch/riscv/intc.c
> +++ b/xen/arch/riscv/intc.c
> @@ -204,3 +204,23 @@ void vintc_ctxt_switch_to(struct vcpu *n)
>  
>      ops->ctxt_switch_to(n);
>  }
> +
> +/* Move vCPU's IRQs from one pCPU to another */
> +void arch_move_irqs(struct vcpu *v)

As I said above, couldn't we drop this ...

> [ ... 30 lines skipped ... ]
> diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
> index eb2a263cee..b849ea1c97 100644
> --- a/xen/arch/riscv/vaplic.c
> +++ b/xen/arch/riscv/vaplic.c
> @@ -623,6 +623,13 @@ static const struct vintc_ops vintc_ops = {
>       */
>      .ctxt_switch_from = imsic_ctxt_switch_from,
>      .ctxt_switch_to = imsic_ctxt_switch_to,
> +    /*
> +     * No .move_irqs: the scheduler calls arch_move_irqs() from any pCPU, and
> +     * in sched_unit_migrate_finish() with the vCPU free to run on its new
> +     * pCPU meanwhile, while a guest interrupt file can only be moved safely
> +     * by the vCPU itself. It moves it on its way to the guest instead.
> +     */

... but keep this explanation instead?

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

