Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B55606A325
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Q0gwsaGB
Received: from list by lists.xenproject.org with outflank-mailman.1508360.1701273 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJyo-0005gn-FG; Tue, 01 Dec 2026 09:16:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508360.1701273; Tue, 01 Dec 2026 09:16:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJyo-0005gg-CQ; Tue, 01 Dec 2026 09:16:54 +0000
Received: by outflank-mailman (input) for mailman id 1508360;
 Tue, 01 Dec 2026 09:16:53 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230e47f110004629@swg.vates.tech>)
 id 1xYJyn-0005ga-H2
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:16:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYJym-0071uW-9f
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:16:52 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230e47f110004629@swg.vates.tech>)
 id 6b0e907c-e002-0a2a0a5209dd-0a2a45069956-28
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:16:52 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230e47f110004629@swg.vates.tech>)
 id 6b0e9083-195a-0a2a45060019-b9ff1c2284db-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:16:52 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a230e47f110004629.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 01 Dec 2026 09:16:50 +0000
Received: from [100.68.94.6] (lfbn-gre-1-56-253.w92-157.abo.wanadoo.fr
 [92.157.33.253]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id A2B1F81F10;
 Tue,  1 Dec 2026 10:16:49 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=JAzPsV8BNAjceyXrv85aoA+fcz9j8hMJxuKHCxVaOmw=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Q0gwsaGBD5GmNxF9JwSCZcbY4vOc5XZLTnrC1tOK2sLSgPubRPW/fd55UAlKVM3Su1XkMsImD
 xURukVycjKZFCXxEFfJoDmjsri18H2E4GX3b0oa+d+E46sBcSAQtEn4XtX7/Ca4rczDsY7ucSp+
 ZQQYzung8AC57PMYvs6AKOM6u/+PMKkEeH4vENjqjL5ufWN7rDIN27heqm/fQ7K+K7k+U7poLD8
 rT+q7fYlrKuNKaHrX3QtiGPhr2ycxMXb2WNlyyYH3wcjpn81mTcNPNOCbZUI9CLb5tINBSWd9d2
 oC6ZXgru2Pxqa5o/wDKXAitOdKG7rbAuHkjJuIqhWPig==
X-Zone-Loop: 1acbd67c93a2721253e175d9e99713d231c3e7b6499d
x-campaign-type: default
x-transaction-id: 4883dbc7-3e02-4cab-a1e2-2672bc8fc2fc
x-swg-uid: 01-13331be8-5fa5-4e84-a2a5-48c3f81ef7a2
X-Mailer: Sweego
Message-ID:
 <1796116610.8631fc262581453bbf619ec5b2062170.1a230e47f110004629@vates.tech>
x-swg-bid: 1796116610.8631fc262581453bbf619ec5b2062170.1a230e47f110004629
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/2] xen/riscv: make machine_restart() reboot
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, andrew.cooper3@citrix.com, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, roger@xenproject.org, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <MA0PR01MB9217A2552963F806D34DCED8FD4E2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB92178FEAFBB95A225781351CFD412@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <1795785333.8631fc262581453bbf619ec5b2062170.1a21d259ada000bb85@vates.tech>
 <MA0PR01MB9217A2552963F806D34DCED8FD4E2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Date: Tue, 01 Dec 2026 10:16:44 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796116604; l=645;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=nojEmKniAQJYQqZOVEEXXpFh8wNmse9iMQO5wB6JzDE=;
 b=xz+tiE8dSk0ZH7BuQyCkqwda8009B/9Ycb/LF3Td8D4TCQPCRb8tX1pgDHHqPqnuyXQcGpWTm
 iqf9ii/ztEDBQOe2NT0EL4CgAp0zdeYp80WX08QV7uN1qUbuJandD1g
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796116609874
X-purgate-ID: tlsNG-16d1c6/1796116612-FD60A77B-BF3D3C34/0/0
X-purgate-type: clean
X-purgate-size: 645
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-30 03:31:04+00:00, Anandu Padinhare wrote:
> Hi Baptiste,
> 
> Thanks for the review!
> 
> > I'm ok to align with x86 and arm on that point.
> 
> Just to be sure I read this right, shall I add -no-reboot to
> qemu-smoke-riscv64.sh in v2, as the Arm smoke tests do? If so, the
Yes, I will add the same in my QTB riscv64 patch series but I'm waiting
for more reviews first.
> QEMU arguments in your QTB riscv64 machine would probably want the
> same.
> 
> I'll also take your suggestions on patch 1 (the commit message wording
> and the early return) in v2.
Thanks!

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

