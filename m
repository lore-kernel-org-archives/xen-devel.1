Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385C2606A324
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=P8WFViuA
Received: from list by lists.xenproject.org with outflank-mailman.1534558.1715875 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdqHz-0004QC-Uh; Wed, 16 Dec 2026 14:47:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534558.1715875; Wed, 16 Dec 2026 14:47:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdqHz-0004Q5-Ro; Wed, 16 Dec 2026 14:47:31 +0000
Received: by outflank-mailman (input) for mailman id 1534558;
 Wed, 16 Dec 2026 14:47:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f5290aa00072f0@swg.vates.tech>)
 id 1xdqHx-0004Pz-UO
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:47:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdqHx-004tMO-3m
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:47:29 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f5290aa00072f0@swg.vates.tech>)
 id 6b22a47b-2eae-0a2a0a5409dd-0a2a4501c624-10
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:47:29 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f5290aa00072f0@swg.vates.tech>)
 id 6b22a480-5bcc-0a2a45010019-b9ff1c229ee1-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:47:29 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27f5290aa00072f0.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 14:47:27 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 42D8F9201DA;
 Wed, 16 Dec 2026 14:47:26 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=SY4RenPsZilBF0s7SP1NIaQMmQwEOt1j7xatSX5g4nE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=P8WFViuAdNDI1jZpJosb2ZLyrJrr8BaSovEVMd2rqO4ATRVlheXncbhRW2VbyLvXILQMxu0DQ
 TTGCjQ97N889C2AYzpdyRT5feoWCQ2cGyBC5USLWt4RFYdH5dW7Jvpd7IVo/Os9rKfJkuV/Zn/4
 sBF61CemmP8ik2RR2C6y1kD6DDKF79ytJesPEaoOcOQleUtaNlm9knzI3Fbp7c9xr9vRO33Urd6
 W+lju5rrhCC/eWSSJkCt3+4NbOVIpzWDSdNJExZoAYNhYdsI48O7NbJfKzLGfx813uDM3vQsUi6
 E7K8AIUz6ZuXhvu+p8L7DIzxs7cx/5klCa2Q3PAIKYmA==
X-Zone-Loop: 6f80c3af524bdc64f4886486c3118a4835bc167cd59e
x-campaign-type: default
x-transaction-id: e147c213-fa4a-4e88-9efe-11c152e6c244
x-swg-uid: 01-e6c47c3d-030e-4517-a227-726b9ce54f84
X-Mailer: Sweego
Message-ID:
 <1797432447.8631fc262581453bbf619ec5b2062170.1a27f5290aa00072f0@vates.tech>
x-swg-bid: 1797432447.8631fc262581453bbf619ec5b2062170.1a27f5290aa00072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 28/42] xen/riscv: introduce IMSIC h/w interrupt file
 attaching to vcpu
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
In-Reply-To: <76f940e802db7ac8c4b02c3891678c3e5acb6971.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <76f940e802db7ac8c4b02c3891678c3e5acb6971.1794562488.git.oleksii.kurochko@gmail.com>
Date: Wed, 16 Dec 2026 15:47:19 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797432440; l=2801;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=+l5xa5A11rP2gXVg8Ic2SUiwo1KzV3/rm111NvQ0RO4=;
 b=xutUkMt3cdape6FU/C8tWjcNeSxUNmapUR+U3ltdkedegGH82M2baXv/h3sMhhrRMLuSSeowV
 ZVwzJXhQyocCOnpRfDbsFh0cxw9J26nBs9hCLVXFkcI5e4zTThgEQIO
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797432446486
X-purgate-ID: tlsNG-d62444/1797432449-4E15B5FD-466E793F/0/0
X-purgate-type: clean
X-purgate-size: 2801
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 204 lines skipped ... ]
> @@ -318,6 +360,8 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
>          return -ENOENT;
>      }
>  
> +    imsic_cfg.nr_eix = DIV_ROUND_UP(imsic_cfg.nr_ids + 1, 64);

Nit: do you think it is worth naming this 64 rather than hard-coding
it? Something like IMSIC_EIX_GROUP_BITS 64. If so, we wouldn't have to
specify, each time, that the EIx groups are 64-bit sized, like...

> [ ... 12 lines skipped ... ]
> +struct imsic_vsfile_data {
> +    /* Guest interrupt file to work on, i.e. the hstatus.VGEIN selecting it. */
> +    unsigned int hgei;
> +    /* Number of 64-bit EIx groups to cover, see imsic_cfg.nr_eix. */

... here.

> [ ... 3 lines skipped ... ]
> +/* The state of this hart imsic_vsfile_select() changes. */
> +struct imsic_vsfile_ctx {
> +    unsigned long hstatus;
> +    unsigned long vsiselect;
> +};
> +

So if I understand correctly, this struct is used to save/restore the
IMSIC state, right? For the moment, the only user of it is the caller of
imsic_vsfile_deselect() and imsic_vsfile_select(), which is
imsic_vsfile_local_clear(). Why don't we save the registers directly in
it? Like:

     static void imsic_vsfile_select(unsigned int hgei,
    -                                struct imsic_vsfile_ctx *ctx)
    +                                const struct imsic_vsfile_ctx *ctx)
     {
         unsigned long hstatus;

    -    ctx->vsiselect = csr_read(CSR_VSISELECT);
    -    ctx->hstatus = csr_read(CSR_HSTATUS);
    -
         hstatus = ctx->hstatus & ~HSTATUS_VGEIN;
         hstatus |= MASK_INSR(hgei, HSTATUS_VGEIN);
         csr_write(CSR_HSTATUS, hstatus);
    @@ -531,6 +528,10 @@ static void imsic_vsfile_local_clear(const struct imsic_vsfile_data *idata)
         if ( !idata->hgei )
             return;

    +    /* Save IMSIC state */
    +    ctx.hstatus = csr_read(CSR_HSTATUS);
    +    ctx.vsiselect = csr_read(CSR_VSISELECT);
    +
         /* Nothing on this pCPU is to run with the file selected meanwhile. */
         local_irq_save(flags);

    @@ -547,6 +548,10 @@ static void imsic_vsfile_local_clear(const struct imsic_vsfile_data *idata)

         imsic_vsfile_deselect(&ctx);

    +    /* Restore IMSIC state */
    +    csr_write(CSR_HSTATUS, ctx.hstatus);
    +    csr_write(CSR_VSISELECT, ctx.vsiselect);
    +
         local_irq_restore(flags);
     }

> [ ... 25 lines skipped ... ]
> +static void imsic_vsfile_local_clear(const struct imsic_vsfile_data *idata)
> +{
> +    unsigned int i;
> +    struct imsic_vsfile_ctx ctx;
> +    unsigned long flags;
> +
> +    /* We can only zero-out if we have a IMSIC VS-file */

Nit: s/a IMSIC/an IMSIC/

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

