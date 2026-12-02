Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BEC606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ijKbIzzk
Received: from list by lists.xenproject.org with outflank-mailman.1509720.1702334 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgYi-0006KX-DU; Wed, 02 Dec 2026 09:23:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509720.1702334; Wed, 02 Dec 2026 09:23:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgYi-0006KQ-Ad; Wed, 02 Dec 2026 09:23:28 +0000
Received: by outflank-mailman (input) for mailman id 1509720;
 Wed, 02 Dec 2026 09:23:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23610d442000637a@swg.vates.tech>)
 id 1xYgYh-0006KA-6X
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:23:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYgYg-00HHnA-Gr
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:23:26 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23610d442000637a@swg.vates.tech>)
 id 6b0fe387-8faa-0a2a0a5109dd-0a2a4503a8a4-18
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:23:26 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23610d442000637a@swg.vates.tech>)
 id 6b0fe38e-fae8-0a2a45030019-b9ff1c22a733-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:23:26 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23610d442000637a.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 09:23:22 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 7638A834AF;
 Wed,  2 Dec 2026 10:23:21 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=hyjdsF8vnWlUC8753XcSh3ciI2oOGe2HvvzvCM1mRGw=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=ijKbIzzk4EE2MIVQ+cm0E/9kC1Dq9h/vYtvVNsm8mee1Jx6hZzA6beno74QSTTrU53O/VqFkp
 pbk7nlGfTQ1nX+ti7bfODN9whNakNCq0nGVrrHpLrfVtYBVEoZY3q2qayiOaTuFGBrB5dgrRH/p
 hKa9jWG597vpwBy1E78brJ8lKO1Uuzbm5au0a3oqeaH931yB0wAjD1E1XG+e3ai5P20lFE7qYOV
 EUd4YOvsJM3vqzhzUYn0gz4xYF/905bWGPQNbMDCigUSINdgw4fWa/OpEW9tvWZF5IbkEDUN/3Q
 ukOKa2VlOrzyYOS0aukgCUd+81axxaUdpa6+3VAbTllA==
X-Zone-Loop: d6d822e53dd7c58ce51cd219ce032833d9eb3ac02070
x-campaign-type: default
x-transaction-id: a4c163c9-f22e-4109-affa-280396f2a929
x-swg-uid: 01-12035a53-1512-478e-be88-5a4ef2362696
X-Mailer: Sweego
Message-ID:
 <1796203402.8631fc262581453bbf619ec5b2062170.1a23610d442000637a@vates.tech>
x-swg-bid: 1796203402.8631fc262581453bbf619ec5b2062170.1a23610d442000637a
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
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, andrew.cooper3@citrix.com, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, roger@xenproject.org, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Doug Goldstein <cardoe@cardoe.com>
In-Reply-To: <MA0PR01MB9217CED3A5071290D72A9F13FD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB92172A4B42B995BB702BE6BDFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <1796199983.8631fc262581453bbf619ec5b2062170.1a235dca8b7000637a@vates.tech>
 <MA0PR01MB9217CED3A5071290D72A9F13FD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Date: Wed, 02 Dec 2026 10:23:16 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203396; l=631;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=jIKfIEla8XUmphWomDxCWOakinpvKsGG1S68Vz65ay0=;
 b=x7iC32A/7zJ1mZOb0ssKrTnhXSg+Uq5eXoJBgRMG4Ja+kFRhDrTkrdDGBf+WjHuAF+VHmS3FP
 SojWjDdNCGwBjXQ6wAHZfAZUcmXvLqZy2HOOnecHqVqWPg8b0p52YeK
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796203401700
X-purgate-ID: tlsNG-33051d/1796203406-6D8D54E9-63811E61/0/0
X-purgate-type: clean
X-purgate-size: 631
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 08:37 +0000, Anandu Padinhare wrote:
> On Wed, 02 Dec 2026, Baptiste Le Duc wrote:
> > Do we need a new file for a single function? cpu_khz and get_s_time()
> > already live in time.c, and Arm puts its udelay() there too
> > (xen/arch/arm/time.c). Moving it there would avoid the new file and the
> > Makefile change.
> 
> x86 keeps its udelay() on its own in xen/arch/x86/delay.c, which is the
> layout I followed, but I'm happy to move it into time.c in v3 if that's
> preferred.
Yes I saw that, but we'd prefer to keep in time.c for the moment, thx.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

