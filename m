Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9471606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=eN7H3OzX
Received: from list by lists.xenproject.org with outflank-mailman.1524222.1710770 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2Py-0003zD-Os; Fri, 11 Dec 2026 15:20:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524222.1710770; Fri, 11 Dec 2026 15:20:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2Py-0003z5-Km; Fri, 11 Dec 2026 15:20:18 +0000
Received: by outflank-mailman (input) for mailman id 1524222;
 Fri, 11 Dec 2026 15:20:17 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265b0cd660002dc8@swg.vates.tech>)
 id 1xc2Px-0003xe-3O
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:20:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc2Pw-009c3B-GM
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:20:16 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265b0cd660002dc8@swg.vates.tech>)
 id 6b1c14a8-e002-0a2a0a5209dd-0a2a4507a412-20
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:20:16 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265b0cd660002dc8@swg.vates.tech>)
 id 6b1c14b0-b4ea-0a2a45070019-b9ff1c23949b-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:20:16 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a265b0cd660002dc8.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 15:20:15 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id CC3BC833DF;
 Fri, 11 Dec 2026 16:20:14 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=/Y0wOfAJb4/etO9tGC+BfmullshcEZxH3MS7O7qzCGU=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=eN7H3OzXtFTRPeFENXT3oPCX8pyqZj9S9Pl/MtAf+qU4asu5iBIR1CbIDv1rCJfK0Zx028IAP
 gFIAMWfeoWoT0C8z9BnFGCKUfjqJddhPSElgdtrjNwUT/1PgHPV0XmTVfs6nlCtkw4KVnJXtG0n
 13QkKhi5YtLuNn1gN1V+SrFj77Gb+e76uGlHgKh1O8Jwc7FXOAIzcs32GKnglDphnARL7jDZZqv
 H2uofxrxm/eS6+rjmM22aTFJiZ486cKd4ArHr6BtlIMaidgVTcaalEzSpMkTY2+a6aHDp5Qww+j
 y4/5i6cbxSGwVmsNPDIATNhrrRTROsGYVLTmPiNfwZqA==
X-Zone-Loop: 8e13f17ac116a134950ce31084c90dde8566cc42876d
x-campaign-type: default
x-transaction-id: 2033306b-ac48-4d1d-9960-50ed5f18383c
x-swg-uid: 01-719f76ba-f017-40e5-98b1-af2ace1afe0f
X-Mailer: Sweego
Message-ID:
 <1797002415.8631fc262581453bbf619ec5b2062170.1a265b0cd660002dc8@vates.tech>
x-swg-bid: 1797002415.8631fc262581453bbf619ec5b2062170.1a265b0cd660002dc8
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/2] xen/riscv: don't expose Smstateen to guests
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Carlo Caione <ccaione@baylibre.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
In-Reply-To: <20261211-riscv-guest-stateen-v3-2-d75649d5b54d@baylibre.com>
References: <20261211-riscv-guest-stateen-v3-0-d75649d5b54d@baylibre.com>
 <20261211-riscv-guest-stateen-v3-2-d75649d5b54d@baylibre.com>
Date: Fri, 11 Dec 2026 16:20:07 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002409; l=579;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=5ZkJ1CTKswFc+wsnCbBCl1Bl5AlJ486cTlI4iTVWP3o=;
 b=pRNO5e7U6pKm6vP6rSFAbM3EOqE56ENbFXSCWYjrnuXMTZfUDzeZG3CTIFBBZu85HVPK57AMg
 MSQ5LN4a7hpBnqt/MfqyaNyJ+JikII12w6vZlR61iYmWyCHL4NyCTM7
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797002415051
X-purgate-ID: tlsNG-ef75cf/1797002416-A5AC0AE4-8FA0BAC2/0/0
X-purgate-type: clean
X-purgate-size: 579
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 13:07:56 +0100, Carlo Caione <ccaione@baylibre.com> wrote:
> Guests are told about Smstateen in "riscv,isa" whenever the host has it,
> yet Xen never sets hstateen0-3.SE, so any guest access to sstateen0-3
> raises a virtual instruction exception, delivered to the guest as an
> illegal instruction one. Nothing these CSRs could enable for a guest's
> user mode (Zfinx, Zcmt, custom state) is supported for guests either.
> 
> 
> [...]

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

