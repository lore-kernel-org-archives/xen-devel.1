Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20975606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=PH+AFau8
Received: from list by lists.xenproject.org with outflank-mailman.1529736.1712490 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2oO-0006sd-Rf; Mon, 14 Dec 2026 09:57:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529736.1712490; Mon, 14 Dec 2026 09:57:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2oO-0006sW-Oo; Mon, 14 Dec 2026 09:57:40 +0000
Received: by outflank-mailman (input) for mailman id 1529736;
 Mon, 14 Dec 2026 09:57:39 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a273fc755b000289e@swg.vates.tech>)
 id 1xd2oM-0006qi-O7
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:57:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2oM-00AtiJ-4d
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:57:38 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a273fc755b000289e@swg.vates.tech>)
 id 6b1fbd8e-bab6-0a2a0a5309dd-0a2a4508bbb8-14
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:57:37 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a273fc755b000289e@swg.vates.tech>)
 id 6b1fbd91-f659-0a2a45080019-b9ff1c128b9f-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:57:37 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a273fc755b000289e.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 09:57:34 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id BD665834CD;
 Mon, 14 Dec 2026 10:57:33 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=PJeYEHtd92K32J+3LvnF96eAupGY/KCevV80gezSiJY=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=PH+AFau8r7LKeg8dxx/u4p2FP7qU0uqCv0U7L4ULXDEUJtlO/pXTGT57Y5SMDxGef08YVLxsc
 xQQBLWtBzlC+BOgtKF8g/U2lT3QECEdhP9no5sMDlQlXfpiuRMzBH8qfLtLwQLKO5VPuFu1789E
 qr7qbYorVWZ77mYF5QSyIRzGhdVTCHPRvw466FtjZND7DB3VAzKPfmJWZj5X9zHQ8qPGZZ5yAa+
 JQ0iVkD0vaT7ECHQTT7z3VyxYfnwPDFbUhv2Gp3jfrKDjvj74pfc7blnocQm4JuGT1uWqk4uAy+
 TX1Sgx4/dH0jAHqI5T4KBuNBlZbG8FBnt4+C78t0qdoA==
X-Zone-Loop: 787204f04875d81eaa518ab78d61c9d0f9275a717c1a
x-campaign-type: default
x-transaction-id: 773db2e7-21e0-4de9-9762-a691ec4195b2
x-swg-uid: 01-f393e508-b81e-45b6-9201-e407a69d611e
X-Mailer: Sweego
Message-ID:
 <1797242254.8631fc262581453bbf619ec5b2062170.1a273fc755b000289e@vates.tech>
x-swg-bid: 1797242254.8631fc262581453bbf619ec5b2062170.1a273fc755b000289e
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/2] xen/riscv: implement udelay()
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, andrew.cooper3@citrix.com, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Date: Mon, 14 Dec 2026 10:57:26 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242248; l=864;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=v/swO9rLp4gmCmOZRUHbM/mrqeSYdiOJ+3uIJ83PhcM=;
 b=9Cb1N2X0UNOgoZ/2F+UR1bdRztlSMGOtL1/+KwnyY7mKRZKeQD47rnWyaTnHpkCw057A5VhQE
 IN2duxkxr9LDjCb2xH1Og2OFzHcDcXpk9h6FUFAFFkgZ4JAy8mLJp9E
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797242254042
X-purgate-ID: tlsNG-c1860d/1797242257-CCD7087B-25160D6E/0/0
X-purgate-type: clean
X-purgate-size: 864
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used
> on RISC-V, for example to honour the delay in machine_restart().
> 
> Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V
> __delay() does. Convert the delay to timer ticks once, dividing cpu_khz
> by 1000 first, as x86 does, to avoid overflow in the multiplication.
> Round the division up, so that a timebase below 1 MHz doesn't turn
> every delay into zero ticks, then spin until that many ticks have
> passed.
> 
> cpu_khz is only set by preinit_xen_time(). Before that it is 0, and
> udelay() returns without waiting.
> 
> Assisted-by: Claude
Nit: this is not needed anymore since commit 5a6de28c70da ("docs: drop the
Assisted-by: tag").
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

