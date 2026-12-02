Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C5B606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=kbG8QgW7
Received: from list by lists.xenproject.org with outflank-mailman.1509701.1702308 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgTc-0003ts-Ci; Wed, 02 Dec 2026 09:18:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509701.1702308; Wed, 02 Dec 2026 09:18:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgTc-0003tl-7z; Wed, 02 Dec 2026 09:18:12 +0000
Received: by outflank-mailman (input) for mailman id 1509701;
 Wed, 02 Dec 2026 09:18:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2360c0ab2000637a@swg.vates.tech>)
 id 1xYgTa-0003tf-KI
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:18:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYgTa-007nxD-0I
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:18:10 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2360c0ab2000637a@swg.vates.tech>)
 id 6b0fe245-e002-0a2a0a5209dd-0a2a450cb1d4-42
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:18:09 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2360c0ab2000637a@swg.vates.tech>)
 id 6b0fe251-f479-0a2a450c0019-b9ff1c2291a9-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:18:09 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2360c0ab2000637a.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 09:18:08 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id B0303834CD;
 Wed,  2 Dec 2026 10:18:07 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=oKx5FV7S/lrLJuVy7f4iCUrwtM4mx+Z33N1X6H/bTKA=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=kbG8QgW732H0e3vvagzR7hbdwAdDAVGCXHeP5rorxsNbLRQikW0lazxuyjMS1TNoH3EiLiYqO
 glVhVrtiNiSnqsksqLm70RZ1IetDMtyG86AwkhZnMo0Na5S/cTxHlokt7zfXehZtl0fmdoBg3FK
 2a1IWMpZ+1scNfLV49VSFl+x1sUYx4njcyDik6TtuGXHFdo0Nvk5DkSP3K4I5rxXAUl93bHQ3qL
 rCHpErHkhzXfFmpK0U0XnmezHSYzeg7f1zgpZsPGG1xKdUrnucuQ4hau6ZM3K26eGxK5cLoOgPV
 WJLS1iPyNCYVDKjhKAbmrCbNIJUSYLplNfQzIJJuQCvQ==
X-Zone-Loop: 1ea38473202a985c0e0ce391e72b6da5df8669c7ea28
x-campaign-type: default
x-transaction-id: c3489973-bbf7-4db3-b101-3ab94b8cdaa1
x-swg-uid: 01-339dc851-704e-4b9d-947c-883472a4eadd
X-Mailer: Sweego
Message-ID:
 <1796203088.8631fc262581453bbf619ec5b2062170.1a2360c0ab2000637a@vates.tech>
x-swg-bid: 1796203088.8631fc262581453bbf619ec5b2062170.1a2360c0ab2000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/3] CI: Pass -no-reboot to QEMU in the RISC-V smoke
 test
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, andrew.cooper3@citrix.com, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, roger@xenproject.org, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Doug Goldstein <cardoe@cardoe.com>
In-Reply-To: <MA0PR01MB9217725124C0F74EC3FB8F97FD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217725124C0F74EC3FB8F97FD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Date: Wed, 02 Dec 2026 10:18:01 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203082; l=1016;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=ws8whvrm75UmeNHM8A2HVCKJUssu5QQgq+hrcnRxpjk=;
 b=Hro7V29JVmvel2p9lPkZY9xxfROdGF29T9uzf/uHl7UbH77stOFw13MNBZaGzRyeVaXA+k1xN
 a+yV8ZsOClsCnmWHIrxsUjzDaZae0N9joRj7QAwbcPPc8rlCOwMcJ5H
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796203087935
X-purgate-ID: tlsNG-d25034/1796203089-018C5A5B-CCC211E0/0/0
X-purgate-type: clean
X-purgate-size: 1016
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Now that machine_restart() reboots on RISC-V, a Xen panic during the
> smoke test makes QEMU reset and boot Xen again, over and over, until
> console.exp gives up at its default 1500 second timeout. Before, a
> panic powered QEMU off and the job failed straight away.
> 
> Pass -no-reboot, as the Arm and x86 smoke tests do, so that QEMU exits
> when Xen resets and the job fails straight away again. A successful
> boot is not affected.
> 
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> ---
> Changes in v2:
> - New patch.
> 
> Baptiste's QTB series ("[PATCH v3 6/6] CI: drop the riscv64
> expect-based smoke test") removes this script, and he will pass
> -no-reboot in the QTB riscv64 machine too. Until that series is in,
> this keeps the current job failing fast.
Don't hesitate to review the series if you have time too btw ;)
It could really help us.

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

