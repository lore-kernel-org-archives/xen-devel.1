Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2196860A2619
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=dooroXdk
Received: from list by lists.xenproject.org with outflank-mailman.1530289.1712957 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd981-0007yU-2L; Mon, 14 Dec 2026 16:42:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530289.1712957; Mon, 14 Dec 2026 16:42:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd980-0007yN-VQ; Mon, 14 Dec 2026 16:42:20 +0000
Received: by outflank-mailman (input) for mailman id 1530289;
 Mon, 14 Dec 2026 16:42:19 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2756ef103000a182@swg.vates.tech>)
 id 1xd97y-0007yF-M5
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:42:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd97y-00G6EE-1O
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:42:18 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2756ef103000a182@swg.vates.tech>)
 id 6b201c5e-8faa-0a2a0a5109dd-0a2a45098940-20
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:42:17 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2756ef103000a182@swg.vates.tech>)
 id 6b201c69-be1a-0a2a45090019-b9ff1c23a8b3-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:42:17 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2756ef103000a182.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 16:42:14 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id A1F4882035;
 Mon, 14 Dec 2026 17:42:13 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=4fkatnocC/XuKpyS5fmTt3Y8UK4EjPpER2PfH3lJMNE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=dooroXdkSGTN5b3+QeZs8Bk2+6+i2JuDv7SnGYdw4XXMvCK6VdabqRz3lbIufwGmeDSnOjZIa
 80skucoXz5N5VBDa1BQqe4yIAuVA1dx9D5B/9btv6uOLxXbZ1TFYk8Mp6szFfXSdjGCqrfVwqVH
 gSZC/xiwXdA5x5MTcVBY0dDDliMVMRsz+fJ4Ilf98N3+Ye/3/9tp6X2j37lfmCKxzdIrfNgmCex
 HcTNdjYs1UMdj+pImmoJd6MkBQlv/yi3ZmaLvidmzonA9YBD+xYIMSYhGrQHG0LmWj2HEyAY8R6
 foY3o5V9NJJBFl2MH71xijCPXfox9svF/cAWGAJw3Itw==
X-Zone-Loop: eb0aba55666eed1a39276fcb4cdb66b177ccfce279fb
x-campaign-type: default
x-transaction-id: c4eb6bb2-1b29-4ffa-add2-2961fc6e036a
x-swg-uid: 01-5e3a1b9a-11f6-403d-9494-6eb3a6ff736e
X-Mailer: Sweego
Message-ID:
 <1797266534.8631fc262581453bbf619ec5b2062170.1a2756ef103000a182@vates.tech>
x-swg-bid: 1797266534.8631fc262581453bbf619ec5b2062170.1a2756ef103000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] xen/riscv: reject IMSIC DT nodes with out-of-range
 index bits and shift
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <02b1fb68-95c1-4e87-a5e4-e91a0039e38a@gmail.com>
References: <1796646505.8631fc262581453bbf619ec5b2062170.1a2507a0d460009f0f@vates.tech>
 <02b1fb68-95c1-4e87-a5e4-e91a0039e38a@gmail.com>
Date: Mon, 14 Dec 2026 17:42:08 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797266528; l=805;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=F5iNqsTvJ2rVsRNMBB2+AeuDvsqNnR0J0R4Ml9AZiOM=;
 b=szexoRYRp0dkzWb9H6lx0IwEE4qqOegbBbEQ7R3ZRfKofv9ouCMYXmbaeHPSXZYpbNtqtSTJv
 iSbHwh48qEyDsYVp4c7b+LtoLBtoiOTJnpg4EPixsArZ5GpnuDpzyYA
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797266533845
X-purgate-ID: tlsNG-bad1c0/1797266537-BD6C2034-AD20FBA0/0/0
X-purgate-type: clean
X-purgate-size: 805
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 16:59:04+01:00, Oleksii Kurochko wrote:
> [ ... 204 lines skipped ... ]
> None of them can overflow, and the BUILD_BUG_ON()s make sure it stays so
> if the limits are ever changed. Issues 1-3 then can't happen, and the
> budget arithmetic with tmp goes away. Moving group_size out of the loop
> is fine to keep, but the ASSERT() in imsic_init() becomes redundant: the
> values are already bounded by imsic_parse_node(), and the 
> BUILD_BUG_ON()s prove at build time that the maximum ones fit. The 
> overlap check for issue 4 is still needed, but I'd give it its own 
> message: "group index shift too small" is misleading when the shift is 
>  >= 24.
> 
> Any thoughts?
It's really better, I'll apply that for v2, thanks!

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

