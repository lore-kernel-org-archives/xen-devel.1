Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55674606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=hHgknnWL
Received: from list by lists.xenproject.org with outflank-mailman.1530271.1712938 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8rY-0004Lu-Hb; Mon, 14 Dec 2026 16:25:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530271.1712938; Mon, 14 Dec 2026 16:25:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8rY-0004Ln-F5; Mon, 14 Dec 2026 16:25:20 +0000
Received: by outflank-mailman (input) for mailman id 1530271;
 Mon, 14 Dec 2026 16:25:19 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2755f63cd000a182@swg.vates.tech>)
 id 1xd8rX-0004Lg-8r
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:25:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd8rW-00Fkeh-EN
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:25:18 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2755f63cd000a182@swg.vates.tech>)
 id 6b20186c-2eae-0a2a0a5409dd-0a2a450c9e16-2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:25:18 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2755f63cd000a182@swg.vates.tech>)
 id 6b20186e-f479-0a2a450c0019-b9ff1c23ae8b-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:25:18 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2755f63cd000a182.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 16:25:15 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 8D4DE835A7;
 Mon, 14 Dec 2026 17:25:14 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=UJn4Y96GJ5nER8F2j3w0cx/vTLPFFLZ4tTDgA06Su1M=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=hHgknnWLrKlVaIfksdAatZF74ONm1ErGL+w7211q7oyoMzFRCpSSV3BL7TGNSkmsq60VQdkJZ
 ripOkYi+Lh33A2gYWodoAJXJqlwLPWBB1aCcZqSddIwyPDxeogmaqGmAR35gOncpSfZl1XqBGml
 gHYknjMII2K+Swa6+3xduXJyhafN/FSlOpl39g/Uhs2WmdARwbrD6umztrMmRew5xsjNjPKVCqj
 K2z6jXBthr+7zaQsqbR9kId+VFPr0u3CeI+J8aCJdTrRV2qXcu6rmY8EXZeXaeUzFZZ+0wIsjwm
 CSJYT1f+UbOUvbTFjxZiH6aSl0z+yfFfnzRAmzbH45bg==
X-Zone-Loop: b7d111eb017f264f9d17b8a20db9def79b07db8a22dd
x-campaign-type: default
x-transaction-id: c5781f97-8dd5-436f-b28a-94ad0ef24674
x-swg-uid: 01-f6889d3d-87cb-41cf-af62-7c814c525ac1
X-Mailer: Sweego
Message-ID:
 <1797265515.8631fc262581453bbf619ec5b2062170.1a2755f63cd000a182@vates.tech>
x-swg-bid: 1797265515.8631fc262581453bbf619ec5b2062170.1a2755f63cd000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 27/42] xen/riscv: introduce
 vaplic_reconfigure_target()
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
In-Reply-To: <568802d1085d3c0afe047d9a4b14a7d632557dd4.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <568802d1085d3c0afe047d9a4b14a7d632557dd4.1794562488.git.oleksii.kurochko@gmail.com>
Date: Mon, 14 Dec 2026 17:25:07 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797265509; l=4109;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=0ABno/0yQ3kwPyIs03dP2SXNWZWie1BbmecldxFmUg8=;
 b=QiDyY+AaUjFVfISworLj8pYW4R0S5lSzOoH/cWgV2AI0aggdezKKEkntnPPTFMh427xKNwPJa
 yZZJb0Vuo7FDYIn+gy+hFL3Yppihb95z6FaKHNXyhX58kC3C1cAf9MN
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797265514788
X-purgate-ID: tlsNG-d25034/1797265518-00ECAA5B-8F0C74AC/0/0
X-purgate-type: clean
X-purgate-size: 4109
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 81 lines skipped ... ]
> --- a/xen/arch/riscv/aplic.c
> +++ b/xen/arch/riscv/aplic.c
> @@ -129,7 +129,11 @@ static unsigned long aplic_hart_index(unsigned int cpu)
>  /*
>   * v->processor can't be used here: during a migration it names the new pCPU
>   * before the interrupt file is moved there. The caller has to hold
> - * vsfile_lock until the result is written to the h/w.
> + * vsfile_lock, so that the guest file id and the pCPU owning it are read as
> + * a consistent pair. A value may still be built from the old file just
> + * before a migration publishes the new one, so whoever publishes a new file
> + * has to call vaplic_reconfigure_target() afterwards, to rewrite every
> + * source targeting the vCPU.
>   */

