Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E072606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZEViFfR
Received: from list by lists.xenproject.org with outflank-mailman.1541164.1718463 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehfV-0006Ln-Md; Fri, 18 Dec 2026 23:47:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541164.1718463; Fri, 18 Dec 2026 23:47:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehfV-0006Lg-JI; Fri, 18 Dec 2026 23:47:21 +0000
Received: by outflank-mailman (input) for mailman id 1541164;
 Fri, 18 Dec 2026 23:47:20 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xehfU-0006La-PG
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:47:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehfT-00AAyo-N3
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:47:19 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c5f6-e002-0a2a0a5209dd-0a2a4504a448-10
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:47:19 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c606-b57f-0a2a45040019-aceafc1f81ec-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:47:19 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6427740AAC;
 Fri, 18 Dec 2026 23:47:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93CB91F000D9;
 Fri, 18 Dec 2026 23:47:15 +0000 (UTC)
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
	s=k20260515; t=1797637637;
	bh=z8wD6gV0KB6ZbEVNMI+JnVvKZAISZXZiucA25+DnvwM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NZEViFfRxOWPrkNzN4lqRTtcQHfTPfpg5F9UxNEsJEUzJgpTEdbyuDmRGIqOyg2Dy
	 e4TY7M1GfPEuEoLw7YoFoErwmJ9eEwxCizVDWQRjDrfUouWXXlFyfuZE7nvGV5FQuZ
	 reB4yfm7of6rVYrdG+/aHyuPKRfq935a1n1+6H55/tsjBs2zdkfAo9+fZSZpTtSdEF
	 6PyQgcGIczHqPq/rKKOi6Jbs/ijkcf1Tg/uz0RMgVBHkgLiM/THO/uCKmsxGsMYe1g
	 QLp2aFAOxzIK19ga/Hf0qu3e97NMWuEYBGwyFV5rFDJb2/YrJSbQXGceypHWNzagpR
	 M58TVpSVzxG+w==
Date: Fri, 18 Dec 2026 15:47:14 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
cc: xen-devel@lists.xenproject.org, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH 1/2] xen/riscv: set the IRQ regs in do_IRQ()
In-Reply-To: <20261218-riscv-debug-key-v1-1-a2f5fceeb838@baylibre.com>
Message-ID: <c6ddda7b-2eaf-d3e3-da4a-e798d2f4f58f@kernel.org>
References: <20261218-riscv-debug-key-v1-0-a2f5fceeb838@baylibre.com> <20261218-riscv-debug-key-v1-1-a2f5fceeb838@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797637639-536C2B50-F0AB2C29/0/0
X-purgate-type: clean
X-purgate-size: 1242
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Carlo Caione wrote:
> do_IRQ() never calls set_irq_regs(), so get_irq_regs() is NULL in the
> interrupt handlers. When the 'd' debug key is pressed, dump_registers()
> then falls back to guest_cpu_user_regs(), which is not the interrupted
> context and is still a BUG_ON("unimplemented") stub, so Xen crashes.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
>  xen/arch/riscv/irq.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/xen/arch/riscv/irq.c b/xen/arch/riscv/irq.c
> index 9fc5a1bb70..6f0f0e3643 100644
> --- a/xen/arch/riscv/irq.c
> +++ b/xen/arch/riscv/irq.c
> @@ -206,6 +206,7 @@ void do_IRQ(struct cpu_user_regs *regs, unsigned int irq)
>  {
>      struct irq_desc *desc = irq_to_desc(irq);
>      struct irqaction *action;
> +    const struct cpu_user_regs *old_regs = set_irq_regs(regs);
>  
>      irq_enter();
>  
> @@ -250,6 +251,7 @@ void do_IRQ(struct cpu_user_regs *regs, unsigned int irq)
>  
>      spin_unlock(&desc->lock);
>      irq_exit();
> +    set_irq_regs(old_regs);
>  }
>  
>  static struct irq_guest *irq_get_guest_info(struct irq_desc *desc)
> 
> -- 
> 2.43.0
> 

