Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A83D606A320
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Kn/MUFSK
Received: from list by lists.xenproject.org with outflank-mailman.1534084.1715626 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdm8M-0000XA-KF; Wed, 16 Dec 2026 10:21:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534084.1715626; Wed, 16 Dec 2026 10:21:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdm8M-0000Wz-EW; Wed, 16 Dec 2026 10:21:18 +0000
Received: by outflank-mailman (input) for mailman id 1534084;
 Wed, 16 Dec 2026 10:21:17 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27e5ed1f400072f0@swg.vates.tech>)
 id 1xdm8L-0000Wt-2H
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:21:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdm8K-004iA4-1l
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 11:21:16 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27e5ed1f400072f0@swg.vates.tech>)
 id 6b22660f-e002-0a2a0a5209dd-0a2a450bba66-46
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:21:15 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27e5ed1f400072f0@swg.vates.tech>)
 id 6b22661b-b7e8-0a2a450b0019-b9ff1c229c13-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:21:15 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27e5ed1f400072f0.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 10:21:13 +0000
Received: from [100.68.94.6] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 605579201DA;
 Wed, 16 Dec 2026 10:21:12 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=z1NGr8LmakwLWlkp+cNFcfyLpwsM9ECkOOWZa7CrRjw=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Kn/MUFSKhBIToa6ORWXI59/D+1YH+i0ADHCoyGFAdgrdchlg1ncHvY4Sfd5m7zsO3Mrb4HdKC
 xRLyCGHN6wenXdMFyCHwMWlbpSbX/FY4CRoVlydiT80oOY77T95XsfIQrJf+U8jkOL/vcWTKUEu
 n4CRr5XE3B4GogAnqFMOE0aGk/jNKDwJ36fo4ZRqUk6ebqbmrjxo3XKHSUkjQFtskXXhE/TmyAh
 M7BRaEHsuVCQeusnwg8OFZ0WUn/G1t1FJwI+0QoCZINAokATiI0K1dtOg07wqkl1w5NQ7H0O0U2
 4cxq/FnpaGRQQfVJpfCKZj/bnogG0BWY64LTBBOD2dxw==
X-Zone-Loop: 649abdc3ace24ea81ca1efd5441fd4be73793eeb8ae2
x-campaign-type: default
x-transaction-id: 62fd8aa1-b0c1-49c8-bf96-0cd335734263
x-swg-uid: 01-7c5a74a8-a7ce-4df2-8e5d-22c67e07e628
X-Mailer: Sweego
Message-ID:
 <1797416473.8631fc262581453bbf619ec5b2062170.1a27e5ed1f400072f0@vates.tech>
x-swg-bid: 1797416473.8631fc262581453bbf619ec5b2062170.1a27e5ed1f400072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 21/42] xen/riscv: add guest load emulation for
 trapped MMIO accesses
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
In-Reply-To: <cd289a82-bbdd-4f50-a28a-e8d17407c564@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <21be4f2eb080dde50e18c4d1c948570bdd01e27a.1794562488.git.oleksii.kurochko@gmail.com>
 <1797258940.8631fc262581453bbf619ec5b2062170.1a274fb0f36000a182@vates.tech>
 <cd289a82-bbdd-4f50-a28a-e8d17407c564@gmail.com>
Date: Wed, 16 Dec 2026 11:21:06 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797416467; l=972;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=O/egC8IQR4vY6PdCBQOkMu0RGpESvUK9ts9fUC8MFNQ=;
 b=XyWbZtiQG0CYEyyuFxeVPiIG8TyePJESY040hdLOwS64BsjK7qL7rrkFw976HqIAipaNTiV8C
 TU9RHCsJu1vDLyPLRWDcH2xhhx6ih4qRwauAIAfp/F1BtpwY8TsUV3Q
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797416472616
X-purgate-ID: tlsNG-42698a/1797416475-190CD9EA-5688B076/0/0
X-purgate-type: clean
X-purgate-size: 972
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 17:35:06+01:00, Oleksii Kurochko wrote:
> On 12/14/26 3:35 PM, Baptiste Le Duc wrote:
> 
> >> [ ... 111 lines skipped ... ]
> > I'm not sure to understand this comment, is it describing h/w behavior
> > as x0 always read as zero?
> 
> Yes, it's the architectural behaviour: x0 is hardwired to zero, so a
> load into it still performs the access (which matters for MMIO, where
> a read may have side effects), but its result is discarded. Skipping
> the write also keeps regs->zero at 0, which guest_gpr() relies on when
> x0 is a source operand. I'll reword the comment to say so:
> 
>      /*
>       * Per the ISA, x0 always holds zero: a load into it still takes place,
>       * but its result is discarded, and regs->zero has to stay 0.
>       */
> 
> Is it clearer now? Better suggestions?
Yes it definitly is. Thanks!
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

