Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8C7606A327
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=QE4dwI0O
Received: from list by lists.xenproject.org with outflank-mailman.1530214.1712902 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8Ke-00068G-Ej; Mon, 14 Dec 2026 15:51:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530214.1712902; Mon, 14 Dec 2026 15:51:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8Ke-000689-C8; Mon, 14 Dec 2026 15:51:20 +0000
Received: by outflank-mailman (input) for mailman id 1530214;
 Mon, 14 Dec 2026 15:51:19 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a275404405000a182@swg.vates.tech>)
 id 1xd8Kd-000681-52
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:51:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd8Kc-00F5m6-Hq
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:51:18 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a275404405000a182@swg.vates.tech>)
 id 6b20106a-2eae-0a2a0a5409dd-0a2a45049944-24
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:51:18 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a275404405000a182@swg.vates.tech>)
 id 6b201076-b57f-0a2a45040019-b9ff1c12b3bd-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:51:18 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a275404405000a182.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 15:51:15 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 0276A835F3;
 Mon, 14 Dec 2026 16:51:14 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=vGezeJim43AJfWg3/A/zDNQElrePwT6fQyayVrqqXzs=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=QE4dwI0Ob+QFuAzmybcOUwWTYb4OBrynDLQyY5gbmjo4zAWFAT7Gs1RcnHDI7nGOMK87CrZ/R
 K7NgoTttrci9rJ3b91eA3Sze8c+reYHT7aZ74rUDT8/pqB9QizPp37wq7izayDk0UQ+yo/MO9uf
 J6xqe5LcjqbbvUTJDm2+oiNvTaLw2N8E6kPSh+XNH/q0PrJ24S+t4J2icINd3eKBaQuqPVt7xnG
 F78UehVuqDb4mfx9WnfI2Lmh47QOAzV0eycwt6SEAf2SB/Ra54jFf8wPpeIexIe4LI8xT70N3P1
 EPqLHMm3VNwWnakhrdTaug8IeW7nevWhR59LgGfJIOvg==
X-Zone-Loop: 0d4d134beb7919241dc4e0f1f6b83643c8c46a41c606
x-campaign-type: default
x-transaction-id: d05e80a3-3fb4-4cfd-8b0d-0f238017d3f6
x-swg-uid: 01-a9c7e07d-9e20-4caf-8d7c-bd33ca46fd84
X-Mailer: Sweego
Message-ID:
 <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
x-swg-bid: 1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	=?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
Subject: [PATCH 1/2] x86: Use X86_XCR0_X87 as xcr0 reset value
Date: Mon, 14 Dec 2026 16:51:08 +0100
In-Reply-To: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.620.b1eb9a9d2206a1c7.1a2754041de.7954df2cd44bd949=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797263475166
X-purgate-ID: tlsNG-ebf023/1797263478-508D9B50-6B322C0B/0/0
X-purgate-type: clean
X-purgate-size: 3621
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.620.b1eb9a9d2206a1c7.1a2754041de.7954df2cd44bd949=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Xen was incorrectly considering xcr0 =3D 3 (X87 | SSE) as reset value
while hardware one is actually 1 (X87)=2E

Fix this by using xcr0 =3D 1 (X87) instead=2E
Introduce vcpu_xcr0() to avoid open-coding the internal xcr0 =3D=3D 0 case=
=2E

Reported-by: Bala Andegue Fran=C3=A7ois Lionnel <balaandeguefrancoislionne=
l@gmail=2Ecom>
Fixes: fb7925518f22 ("vmx: add the support of XSAVE/XRSTOR to VMX guest")
Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 xen/arch/x86/domain=2Ec             | 2 +-
 xen/arch/x86/i387=2Ec               | 8 ++++++--
 xen/arch/x86/include/asm/xstate=2Eh | 9 +++++++++
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/xen/arch/x86/domain=2Ec b/xen/arch/x86/domain=2Ec
index 1b60046627=2E=2E16da9833ae 100644
--- a/xen/arch/x86/domain=2Ec
+++ b/xen/arch/x86/domain=2Ec
@@ -2146,7 +2146,7 @@ static void __context_switch(void)
         memcpy(stack_regs, &n->arch=2Euser_regs, CTXT_SWITCH_STACK_BYTES)=
;
         if ( cpu_has_xsave )
         {
-            if ( !set_xcr0(n->arch=2Excr0 ?: XSTATE_FP_SSE) )
+            if ( !set_xcr0(vcpu_xcr0(n)) )
                 BUG();
=20
             if ( cpu_has_xsaves && is_hvm_vcpu(n) )
diff --git a/xen/arch/x86/i387=2Ec b/xen/arch/x86/i387=2Ec
index c6796bc97b=2E=2E1b1295c4f0 100644
--- a/xen/arch/x86/i387=2Ec
+++ b/xen/arch/x86/i387=2Ec
@@ -27,11 +27,13 @@ static inline void fpu_xrstor(struct vcpu *v, uint64_t=
 mask)
     /*
      * XCR0 normally represents what guest OS set=2E In case of Xen itsel=
f,
      * we set the accumulated feature mask before doing save/restore=2E
+     * x87 and SSE state are always handled: the guest can use them
+     * whatever its own XCR0 says=2E
      */
     ok =3D set_xcr0(v->arch=2Excr0_accum | XSTATE_FP_SSE);
     ASSERT(ok);
     xrstor(v, mask);
-    ok =3D set_xcr0(v->arch=2Excr0 ?: XSTATE_FP_SSE);
+    ok =3D set_xcr0(vcpu_xcr0(v));
     ASSERT(ok);
 }
=20
@@ -116,11 +118,13 @@ static inline void fpu_xsave(struct vcpu *v)
     /*
      * XCR0 normally represents what guest OS set=2E In case of Xen itsel=
f,
      * we set the accumulated feature mask before doing save/restore=2E
+     * x87 and SSE state are always handled: the guest can use them
+     * whatever its own XCR0 says=2E
      */
     ok =3D set_xcr0(v->arch=2Excr0_accum | XSTATE_FP_SSE);
     ASSERT(ok);
     xsave(v, XSTATE_ALL);
-    ok =3D set_xcr0(v->arch=2Excr0 ?: XSTATE_FP_SSE);
+    ok =3D set_xcr0(vcpu_xcr0(v));
     ASSERT(ok);
 }
=20
diff --git a/xen/arch/x86/include/asm/xstate=2Eh b/xen/arch/x86/include/as=
m/xstate=2Eh
index dc0cd46f92=2E=2Ed4202ffd94 100644
--- a/xen/arch/x86/include/asm/xstate=2Eh
+++ b/xen/arch/x86/include/asm/xstate=2Eh
@@ -115,6 +115,15 @@ static inline uint64_t xgetbv(unsigned int index)
     return lo | ((uint64_t)hi << 32);
 }
=20
+/*
+ * The guest's view of XCR0=2E v->arch=2Excr0 is 0 until the guest first =
writes
+ * XCR0, in which case the architectural #RESET value applies=2E
+ */
+static inline uint64_t vcpu_xcr0(const struct vcpu *v)
+{
+    return v->arch=2Excr0 ?: X86_XCR0_X87;
+}
+
 static inline bool __nonnull(1)
 xsave_area_compressed(const struct xsave_struct *xsave_area)
 {
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.620.b1eb9a9d2206a1c7.1a2754041de.7954df2cd44bd949=---

