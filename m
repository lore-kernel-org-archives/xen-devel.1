Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BB7606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=FgCXub87
Received: from list by lists.xenproject.org with outflank-mailman.1537174.1716869 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzt-0003ZQ-GF; Thu, 17 Dec 2026 12:54:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537174.1716869; Thu, 17 Dec 2026 12:54:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzt-0003ZG-Cq; Thu, 17 Dec 2026 12:54:13 +0000
Received: by outflank-mailman (input) for mailman id 1537174;
 Thu, 17 Dec 2026 12:54:11 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28411275c000b29b@swg.vates.tech>)
 id 1xeAzr-0003Wo-R8
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:54:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAzr-00E3Zj-7e
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:54:11 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28411275c000b29b@swg.vates.tech>)
 id 6b23db6d-2eae-0a2a0a5409dd-0a2a450aac78-26
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:54:11 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28411275c000b29b@swg.vates.tech>)
 id 6b23db72-f2d2-0a2a450a0019-b9ff1c239981-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:54:11 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a28411275c000b29b.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:54:06 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id DE0AE9201DA;
 Thu, 17 Dec 2026 12:54:05 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=MfCUlYww/+JGrVxJ5/6+p+hhvtylOOMpBmmnJKwbBDA=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=FgCXub87Cie9s0iV5H7FOcOautPAcg4kzwMuJA09CraO20dwGaWgiy+KKGLZC5qv2J4une/9l
 VJvVDhD8OBRzIO4H9fpNOkOMoyqnVdip1OB5Qx9sQhdrYhqZmjM20+5quTIExiQGPiAybYWGSmp
 838lvkQwq8b2Ow+6fU9dPe6VAxQAi1bYq1ZmlykvX3I4yul/Nexy/D/pQBDDRtNUEZtaZnOPCCM
 geJPfIaYR1KFa8LVeSd2iFQsGtTRVaq2OJ/P0qYIVTUUIkhxZR7bZBpeHa9i63nxhMBhl2Ibf95
 vq8xCxVE4lEFiljALMNacy32dRV9EqShoggRxQ7FzQOQ==
X-Zone-Loop: 747cf368585de818b1a9d3b45e66de2cf421daf97af4
x-campaign-type: default
x-transaction-id: 11096779-361d-4d47-9c27-7ebea6ae0f2e
x-swg-uid: 01-e6c342b1-a6b7-4ac8-8add-b06a1b5bf297
X-Mailer: Sweego
Message-ID:
 <1797512046.8631fc262581453bbf619ec5b2062170.1a28411275c000b29b@vates.tech>
x-swg-bid: 1797512046.8631fc262581453bbf619ec5b2062170.1a28411275c000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v2 11/12] x86/xstate: Drop the fallbacks for a vCPU with xcr0 == 0
Date: Thu, 17 Dec 2026 13:54:00 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.f5.843aac46bb59f230.1a2841125d6.f0e3df3f6c0630a4=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797512046039
X-purgate-ID: tlsNG-4011c0/1797512051-599C1CFC-3CC65F83/0/0
X-purgate-type: clean
X-purgate-size: 4455
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.f5.843aac46bb59f230.1a2841125d6.f0e3df3f6c0630a4=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Now that a vCPU's xcr0 starts at X86_XCR0_X87 and its xcr0_accum always
includes XSTATE_FP_SSE, neither can be 0 and xcr0_accum never lacks x87
or SSE=2E

Drop the "?: XSTATE_FP_SSE" fallbacks when loading the guest's XCR0 in
__context_switch(), fpu_xsave() and fpu_xrstor(), and stop adding
XSTATE_FP_SSE to xcr0_accum around XSAVE/XRSTOR=2E

xstate_uncompressed_size() no longer has a meaningful answer for 0:
assert that x87 is included instead=2E  The only caller which could still
pass 0 is the registration of the CPU_XSAVE record, with xfeature_mask
on a host without XSAVE: give it the size of the record header there,
which is what it got before=2E

No functional change=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
Same remark regarding !xfeature_mask cases that need special
handling=2E
---
 xen/arch/x86/domain=2Ec  | 2 +-
 xen/arch/x86/hvm/hvm=2Ec | 4 +++-
 xen/arch/x86/i387=2Ec    | 8 ++++----
 xen/arch/x86/xstate=2Ec  | 3 +--
 4 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/xen/arch/x86/domain=2Ec b/xen/arch/x86/domain=2Ec
