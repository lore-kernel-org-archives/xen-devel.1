Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD4E606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=S+UrmQOY
Received: from list by lists.xenproject.org with outflank-mailman.1537177.1716878 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeB03-000416-NS; Thu, 17 Dec 2026 12:54:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537177.1716878; Thu, 17 Dec 2026 12:54:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeB03-00040U-K2; Thu, 17 Dec 2026 12:54:23 +0000
Received: by outflank-mailman (input) for mailman id 1537177;
 Thu, 17 Dec 2026 12:54:22 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284115611000b29b@swg.vates.tech>)
 id 1xeB02-0003xJ-1x
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:54:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeB01-00E3cv-Ex
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:54:21 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284115611000b29b@swg.vates.tech>)
 id 6b23db70-e002-0a2a0a5209dd-0a2a450b9bc2-46
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:54:21 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284115611000b29b@swg.vates.tech>)
 id 6b23db7d-b7e8-0a2a450b0019-b9ff1c23aa99-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:54:21 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a284115611000b29b.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:54:18 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id BD6549201DA;
 Thu, 17 Dec 2026 12:54:17 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=K+8XHFfnn+r3wC0D7MoMOm6+8hhWI2z5CXtdVapSxds=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=S+UrmQOYvtLkVQOmTyPs+FW+SnweWmBVjABoG96RkO+Fyr/Mxvmh3Mt56SEZefiQPYAubGPv5
 XFQeHgDbGF6gy6dz8cvxV6NtbRZ+Oo9x+DlIWEl0Il8QqI4rHcL8X3aapzMXRsZuVRd+R9+oByR
 hEGXUtyCyxUYbV44fL7O+Ve7Mr8KUzLlVUjleMbkzhn2jzbq3MAO0Nh/A71vgcgsb4JZk3KUEor
 dh5gorQPCplcsGX7q426BqGzDChT82FvQ2+wzmb/kg1tv3byOJeGj+lOhTbosLRBTdO1CIlAFrH
 ITGnqjA+cvPcM0fPdJdyJyd1zqDHUOGiAdx6O3QE2s9Q==
X-Zone-Loop: 5429f64a13522b768b6d2b56323a7c1142993d8647cd
x-campaign-type: default
x-transaction-id: 4dbc251d-794b-47d2-90cf-231efa389e1b
x-swg-uid: 01-e0d2a2a0-1ea6-4536-b90b-93c462abe0cf
X-Mailer: Sweego
Message-ID:
 <1797512058.8631fc262581453bbf619ec5b2062170.1a284115611000b29b@vates.tech>
x-swg-bid: 1797512058.8631fc262581453bbf619ec5b2062170.1a284115611000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v2 12/12] x86/i387: Use FXSAVE/FXRSTOR for vCPUs using only x87/SSE state
Date: Thu, 17 Dec 2026 13:54:08 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.f6.8df4794c3331f90.1a284115431.7f86f2295164a4ff=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797512057905
X-purgate-ID: tlsNG-42698a/1797512061-A9EC69EA-F23FD65A/0/0
X-purgate-type: clean
X-purgate-size: 6397
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.f6.8df4794c3331f90.1a284115431.7f86f2295164a4ff=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Since a vCPU's XCR0 starts at x87 only, a vCPU which never wrote XCR0
(or set it to x87 only) has a different XCR0 from the xcr0_accum, which
includes SSE, that fpu_xsave() and fpu_xrstor() need for SSE state to
be switched=2E  set_xcr0() can no longer elide the writes, and saving
then restoring such a vCPU costs up to 4 XCR0 writes=2E

All the state of a vCPU which never enabled any XSTATE beyond x87 and
SSE lives in the legacy region of its XSAVE area, which FXSAVE and
FXRSTOR handle whatever XCR0 is: use the paths already used on CPUs
without XSAVE for such vCPUs=2E  As FXRSTOR ignores the XSAVE header,
fpu_fxrstor() now first writes the initial configuration of components
the header marks as such, and fpu_fxsave() keeps XSTATE_BV's x87 and SSE
bits set, so that the area stays valid for XRSTOR and
expand_xsave_states()=2E

Suggested-by: Andrew Cooper <andrew=2Ecooper3@citrix=2Ecom>
Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 xen/arch/x86/i387=2Ec               | 68 +++++++++++++++++++++++++++----
 xen/arch/x86/include/asm/xstate=2Eh |  3 ++
 2 files changed, 63 insertions(+), 8 deletions(-)

diff --git a/xen/arch/x86/i387=2Ec b/xen/arch/x86/i387=2Ec
index 61e01659e4=2E=2Ebc2e38a9a4 100644
--- a/xen/arch/x86/i387=2Ec
+++ b/xen/arch/x86/i387=2Ec
@@ -16,6 +16,19 @@
 #include <asm/asm_defns=2Eh>
 #include <asm/spec_ctrl=2Eh>
=20
+/*
+ * Use FXSAVE/FXRSTOR rather than XSAVE/XRSTOR, either because the CPU la=
cks
+ * XSAVE, or for a vCPU which never enabled any XSTATE beyond x87/SSE=2E =
 All of
+ * the latter's FPU state is in the legacy region of its XSAVE area, whic=
h
+ * FXSAVE/FXRSTOR handle without depending on XCR0, and this avoids switc=
hing
+ * XCR0 around the save/restore when the guest's XCR0 is x87 only=2E
+ */
+static bool fpu_use_fxsr(const struct vcpu *v)
+{
+    return !cpu_has_xsave ||
+           !(v->arch=2Excr0_accum & ~XSTATE_FP_SSE);
+}
+
 /*******************************/
 /*     FPU Restore Functions   */
 /*******************************/
