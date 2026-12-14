Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F2C606A687
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Nz3Q1Sn/
Received: from list by lists.xenproject.org with outflank-mailman.1530031.1712777 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd63e-0003tG-HN; Mon, 14 Dec 2026 13:25:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530031.1712777; Mon, 14 Dec 2026 13:25:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd63e-0003t9-EH; Mon, 14 Dec 2026 13:25:38 +0000
Received: by outflank-mailman (input) for mailman id 1530031;
 Mon, 14 Dec 2026 13:25:37 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274bad29c000a182@swg.vates.tech>)
 id 1xd63d-0003t3-Ei
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:25:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd63c-00FB0L-Bt
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 14:25:36 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274bad29c000a182@swg.vates.tech>)
 id 6b1fee4c-2eae-0a2a0a5409dd-0a2a4506a086-26
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 14:25:36 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274bad29c000a182@swg.vates.tech>)
 id 6b1fee4f-195a-0a2a45060019-b9ff1c129b0b-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 14:25:35 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a274bad29c000a182.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 13:25:30 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 71AF5804EC;
 Mon, 14 Dec 2026 14:25:29 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=8+MB9kqbZ1ubC+T/Z7HwfpF+Xy1BZPDbSUQwatTrTSE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Nz3Q1Sn/7STWt8aGZ3XOUFTiq7WxbValWDvPvWND75Uo44Xi4afN2aSKh4gxeEG0x7zez/rfp
 ytKBr2vXjTVAzRjmUUIeLVZRa9nFa8NNo8Vn/+6+xIHuDUN4xeS7w6hpN0qxmLJpY1izHXV8OqR
 T4Fof7RQhlUO/X++iKh+4xS8UA2/8qlSNZt+jNQFoGKrWVufAdCGBJoG3ZZMF4VmrDGzRqrrKgR
 jjruJgHvkGUqc18JFqxu4oUTtI9WoumnzvMn8K2R+wCZfG42V6Sj7gS7xeYkYAl9N6+VZC6pgSO
 suRXSwFCujYauafAObOgi6lQGDua4S7uOy1Y0SYJlGkQ==
X-Zone-Loop: 4e308162e391e9265f006112afdf72ddfeb090e476a1
x-campaign-type: default
x-transaction-id: fc357cf7-9985-481f-8a70-f4a92cb49325
x-swg-uid: 01-0c2fa877-8a11-4521-b03e-8c81247a0660
X-Mailer: Sweego
Message-ID:
 <1797254730.8631fc262581453bbf619ec5b2062170.1a274bad29c000a182@vates.tech>
x-swg-bid: 1797254730.8631fc262581453bbf619ec5b2062170.1a274bad29c000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 09/42] xen/riscv: implement virtual APLIC MMIO
 emulation
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <4c960bfe-6ee3-4483-a8de-5bfdcd54a9b9@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <9e6fbb0f0b4f5584ba7c71f4a84b726749267041.1794562488.git.oleksii.kurochko@gmail.com>
 <1796397425.8631fc262581453bbf619ec5b2062170.1a241a162f6000feca@vates.tech>
 <bce82179-1b61-4d7e-abe1-1245f08e2ed5@gmail.com>
 <1797243788.8631fc262581453bbf619ec5b2062170.1a27413dc6e000289e@vates.tech>
 <4c960bfe-6ee3-4483-a8de-5bfdcd54a9b9@gmail.com>
Date: Mon, 14 Dec 2026 14:25:23 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797254724; l=947;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=dceagxWK1YrATwn3T/Tndm0uoSuNRVUbLOI3xQ1wFF0=;
 b=bVVgQtM710++KARb/hueRUrnsocK81L14vc56DaObatC7i3qleGIwQs2PF2uV9YJC5K5sJtlD
 f8ZbSc2KJyZA0ScoojIr5ByiH00b0PUyg6TJYmVNJ7LDmJk0Sy5k5iH
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797254729671
X-purgate-ID: tlsNG-16d1c6/1797254736-FCC0777B-BA5F85F9/0/0
X-purgate-type: clean
X-purgate-size: 947
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 12:20:11+01:00, Oleksii Kurochko wrote:
> [ ... 16 lines skipped ... ]
> Masking the h/w enable bit instead would be possible without the
> guest noticing, as setie[] already reads back from the shadowed
> regs.ie[] (that's how domaincfg.IE = 0 is handled), and it would keep
> an edge interrupt pending rather than losing it. But the h/w bit would
> then depend on the state of the target vCPU too, on the setie[],
> domaincfg and target[] paths, and it would have to be restored when the
> vCPU is given its file. I don't think it's worth complicating the logic
> that much for such a small window, which a guest only hits by targeting
> a vCPU it hasn't started yet, so I'd rather keep EIID 0: the MSI write
> goes to Xen's own S-level file and is dropped by the IMSIC. If it turns
> out to matter, this can be reworked later.
Lets keep this for the moment then!

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

