Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14600606A333
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=qH/ZoW4f
Received: from list by lists.xenproject.org with outflank-mailman.1514055.1705396 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQhx-0001eE-P0; Fri, 04 Dec 2026 10:40:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514055.1705396; Fri, 04 Dec 2026 10:40:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQhx-0001dp-Kh; Fri, 04 Dec 2026 10:40:05 +0000
Received: by outflank-mailman (input) for mailman id 1514055;
 Fri, 04 Dec 2026 10:40:04 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240a3acad0003875@swg.vates.tech>)
 id 1xZQhw-0001Il-Fp
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 10:40:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZQhv-004oZc-Lr
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 11:40:03 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240a3acad0003875@swg.vates.tech>)
 id 6b129877-2eae-0a2a0a5409dd-0a2a4507d398-30
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:40:03 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240a3acad0003875@swg.vates.tech>)
 id 6b129883-b4ea-0a2a45070019-b9ff1c22a4e7-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:40:03 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a240a3acad0003875.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 10:39:58 +0000
Received: from leducb.local (213.40.31.93.rev.sfr.net [93.31.40.213])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 50AC582332;
 Fri,  4 Dec 2026 11:39:57 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=8wySFe/GXMU9zDbyjniaHiX6v8QvqKIxSpNRpofsHNI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=qH/ZoW4ffDsuQ8byARm+SczBXG3U+tBmCjSpYJscBnoPgObT/ZBP1KJqAC1nRbRlSHqnaRCxx
 oMbVzyA5da8VSkYjsOdko+bayuPTHbZetwyRXY/PJhtWro+c3DaLDeydtnlgfCM9oQaSGTgRG45
 7JMbxK/IDqAzTz4K+h/RFwRYCPQbJVqwfxJpbArsLLf0/J+heYvUWMBkn92tBJozmIYeqZx+gnj
 eTyuiBqZH1TY+L+llOOqmWchyH2q/fU8313SqKh0Mp2L68Bjn0Wy6ZPE7N+gApBAVHLhshYKjUY
 9Qz8ZTuBMppq4uQbDemabY/GrRMoUF3Z7h95dPPn5/Rw==
X-Zone-Loop: 45445dcaec4a419873e565bbc5466eb1c7e105cb8b18
x-campaign-type: default
x-transaction-id: 66f73d2c-420e-4db7-ae0c-06262984e61e
x-swg-uid: 01-ef5e647b-203f-4c1d-b0d2-0ba138644a94
X-Mailer: Sweego
Message-ID:
 <1796380798.8631fc262581453bbf619ec5b2062170.1a240a3acad0003875@vates.tech>
x-swg-bid: 1796380798.8631fc262581453bbf619ec5b2062170.1a240a3acad0003875
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] xen/riscv: use the SBI SRST extension to reboot
 in machine_restart()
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
In-Reply-To: <MA0PR01MB9217181D1C694FCEFEBF3793FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217AE7681AC2277736451B9FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217181D1C694FCEFEBF3793FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Date: Fri, 04 Dec 2026 11:39:53 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796380796; l=1436;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=ku+h9xGXP8JlmyvC4Uw+Gr3R+zVWQdCV8Fy6AS78m1U=;
 b=kJGEwJASDsgFzUyZhXk6Gxir70DuamWO8y+Cg4UFOsZPa/KvxlEqVruHG5HqKYitpqUjlkDi3
 xWCy/CyMR+xAI7V/izr6VX7dhYvKuTKIbxuR5xPwEop7lZUdg3G9X+c
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796380797539
X-purgate-ID: tlsNG-ef75cf/1796380803-A62C4AE4-7A87FAB2/0/0
X-purgate-type: clean
X-purgate-size: 1436
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> machine_restart() just calls machine_halt(), which uses the legacy SBI
> v0.1 SHUTDOWN call, so every reboot request, including the one after a
> panic ("Reboot in five seconds..."), powers the system off instead of
> rebooting it. Commit 6471badeeec9 ("RISCV/shutdown: Implement
> machine_{halt,restart}()") left SRST support for later.
> 
> Probe for the SBI System Reset (SRST) extension in sbi_init() and add
> sbi_system_reset(). Use it in machine_restart() to request a cold
> reboot. If SRST isn't available or the call returns, fall back to
> machine_halt() as before. A failed reset request is logged.
> 
> Now that udelay() exists, also honour delay_millisecs before resetting
> or falling back.
> 
> As Arm and x86 do, call console_start_sync() first, so that pending
> console output is flushed before the reset. panic() already does this,
> but other callers, such as the 'R' debug key, don't.
> 
> A panic after sbi_init() but before preinit_xen_time() gets no delay,
> so it now reboots straight away, and one that happens on every boot
> becomes a reboot loop. With "noreboot", Xen powers off at the panic,
> as before.
> 
> Assisted-by: Claude
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
I think my reviewed-by from v2 could have been kept. But anyway:

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

