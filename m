Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D526606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Oz2KJdmw
Received: from list by lists.xenproject.org with outflank-mailman.1540205.1717994 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeXnS-0000AD-8C; Fri, 18 Dec 2026 13:14:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540205.1717994; Fri, 18 Dec 2026 13:14:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeXnS-0000A3-5i; Fri, 18 Dec 2026 13:14:54 +0000
Received: by outflank-mailman (input) for mailman id 1540205;
 Fri, 18 Dec 2026 13:14:53 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2894a7da6000ddb7@swg.vates.tech>)
 id 1xeXnR-00009f-4P
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 13:14:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeXnQ-00EziI-FF
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 14:14:52 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2894a7da6000ddb7@swg.vates.tech>)
 id 6b2531b6-bab6-0a2a0a5309dd-0a2a450ca894-44
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 14:14:52 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2894a7da6000ddb7@swg.vates.tech>)
 id 6b2531cc-f479-0a2a450c0019-b9ff1c12a85d-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 14:14:52 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2894a7da6000ddb7.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 13:14:50 +0000
Received: from leducb.local (213.40.31.93.rev.sfr.net [93.31.40.213])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id C0D269201DA;
 Fri, 18 Dec 2026 13:14:48 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=xECxm/S7t2qRq9IgLXNEpIi39I5FeiNGFKn4OAWi9R4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Oz2KJdmwjhMn5suGcXfmtTV4WrbMY4t/GqeZJbg/bVVPJpYeQrpBBB22LoMCNjJZhlFCdX9cx
 Q1ax4ADcVCT76AAzK6Chi67rv4bVm7QMv7V72a28nJUVtcx15WGb6TI1NQ/mUn8INIHG83ijiRE
 QS9Qa+Yovkq51a1PQhkJQv/3nniT3bOsc8pzhucAT7GUtHAhJSSJwnB2cyWPiUwXZkP7OVpiVRX
 GTGOlwW4dD+qAzojwxa0acrGxQvHbjcKP7aej0jWhpuJ/wgEPXQ6WXxadtmIi6SrXu1+vtfzZcK
 /ZaBX7n/FSU4Rx6DxQycMmhUjYIhA3aMIo+mxmyCGimw==
X-Zone-Loop: 37ead186f6e6f9583809b7055d3742e4a769dbcd8681
x-campaign-type: default
x-transaction-id: 95092e2f-5c91-4a84-9ad8-d0b71b662369
x-swg-uid: 01-bfe3cdf7-59bd-481e-8cf7-317fbb5777ce
X-Mailer: Sweego
Message-ID:
 <1797599690.8631fc262581453bbf619ec5b2062170.1a2894a7da6000ddb7@vates.tech>
x-swg-bid: 1797599690.8631fc262581453bbf619ec5b2062170.1a2894a7da6000ddb7
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 34/42] xen/riscv: restore register state in the new
 IMSIC VS-file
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
In-Reply-To: <8b393735b7acefb6dbdf62356bd716878b156f42.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <8b393735b7acefb6dbdf62356bd716878b156f42.1794562488.git.oleksii.kurochko@gmail.com>
Date: Fri, 18 Dec 2026 14:14:46 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599688; l=902;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=24tOJD9ASJURGBJXxPz96zXI5uiB1+BjRyonR00Oloc=;
 b=tvLLgqJlVh8RMB4GhGnSCJ2dHJXWxkPEp9THwzI62bY79s1SsaZILqrOQLBeiTIIDMqfuXVyS
 x1ANuqxIb5XARtStD3eC3KuKcok2i1c2SnkFZyBCA4u2Ht4bfxOJUj9
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797599688965
X-purgate-ID: tlsNG-d25034/1797599692-016C6A5B-DB3F41BB/0/0
X-purgate-type: clean
X-purgate-size: 902
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 108 lines skipped ... ]
> +static void imsic_vsfile_local_update(const struct imsic_vsfile_data *idata)
> +{
> +    unsigned int i;
> +    const struct imsic_mrif *mrif = idata->mrif;
> +    struct imsic_vsfile_ctx ctx;
> +    unsigned long flags;
> +
> +    /* We can only update if we have a HW IMSIC context */
> +    if ( !idata->hgei )
> +        return;
> +
> +    /*
> +     * No atomic accessors are needed to read the values out of the MRIF here,
> +     * as this is always called with a pointer to a temporary MRIF on the
> +     * stack.
> +     */
> +
> +    /* Nothing on this pCPU is to run with the file selected meanwhile. */
> +    local_irq_save(flags);
I'm curious to know what kind of things could be executed here that
would require local_irq_save(). Could you describe such a situation,
please?

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

