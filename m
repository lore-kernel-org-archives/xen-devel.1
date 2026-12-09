Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85A4606A334
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=tXEtuoE0
Received: from list by lists.xenproject.org with outflank-mailman.1519644.1707935 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbJiw-0008OQ-Bq; Wed, 09 Dec 2026 15:36:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519644.1707935; Wed, 09 Dec 2026 15:36:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbJiw-0008OJ-9G; Wed, 09 Dec 2026 15:36:54 +0000
Received: by outflank-mailman (input) for mailman id 1519644;
 Wed, 09 Dec 2026 15:36:52 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25b73448f00079ba@swg.vates.tech>)
 id 1xbJiu-0008OD-It
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 15:36:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbJit-002nJK-Oj
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 16:36:51 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25b73448f00079ba@swg.vates.tech>)
 id 6b19758e-8faa-0a2a0a5109dd-0a2a450caffa-4
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 16:36:51 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25b73448f00079ba@swg.vates.tech>)
 id 6b197593-f479-0a2a450c0019-b9ff1c228c7f-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 16:36:51 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25b73448f00079ba.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 09 Dec 2026 15:36:50 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id C11E28217C;
 Wed,  9 Dec 2026 16:36:49 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=njnCqJ2ujkRl0BSWXMHBz33AIS2GiMyXqfylKzLyfVU=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=tXEtuoE0IrDaRCmaTmUp1FpuJ19HaIBsqv4e6fPywTsTp3XpyFisZ0wUJw8kXP5+N8vQ1Yqa4
 vwHs2rV7dz6roFm1zOp+GLXkd/su8hAoU0d9e2fp4cY3gi6ekj3G21cWzJjoWkTaHDgUfoAIm6U
 fw0FgUSoVE5/liP6c4fxarJZ8FVaMU6XcgngP/2h8Qs//GLkZPVzIecNwWi9iledtzC9FhQMQTT
 CNLLNL5TDj86FBTKgwJmvPdBtJBx1t4OY8d1VOkU/uSUrDqamHXIzUwT/Wttb6QI0qu7vXbUuxn
 cszVeF0jWZk/M8sYZPdYuR/v/jYLd3NedZSiuxo4iRLg==
X-Zone-Loop: 0192ac70171c8f8f6b6535e15108eb27c8171a8145dc
x-campaign-type: default
x-transaction-id: 7f0a9096-be52-47a9-9dc9-2c3401acb9f7
x-swg-uid: 01-4ca89300-90d6-4daf-ae0a-5302a97ad037
X-Mailer: Sweego
Message-ID:
 <1796830610.8631fc262581453bbf619ec5b2062170.1a25b73448f00079ba@vates.tech>
x-swg-bid: 1796830610.8631fc262581453bbf619ec5b2062170.1a25b73448f00079ba
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 19/42] xen/riscv: add guest memory read helper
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
In-Reply-To: <3fceebfe7b50e267c57d8c2af9fe75e9e9ef3146.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <3fceebfe7b50e267c57d8c2af9fe75e9e9ef3146.1794562488.git.oleksii.kurochko@gmail.com>
Date: Wed, 09 Dec 2026 16:36:43 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796830604; l=555;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=DTl7uMHCU2kpNn3CRcGzthB0zF9g0GSU/lZyJ1xwvTw=;
 b=RZMEitwH1UIRaOLRSVQwwKnMSq5q3fxjc4sNINqq0GnujGYr5yGoMZqWdIk1bGN1T9ghOfm+d
 f8Pf0NOVFQ2DUoxaTVuOSumR2ti5UieSRqR9AZ94Og3cTy4KMA8Xkgi
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796830609978
X-purgate-ID: tlsNG-d25034/1796830611-00ACCA5B-3D9BE300/0/0
X-purgate-type: clean
X-purgate-size: 555
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 130 lines skipped ... ]
> +        /*
> +         * Although HLVX instructions' explicit memory accesses require execute
> +         * permissions, they still raise the same exceptions as other load
> +         * instructions, rather than raising fetch exceptions instead.
> +         */
> +        if ( trap->scause == CAUSE_LOAD_PAGE_FAULT )
> +            trap->scause = CAUSE_FETCH_PAGE_FAULT;

Shouldn't we have CAUSE_LOAD_ACCESS -> CAUSE_FETCH_ACCESS too, for the
same reason?

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

