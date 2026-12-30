Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E2F606A689
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Fa4I1xD5
Received: from list by lists.xenproject.org with outflank-mailman.1552656.1724160 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiukx-00044h-D5; Wed, 30 Dec 2026 14:34:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552656.1724160; Wed, 30 Dec 2026 14:34:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiukx-00044a-AR; Wed, 30 Dec 2026 14:34:23 +0000
Received: by outflank-mailman (input) for mailman id 1552656;
 Wed, 30 Dec 2026 14:34:22 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c75f89210008dff@swg.vates.tech>)
 id 1xiukw-00044U-Fh
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:34:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiukv-007PIO-Sa
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:34:21 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c75f89210008dff@swg.vates.tech>)
 id 6b351661-8faa-0a2a0a5109dd-0a2a45078f26-12
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:34:21 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c75f89210008dff@swg.vates.tech>)
 id 6b35166d-b4ea-0a2a45070019-b9ff1c129d77-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:34:21 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c75f89210008dff.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 14:34:16 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id E7A7992003E;
 Wed, 30 Dec 2026 14:34:15 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=4TBj2yjieuSZo3CG4Fwz63kHJEk3Y6f44KsLRe43yVo=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Fa4I1xD538MxYke22ZH4gTFLG/Z6uNKYk3ALWf+mDBJFdCLF+trk3GBgpjTPbWTwRM7V9YbJu
 mDQdP6BiLSSkpVHj1zrbjTYK90ZIGTWuTX7Rv8SUT5VbsTTTulkRVrHBbLiG6uKTwHLfbbHRGVo
 1WiSoiTN5AHHhgQZ7lw9ln9QiqIlto47vLSJX4Nt4pmNt0XL+DmsqG+qcdScc2HG9Q85ONF0iPP
 1HxULa7RfQLjK4VbJXOjTt8DlQSm19yzSJKI/SdwYcsDsx3cA7i87OqhvmEHhKHjk2xB+XzXJaN
 /NRRVZid5Y98dtPvhvoi69soCaZm8ERNNlEDAYZI9MCQ==
X-Zone-Loop: 0c9b6d7f7d6d35a8b42b97dd8b82c3810d9c39d9f4dc
x-campaign-type: default
x-transaction-id: 2462f34f-4fd1-4ec9-b7ae-be7f7dcea583
x-swg-uid: 01-cee44257-0e5f-46cd-81fe-3cb70b644350
X-Mailer: Sweego
Message-ID:
 <1798641256.8631fc262581453bbf619ec5b2062170.1a2c75f89210008dff@vates.tech>
x-swg-bid: 1798641256.8631fc262581453bbf619ec5b2062170.1a2c75f89210008dff
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 04/39] xen/riscv: implement virtual APLIC MMIO
 emulation
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Romain Caritey <Romain.Caritey@microchip.com>
In-Reply-To: <7b5e25e1-02f9-41a2-886d-74e6b67a2170@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <bac944d6ad9a6d545b6f01f64c8238e5381691e5.1798106449.git.oleksii.kurochko@gmail.com>
 <1798558415.8631fc262581453bbf619ec5b2062170.1a2c26f7851000ce5a@vates.tech>
 <7b5e25e1-02f9-41a2-886d-74e6b67a2170@gmail.com>
Date: Wed, 30 Dec 2026 15:34:10 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798641250; l=3521;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=kFuqkPzUelWRXe/RiTnQ2cqli2nB5H3/FjWquCm0G+I=;
 b=6Rqt78Qvs7nhz8+DMslH6LDDXL9PFAy4hQsxIjfftHN/pHAi50Xfwge8u39kDgPCnxn40x/Q5
 4a+g59nviCyDRy9Wb+fv4TzuOhAPgukAusTzRqXMIIAk24rhWuH7W1t
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798641256166
X-purgate-ID: tlsNG-ef75cf/1798641261-A56C2AE4-AD5FC0E7/0/0
X-purgate-type: clean
X-purgate-size: 3521
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-30 11:33 +0100, Oleksii Kurochko wrote:
> [ ... 6 lines skipped ... ]
> > Just for my understanding, when you said "the ones a h/w IRQ is routed
> > to", you are talking about the domain, right? The sentence confuses me,
> > as it could also be interpreted as the h/w IRQ being routed to the h/w
> > sources of a domain, which is nonsense.
> 
> Both, in a way: route_irq_to_guest(d, virq, irq) passes the physical IRQ
> through to the domain and connects it to source virq of the domain's
> vAPLIC, with virq == irq. A source of the domain (a vIRQ) and the
> physical IRQ are thus different things which happen to share a number,
> and a source may also have no physical IRQ at all (a virtual source,
> whose line an emulator in Xen drives).
> 
> I'll reword it to make that explicit:
> 
>    Only the h/w (passed-through) sources of a domain are emulated: those a
>    physical IRQ passed through to the domain is connected to (see
>    vintc->hw_irqs). As a vIRQ has the number of its physical IRQ, the
>    accesses to their registers are passed through to the registers of the
>    same sources in the physical APLIC.
> 
> Is it clear now?
Yes it is! IIUC, it would mean that a virtual source could doesn't have
physical IRQ number at all (which seem logic though). Is my
architectural understanding correct ?

             h/w source

  HW         device
               |
               v
             physical APLIC         (no physical IRQ)
               |
  -------------|---------------------------------------
               | pIRQ n             virtual source
               |
  Xen          v                    emulator in Xen
             route_irq_to_guest()     |
               |                      |
               v                      v
             vAPLIC source n        vAPLIC source m
               |                      |
  -------------|----------------------|----------------
               | vIRQ n (== pIRQ n)   | vIRQ m
  Guest        v                      v
             driver                 driver

> [ ... 71 lines skipped ... ]
> The ASSERT() above checks only that the lock of the source is held, not
> that IRQs are off: spin_lock() would leave them on, and spin_is_locked()
> doesn't even tell that this CPU is the holder.
> 
>      /* IRQs are already off under the caller's lock of the source. */
>      ASSERT(!local_irq_is_enabled());
>      read_lock(&vimsic_state->vsfile_lock);
> 
> read_lock() rather than read_lock_irqsave() is fine here only because
> IRQs are off: vsfile_lock is taken with IRQs off elsewhere (e.g.
> imsic_ctxt_switch_{from,to}()), and a lock has to be taken either always
> with IRQs off or always with them on. The comment says why they are off
> here, and the ASSERT() checks it, so that a caller taking the lock of 
> the source without disabling IRQs gets caught.
> 
> So this ASSERT() is only needed to catch the case if this statement will 
> be changed. I am okay to drop it generally as this function is static 
> and is called from the place which guarantees IRQs are off.
> 
> I will drop ASSERT() and keep only the comment.
> 
> Are you okay with that?
>
Ah I see, I was mixing up the two locks. I'd be okay to keep the
ASSERT() as it makes the precondition more clear but maybe name the lock
explicitly in it, e.g.:

/* IRQs are already off: callers use spin_lock_irqsave() on the source. */

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

