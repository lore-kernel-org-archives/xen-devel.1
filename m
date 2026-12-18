Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A20606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=dMwJ7Fcw
Received: from list by lists.xenproject.org with outflank-mailman.1539926.1717915 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeVRx-0000kl-9p; Fri, 18 Dec 2026 10:44:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539926.1717915; Fri, 18 Dec 2026 10:44:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeVRx-0000ke-5O; Fri, 18 Dec 2026 10:44:33 +0000
Received: by outflank-mailman (input) for mailman id 1539926;
 Fri, 18 Dec 2026 10:44:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a288c0ccc5000ddb7@swg.vates.tech>)
 id 1xeVRv-0000kY-1m
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 10:44:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeVRu-00AhkI-EU
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 11:44:30 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a288c0ccc5000ddb7@swg.vates.tech>)
 id 6b250e8e-bab6-0a2a0a5309dd-0a2a4509e168-0
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:44:30 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a288c0ccc5000ddb7@swg.vates.tech>)
 id 6b250e8d-be1a-0a2a45090019-b9ff1c22b06b-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:44:30 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a288c0ccc5000ddb7.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 10:44:26 +0000
Received: from [172.20.10.2] (83.249.130.77.rev.sfr.net [77.130.249.83])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 177EC9201DA;
 Fri, 18 Dec 2026 10:44:25 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=joUbjSKzc0MlAkut64ix65cRCMKqz6PpoJb6wLqR0+s=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=dMwJ7FcwqagqPm9C5vgWBvx34WuVUFw4qepQFWs3XhbqJidZnmPcEUrjx1cePoBpLxLXy94fU
 rdCbK3KXwtvecjmf5TcT80N8Ibg597G7+XGx1/vE3pMPZFiGcj3tUBlualqiT9ve07ne5S3wSbN
 LdrCFKBeV0cLfWdeK7/S4BTXD/6elOzxhpBTm+DI+kWUxtZKuKH3iLcsFAeRSamxp/s4vKi8i64
 Fvtci5myl/WBG4/r0+TH95NI1NuAdYagDPwwO+D6x9NVaAfD8iGcnk6gIplxEuzITIfFKMY76OF
 LU40MHSXSFxs+oE6Uceg+efOoJTJjuh7xyeR6Cmr7MFg==
X-Zone-Loop: e1aa6e477c6e17c394735f74a33b0140abf88a36e62c
x-campaign-type: default
x-transaction-id: 12309e78-3efb-41c4-9763-e7351fe4178e
x-swg-uid: 01-522e8ef5-2480-43df-b7d9-8334af9136bf
X-Mailer: Sweego
Message-ID:
 <1797590666.8631fc262581453bbf619ec5b2062170.1a288c0ccc5000ddb7@vates.tech>
x-swg-bid: 1797590666.8631fc262581453bbf619ec5b2062170.1a288c0ccc5000ddb7
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 33/42] xen/riscv: save and clear the old IMSIC
 VS-file on vCPU migration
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
In-Reply-To: <11f506187b5771d2a498c3ed5bc97a9221f5259e.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <11f506187b5771d2a498c3ed5bc97a9221f5259e.1794562488.git.oleksii.kurochko@gmail.com>
Date: Fri, 18 Dec 2026 11:44:17 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590659; l=2422;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=K/cgFRg7QACsSGsQT6dW+Z/K/jIsUtj6E/JWBFna4yM=;
 b=GQREDu3tyPx33nrxKbGd/Lw6FJ3hCG8D0MB7nywAxpzF4rFz3VFhqruScfO/a1Rrh79dnGMku
 UW6LnZMknKQChpy0mfg/4xAsneRDwxoHz/Eo8j98Pf/bmqXq05TQ3m6
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797590665513
X-purgate-ID: tlsNG-bad1c0/1797590670-BD8C1034-E8026B2A/0/0
X-purgate-type: clean
X-purgate-size: 2422
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> When a vCPU migrates to another pCPU, its guest interrupt file has to
> move as well: the eidelivery, eithreshold and eip/eie state of the old
> IMSIC VS-file has to be carried over to the newly acquired one.

Reading the name of the previous patch, "xen/riscv: remap interrupts to
new IMSIC VS-file", I would expect this to belong to it, no?

IMO, if you want to keep the patches organized that way, I would rename
the previous patch to "xen/riscv: retarget interrupt producers to new
IMSIC VS-file".

> [ ... 104 lines skipped ... ]
> diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
> index 690a83fd68..c705b287c7 100644
> --- a/xen/arch/riscv/imsic.c
> +++ b/xen/arch/riscv/imsic.c
> @@ -58,6 +58,28 @@ static unsigned int __ro_after_init guest_num_msis;
>   */
>  #define GUEST_IMSIC_MAX_MSIS 255U
>  
> +/*
> + * The interrupt identities an IMSIC interrupt file provides are 0 (which is
> + * never valid, but still occupies a bit) up to IMSIC_MAX_ID inclusive, so
> + * IMSIC_MAX_ID + 1 bits have to be covered.
> + *
> + * Each EIx group covers 64 identities, matching the memory-resident interrupt
> + * file (MRIF) layout from the AIA spec, where pending and enable bits are
> + * stored as pairs of 64-bit doublewords.
> + */
> +#define IMSIC_MAX_EIX DIV_ROUND_UP(IMSIC_MAX_ID + 1, 64)

This could use the new macro instead of hardcoding 64, as I suggested
in the previous patch.

> [ ... 32 lines skipped ... ]
> +/* Swap a whole 64-bit EIx group (see imsic_eix_check()). */

Nit: I don't think mentioning imsic_eix_check() adds any value here.

> +static uint64_t imsic_eix_swap64(unsigned int ireg, uint64_t val)

Btw, do we really need to specify 64 for each of these helpers? I don't
think the EIx group length could change, and I don't see any use of a
different group length in the current code.

> [ ... 36 lines skipped ... ]
> +static void
> +imsic_vsfile_local_read_clear(const struct imsic_vsfile_data *idata)

Nit(style): keep return type and name on one line, break after ( instead.

> [ ... 9 lines skipped ... ]
> +    /*
> +     * No atomic accessors are needed to store the values into the MRIF here,
> +     * as imsic_vsfile_move() always passes it a pointer to a temporary MRIF
> +     * on the stack.
> +     */
> +

As agreed on v3, please drop the blank line.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

