Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53117606A333
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=AmWI5wJa
Received: from list by lists.xenproject.org with outflank-mailman.1545261.1720376 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1k5-0003Ik-D5; Tue, 22 Dec 2026 15:25:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545261.1720376; Tue, 22 Dec 2026 15:25:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1k5-0003Id-AA; Tue, 22 Dec 2026 15:25:33 +0000
Received: by outflank-mailman (input) for mailman id 1545261;
 Tue, 22 Dec 2026 15:25:31 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg1k3-0003IV-Fa
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:25:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg1k2-007eaO-Si
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 16:25:30 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a964f-e002-0a2a0a5209dd-0a2a450c9cf4-42
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:25:30 +0100
Received: from [74.6.134.41] (helo=sonic307-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a9669-f479-0a2a450c0019-4a068629a099-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:25:30 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 15:25:29 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID e004e0773beb0a5a0e2665b4cabd319b; 
 Tue, 22 Dec 2026 15:25:25 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797953129; bh=F5rRF1roHLgNVILcgG4H9I08/po041WDr0f4n3nKEnw=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=AmWI5wJaQz2Y5FBUuJ1I+I7nGfYTgq51FEN/FHDoFioEXuJ0FA6A8nlvmI773Qn9l78lv06bG6W
 RX8hesZREtczVp1FNM1XvDuhhbqIAyy+lpFl30I2pIC0pwb+Bq0fxr3ISB5+v1lozuZymxs6snySi
 ASYB3clzwt4F2AO3xRjkFCzcfEXWY6uVfpgVa1ee7Tgwnyn++dvysgsumHATfPQsSwnxOwsLyLh8C
 Zbn8TXh0yjSo1eA1vBRCzNzx2EXuOfCg7+g4lnuwxu0arqwe5vnj136nRL2SYwOFvV0O+sw6DELOU
 8m0rj+x8avtXjMDzuU8yh7ncXso37nzzL/tg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797953129; bh=3Auq7R4TsPWeoEwolmkcrzdYui8ZqBL0zXDRLPFgnOx=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=kygHITWhjcJWx51A2EU2r6mKoAH
 gP/XtHNzw+oVausrHYThHT0gE6ZwvE+KG766TsOjex5a69Qjv7nK2MRD07biUnX725K2ML4LBoO2L
 q6uh13noh5C3D5QfDaQi7Kwv+XpbxkD+G7y4/fLXGLAF2pLLCmJMyUvyebOSdCXd98l1hxMvrswU0
 0il4OP8TQGiSUpQoKSgSj7dXduT29LtJ7LNij7I6h/ceEnBkkBRPVccGVMyZxHVD7LApxVfInV5DW
 UZ4cRInJnXKiA7IaFIxwyhwpE/r5nGHhWHeAb28oT6bBiyfEQksGG137biX26eciRlj/CZ3xu415n
 z7SgPgQ==
X-YMail-OSG: MRrjvqYVM1mhcmULYySKCHWHy4_iCiFzQ8vreAVNN4hkDiMw6QUPrMRtgW00TFM
 eMcTX1GOXGfcssNkWFSU3EffHTlElyyGGXTx2qFsEjS39X6kDPpmI3vFFFEU4Fb7zmdLOYUmcQfn
 xw4rjQsIu68NJ5Ei6TG7sri3EKYhQ.lL5TbbCSgwHPTpUYxm2EntZQNPovU57.Xh4Mfq2MOWnB1r
 zvcn_COFchmUh_3.oU3iBuEn76UpK0k_UD1fSwReEiHmOpIaKOrpx1WO7MWVxzCMZp6hdmJeKokx
 KY0QNyA390KMg1lLXxlvrvb3ACqJPYouHE8Jk4pZ7iB0mA8czuidehFeJF28g8dWZkZrSmuFyvnG
 O1Ztf5znv5.mkPrVDE7sxetLsF_AhvsJET2NsdImDE2VU8DbitbObjeMqDOi2WmgSFbv3GN36pzd
 eDr5.2sVOeCNFIXIjv9kjEsTTNcgGZ7dj1T1vobRU5GyXIknkw1yVnqpMFw2w92_y3YsAY.1Vgo0
 Y7dZc0rfu.1PZSPsZmj.pPOZ.oyMfkJ.3csw7t2EbxqQ6S2rA4S2r2wrZs7cOyzhcxx6WIXByOOY
 tt0MXfPvyVZ9InfIrEsGCf1hmK61LZ50t3IaTv3L3ZLa1gSa4jYR7M5hAtpzuxQoGWlLqdAo6.kg
 Nn9oAv3iyXCiIOfmtUg1ypj92707f7iwfO1uMppvwaXJ.kKLJGkLpED16cMXG2ZXIeu4io.mUk_c
 znAaUIaUfykX9XCykoV2Chp28.DTLBRH8FMWe2fj4V4JSm0wE5o_A6avjnpQjRbIgvGQDmECw8s9
 ZOvRTqAi6tW9H9rfWWuPtMbRXyWuYnfYA6wXjJBmsS4NEAxz4Ol7MSGxxJwiOICFcxy7q8NQSdfv
 tkeULaEbKjUeoM.x2rn8P781OtzsettHBk6X4ienuItoIw_NBeDKPhmRDGWpVtsY7AXLO97zdHNZ
 7lh_IR_M7SjCEECGLbKHJKPZ3Hzdpv551TLjwXDi4SLn4oYwivUeJnY4tlggw0wxhsSs_fRXifnJ
 zv7W3lvrJQQZ3OAMzGNjVqrb4wAGzkYUh6bhlgj7drcVDGCYHCr3k4I8AC_KPatkZ4twJFtMHjNO
 wxin81ioUnAR08MOEX33xixaN.odhOKmgzaQR1XwlyJzKnVaKaqiYH0u8_tdTvBSDXn1Bc8IEsiV
 WTZOVd2YRhvRRo_4YGN9VTpHMUeALFK1u3NH288Z5KQbEDVQUCtb22NM8mRCp2zWbNUrtZW86q30
 3XykoPHi6rDvrSe4WqDLHTf08jqyGUTYoBw_yblqAv3WIf9nmC5FlSAsG6qnUj5DpRak.HHGTUrx
 GJnJGzDNgyzT6lYw6VawxnUAINQg6td1n0jY40y4JPuosUdvxGzozwIblDu2tNHGWStbaUrFKgLr
 0Ja0vg4Jq9FR1zeKk53YGYuwAQjHPXpulycRQwnwnkvL.CgTrmyXUPbOcLxTAx.XbCyLKQdHj2P6
 pLW0r2UsPQ48edgurHQmkGsl9.4yuk0qEiSlJ7Sgx2ugOvZSfPHZi5ISdez_9yXm1NqlXe4.6aon
 5aD2xgZ8C45VWV0L1bnoHfFugXWn1vgOKM_aBMdafeLbrx.VSJElxAbfvTHsoOpqtigMHXmsidws
 rB9u7ozbuIERdZwTd.h3UPKw1PwKeY0dOfL6.Ugfxv0Mv18O_XeOzwBf_2qDIZb3_ZpScsKxd.kx
 9QC30Cu268FvV.lGizY6f__8hvuQzHkW6q7ROL6W_83aSt6e.Gx8xYbKDP1XMWDswFtXwLbXsCrn
 4fdfWELXkMou9BKnWhUMq9A9O495k_4GrUtTv62g1YF6V2RkA3dwGcSaQG02uzJH1CTKBNMp5BLF
 HI4BSadJQVjBsLq8yLTiPo4JnXuVk0K4.q8NuklxXHqMmzfov7HcIGJPVHuormRVraMtYkWFUzos
 jNGPJdihz7MRBYm4BM3OJJKQCHYJcXvnLedayeedpUV9hpGP8csYAiLGb2Q5XnLn7ktYWieZv9CS
 XeA2Mw.WKc8vgWwt9qbU_tVe9tueGWZS2Sjs80ulJK2DyME2p2K7KxV0W_sBsaC0arj.33RDmOov
 ML.EhcBCPweJOxVIKpxjenxnTvYdQb4x1fm_vJ5Myspr6.LoITBKuoAWb50aoAiZjuRxiZL1_9vW
 zLJKBJCyrAdb1wciNUh.1wjwQkUcAFEOmnVBGrMBFF.KnZV7fnAdayVJK6j0bMqIKsmPkrMeXNzS
 CTOyfYsBT70F7jtSJZimYy2wNDfwfDqZr0A4DftVq2h8IAaUAgFiA.D4919fNmBIqzd8-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: dbe1e6b5-b911-42ef-833b-00ce8bb7bae5
Message-ID: <fece05f7-bf2e-4fe6-a0b1-0e46b9800393@aol.com>
Date: Tue, 22 Dec 2026 16:25:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 35/42] xen/riscv: move a vCPU's guest interrupt file on
 its way to the guest
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <ee4f883ece499ca810c1f0a339e2a6bbae751cea.1794562488.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <ee4f883ece499ca810c1f0a339e2a6bbae751cea.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d25034/1797953130-018C5A5B-AD13B306/0/0
X-purgate-type: clean
X-purgate-size: 1999
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> --- a/xen/arch/riscv/include/asm/intc.h
> +++ b/xen/arch/riscv/include/asm/intc.h
> @@ -70,6 +70,15 @@ struct vintc_ops {
>  
>      /* Restore vINTC state of the vCPU being switched in */
>      void (*ctxt_switch_to)(struct vcpu *n);
> +
> +    /* Move interrupts of vCPU to a different pCPU */
> +    void (*move_irqs)(struct vcpu *v);

"to a different pCPU", to me at least, implies that a respective argument
would need passing. I guess it's not so much "a different pCPU", but the
pCPU the vCPU is about to run on?

> --- a/xen/arch/riscv/intc.c
> +++ b/xen/arch/riscv/intc.c
> @@ -204,3 +204,23 @@ void vintc_ctxt_switch_to(struct vcpu *n)
>  
>      ops->ctxt_switch_to(n);
>  }
> +
> +/* Move vCPU's IRQs from one pCPU to another */
> +void arch_move_irqs(struct vcpu *v)
> +{
> +    const struct vintc_ops *ops = v->domain->arch.vintc->ops;
> +
> +    if ( ops->move_irqs )
> +        ops->move_irqs(v);
> +}
> +
> +/* Update vINTC state of @v, the vCPU about to enter the guest. */
> +void vintc_enter_guest(struct vcpu *v)
> +{
> +    const struct vintc_ops *ops = v->domain->arch.vintc->ops;
> +
> +    ASSERT(v == current);

Same question as on an earlier patch regarding the parameter naming.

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
> +    .enter_guest = imsic_migrate_vcpu,
If the .move_irqs() hook isn't used, why is it being introduced?

Jan

