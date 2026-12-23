Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA3D606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 23:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvDN53uY
Received: from list by lists.xenproject.org with outflank-mailman.1547169.1722146 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgW60-0006Zj-4z; Wed, 23 Dec 2026 23:50:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547169.1722146; Wed, 23 Dec 2026 23:50:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgW60-0006Zc-0R; Wed, 23 Dec 2026 23:50:12 +0000
Received: by outflank-mailman (input) for mailman id 1547169;
 Wed, 23 Dec 2026 23:50:11 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xgW5z-0006ZW-JG
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 23:50:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgW5y-003dJa-DU
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 00:50:10 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2c5e1d-8faa-0a2a0a5109dd-0a2a450ce39c-12
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 00:50:10 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2c5e32-f479-0a2a450c0019-d1558035a9a7-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 00:50:10 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so9695185e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 15:50:10 -0800 (PST)
Received: from localhost ([91.117.19.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm469873885e9.2.2026.12.23.15.50.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 15:50:08 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="In-Reply-To:References:To:From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798069810; x=1798674610; darn=lists.xenproject.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oj7Me/IJZY0QEZFhek/PaVfvb6+fT19XDHI2jQpjrjg=;
        b=SvDN53uYENi1z23c/JxyWBnY/SVcZGmFEPcTqUnmHAkMqk9aG5vrKMSDkvHjqW6eXq
         /r2577U1WjMTPGDYVoX4tosJNqjP/ychxS0r5aj4qrRBeLC7gG7ESaEH3wTDeboDx8GQ
         W3qIBpMEFZXkJt9XIlNoBcIcJty4TA6+BQuBPm2jDFNwsvlLswD0DxQbwNYSHvELj8ee
         LuYp/YR4FDS5VXKqi/1Po5Fdh5YBbbNaDm32U40XdPOusuNX0JLHMeFdi5qq6yaOn0nN
         eQY/r5m3TbHz7g9ZIWOMKIUc2dqEzk9Z5v8W5Wfh5bYIHIRMNi19u2TR/1u3LMhhNcXP
         +1HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798069810; x=1798674610;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oj7Me/IJZY0QEZFhek/PaVfvb6+fT19XDHI2jQpjrjg=;
        b=TA+p6FbYiyb5vdTHLDtOxdIuy7xiwt5dwhHMC4G3iZu7H5veeKUTwJoAr7JVkPA5yp
         /E4QR5TYT2AifiqX6tM6YUOk5oNfkV7/f4lEFhCdDhyn3sECabaqqw/YAzbIVfhlngIT
         Cz+vKC5RPBTY9ya68+1mS0CIEYycz2BY9xY7ENTaovkePJbqeAMFc2/mN1VZlOCDNzW1
         /VyDpvZtfPLD9H84oOjRIRIQOJby6WOp/b1/jvQmmFgFCjeZAor5btyqXVH3VUPw2lYT
         YLRyJUoFr4K8RaOdtSGrFDyBMm3OrPtaT/KWtCaiNk9oBaPJWnIuklWXiJMDXsepRnO0
         wi1w==
X-Forwarded-Encrypted: i=1; AL+hErFOa6EDcFme8wOUIcB0pyQyjASFum965FTrpzW8QHhC3PAS2zNeQXa86SwBp5WpHHtn02ypFXWb1z8=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHZYWJXLd0kMjPJSnCaSuBri0MUp1Urx68TIi7mM0t+phJ+wvGl
	/VaFLQdXTXbAX9uh6oc075rvXnxC4CJ5tTSZl5tnWXH5vaZk6Tpfl8R0
X-Gm-Gg: AZFdTZcmzn8M9yihmXu26rfWIn+2IpIDbHFOgl0Ksj6UA9wEHclEWkJ9Ryd3LblKInj
	5TzH7+BDEP4vL3ouqrN80MP+6rvVcjoLRiqCyrtUYDqHuPXN8XbORme2oZXTmkf89taBrKCLo35
	Trn7aj8qXp84vbdPKbq+F/7F6ZN+n79xHaz5FrQdqZPkNp5RVfv7Ex9bbc8a1LRF3zC9w+/165I
	/xL5hPs4H7sdHnBDDmpLSEB6xr0X0jesBXtyfcljJPC7Iq9FHEQgDJZtF+4tekwiRn1UTaNVMOx
	Hr2RwpoWBjLYIOHvGU4WsJ6Jw46Gihnhjw4xo+QPNc4+70uMJrP7X2dvaGEHYLs+pJ6rvQiYM16
	ty0tRFcpaJdfIjZ4hQbonLZI4uxZxcsLky5xwa+EkUc27GlR6v+nXyLQC4wvhf5fg7+UqZuTDL/
	eiX3VMGecJhLySj6dqBOaJ0HWr8+pBAa72K7LUQBzR2PCqGJlNgEU2DCf25nY/w1Vvc2/gr0toV
	KvsNGLjDQImxbgY8kJXi0TnYUqaLPG/o5Ol9cEZv/OxXrZuynWe2aAYdFz+FK7qRxmVgP2/eYpg
	DVdvq3/ItsQsLGPsLdBt9OiYByuHFwVSx0iCJwKiegbKYfbGTA==
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr130248485e9.1.1798069809754;
        Wed, 23 Dec 2026 15:50:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 00:50:03 +0100
Message-Id: <DNSIJSJWK2SF.363DRHRLZLPCW@gmail.com>
Cc: "Stefano Stabellini" <sstabellini@kernel.org>, "Julien Grall"
 <julien@xen.org>, "Bertrand Marquis" <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, "Volodymyr Babchuk"
 <Volodymyr_Babchuk@epam.com>, "Andrew Cooper" <andrew.cooper3@citrix.com>,
 "Anthony PERARD" <anthony.perard@vates.tech>, "Jan Beulich"
 <jan@xenproject.org>, =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Subject: Re: [PATCH] xen/arm: do not allocate affinity masks for local IRQs
From: =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
To: "Mykola Kvach" <Mykola_Kvach@epam.com>, "xen-devel@lists.xenproject.org"
 <xen-devel@lists.xenproject.org>
X-Mailer: aerc 0.22.1
References: <20261223212157.957204-1-mykola_kvach@epam.com>
In-Reply-To: <20261223212157.957204-1-mykola_kvach@epam.com>
X-purgate-ID: tlsNG-d25034/1798069810-01CC3A5B-813FAFF6/0/0
X-purgate-type: clean
X-purgate-size: 2771
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On Wed Dec 23, 2026 at 10:22 PM CET, Mykola Kvach wrote:
[...]
> @@ -530,10 +531,8 @@ int setup_irq(unsigned int irq, unsigned int irqflag=
s, struct irqaction *new)
>      if ( disabled )
>      {
>          gic_route_irq_to_xen(desc, GIC_PRI_IRQ);
> -        /* It's fine to use smp_processor_id() because:
> -         * For SGI and PPI: irq_desc is banked
> -         * For SPI: we don't care for now which CPU will receive the
> -         * interrupt
> +        /*
> +         * For now, route shared interrupts to the current CPU.
>           * TODO: Handle case where SPI is setup on different CPU than
>           * the targeted CPU and the priority.
>           */

Nit: irq_set_affinity() is still called for every IRQ here. I would
mention that it is a no-op for SGIs and PPIs.

Maybe also add ASSERT(irq >=3D NR_LOCAL_IRQS) in balance_irq()? It's the
only reader of desc->affinity on Arm, and it now relies on never being
called for a local IRQ.

> diff --git a/xen/common/irq.c b/xen/common/irq.c
> index b76bbb6143..c38789488a 100644
> --- a/xen/common/irq.c
> +++ b/xen/common/irq.c
> @@ -16,32 +16,46 @@ const hw_irq_controller no_irq_type =3D {
>  #endif
>  };
> =20
> -int init_one_irq_desc(struct irq_desc *desc)
> +static int init_one_irq_desc_common(struct irq_desc *desc, bool alloc_af=
finity)
>  {
>      int err;
> =20
>      if (irq_desc_initialized(desc))
>          return 0;
> =20
> -    if ( !alloc_cpumask_var(&desc->affinity) )
> -        return -ENOMEM;
> +    if ( alloc_affinity )
> +    {
> +        if ( !alloc_cpumask_var(&desc->affinity) )
> +            return -ENOMEM;
> +        cpumask_setall(desc->affinity);
> +    }
> =20
>      desc->status =3D IRQ_DISABLED;
>      desc->handler =3D &no_irq_type;
>      spin_lock_init(&desc->lock);
> -    cpumask_setall(desc->affinity);
>      INIT_LIST_HEAD(&desc->rl_link);
> =20
>      err =3D arch_init_one_irq_desc(desc);
>      if ( err )
>      {
> -        free_cpumask_var(desc->affinity);
> +        if ( alloc_affinity )
> +            free_cpumask_var(desc->affinity);
>          desc->handler =3D NULL;
>      }
> =20
>      return err;
>  }
> =20
> +int init_one_irq_desc(struct irq_desc *desc)
> +{
> +    return init_one_irq_desc_common(desc, true);
> +}
> +
> +int init_one_irq_desc_no_affinity(struct irq_desc *desc)
> +{
> +    return init_one_irq_desc_common(desc, false);
> +}
> +

Not a blocker, but this is only called from Arm, so it's unreachable code o=
n
other architectures (MISRA C Rule 2.1, currently deviated). I would expose
init_one_irq_desc_common() and make both wrappers static inline in
xen/irq.h.

The rest looks good to me.

Best regards,
Gabriel