@@ -38,7 +51,37 @@ static inline void fpu_xrstor(struct vcpu *v, uint64_t =
mask)
 /* Restore x87 FPU, MMX, SSE and SSE2 state */
 static inline void fpu_fxrstor(struct vcpu *v)
 {
-    const fpusse_t *fpu_ctxt =3D &v->arch=2Exsave_area->fpu_sse;
+    struct xsave_struct *xsave_area =3D v->arch=2Exsave_area;
+    fpusse_t *fpu_ctxt =3D &xsave_area->fpu_sse;
+    uint64_t init =3D ~xsave_area->xsave_hdr=2Exstate_bv & XSTATE_FP_SSE;
+
+    /*
+     * FXRSTOR ignores the XSAVE header=2E  The legacy region of a compon=
ent
+     * which the header marks as being in its initial configuration (a ne=
w
+     * vCPU, or state supplied by the toolstack, possibly produced by
+     * XSAVEOPT) needn't hold that configuration, so write it there first=
, as
+     * XRSTOR would have loaded it=2E
+     */
+    if ( unlikely(init) )
+    {
+        if ( init & X86_XCR0_X87 )
+        {
+            fpu_ctxt->fcw =3D FCW_DEFAULT;
+            fpu_ctxt->fsw =3D 0;
+            /* Abridged format: all registers empty=2E */
+            fpu_ctxt->ftw =3D FXSAVE_FTW_INIT;
+            fpu_ctxt->fop =3D 0;
+            fpu_ctxt->fip=2Eaddr =3D 0;
+            fpu_ctxt->fdp=2Eaddr =3D 0;
+            memset(&fpu_ctxt->x[FXSAVE_ST_OFFSET], 0, FXSAVE_ST_SIZE);
+        }
+
+        /* MXCSR isn't part of the SSE component's initial configuration=
=2E */
+        if ( init & X86_XCR0_SSE )
+            memset(&fpu_ctxt->x[XSAVE_SSE_OFFSET], 0, FXSAVE_XMM_SIZE);
+
+        xsave_area->xsave_hdr=2Exstate_bv |=3D init;
+    }
=20
     /*
      * Some CPUs don't save/restore FDP/FIP/FOP unless an exception
@@ -127,9 +170,18 @@ static inline void fpu_xsave(struct vcpu *v)
 /* Save x87 FPU, MMX, SSE and SSE2 state */
 static inline void fpu_fxsave(struct vcpu *v)
 {
-    fpusse_t *fpu_ctxt =3D &v->arch=2Exsave_area->fpu_sse;
+    struct xsave_struct *xsave_area =3D v->arch=2Exsave_area;
+    fpusse_t *fpu_ctxt =3D &xsave_area->fpu_sse;
     unsigned int fip_width =3D v->domain->arch=2Ex87_fip_width;
=20
+    /*
+     * FXSAVE writes the legacy region in full, but the header may come f=
rom
+     * an XSAVE which found x87 or SSE in their initial configuration (th=
e
+     * guest may have changed XCR0 since)=2E  Mark both as present, for l=
ater
+     * XRSTOR or expand_xsave_states()=2E
+     */
+    xsave_area->xsave_hdr=2Exstate_bv |=3D XSTATE_FP_SSE;
+
     if ( fip_width !=3D 4 )
     {
         asm volatile ( "fxsaveq %0" : "=3Dm" (*fpu_ctxt) );
@@ -176,10 +228,10 @@ void vcpu_restore_fpu(struct vcpu *v)
 {
     ASSERT(!is_idle_vcpu(v));
=20
-    if ( cpu_has_xsave )
-        fpu_xrstor(v, XSTATE_ALL);
-    else
+    if ( fpu_use_fxsr(v) )
         fpu_fxrstor(v);
+    else
+        fpu_xrstor(v, XSTATE_ALL);
=20
     /* Xen doesn't need TS set, but the guest might=2E */
     if ( is_pv_vcpu(v) && (v->arch=2Epv=2Ectrlreg[0] & X86_CR0_TS) )
@@ -197,10 +249,10 @@ void vcpu_save_fpu(struct vcpu *v)
     /* This can happen, if a paravirtualised guest OS has set its CR0=2ET=
S=2E */
     clts();
=20
-    if ( cpu_has_xsave )
-        fpu_xsave(v);
-    else
+    if ( fpu_use_fxsr(v) )
         fpu_fxsave(v);
+    else
+        fpu_xsave(v);
 }
=20
 /* Initialize FPU's context save area */
diff --git a/xen/arch/x86/include/asm/xstate=2Eh b/xen/arch/x86/include/as=
m/xstate=2Eh
index 9ac660b779=2E=2E79ff111393 100644
--- a/xen/arch/x86/include/asm/xstate=2Eh
+++ b/xen/arch/x86/include/asm/xstate=2Eh
@@ -25,7 +25,10 @@ extern uint32_t mxcsr_mask;
 #define XCR_XFEATURE_ENABLED_MASK 0x00000000  /* index of XCR0 */
=20
 #define XSAVE_HDR_SIZE            64
+#define FXSAVE_ST_OFFSET          32
+#define FXSAVE_ST_SIZE            128
 #define XSAVE_SSE_OFFSET          160
+#define FXSAVE_XMM_SIZE           256
 #define XSTATE_YMM_SIZE           256
 #define FXSAVE_SIZE               512
 #define XSAVE_HDR_OFFSET          FXSAVE_SIZE
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.f6.8df4794c3331f90.1a284115431.7f86f2295164a4ff=---

