Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4E7606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=job0h811
Received: from list by lists.xenproject.org with outflank-mailman.1536928.1716725 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe9IX-00033k-8r; Thu, 17 Dec 2026 11:05:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536928.1716725; Thu, 17 Dec 2026 11:05:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe9IX-00033d-64; Thu, 17 Dec 2026 11:05:21 +0000
Received: by outflank-mailman (input) for mailman id 1536928;
 Thu, 17 Dec 2026 11:05:20 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a283ad84ad000b29b@swg.vates.tech>)
 id 1xe9IW-00033X-3E
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 11:05:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe9IV-00DfdD-1S
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:05:19 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a283ad84ad000b29b@swg.vates.tech>)
 id 6b23c1e9-bab6-0a2a0a5309dd-0a2a4506e36c-20
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 12:05:19 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a283ad84ad000b29b@swg.vates.tech>)
 id 6b23c1ee-195a-0a2a45060019-b9ff1c23b37d-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 12:05:18 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a283ad84ad000b29b.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 11:05:16 +0000
Received: from [100.68.94.6] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 02FA89201DA;
 Thu, 17 Dec 2026 11:05:15 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=x1xVu00csiiBhCoLCf6bHBF+VFoDR/VkovWPcZeA6SQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=job0h811vZW4lqu2IlDpcZrfyPSMSMca6Cj/5ec7YbW4JwtqnBA0lTCbxncjJLW3jGavECVqk
 smSPmkip6W3dZ1IxJwUopaJEEfe9F+5KZQQcbEoYRjfTx8PDrYuluoMmlafz1buXaSNfmmnsk+x
 W8RnGjh9zeUqeZq5wONpFmAyghOfWZSC0k5F4V04qgDDfJdO0ZlQ2IdWSMYbICIMwkPWmG32AAl
 ZYiBM9Zel00PrQYbN5OlUmTcojfbRbInAs84LdAQ7la0NDH7Va80lJWv5eqkStdgyQ27hmhv7aV
 UDW5GWMiJsbmDu0TWN2KXtxKuCTZzTE+areIpzZP+F0Q==
X-Zone-Loop: 51db0864c6d6b268c505d2952f3feab62e3bc6765083
x-campaign-type: default
x-transaction-id: 0e8a0fcf-9378-4fe2-a018-63e30e6ce66b
x-swg-uid: 01-68b397d2-cec7-41d5-8aa7-9c4752149d38
X-Mailer: Sweego
Message-ID:
 <1797505516.8631fc262581453bbf619ec5b2062170.1a283ad84ad000b29b@vates.tech>
x-swg-bid: 1797505516.8631fc262581453bbf619ec5b2062170.1a283ad84ad000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 29/42] xen/riscv: wake up a descheduled vCPU on a
 guest external interrupt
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
In-Reply-To: <d28d64d0-9828-49b8-ae2e-981775d8a45c@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <bc6e8e3c575a23b8e13f55b8f83bf3f8904b0833.1794562488.git.oleksii.kurochko@gmail.com>
 <1797438346.8631fc262581453bbf619ec5b2062170.1a27fac94c800072f0@vates.tech>
 <d28d64d0-9828-49b8-ae2e-981775d8a45c@gmail.com>
Date: Thu, 17 Dec 2026 12:05:10 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797505510; l=1907;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=Bk0sYdO4Nchgi0Ltvt45enksxplytwwcs524ZCVuwYI=;
 b=fPCDZXpwhNUklO2LIXIRJkO04lD5wKkz5BZqPjTyyr7COboKtDBYKch0gDbQ6lZ89aOPiDE+q
 4Q78zrOIh0TD+qeJDSdJzWbGeQA8FhpWtY1IZLRnUaz+wDHCZUEwKug
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797505516238
X-purgate-ID: tlsNG-16d1c6/1797505518-FEE7677B-0824C6AC/0/0
X-purgate-type: clean
X-purgate-size: 1907
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 11:20:07+01:00, Oleksii Kurochko wrote:
> On 12/16/26 5:25 PM, Baptiste Le Duc wrote:
> 
> >> [ ... 142 lines skipped ... ]
> > 
> > Nit: here we are acking the interrupt, right? Could we have a small
> > comment like:
> > 
> >      /* Ack the interrupt */
> 
> Not quite: there is nothing to ack. HGEIP is read-only and shows a
> file's interrupt until the guest takes it from the file, and the SGEI
> fires as long as HGEIP & HGEIE is non-zero. So the handler masks the
> files in HGEIE, to keep the SGEI from firing again until the vCPUs have
> run, and imsic_ctxt_switch_from() unmasks a file when its vCPU is
> switched out. I'll add:
> 
>      /*
>       * HGEIP can't be cleared: it shows a file's interrupt until the guest
>       * takes it. Mask the files in HGEIE instead, so that the SGEI doesn't
>       * keep firing; imsic_ctxt_switch_from() unmasks a file again when the
>       * vCPU owning it is switched out.
>       */
> 
> Does it make sense to you?
Now I undestand, I don't think it worth adding this comment, or, imo
it could be shorter like:
        /* SGEI fired, stop to observe files. */
> [ ... 94 lines skipped ... ]
> and its commit message describing both cases:
> 
>      old pCPU of v                     new pCPU of v
>      -------------                     -------------
>      v switched out: HGEIE[a] = 1
>      v moved to the new pCPU
>                                        v switched in:
>                                          HGEIE left alone
>                                        v switched out again before
>                                        entering the guest:
>                                          HGEIE left alone
>      MSI to file a: SGEI, v kicked
> 
> 
> Will it be better?
It is, thanks for this very detailed explanation!

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

