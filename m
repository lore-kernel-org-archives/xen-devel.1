Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62086606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=CT4m/GTx
Received: from list by lists.xenproject.org with outflank-mailman.1537167.1716860 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzj-000339-5A; Thu, 17 Dec 2026 12:54:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537167.1716860; Thu, 17 Dec 2026 12:54:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzj-00032v-1h; Thu, 17 Dec 2026 12:54:03 +0000
Received: by outflank-mailman (input) for mailman id 1537167;
 Thu, 17 Dec 2026 12:54:01 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28411096d000b29b@swg.vates.tech>)
 id 1xeAzh-0002zm-GP
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:54:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAzg-009CFa-TL
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:54:00 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28411096d000b29b@swg.vates.tech>)
 id 6b23db57-8faa-0a2a0a5109dd-0a2a45088ac6-48
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:54:00 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28411096d000b29b@swg.vates.tech>)
 id 6b23db68-f659-0a2a45080019-b9ff1c228637-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:54:00 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a28411096d000b29b.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:53:58 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 11C459201DA;
 Thu, 17 Dec 2026 12:53:58 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=hAvo4okwHgk+v3TD6DoCKn3zAGmlWnyve+nbtiO8mqc=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=CT4m/GTxdVLedYBcDGdh5XssUF9VisKbM+COjdx6o/wL7iFOBnrGaflpGvxK1nthW9SsPbMhu
 G6a/r2YAtn7E5CxFapzuiZxHg9/6W+5VYRSHdidfRQpC1YGh6yupXS7eMdt7GMfJ+Mi+GE+7w2t
 SuX8CIttn/eqCoDEhZqKPM0F+AK3xI4RtZ4iGhHvHAWJbJhgfxuXas/bBxc3z/fDWP2RFH1grGK
 InbmxF0232Cm2TPPX6WLl4uO36hDg7v+tKyne1qbeh9JeVISjoNWjXUIbWBSYI95cWup0enNuye
 21pFDehyu8ZrBWVXV2Bxf7CYV9+1v065TvJy5QwFHLwQ==
X-Zone-Loop: ddee2dd2d399f98a38c4cbc2f10cf46576da00ffbca2
x-campaign-type: default
x-transaction-id: 2f991c62-fd09-4580-a3f8-836f999a9ec6
x-swg-uid: 01-cb5e500a-54eb-43ba-beb4-54093cf9f2ba
X-Mailer: Sweego
Message-ID:
 <1797512038.8631fc262581453bbf619ec5b2062170.1a28411096d000b29b@vates.tech>
x-swg-bid: 1797512038.8631fc262581453bbf619ec5b2062170.1a28411096d000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	=?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
Subject: [PATCH v2 10/12] x86/xstate: Start vCPUs with XCR0 at its #RESET value
Date: Thu, 17 Dec 2026 13:53:51 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.f4.2975f7de1847f785.1a28411074e.95260152886951d7=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797512038223
X-purgate-ID: tlsNG-c1860d/1797512040-D755C87B-85873B13/0/0
X-purgate-type: clean
X-purgate-size: 15251
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.f4.2975f7de1847f785.1a28411074e.95260152886951d7=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The architectural #RESET value of XCR0 is 1 (x87 only)=2E  Xen however
represents a vCPU which never wrote XCR0 with xcr0 =3D=3D xcr0_accum =3D=
=3D 0,
and substitutes XSTATE_FP_SSE wherever it loads XCR0 for such a vCPU=2E
As a result, before its first XSETBV, a guest reads XCR0 as 3 with a
native XGETBV, as 0 with an emulated one, and CPUID leaf 0xd subleaf 0
reports an XSAVE area size of 0 in EBX=2E

Set xcr0 to X86_XCR0_X87 when the vCPU is created, and xcr0_accum to
XSTATE_FP_SSE: x87 and SSE state can be used whatever XCR0 says (SSE
depends on CR4=2EOSFXSR only), so they must always be switched=2E  The
existing loads of XCR0 then give the guest the right value=2E

xsave_enabled() no longer means anything, as xcr0_accum is never 0:
hvm_save_cpu_xsave_states(), its only user, now skips the record for a
vCPU still at its #RESET values instead, and it is removed=2E
Likewise, XEN_DOMCTL_getvcpuextstate hands back such a vCPU in the
header-only form with xcr0 =3D=3D xcr0_accum =3D=3D 0 which older versions=
 use
