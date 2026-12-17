Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9233A606A329
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=pZlrP09I
Received: from list by lists.xenproject.org with outflank-mailman.1536905.1716699 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe910-0006yV-Gj; Thu, 17 Dec 2026 10:47:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536905.1716699; Thu, 17 Dec 2026 10:47:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe910-0006yO-Dx; Thu, 17 Dec 2026 10:47:14 +0000
Received: by outflank-mailman (input) for mailman id 1536905;
 Thu, 17 Dec 2026 10:47:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2839cdda1000b29b@swg.vates.tech>)
 id 1xe90y-0006yC-EL
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 10:47:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe90x-005sBg-C8
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 11:47:11 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2839cdda1000b29b@swg.vates.tech>)
 id 6b23bda8-bab6-0a2a0a5309dd-0a2a450ae28c-32
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 11:47:11 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2839cdda1000b29b@swg.vates.tech>)
 id 6b23bdae-f2d2-0a2a450a0019-b9ff1c12917f-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 11:47:11 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2839cdda1000b29b.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 10:47:05 +0000
Received: from [100.68.94.6] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 87BB692022D;
 Thu, 17 Dec 2026 10:47:04 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=Li5mccJSe4plAsP08BVbzjJrEkmSYurkup4smyPqDpE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=pZlrP09IX2O6fybUXUzh5br2dqDaemxtkmMWmi11lOgNQiyXSvz0j6PeXeY3bw1zmkKuEMVHB
 PAYqFA6dDtqQbm9CdAoPQm5d4QhblcYXFEejwUmp7DXgMfJHUW9xzKNp2RUdr4UqxOBIcmAASEs
 HHbzSaXlCjy7lxHwKTVPQ/hlBRJ/YaXJoofmFbrT4mqR/j7Sq9Buk8uflSTW4Cj2Uz38Fwi1Sxu
 yc7xHlBkMrNW8rOTrklG5GFbrAtgmOXGoCbc9T0azOaumINOmg8k7C9rUthSrh17W2tSDLRcGZ/
 32skP2LOLo8F2NGsjqCpKUtv3W+ZbkxWLeNLbiFLDsog==
X-Zone-Loop: 0103b9f431d89a746db6256e59b61975bf22308f6300
x-campaign-type: default
x-transaction-id: e952c39e-0039-44f6-9ecc-60cae059f393
x-swg-uid: 01-28675ba8-e55e-4846-849e-2e8805020e4d
X-Mailer: Sweego
Message-ID:
 <1797504425.8631fc262581453bbf619ec5b2062170.1a2839cdda1000b29b@vates.tech>
