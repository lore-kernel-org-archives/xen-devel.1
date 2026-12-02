Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6C3606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=fT1Tlg68
Received: from list by lists.xenproject.org with outflank-mailman.1509811.1702412 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhRw-0001gI-W5; Wed, 02 Dec 2026 10:20:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509811.1702412; Wed, 02 Dec 2026 10:20:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhRw-0001gB-TJ; Wed, 02 Dec 2026 10:20:32 +0000
Received: by outflank-mailman (input) for mailman id 1509811;
 Wed, 02 Dec 2026 10:20:31 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236451837000637a@swg.vates.tech>)
 id 1xYhRv-0001g5-Ml
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:20:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYhRu-00HVIi-F7
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:20:30 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236451837000637a@swg.vates.tech>)
 id 6b0ff0e5-bab6-0a2a0a5309dd-0a2a4507d5c4-36
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:20:30 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236451837000637a@swg.vates.tech>)
 id 6b0ff0ee-b4ea-0a2a45070019-b9ff1c2392a9-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:20:30 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a236451837000637a.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 10:20:27 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id A9CA6804C8;
 Wed,  2 Dec 2026 11:20:26 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=6AdGFio1J6DAVQIvw33AASIVdQ04dOzkEfbMJX8FRL4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=fT1Tlg68RgCFoAjSIA8lr242ud9mEb1nwmQQqDiZuqgHZNVkOds74UE1asXFex5kYUjFyyTnc
 8FHJ0aClGUqumgvZMtafC6csLYY/SR7OPHwZ+jAHSJPxFLUybLzH1g43I2WMsLkOoL8cBP6P4E4
 6yWtFL7Y3e3t8Gh5hbZxjN+5GpM4u/qzxATJNc0wpqBUiPrwc4yOh1E4UYBuxZGgBEmCd5RGdDZ
 kFdbfQvwK0D9/Wm2PH9fgaYTseNjJIivBgtBGFwqudTGyk6JVl+BrHnavfu3u51QXKwj49HIs2w
 Oi8lE8ev6qF/N1b3+gdNeGNeVwkZBz8S+WWBSRNdPuNg==
X-Zone-Loop: 63fb108e17c0b74c5d56f9df27fcdbbfa4ca93182adb
x-campaign-type: default
x-transaction-id: f98ea5a4-3e69-41c6-8fb7-dc57d6122ab2
x-swg-uid: 01-b60136bc-79aa-4b02-bcaa-5e464babe413
X-Mailer: Sweego
Message-ID:
 <1796206827.8631fc262581453bbf619ec5b2062170.1a236451837000637a@vates.tech>
x-swg-bid: 1796206827.8631fc262581453bbf619ec5b2062170.1a236451837000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] xen/riscv: simplify aplic_init_hw_interrupts()
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <20261202084022.42415-1-oleksii.kurochko@gmail.com>
References: <20261202084022.42415-1-oleksii.kurochko@gmail.com>
Date: Wed, 02 Dec 2026 11:20:19 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796206821; l=1379;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=dMsVs6fBxRugd83oVVSen3e3w6EDAdkBwhpdsc7kAv0=;
 b=+zkg3vt8ymaL1/GD2YMEWhjs/0N90Y1LSo+X96gT5rINTyGpsT9u3Xslyvypm/UO86TTkJBQ6
 g5/VZq9Ii1HBMrztAl4YrNXa3jMgxB3+j+yDNmOpAK6ZsVIBBNV3r0Z
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796206826885
X-purgate-ID: tlsNG-ef75cf/1796206830-37CD7AE4-8145DE5A/0/0
X-purgate-type: clean
X-purgate-size: 1379
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> aplic_init_hw_interrupts() clears all enable bits via clrie[], then
> writes 0 to sourcecfg[i] and APLIC_DEFAULT_PRIORITY to target[i] for
> each source. However, writing 0 to sourcecfg[i] makes source i inactive
> (D = 0, SM = Inactive) and, per the AIA spec, the pending and enable
> bits and target[i] of an inactive source are read-only zero. Thus the
> clrie[] loop is redundant and the target[i] write is ignored. Moreover,
> domaincfg.DM is set right after, and in MSI delivery mode the low bits
> of target[i] are EIID rather than IPRIO, so a default priority isn't
> needed at all.
> 
> Drop the clrie[] loop, the target[i] write and APLIC_DEFAULT_PRIORITY.
> To still prevent a source left active by firmware from raising an
> interrupt while the sources are being made inactive, clear domaincfg.IE
> first, keeping DM so as not to switch the delivery mode.
> 
> Also, as domaincfg.DM is WARL and Xen supports only MSI delivery mode,
> check that DM reads back as 1 and panic otherwise, instead of relying
> on the ASSERT()s in the IRQ paths.
> 
Nit: don't we want to have a `Fix:` tag, it may be too much for this as it is
not a bug, but at least I think we should reference the commit which
introduced the write to target[i] no?

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

