Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6687F606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXIQHVHe
Received: from list by lists.xenproject.org with outflank-mailman.1544541.1719757 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfkcj-0000dP-Fj; Mon, 21 Dec 2026 21:08:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544541.1719757; Mon, 21 Dec 2026 21:08:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfkcj-0000dI-Cz; Mon, 21 Dec 2026 21:08:49 +0000
Received: by outflank-mailman (input) for mailman id 1544541;
 Mon, 21 Dec 2026 21:08:47 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xfkch-0000dC-GV
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 21:08:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfkcg-002yR6-Ob
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 22:08:46 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b29953c-8faa-0a2a0a5109dd-0a2a4506a982-34
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 22:08:46 +0100
Received: from [209.85.221.49] (helo=mail-wr1-f49.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b29955e-195a-0a2a45060019-d155dd31d978-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 22:08:46 +0100
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4ef97ca265dso30372f8f.3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 13:08:46 -0800 (PST)
Received: from localhost ([139.47.60.222]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm14580471f8f.58.2026.12.21.13.08.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 13:08:45 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797887326; x=1798492126; darn=lists.xenproject.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iS1Td4YHu6kRK9/rqJ/c0WOxTOGTJ1mxyg8ZfcdzZrM=;
        b=lXIQHVHe6ZgbwSJc9BS1LGfwIpxNP4onZSDyzTW9lNg/5XE//Cn15cV4byyXpJCX/f
         b70/qjjZVymCbiUh9qYEXmPz0xOt0nM8MiXl5/BvYlF2m23grbAHiWkCcPbWd16G+T6r
         pD2iFlHlIER1d1xr9DAI7bkkTQjKWy5DHyE+cLsn5cLXxwSmIfv4LxHLYD0CD0Vq5AeA
         KtmAHPIhD70BS0XSuxBBoygn60jUzqaQxbmh31OHO5B+NdTkBghyoe/8ZItBTxvvITTi
         JnplFGfVLMTYB+xEdWa2g3MWaXYzxwFqkudLrJBVl//dEW/4A/qH7+ss4cYqiUvdLj19
         V5fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887326; x=1798492126;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iS1Td4YHu6kRK9/rqJ/c0WOxTOGTJ1mxyg8ZfcdzZrM=;
        b=UHHM2k/MVzLsSdfk3kn85kidPhxiE/c+mkL9de12WypNTdJrVZeQZO0gTaFXf2pzlS
         NoseKicQJlmNBliwz1KpTQ8ZmbSBdp/D6jeNDIm3ZsDN6bz0H9v67o/VkdjDqYOtpt5A
         BD8aVjnu0dL5WLeE5qLlsYsfsrdbI69Kr/sEiHkn8YTEULvrWSp69rvbZESTYrNyXjiR
         8uL4KEwPVkCMITSIxbwNkh/mokacRifEZgQ2cYQbxojAFGxdICZWWa2Q+5WSy8LAUTXf
         PtXmionbdz8+A/WBv2+lPVoVDvVhzbfx0oYYbZY1bubJHVD2oioMDpIMmMbkSQagkRHv
         ZHpA==
X-Forwarded-Encrypted: i=1; AL+hErGick9xJCZFVVYwkboX3Inx4qdT3mHPtc0ylWGCq7i86UCXytCQFW+L0AAqdl1G8Dv9n/yRCoPizGs=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGsNgCrr4x/rQBTBNmJ8YFWOAZPXNuBV2xK9gMlczlAqY2nJAii
	NJRjFRLQvoG80Zf7M8uMgZ3oCU+kKurwsC6yLNYDWvNpSfPGEFkI9EyK
X-Gm-Gg: AZFdTZeXcf23QRqr6ljYVTGDZylNUs37WFVXTKQsZHTrqsX1Plrdx0ihufixos7iQ3S
	5IlnDeHSS25JV7ctpqlO8BkNK3WMCBmZcigiRUUhYXY0jYlYK/OgehMxOzRI8oV1SOwS6detpmD
	9SJcXgWBf7FV47Iap6NcUNY5VHz6I+ul/Vl4bIb+CAf78cnV+GgGyTYikFP2T/wx6+n5EJJ0a4H
	YIQig2IbcYctW+MHy6XDyCAKn88+l0+TqNFkTIZrxEEyipHSlVGDhdIzjyN/nELAyumFUlwbyaU
	QeSRcBe4cWfc3Ggnl5qMB3LvZLjNKoNgFh99EZPRZiua5zM27JTuBpkpXG38JjzxAwQ4t+hUfmx
	YqBQlNwDhlMcwDuD67IFff8mhuWzodbAOghD/tMil32zCe24rKrHWh7ggM6WfW6G7n7M6y9gB3x
	dnF12APg1sUSX2WBqyiwzMttz6BOwwX7NikMo1ksJa/Ov6TFDCV9clPWZUTmz27GmMeCjShIO5H
	3/bj4vTOhwkLmWavPQBagg9WgORIp+HlHAQWTYdY5c+touiZKBAktauKmpgu7RI0euecDEbg3Wl
	WrAqbmOgLaEmrfELoYmWPgKnCmirBy9cB2V/NS9qnq7Oi/tjt1QDTF3b6ZWbMUIm+T3cD0np
X-Received: by 2002:a05:6000:4b14:b0:4ef:f126:d01f with SMTP id ffacd0b85a97d-4eff126d307mr5208974f8f.50.1797887326024;
        Mon, 21 Dec 2026 13:08:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 22:08:44 +0100
Message-Id: <DNQPV6GZLQ4V.2XMG40JV0HER6@gmail.com>
Cc: "Stefano Stabellini" <sstabellini@kernel.org>, "Julien Grall"
 <julien@xen.org>, "Bertrand Marquis" <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, "Volodymyr Babchuk"
 <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 2/3] xen/arm: gic: protect desc->affinity with GIC lock
 in irq_set_affinity()
From: =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
To: "Mykola Kvach" <Mykola_Kvach@epam.com>, "xen-devel@lists.xenproject.org"
 <xen-devel@lists.xenproject.org>
X-Mailer: aerc 0.22.1
References: <20261221124603.131497-1-mykola_kvach@epam.com>
 <20261221124603.131497-3-mykola_kvach@epam.com>
In-Reply-To: <20261221124603.131497-3-mykola_kvach@epam.com>
X-purgate-ID: tlsNG-16d1c6/1797887326-F460277B-5A4E5D91/0/0
X-purgate-type: clean
X-purgate-size: 1766
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On Mon Dec 21, 2026 at 1:46 PM CET, Mykola Kvach wrote:
[...]
> diff --git a/xen/arch/arm/gic-vgic.c b/xen/arch/arm/gic-vgic.c
> index 86cc02d787..e6af287a63 100644
> --- a/xen/arch/arm/gic-vgic.c
> +++ b/xen/arch/arm/gic-vgic.c
> @@ -232,9 +232,7 @@ static void gic_update_one_lr(struct vcpu *v, int i)
>              if ( test_bit(GIC_IRQ_GUEST_MIGRATING, &p->status) )
>              {
>                  struct vcpu *v_target =3D vgic_get_target_vcpu(v, irq);
> -                spin_lock(&p->desc->lock);
>                  irq_set_affinity(p->desc, cpumask_of(v_target->processor=
));
> -                spin_unlock(&p->desc->lock);
>                  clear_bit(GIC_IRQ_GUEST_MIGRATING, &p->status);
>              }
>          } =20

The locking changes look sensible to me. However, I have a question
regarding the deferred migration path.

When the interrupt is still in an LR, vgic_migrate_irq() sets
GIC_IRQ_GUEST_MIGRATING and releases old->arch.vgic.lock before the
caller updates rank->vcpu[offset].

Could gic_update_one_lr() run in between, observe the old target vCPU,
program the physical affinity accordingly and clear
GIC_IRQ_GUEST_MIGRATING before the new target is published? If so,
subsequent interrupts would still be delivered to the new vCPU, as
vgic_inject_irq() reads the updated rank->vcpu, but the physical
affinity would keep pointing to the old pCPU until something else
updates it.

AFAICT, the GIC lock serializes the affinity updates, but does not
prevent this interleaving.

Am I missing some synchronization here? This appears to be
pre-existing, so it can be addressed separately.

Reviewed-by: Gabriel Quint=C3=A1ns Souto <gabi.qs.mail@gmail.com>

Best regards,
Gabriel

