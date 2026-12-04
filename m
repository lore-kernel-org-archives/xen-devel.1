Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085AD606A32D
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=iqCe3kXs
Received: from list by lists.xenproject.org with outflank-mailman.1514054.1705386 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQhv-00016e-H4; Fri, 04 Dec 2026 10:40:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514054.1705386; Fri, 04 Dec 2026 10:40:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQhv-00016D-ED; Fri, 04 Dec 2026 10:40:03 +0000
Received: by outflank-mailman (input) for mailman id 1514054;
 Fri, 04 Dec 2026 10:40:02 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240a3ab8a0003875@swg.vates.tech>)
 id 1xZQhu-0000m8-DV
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 10:40:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZQht-000MOR-IR
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 11:40:01 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240a3ab8a0003875@swg.vates.tech>)
 id 6b12986d-e002-0a2a0a5209dd-0a2a45029534-36
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:40:01 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240a3ab8a0003875@swg.vates.tech>)
 id 6b129881-4900-0a2a45020019-b9ff1c23ae31-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:40:01 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a240a3ab8a0003875.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 10:39:57 +0000
Received: from leducb.local (213.40.31.93.rev.sfr.net [93.31.40.213])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id B8A6782807;
 Fri,  4 Dec 2026 11:39:56 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=aZj/5cNjnFLhpSa4JAArsHB31ffHDGO0hJ6i8nbynUk=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=iqCe3kXsx1/uZhvAknxKR+r35Ogz9vNVKOBYZ75S3vQBnsuO9QKdMfOOXFcEsm7niO9wgJY98
 EX/vB1CqZaAB0y4pirac9MJUBoJ2LCaqpgMCeaB5OjJzsluv/QSDgStWLr3sfXnXDNyBKuVEFKX
 smfYEr5d0vha7cc0Kw1MBR8fxHkdYVYdu3Ry+mGwG0e7u2RL0lCRGK9E6u8QWnl4WeHa2T2q0pe
 yuZLPMIpOPNep+RKT7QzzU+bGJ2tOO2V9PbcLiuLzk/9jaaOLOkat8tL/49mSw7zN/d0iMoNHFr
 aQc4EDfuGrqkRDMi8j7ZtTbZGq/FBfoAJpe97xQSivpg==
X-Zone-Loop: 972b2999ae356f612844cef7d34bb8f7280eaa514e77
x-campaign-type: default
x-transaction-id: 90beffe8-aa8a-4e97-9c4d-c518b0b59174
x-swg-uid: 01-bf142536-a07b-4c22-9a0b-5a2e110815b9
X-Mailer: Sweego
Message-ID:
 <1796380797.8631fc262581453bbf619ec5b2062170.1a240a3ab8a0003875@vates.tech>
x-swg-bid: 1796380797.8631fc262581453bbf619ec5b2062170.1a240a3ab8a0003875
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/3] xen/riscv: implement udelay()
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
In-Reply-To: <MA0PR01MB9217BEF7A8E1E5A23E75DA76FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217AE7681AC2277736451B9FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217BEF7A8E1E5A23E75DA76FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Date: Fri, 04 Dec 2026 11:39:53 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796380796; l=641;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=Zlao1aJ67Dxsu8+3mx9QTB1Wi+cFc+03Z1CJLA1mU+c=;
 b=k5vZoaXYgr3/eYcH0RU5vuGxzIFTQkq+n64KmPOyObh1ThWiK64x6374atoXstHksTmv6tzNC
 mErsbn/aEjBCwJ4jbhIx3XXYj2TqNIqsAfp59YkyGfA8adQZaXk39JH
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796380797012
X-purgate-ID: tlsNG-720697/1796380801-F359C6C6-B10D5437/0/0
X-purgate-type: clean
X-purgate-size: 641
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 03:03:13 +0000, Anandu Padinhare <Anandu.Padinhare@electrifex.com> wrote:
> udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used
> on RISC-V, for example to honour the delay in machine_restart().
> 
> Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V
> __delay() does. Convert the delay to timer ticks once, multiplying
> before dividing and rounding up so that short delays aren't cut to zero
> ticks, then spin until that many ticks have passed.
> 
> [...]

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