index cdf573e341=2E=2E9f3b7a839c 100644
--- a/xen/arch/x86/domain=2Ec
+++ b/xen/arch/x86/domain=2Ec
@@ -2177,7 +2177,7 @@ static void __context_switch(void)
         memcpy(stack_regs, &n->arch=2Euser_regs, CTXT_SWITCH_STACK_BYTES)=
;
         if ( cpu_has_xsave )
         {
-            if ( !set_xcr0(n->arch=2Excr0 ?: XSTATE_FP_SSE) )
+            if ( !set_xcr0(n->arch=2Excr0) )
                 BUG();
=20
             if ( cpu_has_xsaves && is_hvm_vcpu(n) )
diff --git a/xen/arch/x86/hvm/hvm=2Ec b/xen/arch/x86/hvm/hvm=2Ec
index d066499c90=2E=2Efd26381a38 100644
--- a/xen/arch/x86/hvm/hvm=2Ec
+++ b/xen/arch/x86/hvm/hvm=2Ec
@@ -1590,7 +1590,9 @@ static int __init cf_check hvm_register_CPU_save_and=
_restore(void)
                         hvm_save_cpu_xsave_states,
                         NULL,
                         hvm_load_cpu_xsave_states,
-                        HVM_CPU_XSAVE_SIZE(xfeature_mask) +
+                        (xfeature_mask ? HVM_CPU_XSAVE_SIZE(xfeature_mask=
)
+                                       : offsetof(struct hvm_hw_cpu_xsave=
,
+                                                  save_area)) +
                             sizeof(struct hvm_save_descriptor),
                         HVMSR_PER_VCPU);
=20
diff --git a/xen/arch/x86/i387=2Ec b/xen/arch/x86/i387=2Ec
index c6796bc97b=2E=2E61e01659e4 100644
--- a/xen/arch/x86/i387=2Ec
+++ b/xen/arch/x86/i387=2Ec
@@ -28,10 +28,10 @@ static inline void fpu_xrstor(struct vcpu *v, uint64_t=
 mask)
      * XCR0 normally represents what guest OS set=2E In case of Xen itsel=
f,
      * we set the accumulated feature mask before doing save/restore=2E
      */
-    ok =3D set_xcr0(v->arch=2Excr0_accum | XSTATE_FP_SSE);
+    ok =3D set_xcr0(v->arch=2Excr0_accum);
     ASSERT(ok);
     xrstor(v, mask);
-    ok =3D set_xcr0(v->arch=2Excr0 ?: XSTATE_FP_SSE);
+    ok =3D set_xcr0(v->arch=2Excr0);
     ASSERT(ok);
 }
=20
@@ -117,10 +117,10 @@ static inline void fpu_xsave(struct vcpu *v)
      * XCR0 normally represents what guest OS set=2E In case of Xen itsel=
f,
      * we set the accumulated feature mask before doing save/restore=2E
      */
-    ok =3D set_xcr0(v->arch=2Excr0_accum | XSTATE_FP_SSE);
+    ok =3D set_xcr0(v->arch=2Excr0_accum);
     ASSERT(ok);
     xsave(v, XSTATE_ALL);
-    ok =3D set_xcr0(v->arch=2Excr0 ?: XSTATE_FP_SSE);
+    ok =3D set_xcr0(v->arch=2Excr0);
     ASSERT(ok);
 }
=20
diff --git a/xen/arch/x86/xstate=2Ec b/xen/arch/x86/xstate=2Ec
index 07af6e2ebc=2E=2E9339d59a97 100644
--- a/xen/arch/x86/xstate=2Ec
+++ b/xen/arch/x86/xstate=2Ec
@@ -603,8 +603,7 @@ unsigned int xstate_uncompressed_size(uint64_t xcr0)
     /* Non-XCR0 states don't exist in an uncompressed image=2E */
     ASSERT((xcr0 & ~X86_XCR0_STATES) =3D=3D 0);
=20
-    if ( xcr0 =3D=3D 0 )
-        return 0;
+    ASSERT(xcr0 & X86_XCR0_X87);
=20
     if ( xcr0 <=3D (X86_XCR0_SSE | X86_XCR0_X87) )
         return size;
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.f5.843aac46bb59f230.1a2841125d6.f0e3df3f6c0630a4=---

