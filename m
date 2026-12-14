Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E48606A327
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=T8d/QsqJ
Received: from list by lists.xenproject.org with outflank-mailman.1530158.1712866 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd7ka-0007L6-36; Mon, 14 Dec 2026 15:14:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530158.1712866; Mon, 14 Dec 2026 15:14:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd7kZ-0007Kz-W9; Mon, 14 Dec 2026 15:14:03 +0000
Received: by outflank-mailman (input) for mailman id 1530158;
 Mon, 14 Dec 2026 15:14:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2751e1baa000a182@swg.vates.tech>)
 id 1xd7kZ-0007Kt-9i
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:14:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd7kY-007NzI-Mi
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:14:02 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2751e1baa000a182@swg.vates.tech>)
 id 6b2007b0-bab6-0a2a0a5309dd-0a2a4508e68a-46
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:14:02 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2751e1baa000a182@swg.vates.tech>)
 id 6b2007b9-f659-0a2a45080019-b9ff1c2390c7-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:14:02 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2751e1baa000a182.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 15:13:57 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 47B5A80AC4;
 Mon, 14 Dec 2026 16:13:56 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=uPMjcWyKwvNd9rDiV24aCqYt0U8U7BZuZV4Xt/5OMr8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=T8d/QsqJ4Kr9Ga0/986YsS1T2NAlDLp/pb2SIaXGTmFbXcRiHFT8KaWWBVU5wb93UXCmIZBIH
 lXgmBlqntPsZCEZiICrSQ6Xq09mAlTsqyyEBtuKoOzpvuaUeIMteLzMsm4q5DMHiPRhA+8esYjk
 pDM/fvHeDk4Z/O7yB8ExLJ0rgRhDO3YycP9c5gsXfQOAqO/TyTljx5nqQAgtYMg0sqOoJ/Mmweb
 mF9RtS9mnttcl9Jaz85RQ7Zp1TG63PeHn2cF0wDyZcSkXQAXF36Vlx7nNb6/0qzN1WpsFGk+MFF
 VGNKHjCvrFX6yzxMV2RP8TpR7JqiIDkFxlPQ62HDBKfg==
X-Zone-Loop: 73b80188a5ebfb9aaa46e5c4286f02c96784d0ce4db3
x-campaign-type: default
x-transaction-id: ccab7ad1-d66a-435e-9670-999386c3dacf
x-swg-uid: 01-949c7c20-4c09-415f-a332-3338884c2f57
X-Mailer: Sweego
Message-ID:
 <1797261237.8631fc262581453bbf619ec5b2062170.1a2751e1baa000a182@vates.tech>
x-swg-bid: 1797261237.8631fc262581453bbf619ec5b2062170.1a2751e1baa000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 23/42] xen/riscv: set the guest's XLEN explicitly in
 hstatus.VSXL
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
In-Reply-To: <8f471a61403d58af5e0d542bcce3882810a9f527.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <8f471a61403d58af5e0d542bcce3882810a9f527.1794562488.git.oleksii.kurochko@gmail.com>
Date: Mon, 14 Dec 2026 16:13:49 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797261231; l=1640;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=pgbM+gcB4ooeD/iyYNYcR1JDf78VfxpJhW/7e1+HCg8=;
 b=mYkc8+PRWJA4M4xjAgnN6s3GLXgtyGkQtvth6kTjWU5av5Cjis5iXiyrv3Pcc5EtxgiyTqL3Y
 oDNgnhPPF3oCvX3nQoh8HlfMX127zcakip2yr7cOkLrXZrFENzCiSmw
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797261236503
X-purgate-ID: tlsNG-c1860d/1797261242-D6B4187B-D65E1720/0/0
X-purgate-type: clean
X-purgate-size: 1640
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 124 lines skipped ... ]
> +unsigned int domain_vsxl(const struct domain *d)
> +{
> +    switch ( d->type )
> +    {
> +    case DOMAIN_32BIT:
> +        return XLEN_FIELD_32;
> +
> +    case DOMAIN_64BIT:
> +        return XLEN_FIELD_64;
> +
> +    /*
> +     * No default case: -Wswitch then fails the build should a new
> +     * domain_type (a 128-bit one, in particular) be added without
> +     * updating this mapping.
> +     */
Nit: The logic of the sentence seems akward to me (but it could be due to my
level of english...) here is a more simple rewording, feel free to take
it (or not ;) ):
     * No default case, so that -Wswitch fails the build if a new
     * domain_type (e.g. a 128-bit one) is added without updating
     * this mapping.

> [ ... 77 lines skipped ... ]
> +/*
> + * Set the guest's XLEN explicitly rather than leaving it to the WARL
> + * behaviour of hstatus.VSXL.
> + */
Nit: we are not writing the hardware hstatus register here, so the word
"explicitly" may be misleading. We still rely on the WARL field; we
have only checked beforehand that the value we store will be kept once
it is written.
What about:
  /*
   * Set the guest's XLEN in the saved hstatus.VSXL. The value was checked
   * to be supported, so the WARL field keeps it once hstatus is loaded.
   */

> [ ... 88 lines skipped ... ]
> @@ -149,6 +149,8 @@ void __init noreturn start_xen(unsigned long bootcpu_id,
>  
>      init_csr_masks();
>  
> +    init_hstatus_vsxl_settable_mask();
Couldn't this be a part of init_csr_masks()?

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