x-swg-bid: 1797504425.8631fc262581453bbf619ec5b2062170.1a2839cdda1000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 30/42] xen/riscv: implement APLIC-IMSIC-hart sync
 barrier for vCPU migration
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
In-Reply-To: <2a550952791c51f2f895e954da6f280a42d13cbe.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <2a550952791c51f2f895e954da6f280a42d13cbe.1794562488.git.oleksii.kurochko@gmail.com>
Date: Thu, 17 Dec 2026 11:46:57 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504419; l=4988;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=hDccY2h43ZvzMWj0YBrf4ISdd34T8kLWX66as6tkTA0=;
 b=vYVYV7/id3Sp+N9R/RUb28uQws3d3W/0spr/BBtnqQ3Nyo5CvQmwdQZcw7oIIdsW7z4eb1jZX
 HJ2IBxH0KlvBolCf/PEzI2FvomoQKqcAQGwf/lHKaw+GZgmCgTvgOmy
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797504424785
X-purgate-ID: tlsNG-4011c0/1797504431-589C9CFC-8599A827/0/0
X-purgate-type: clean
X-purgate-size: 4988
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 88 lines skipped ... ]
> @@ -185,6 +187,37 @@ void aplic_hw_write_reg(unsigned int offset, uint32_t value)
>      spin_unlock_irqrestore(&aplic.lock, flags);
>  }
>  
> +/*
> + * As needed, synchronize with all IOMMUs and APLICs to ensure that no
> + * straggler MSIs will arrive at the old interrupt file after this step.
> + */
> +void aplic_genmsi_barrier(void)
> +{
> +    const struct imsic_config *imsic = imsic_get_config();
> +    unsigned int cpu = smp_processor_id();
> +    unsigned long flags;
> +    uint32_t val;
> +
> +    /*
> +     * imsic_sync_id() is nr_ids, which imsic_parse_node() limits to
> +     * IMSIC_MAX_ID, so it always fits into the EIID field.
> +     */
> +    BUILD_BUG_ON(IMSIC_MAX_ID > MASK_EXTR(~0U, APLIC_TARGET_EIID));

I'm not sure this BUILD_BUG_ON() check belongs in this function. Why
didn't we put it directly in imsic_parse_node()?

> [ ... 30 lines skipped ... ]
> +    /*
> +     * Xen drives the APLIC in MSI delivery mode only, mapping each source 1:1
> +     * to an interrupt identity of its own IMSIC interrupt file: source i is
> +     * given EIID i (see aplic_set_irq_affinity()). Hence only the sources
> +     * numbered up to imsic_nr_free_ids() can be used: the identities above

Nit: s/numbered up to imsic_nr_free_ids()/1..imsic_nr_free_ids()/

> [ ... 53 lines skipped ... ]
> +static bool imsic_local_is_pending(unsigned int id)
> +{
> +    unsigned int isel =
> +        (id / BITS_PER_LONG) * (BITS_PER_LONG / IMSIC_EIPx_BITS) + IMSIC_EIP0;

I just saw you also use this computation in imsic_local_eix_update() to
access the eix registers. Why don't we add a common helper giving the
iselect value i.e. addr of the eix register based on the id? Something like:

    +/*
    + * Get the *iselect value of the eip (@pend set) or eie register holding the
    + * bit of interrupt identity @id.
    + */
    +static inline int imsic_get_isel(unsigned int id, bool pend)
    +{
    +    unsigned int isel;
    +    isel = id / __riscv_xlen;
    +    isel *= __riscv_xlen / IMSIC_EIPx_BITS;
    +    isel += pend ? IMSIC_EIP0 : IMSIC_EIE0;
    +
    +    return isel;
    +}
    +
     static void imsic_local_eix_update(unsigned long base_id, unsigned long num_id,
                                        bool pend, bool val)
     {
    @@ -157,10 +171,7 @@ static void imsic_local_eix_update(unsigned long base_id, unsigned long num_id,
             unsigned long start_id = id & (__riscv_xlen - 1);
             unsigned long chunk = __riscv_xlen - start_id;
             unsigned long count = min(last_id - id, chunk);
    -
    -        isel = id / __riscv_xlen;
    -        isel *= __riscv_xlen / IMSIC_EIPx_BITS;
    -        isel += pend ? IMSIC_EIP0 : IMSIC_EIE0;
    +        isel = imsic_get_isel(id, pend);

             ireg = GENMASK(start_id + count - 1, start_id);

    @@ -228,8 +239,7 @@ void imsic_irq_disable(unsigned int irq)

     static bool imsic_local_is_pending(unsigned int id)
     {
    -    unsigned int isel =
    -        (id / BITS_PER_LONG) * (BITS_PER_LONG / IMSIC_EIPx_BITS) + IMSIC_EIP0;
    +    unsigned int isel = imsic_get_isel(id, true);
         unsigned long bit = BIT(id % BITS_PER_LONG, UL);

> [ ... 12 lines skipped ... ]
> +/*
> + * Ensure that all the MSIs the APLIC has already generated for the hart this
> + * runs on have really reached the hart's IMSIC.
> + *
> + * The barrier is the one described by the AIA specification in
> + * "Synchronizing interactions between a hart and the APLIC": ask the APLIC to
> + * send an MSI to the hart itself and wait until it shows up as pending in the
> + * hart's own interrupt file. As it says nothing about MSIs on their way to
> + * any other hart, it has to be executed by the pCPU owning the interrupt file
> + * the MSIs were being sent to.

Nit: maybe it would be worth adding that we are targeting HS-files, as
you describe in the commit message.

> [ ... 1 lines skipped ... ]
> +static void __maybe_unused imsic_aplic_sync(void *unused)
> +{
> +    imsic_local_eix_update(imsic_sync_id(&imsic_cfg), 1, true, false);
> +
> +    /*
> +     * For FENCE, a CSR write counts as device output, which neither
> +     * spin_lock() nor writel() in aplic_genmsi_barrier() orders before the
> +     * write to genmsi: should the IMSIC see the clear after the extempore
> +     * MSI, the loop below would never end.

Nit: it would be better to first explain what would break without the
fence:

    /*
     * The clear above must reach the IMSIC before the extempore MSI sets the
     * bit again, otherwise the bit stays clear and the loop below never ends.
     * FENCE treats a CSR write as device output (O), which neither
     * spin_lock() nor the "fence w,o" of writel() in aplic_genmsi_barrier()
     * orders before the write to genmsi.
     */

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