for a vCPU that never wrote XCR0=2E  Its x87/SSE state is in the CPU
context already, and a full buffer would be refused on restore when the
domain's CPUID policy doesn't offer XSAVE, as xcr0_accum would then
exceed the policy's maximum=2E

Older versions of Xen send xcr0 =3D=3D xcr0_accum =3D=3D 0, in a header-on=
ly
XEN_DOMCTL_setvcpuextstate buffer or in an HVM CPU_XSAVE record, and may
send an xcr0_accum without SSE (e=2Eg=2E after the guest wrote x87 only)=
=2E
On both load paths, substitute X86_XCR0_X87 for a zero xcr0 and always
add XSTATE_FP_SSE to xcr0_accum, which doesn't change the size of the
area=2E  A header-only domctl buffer is accepted only for a vCPU at its
 #RESET values=2E  validate_xstate() additionally rejects an xcr0_accum
without SSE, as switching state with such an XCR0 would leave the SSE
registers of the previous vCPU in place=2E

On hardware without XSAVE, xcr0_accum is no longer 0 either, but there
is still no XSAVE state to transfer: XEN_DOMCTL_{get,set}vcpuextstate
keep using a header-only buffer there, as before=2E

Fixes: fb7925518f22 ("vmx: add the support of XSAVE/XRSTOR to VMX guest")
Fixes: 4cc1344447a0 ("x86/xsave: fix migration from xsave-capable to xsave=
-incapable host")
Reported-by: Bala Andegue Fran=C3=A7ois Lionnel <balaandeguefrancoislionne=
l@gmail=2Ecom>
Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
That proves simpler than trying to workaround all the corner cases
of Xen's xcr0 =3D=3D 0=2E Though I'm not fan of how I then have to deal wi=
th
xfeature_mask being 0, but I don't want to make
xstate_uncompressed_size() being able to take 0 either=2E
---
 xen/arch/x86/domctl=2Ec             | 73 +++++++++++++++++++++++--------
 xen/arch/x86/hvm/hvm=2Ec            | 29 +++++++++---
 xen/arch/x86/include/asm/xstate=2Eh |  1 -
 xen/arch/x86/xstate=2Ec             | 38 ++++++++--------
 4 files changed, 95 insertions(+), 46 deletions(-)

diff --git a/xen/arch/x86/domctl=2Ec b/xen/arch/x86/domctl=2Ec
index 01f6a4648e=2E=2Edf1ddbda06 100644
--- a/xen/arch/x86/domctl=2Ec
+++ b/xen/arch/x86/domctl=2Ec
@@ -945,6 +945,9 @@ long arch_do_domctl(
=20
 #define PV_XSAVE_HDR_SIZE (2 * sizeof(uint64_t))
 #define PV_XSAVE_SIZE(xcr0) (PV_XSAVE_HDR_SIZE + xstate_uncompressed_size=
(xcr0))
+/* Without XSAVE, all state is in the CPU context: only the header is use=
d=2E */
+#define PV_XSAVE_MAX_SIZE \
+    (xfeature_mask ? PV_XSAVE_SIZE(xfeature_mask) : PV_XSAVE_HDR_SIZE)
=20
         ret =3D -ESRCH;
         if ( !v )
@@ -957,6 +960,7 @@ long arch_do_domctl(
         if ( domctl->cmd =3D=3D XEN_DOMCTL_getvcpuextstate )
         {
             unsigned int size;
+            uint64_t hdr[2];
=20
             ret =3D 0;
=20
@@ -970,28 +974,41 @@ long arch_do_domctl(
                  * this query for size, and the following query for data=
=2E
                  */
                 evc->xfeature_mask =3D xfeature_mask;
-                evc->size =3D PV_XSAVE_SIZE(xfeature_mask);
+                evc->size =3D PV_XSAVE_MAX_SIZE;
                 goto vcpuextstate_out;
             }
=20
             vcpu_pause(v);
-            size =3D PV_XSAVE_SIZE(v->arch=2Excr0_accum);
+
+            /*
+             * A vCPU at its reset values has no state beyond the x87/SSE
+             * state of its CPU context=2E  Hand back the header-only for=
m
+             * with both values 0, which older versions use for a vCPU th=
at
+             * never executed XSETBV: every version accepts it, whatever =
the
+             * domain's CPUID policy, and loads it as the reset values=2E
+             */
+            if ( !xfeature_mask ||
+                 (v->arch=2Excr0 =3D=3D X86_XCR0_X87 &&
+                  v->arch=2Excr0_accum =3D=3D XSTATE_FP_SSE) )
+            {
+                hdr[0] =3D hdr[1] =3D 0;
+                size =3D PV_XSAVE_HDR_SIZE;
+            }
+            else
+            {
+                hdr[0] =3D v->arch=2Excr0;
+                hdr[1] =3D v->arch=2Excr0_accum;
+                size =3D PV_XSAVE_SIZE(v->arch=2Excr0_accum);
+            }
=20
             if ( evc->size < size || evc->xfeature_mask !=3D xfeature_mas=
k )
                 ret =3D -EINVAL;
=20
             if ( !ret && copy_to_guest_offset(evc->buffer, offset,
-                                              (void *)&v->arch=2Excr0,
-                                              sizeof(v->arch=2Excr0)) )
-                ret =3D -EFAULT;
-
-            offset +=3D sizeof(v->arch=2Excr0);
-            if ( !ret && copy_to_guest_offset(evc->buffer, offset,
-                                              (void *)&v->arch=2Excr0_acc=
um,
-                                              sizeof(v->arch=2Excr0_accum=
)) )
+                                              (void *)hdr, sizeof(hdr)) )
                 ret =3D -EFAULT;
=20
-            offset +=3D sizeof(v->arch=2Excr0_accum);
+            offset +=3D sizeof(hdr);
=20
             /* Serialise xsave state, if there is any=2E */
             if ( !ret && size > PV_XSAVE_HDR_SIZE )
@@ -1026,10 +1043,14 @@ long arch_do_domctl(
             uint64_t _xcr0, _xcr0_accum;
             const struct xsave_struct *_xsave_area;
=20
-            ret =3D -EINVAL;
+            ret =3D 0;
+
             if ( evc->size < PV_XSAVE_HDR_SIZE ||
-                 evc->size > PV_XSAVE_SIZE(xfeature_mask) )
+                 evc->size > PV_XSAVE_MAX_SIZE )
+            {
+                ret =3D -EINVAL;
                 goto vcpuextstate_out;
+            }
=20
             receive_buf =3D xmalloc_bytes(evc->size);
             if ( !receive_buf )
@@ -1049,14 +1070,27 @@ long arch_do_domctl(
             _xcr0_accum =3D *(uint64_t *)(receive_buf + sizeof(uint64_t))=
;
             _xsave_area =3D receive_buf + PV_XSAVE_HDR_SIZE;
=20
-            if ( _xcr0_accum )
+            /*
+             * Older versions of Xen report xcr0 =3D=3D xcr0_accum =3D=3D=
 0 for a vCPU
+             * which never wrote XCR0: use the #RESET value of XCR0 then=
=2E
+             * x87 and SSE state are always switched, whatever XCR0 the g=
uest
+             * used, so make xcr0_accum include them=2E  This doesn't cha=
nge the
+             * size of the XSAVE area=2E
+             */
+            if ( !_xcr0 )
+                _xcr0 =3D X86_XCR0_X87;
+            _xcr0_accum |=3D XSTATE_FP_SSE;
+
+            if ( evc->size =3D=3D PV_XSAVE_HDR_SIZE )
             {
-                if ( evc->size >=3D PV_XSAVE_HDR_SIZE + XSTATE_AREA_MIN_S=
IZE )
-                    ret =3D validate_xstate(d, _xcr0, _xcr0_accum,
-                                          &_xsave_area->xsave_hdr);
+                /* No XSAVE area: only acceptable for a vCPU at #RESET=2E=
 */
+                if ( _xcr0 !=3D X86_XCR0_X87 || _xcr0_accum !=3D XSTATE_F=
P_SSE )
+                    ret =3D -EINVAL;
             }
-            else if ( !_xcr0 )
-                ret =3D 0;
+            else if ( evc->size >=3D PV_XSAVE_HDR_SIZE + XSTATE_AREA_MIN_=
SIZE )
+                ret =3D validate_xstate(d, _xcr0, _xcr0_accum,
+                                      &_xsave_area->xsave_hdr);
+
             if ( ret )
             {
                 xfree(receive_buf);
@@ -1091,6 +1125,7 @@ long arch_do_domctl(
=20
 #undef PV_XSAVE_HDR_SIZE
 #undef PV_XSAVE_SIZE
+#undef PV_XSAVE_MAX_SIZE
=20
     vcpuextstate_out:
         if ( domctl->cmd =3D=3D XEN_DOMCTL_getvcpuextstate )
diff --git a/xen/arch/x86/hvm/hvm=2Ec b/xen/arch/x86/hvm/hvm=2Ec
index fb4b906ea7=2E=2Ed066499c90 100644
--- a/xen/arch/x86/hvm/hvm=2Ec
+++ b/xen/arch/x86/hvm/hvm=2Ec
@@ -1228,8 +1228,15 @@ static int cf_check hvm_save_cpu_xsave_states(
     unsigned int size;
     int err;
=20
-    if ( !xsave_enabled(v) )
-        return 0;   /* do nothing */
+    /*
+     * Nothing to send for a vCPU whose XSTATE is still at #RESET: x87 an=
d
+     * SSE state are part of the CPU record=2E  This covers hardware with=
out
+     * XSAVE, where XCR0 can't be written=2E
+     */
+    if ( v->arch=2Excr0 =3D=3D X86_XCR0_X87 && v->arch=2Excr0_accum =3D=
=3D XSTATE_FP_SSE )
+        return 0;
+
+    ASSERT(cpu_has_xsave);
=20
     size =3D HVM_CPU_XSAVE_SIZE(v->arch=2Excr0_accum);
     err =3D _hvm_init_entry(h, CPU_XSAVE_CODE, v->vcpu_id, size);
@@ -1270,6 +1277,7 @@ static int cf_check hvm_load_cpu_xsave_states(
     struct hvm_hw_cpu_xsave *ctxt;
     const struct hvm_save_descriptor *desc;
     unsigned int i, desc_start, desc_length;
+    uint64_t xcr0, xcr0_accum;
=20
     if ( !v )
     {
@@ -1319,7 +1327,16 @@ static int cf_check hvm_load_cpu_xsave_states(
     ctxt =3D (struct hvm_hw_cpu_xsave *)&h->data[h->cur];
     h->cur +=3D desc->length;
=20
-    err =3D validate_xstate(d, ctxt->xcr0, ctxt->xcr0_accum,
+    /*
+     * Older versions of Xen could send xcr0 =3D=3D xcr0_accum =3D=3D 0 f=
or a vCPU
+     * which never wrote XCR0: use the #RESET value of XCR0 then=2E  x87 =
and
+     * SSE state are always switched, whatever XCR0 the guest used, so ma=
ke
+     * xcr0_accum include them=2E  This doesn't change the size of the ar=
ea=2E
+     */
+    xcr0 =3D ctxt->xcr0 ?: X86_XCR0_X87;
+    xcr0_accum =3D ctxt->xcr0_accum | XSTATE_FP_SSE;
+
+    err =3D validate_xstate(d, xcr0, xcr0_accum,
                           (const void *)&ctxt->save_area=2Exsave_hdr);
     if ( err )
     {
@@ -1330,7 +1347,7 @@ static int cf_check hvm_load_cpu_xsave_states(
                ctxt->xcr0, ctxt->save_area=2Exsave_hdr=2Exstate_bv, err);
         return err;
     }
-    size =3D HVM_CPU_XSAVE_SIZE(ctxt->xcr0_accum);
+    size =3D HVM_CPU_XSAVE_SIZE(xcr0_accum);
     desc_length =3D desc->length;
     if ( desc_length > size )
     {
@@ -1372,8 +1389,8 @@ static int cf_check hvm_load_cpu_xsave_states(
     }
     /* Checking finished */
=20
-    v->arch=2Excr0 =3D ctxt->xcr0;
-    v->arch=2Excr0_accum =3D ctxt->xcr0_accum;
+    v->arch=2Excr0 =3D xcr0;
+    v->arch=2Excr0_accum =3D xcr0_accum;
     compress_xsave_states(v, &ctxt->save_area,
                           size - offsetof(struct hvm_hw_cpu_xsave, save_a=
rea));
=20
diff --git a/xen/arch/x86/include/asm/xstate=2Eh b/xen/arch/x86/include/as=
m/xstate=2Eh
index e980d522a2=2E=2E9ac660b779 100644
--- a/xen/arch/x86/include/asm/xstate=2Eh
+++ b/xen/arch/x86/include/asm/xstate=2Eh
@@ -96,7 +96,6 @@ void set_msr_xss(u64 xss);
 uint64_t get_msr_xss(void);
 void xsave(struct vcpu *v, uint64_t mask);
 void xrstor(struct vcpu *v, uint64_t mask);
-bool xsave_enabled(const struct vcpu *v);
 int __must_check validate_xstate(const struct domain *d,
                                  uint64_t xcr0, uint64_t xcr0_accum,
                                  const struct xsave_hdr *hdr);
diff --git a/xen/arch/x86/xstate=2Ec b/xen/arch/x86/xstate=2Ec
index f2d542c67a=2E=2E07af6e2ebc 100644
--- a/xen/arch/x86/xstate=2Ec
+++ b/xen/arch/x86/xstate=2Ec
@@ -499,17 +499,6 @@ void xrstor(struct vcpu *v, uint64_t mask)
     }
 }
=20
-bool xsave_enabled(const struct vcpu *v)
-{
-    if ( !cpu_has_xsave )
-        return false;
-
-    ASSERT(xsave_cntxt_size >=3D XSTATE_AREA_MIN_SIZE);
-    ASSERT(v->arch=2Exsave_area);
-
-    return !!v->arch=2Excr0_accum;
-}
-
 int xstate_alloc_save_area(struct vcpu *v)
 {
     struct xsave_struct *save_area;
@@ -517,15 +506,16 @@ int xstate_alloc_save_area(struct vcpu *v)
     unsigned int size =3D XSTATE_AREA_MIN_SIZE;
=20
     /*
-     * The domain's CPU policy can't change once it has vCPUs, and its
-     * xcr0_accum never exceeds the policy's maximum XCR0 (see
-     * handle_xsetbv() and validate_xstate())=2E  Guest state is always s=
aved
-     * in the uncompressed format, so cover the components up to the last
-     * one the policy allows=2E
+     * The domain's CPU policy can't change once it has vCPUs, and
+     * xcr0_accum never holds more than x87, SSE and the policy's maximum
+     * XCR0 (see handle_xsetbv() and validate_xstate())=2E  Guest state i=
s
+     * always saved in the uncompressed format, so cover the components u=
p
+     * to the last one the policy allows=2E
      *
      * On non-XSAVE systems, or for a policy without XSAVE, still allocat=
e an
      * XSTATE buffer for simplicity=2E  XSTATE is backwards compatible to
-     * FXSAVE, and only one cacheline larger=2E
+     * FXSAVE, and only one cacheline larger=2E  Such a vCPU only ever ha=
s
+     * x87/SSE state, which FXSAVE handles=2E
      */
     if ( cpu_has_xsave && xcr0_max )
         size =3D max(size, xstate_uncompressed_size(xcr0_max));
@@ -556,8 +546,15 @@ int xstate_alloc_save_area(struct vcpu *v)
     save_area->fpu_sse=2Emxcsr =3D MXCSR_DEFAULT;
=20
     v->arch=2Exsave_area =3D save_area;
-    v->arch=2Excr0 =3D 0;
-    v->arch=2Excr0_accum =3D 0;
+
+    /*
+     * XCR0 starts at its #RESET value, x87 only=2E  xcr0_accum always in=
cludes
+     * SSE as well: the guest can use SSE whatever its XCR0, and XSAVE/XR=
STOR
+     * only switch the components enabled in XCR0=2E  Do this on hardware
+     * without XSAVE too, for consistency=2E
+     */
+    v->arch=2Excr0 =3D X86_XCR0_X87;
+    v->arch=2Excr0_accum =3D XSTATE_FP_SSE;
=20
     return 0;
 }
@@ -935,7 +932,8 @@ int validate_xstate(const struct domain *d, uint64_t x=
cr0, uint64_t xcr0_accum,
          (xcr0 & ~xcr0_accum) ||
          (xcr0_accum & ~xcr0_max) ||
          !valid_xcr0(xcr0) ||
-         !valid_xcr0(xcr0_accum) )
+         !valid_xcr0(xcr0_accum) ||
+         !(xcr0_accum & X86_XCR0_SSE) )
         return -EINVAL;
=20
     if ( (xcr0_accum & ~xfeature_mask) ||
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.f4.2975f7de1847f785.1a28411074e.95260152886951d7=---

