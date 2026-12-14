Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B933D60A2605
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=hzbErpQz
Received: from list by lists.xenproject.org with outflank-mailman.1530093.1712832 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd79X-00004u-Jh; Mon, 14 Dec 2026 14:35:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530093.1712832; Mon, 14 Dec 2026 14:35:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd79X-0008WT-GA; Mon, 14 Dec 2026 14:35:47 +0000
Received: by outflank-mailman (input) for mailman id 1530093;
 Mon, 14 Dec 2026 14:35:46 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274fb0f36000a182@swg.vates.tech>)
 id 1xd79W-0008WN-HC
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 14:35:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd79V-00Eqc8-GF
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:35:45 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274fb0f36000a182@swg.vates.tech>)
 id 6b1ffebf-e002-0a2a0a5209dd-0a2a4504aade-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 15:35:45 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274fb0f36000a182@swg.vates.tech>)
 id 6b1ffec0-b57f-0a2a45040019-b9ff1c23a075-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 15:35:45 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a274fb0f36000a182.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 14:35:40 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 683AC8354C;
 Mon, 14 Dec 2026 15:35:39 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=l6qy2DiMNCrq9oP71XIbOZ09+bwUnZEOIBP2r216q2Y=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=hzbErpQzCTPenua+umjWBX+7Uthfkm7Gbi8rwcmbBp3IHyiQLHAmmmgqrnbC3DP7P2T7webWs
 kB+QbobOGClI+6K34RUp9NcUTEzNg2P1CVczmNAB5d6yyqva5kBsdv1k06SMK7fdh9h+GKPnsRC
 nPGX7gRix4ZlnezqrNdabDDm0spW9ftgs1dfHcPjdsp68HnTWSMGuq2sfM/JxIgsR2jliOJwsUQ
 Q33RR/MSe1nF1hZGGBXavex0pyEwZ0ldepHrXcOFmeKP7vFjy7iz/1NNPK420aku+YaH4woV2Gd
 YTtX2XYncpt3YyD/aIvyitu3sf95qng2dhE9GKri7mHg==
X-Zone-Loop: 16448357af4d126f7b4ea04a138c6589c7a32a0e9a61
x-campaign-type: default
x-transaction-id: c81dba46-6133-4d8c-ae46-9deb305f794f
x-swg-uid: 01-65cb3f83-c7e6-4c09-bdf9-57261ad307e0
X-Mailer: Sweego
Message-ID:
 <1797258940.8631fc262581453bbf619ec5b2062170.1a274fb0f36000a182@vates.tech>
x-swg-bid: 1797258940.8631fc262581453bbf619ec5b2062170.1a274fb0f36000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 21/42] xen/riscv: add guest load emulation for
 trapped MMIO accesses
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
In-Reply-To: <21be4f2eb080dde50e18c4d1c948570bdd01e27a.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <21be4f2eb080dde50e18c4d1c948570bdd01e27a.1794562488.git.oleksii.kurochko@gmail.com>
Date: Mon, 14 Dec 2026 15:35:32 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797258934; l=236;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=rfPE5oo6QyaNTXRh0KX7aaBqe4kMdx6CdwVgcXSTszc=;
 b=lSPSk3ZV9LnuNuOZ3dzYK3GqB+LNxQMnUymgPO6plTn49+Z2rsNKeHazDta1YG37afS78Unf+
 6PSzCYlXz6uByM2b7qJhUW+T+S68xFngu/38tBr6x/1Hf6RnJdkdnGw
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797258939628
X-purgate-ID: tlsNG-ebf023/1797258945-583C0B50-E1736542/0/0
X-purgate-type: clean
X-purgate-size: 236
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 111 lines skipped ... ]
> +    /* A load into x0 discards its result. */
I'm not sure to understand this comment, is it describing h/w behavior
as x0 always read as zero?

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

