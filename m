Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EA2606A31D
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=dthbb7dbv5ayrhrxbi64o3hrai.protonmail2 header.b=D06PUaz6
Received: from list by lists.xenproject.org with outflank-mailman.1527283.1712007 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcUSu-00052r-CL; Sat, 12 Dec 2026 21:17:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1527283.1712007; Sat, 12 Dec 2026 21:17:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcUSu-00052k-9P; Sat, 12 Dec 2026 21:17:12 +0000
Received: by outflank-mailman (input) for mailman id 1527283;
 Sat, 12 Dec 2026 21:17:12 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcUSt-00052S-OU
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 21:17:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcUSt-00AQCD-3k
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 22:17:11 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1db97e-e002-0a2a0a5209dd-0a2a4508995e-42
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 22:17:10 +0100
Received: from [185.70.43.166] (helo=mail-43166.protonmail.ch)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1db9d6-f659-0a2a45080019-b9462ba69631-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 22:17:10 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=dthbb7dbv5ayrhrxbi64o3hrai.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=dthbb7dbv5ayrhrxbi64o3hrai.protonmail2; t=1797110230;
	x=1797369430; bh=1WKbRUDPdPrwH/9wwqQcnCLBjiNmoLSg5jdOmgnAodY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=D06PUaz6CY8Hr47TDxJTon8k10jKRZ+MpUzEQM9qRFpLQFQdABcgmVfmrjr6Ne6wg
	 Eay0gF0SuDWYA0KxpAzmP4jLleymzIgQbYDTaYQLy9hyLEBhEoqeZM7+8KEheoy+WS
	 75+z/TismQpJK5ocNJN6BV71FYBTLwfM49Ac/bOWPo0E19p1IJkTnTwlPvQENoV6p3
	 Ic//NiQJPOJHiu2T8OZmqMd83QQ+WQo+UMglc2rDXE/z/gaoTMjFQMQax9WdJ8l3SR
	 E0VUSjG0AZ3XXoMnepVZXrYEqY6QRvCC1JXq6SsbX+SJ63UtAu3QxYJ9shIUbJrx4U
	 BbCc9MamxjchA==
Date: Sat, 12 Dec 2026 21:17:04 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>
Subject: [RFC PATCH 1/2] VT-d: clear_fault_bits() should walk all fault recording registers
Message-ID: <179711021235.3735659.13639715847617383918@proton.me>
In-Reply-To: <179711021235.3735659.5086459426218107048@proton.me>
References: <179711021235.3735659.5086459426218107048@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: feb2ee773a4685b9c761e96ef7b45f04af44f8c2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c1860d/1797110230-D6F5F87B-2462E50D/0/0
X-purgate-type: clean
X-purgate-size: 1516
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The end of the loop is computed as the offset of the first fault
recording register plus the number of registers, without scaling the
count by the register size.  With N registers the loop therefore stops
after ceil(N / 16) of them, i.e. after the first one on all hardware
with up to 16 of them, and F bits left set in the other registers are
not cleared when the IOMMU is (re)enabled.

Scale the count by PRIMARY_FAULT_REG_LEN, as __do_iommu_page_fault()
does when indexing the same registers.

Fixes: 80589800ae62 ("VT-d: clear_fault_bits() should clear all fault bits"=
)
---
RFC without Signed-off-by, prepared with an AI coding assistant;
see the cover letter for why and for the test results.

 xen/drivers/passthrough/vtd/iommu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/xen/drivers/passthrough/vtd/iommu.c b/xen/drivers/passthrough/=
vtd/iommu.c
index b41a1d41c8..c463e24b96 100644
--- a/xen/drivers/passthrough/vtd/iommu.c
+++ b/xen/drivers/passthrough/vtd/iommu.c
@@ -2424,7 +2424,8 @@ void clear_fault_bits(struct vtd_iommu *iommu)
     if ( dmar_readl(iommu->reg, DMAR_FSTS_REG) & DMA_FSTS_PPF )
     {
         unsigned int reg =3D cap_fault_reg_offset(iommu->cap);
-        unsigned int end =3D reg + cap_num_fault_regs(iommu->cap);
+        unsigned int end =3D reg + cap_num_fault_regs(iommu->cap) *
+                                 PRIMARY_FAULT_REG_LEN;
=20
         do {
            dmar_writel(iommu->reg, reg + 12, DMA_FRCD_F);


