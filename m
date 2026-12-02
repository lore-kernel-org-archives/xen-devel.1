Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47714606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Lk5PyKQG
Received: from list by lists.xenproject.org with outflank-mailman.1509589.1702207 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYffY-0007I1-Vs; Wed, 02 Dec 2026 08:26:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509589.1702207; Wed, 02 Dec 2026 08:26:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYffY-0007Hu-TH; Wed, 02 Dec 2026 08:26:28 +0000
Received: by outflank-mailman (input) for mailman id 1509589;
 Wed, 02 Dec 2026 08:26:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a235dca8b7000637a@swg.vates.tech>)
 id 1xYffX-0007Hl-DN
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:26:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYffW-00H3WY-Ep
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:26:26 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a235dca8b7000637a@swg.vates.tech>)
 id 6b0fd627-e002-0a2a0a5209dd-0a2a4508b4fa-20
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:26:26 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a235dca8b7000637a@swg.vates.tech>)
 id 6b0fd631-f659-0a2a45080019-b9ff1c1293fd-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:26:26 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a235dca8b7000637a.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 08:26:23 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 49D2B81B5F;
 Wed,  2 Dec 2026 09:26:22 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=+3YtP0ycp7spcLtIFz8V2ArUmIAPQOQR/Fv9/j7o8DY=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Lk5PyKQGAzUjHhEpNX525CfXZ07XH3WGjn6KFWNXVlg+0CE4430O1g7p6D/i8Yjgt4zXJKhkq
 UGL2LlGlaDn9DH9U3AidxitXfvx2T6dUw5J8IKBxuU1kOUdM7KjGiuQzSLY+ceGkjZhBSNmnu5J
 eyOnVvUfAHJxf+ZyedWbEnWsVoX42B3LaJVvVbxYsm6oMA4nTCY4fCTT3IUPO0CZGShEgvKZvlm
 2V1ECLC8YguwLvoUF6GbhiQWxHOgmkIO4MOgCYWcrhmuc6M8oU6jUGJQeMCiXUaYUgV4Z54b0dc
 XUMqy7mY/SstDedXjOQEnIeJTiVrpTD5l/WYjrYWKrLA==
X-Zone-Loop: 56650af2060eb1d3a5ae2fb266ba9a4140f9eae51526
x-campaign-type: default
x-transaction-id: 23666456-30a0-4e8c-9f38-e534051e859c
x-swg-uid: 01-c00e4fb3-369e-40d0-8348-73bb456169a2
X-Mailer: Sweego
Message-ID:
 <1796199983.8631fc262581453bbf619ec5b2062170.1a235dca8b7000637a@vates.tech>
x-swg-bid: 1796199983.8631fc262581453bbf619ec5b2062170.1a235dca8b7000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/3] xen/riscv: implement udelay()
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
In-Reply-To: <MA0PR01MB92172A4B42B995BB702BE6BDFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB92172A4B42B995BB702BE6BDFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Date: Wed, 02 Dec 2026 09:26:16 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796199976; l=373;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=EK2EQ2cHPqvRw6D7a2gFR6Ut/A0CUGkDvyX06sxpsfY=;
 b=CqAOXNjRFoHCqxMnlhczR3ZpvzRkizbxkxqbMDWKuZHYMeT4XpSHjZ+ze5xgUDjDHliccmTqh
 r9aB+t2Ng3wD/u3fo7Q2IGSBtrxYz1KIXCUwyWn0yrRcrv2IOTMEuIj
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796199982522
X-purgate-ID: tlsNG-c1860d/1796199986-CC57487B-CDE13AB8/0/0
X-purgate-type: clean
X-purgate-size: 373
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for v2!
> [ ... 39 lines skipped ... ]
> --- /dev/null
> +++ b/xen/arch/riscv/delay.c
Do we need a new file for a single function? cpu_khz and get_s_time()
already live in time.c, and Arm puts its udelay() there too
(xen/arch/arm/time.c). Moving it there would avoid the new file and the
Makefile change.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