Nit: I found this hard to follow, especially with the word "publishes"
isn't defined anywhere. What about:

 * The caller has to hold vsfile_lock so that guest_file_id and
 * vsfile_cpu are read as a consistent pair. The lock doesn't keep the
 * result fresh because value built just before a migration updates the
 * pair still targets the old file. Therefore, The migration code must
 * call vaplic_reconfigure_target() after updating the pair, to rewrite
 * every source targeting the vCPU.

> [ ... 43 lines skipped ... ]
> +/* Decode the target vCPU from a TARGET snapshot (NULL if none). */
> +static struct vcpu *vaplic_target_decode_vcpu(const struct domain *d,
> +                                              uint32_t target)
> +{
> +    unsigned int hart_idx = MASK_EXTR(target, APLIC_TARGET_HART_IDX);
> +
> +    /*
> +     * Skip a source whose EIID is 0: interrupt identity 0 is never valid at
> +     * an IMSIC, so such a source delivers nothing and needs no retargeting.
> +     * The AIA spec leaves target[] UNSPECIFIED after reset, but the vAPLIC
> +     * state is zero-initialized, so this also covers every source the guest
> +     * hasn't programmed yet, which would otherwise decode as targeting vCPU0
> +     * (hart index 0) and have its h/w TARGET register needlessly rewritten
> +     * on every vCPU0 migration.
> +     * The hart index range check is only a guard: the write path refuses to
> +     * record values with an out-of-range hart index.
> +     */
> +    if ( !(target & APLIC_TARGET_EIID) || hart_idx >= d->max_vcpus )
> +        return NULL;
> +
> +    return d->vcpu[hart_idx];

hart_idx comes from a guest-written target[], might be better to use array_index_nospec(), as
vaplic_target_write() does.

> +}
> +
> +void vaplic_reconfigure_target(const struct vcpu *v)
> +{
> +    struct domain *d = v->domain;
> +    struct vaplic *vaplic = to_vaplic(d);
> +    struct vimsic_state *vimsic_state = v->arch.vimsic_state;
> +    unsigned int irqn;
> +
> +    bitmap_for_each ( irqn, d->arch.vintc->hw_irqs, d->arch.vintc->nr_virqs )
> +    {
> +        struct vaplic_source *src = &vaplic->regs.sources[irqn];
> +        unsigned long flags;
> +        uint32_t target;
> +
> +        /* APLIC interrupt sources start from 1, there is no source 0. */
> +        if ( !irqn )
> +            continue;
> +
> +        spin_lock_irqsave(&src->lock, flags);
> +
> +        target = read_atomic(&src->target);
> +
> +        if ( vaplic_target_decode_vcpu(d, target) == v )
> +        {
> +            /*
> +             * IRQs are already off under src->lock so no need for *_irqsave
> +             * here.
> +             */
> +            read_lock(&vimsic_state->vsfile_lock);
> +            aplic_hw_write_reg(offsetof(struct aplic_regs, target[irqn - 1]),
> +                               aplic_msi_target_gen(v, target));
> +            read_unlock(&vimsic_state->vsfile_lock);
> +        }
> +
> +        spin_unlock_irqrestore(&src->lock, flags);
> +    }
> +}
> +
>  static uint32_t generate_auth_mask(const struct domain *currd,
>                                     unsigned int word_idx)
>  {
With these fixed:

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

