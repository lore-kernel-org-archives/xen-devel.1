Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D141606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=dU7WskGr
Received: from list by lists.xenproject.org with outflank-mailman.1509752.1702368 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgrR-0002FF-C3; Wed, 02 Dec 2026 09:42:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509752.1702368; Wed, 02 Dec 2026 09:42:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgrR-0002F8-90; Wed, 02 Dec 2026 09:42:49 +0000
Received: by outflank-mailman (input) for mailman id 1509752;
 Wed, 02 Dec 2026 09:42:47 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236228a77000637a@swg.vates.tech>)
 id 1xYgrP-0002F2-35
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:42:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYgrO-00H7TU-FY
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:42:46 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236228a77000637a@swg.vates.tech>)
 id 6b0fe804-2eae-0a2a0a5409dd-0a2a450bc4f6-40
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:42:46 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236228a77000637a@swg.vates.tech>)
 id 6b0fe816-b7e8-0a2a450b0019-b9ff1c23aebb-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:42:46 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a236228a77000637a.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 09:42:43 +0000
Received: from archlinux (88-164-48-32.subs.proxad.net [88.164.48.32])
 (Authenticated sender: thomas.odin@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 29618812B8;
 Wed,  2 Dec 2026 10:42:42 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=yOAyY07Pkl+uCJ9ihS0UsoShQ71qoHREfIii5VdyYtA=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=dU7WskGrP8b2RuvtOyj5jBh+akZq0sgp4fbGZP6TcdKMtxldMN7pXDOpJFD6rK7b7oCbU5SAG
 IJCkA3bMHTyPlICpdzvzN4CLmWJNeYoeNdy3VLWtRaEaRb8YMZaPBpYEFEIf8XsxCqshtvonvBf
 i+KDSM0bZ0L5DiEoGeg3gVcq4bTcYV77JT6C/rli4OjZfqJjIVUJffOAVtIdlTcRSY5MBMOr34L
 o09v94W4BzDor6f9fyOKIwAis0eRsmELIipOZSpP6nd3IB2gyo3d2PQd6mK8l8UGqUzC9Vg2sMJ
 X6rinxhfgRW0HkP+uE2xTGdTExM0JvCPJpdXpYeox6xQ==
X-Zone-Loop: 79f5d9a09d1dbc6320f49e088239167a3d40127a7065
x-campaign-type: default
x-transaction-id: 56dcd1fd-f466-40ba-978e-9160a6aefe29
x-swg-uid: 01-788c8b72-fd88-4300-9f87-7a36119572ee
X-Mailer: Sweego
Message-ID:
 <1796204563.8631fc262581453bbf619ec5b2062170.1a236228a77000637a@vates.tech>
x-swg-bid: 1796204563.8631fc262581453bbf619ec5b2062170.1a236228a77000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: ODIN Thomas <thomas.odin@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: ODIN Thomas <thomas.odin@vates.tech>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH] x86/cpu-policy: Remove cpu_policy.x86_vendor
Date: Wed,  2 Dec 2026 10:42:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.307.1bdb42b926cf8996.1a2362287bf.45739470ec7f4fc8=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796204562367
X-purgate-ID: tlsNG-42698a/1796204566-1BED69EA-B2F99A79/0/0
X-purgate-type: clean
X-purgate-size: 23216
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.307.1bdb42b926cf8996.1a2362287bf.45739470ec7f4fc8=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

c520286a53 ("x86: Reject CPU policies with vendors other than the
host's") made x86_cpu_policies_are_compatible() reject any guest CPU
policy whose vendor doesn't match the host's, and that check runs
before a policy is ever installed=2E  Every cpu_policy visible to a
running domain, or to any other in-hypervisor consumer (the
raw/host/pv_max/hvm_max policies, all derived from the host's own
CPUID), therefore now necessarily has the same vendor as
boot_cpu_data=2Ex86_vendor=2E

The cached x86_vendor field is thus redundant, so we drop it, and
x86_cpu_policy_recalc_synth() along with it, since that function's
only job was to compute it=2E

The lib/x86 code shared with the toolstack and the emulator's
standalone test suite has no boot_cpu_data to fall back on (and isn't
covered by the same guarantee), so those few spots compute the vendor
from basic=2Evendor_ebx/ecx/edx via x86_cpuid_lookup_vendor() instead of
caching it=2E

No functional change=2E

Suggested-by: Andrew Cooper <andrew=2Ecooper3@citrix=2Ecom>
Signed-off-by: ODIN Thomas <thomas=2Eodin@vates=2Etech>
---
 tools/fuzz/cpu-policy/afl-policy-fuzzer=2Ec     |  3 +-
 tools/libs/guest/xg_cpuid_x86=2Ec               |  4 ++-
 tools/tests/x86_emulator/test_x86_emulator=2Ec  | 35 ++++++++++++-------
 xen/arch/x86/cpu-policy=2Ec                     | 13 +++----
 xen/arch/x86/cpu/mcheck/mce_intel=2Ec           |  3 +-
 xen/arch/x86/cpuid=2Ec                          |  2 +-
 xen/arch/x86/domain=2Ec                         |  3 +-
 xen/arch/x86/hvm/hvm=2Ec                        |  2 +-
 xen/arch/x86/hvm/ioreq=2Ec                      |  3 +-
 xen/arch/x86/include/asm/guest_pt=2Eh           |  4 ++-
 =2E=2E=2E/x86/lib/cpu-policy/copy-from-buffer=2Ec     |  2 --
 xen/arch/x86/lib/cpu-policy/cpuid=2Ec           |  8 -----
 xen/arch/x86/msr=2Ec                            | 33 ++++++++++-------
 xen/arch/x86/x86_emulate/private=2Eh            |  5 ++-
 xen/arch/x86/x86_emulate/x86_emulate=2Ec        |  7 ++--
 xen/include/xen/lib/x86/cpu-policy=2Eh          |  8 -----
 16 files changed, 70 insertions(+), 65 deletions(-)

diff --git a/tools/fuzz/cpu-policy/afl-policy-fuzzer=2Ec b/tools/fuzz/cpu-=
policy/afl-policy-fuzzer=2Ec
index b890308fb891=2E=2E0befe135ab66 100644
--- a/tools/fuzz/cpu-policy/afl-policy-fuzzer=2Ec
+++ b/tools/fuzz/cpu-policy/afl-policy-fuzzer=2Ec
@@ -40,7 +40,7 @@ static void check_policy(struct cpu_policy *cp)
     cp->basic=2Eraw[7] =3D EMPTY_LEAF;
     cp->basic=2Eraw[0xb] =3D EMPTY_LEAF;
     cp->basic=2Eraw[0xd] =3D EMPTY_LEAF;
-    data_end =3D offsetof(typeof(*cp), x86_vendor) + sizeof(cp->x86_vendo=
r);
+    data_end =3D offsetof(typeof(*cp), hv2_limit) + sizeof(cp->hv2_limit)=
;
     if ( data_end < sizeof(*cp) )
         memset((void *)cp + data_end, 0, sizeof(*cp) - data_end);
=20
@@ -49,7 +49,6 @@ static void check_policy(struct cpu_policy *cp)
      * serialisation=2E
      */
     x86_cpu_policy_clear_out_of_range_leaves(cp);
-    x86_cpu_policy_recalc_synth(cp);
=20
     /* Serialise=2E=2E=2E */
     rc =3D x86_cpuid_copy_to_buffer(cp, leaves, &nr_leaves);
diff --git a/tools/libs/guest/xg_cpuid_x86=2Ec b/tools/libs/guest/xg_cpuid=
_x86=2Ec
index 0db6d77cd801=2E=2E588fb4707ee1 100644
--- a/tools/libs/guest/xg_cpuid_x86=2Ec
+++ b/tools/libs/guest/xg_cpuid_x86=2Ec
@@ -731,7 +731,9 @@ int xc_cpuid_apply_policy(xc_interface *xch, uint32_t =
domid, bool restore,
         else if ( !(p->policy=2Ebasic=2Elppp & 0x80) )
             p->policy=2Ebasic=2Elppp *=3D 2;
=20
-        switch ( p->policy=2Ex86_vendor )
+        switch ( x86_cpuid_lookup_vendor(p->policy=2Ebasic=2Evendor_ebx,
+                                         p->policy=2Ebasic=2Evendor_ecx,
+                                         p->policy=2Ebasic=2Evendor_edx) =
)
         {
         case X86_VENDOR_INTEL:
             for ( i =3D 0; (p->policy=2Ecache=2Esubleaf[i]=2Etype &&
diff --git a/tools/tests/x86_emulator/test_x86_emulator=2Ec b/tools/tests/=
x86_emulator/test_x86_emulator=2Ec
index dfadc0262468=2E=2Ecacfb0a55bb3 100644
--- a/tools/tests/x86_emulator/test_x86_emulator=2Ec
+++ b/tools/tests/x86_emulator/test_x86_emulator=2Ec
@@ -843,8 +843,10 @@ static void zap_fpsel(unsigned int *env, bool is_32bi=
t)
         env[3] &=3D ~0xffff;
     }
=20
-    if ( cpu_policy=2Ex86_vendor !=3D X86_VENDOR_AMD &&
-         cpu_policy=2Ex86_vendor !=3D X86_VENDOR_HYGON )
+    if ( !(x86_cpuid_lookup_vendor(cpu_policy=2Ebasic=2Evendor_ebx,
+                                   cpu_policy=2Ebasic=2Evendor_ecx,
+                                   cpu_policy=2Ebasic=2Evendor_edx) &
+           (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
         return;
=20
     if ( is_32bit )
@@ -968,7 +970,7 @@ int main(int argc, char **argv)
     bool stack_exec;
     int rc;
 #ifdef __x86_64__
-    unsigned int vendor_native;
+    struct cpuid_leaf vendor_native;
 #else
     unsigned int bcdres_native, bcdres_emul;
 #endif
@@ -1606,18 +1608,25 @@ int main(int argc, char **argv)
         goto fail;
     printf("okay\n");
=20
-    vendor_native =3D cpu_policy=2Ex86_vendor;
-    for ( cpu_policy=2Ex86_vendor =3D X86_VENDOR_AMD; ; )
-    {
-        unsigned int v =3D cpu_policy=2Ex86_vendor =3D=3D X86_VENDOR_INTE=
L;
-        const char *vendor =3D cpu_policy=2Ex86_vendor =3D=3D X86_VENDOR_=
INTEL ? "Intel" : "AMD";
+    vendor_native =3D cpu_policy=2Ebasic=2Eraw[0];
+    cpu_policy=2Ebasic=2Evendor_ebx =3D X86_VENDOR_AMD_EBX;
+    cpu_policy=2Ebasic=2Evendor_ecx =3D X86_VENDOR_AMD_ECX;
+    cpu_policy=2Ebasic=2Evendor_edx =3D X86_VENDOR_AMD_EDX;
+    for ( ; ; )
+    {
+        unsigned int vendor =3D x86_cpuid_lookup_vendor(
+            cpu_policy=2Ebasic=2Evendor_ebx, cpu_policy=2Ebasic=2Evendor_=
ecx,
+            cpu_policy=2Ebasic=2Evendor_edx);
+        unsigned int v =3D vendor =3D=3D X86_VENDOR_INTEL;
+        const char *vendor_name =3D vendor =3D=3D X86_VENDOR_INTEL ? "Int=
el" : "AMD";
         uint64_t *stk =3D (void *)res + MMAP_SZ - 16;
=20
         regs=2Ercx =3D 2;
         for ( i =3D 0; i < ARRAY_SIZE(vendor_tests); ++i )
         {
             printf("%-*s",
-                   40 - printf("Testing %s [%s]", vendor_tests[i]=2Edescr=
, vendor),
+                   40 - printf("Testing %s [%s]", vendor_tests[i]=2Edescr=
,
+                               vendor_name),
                    "=2E=2E=2E");
             memcpy(instr, vendor_tests[i]=2Eopcode, vendor_tests[i]=2Eopc=
_len[v]);
             regs=2Eeflags =3D EFLAGS_ALWAYS_SET;
@@ -1646,11 +1655,13 @@ int main(int argc, char **argv)
             printf("okay\n");
         }
=20
-        if ( cpu_policy=2Ex86_vendor =3D=3D X86_VENDOR_INTEL )
+        if ( vendor =3D=3D X86_VENDOR_INTEL )
             break;
-        cpu_policy=2Ex86_vendor =3D X86_VENDOR_INTEL;
+        cpu_policy=2Ebasic=2Evendor_ebx =3D X86_VENDOR_INTEL_EBX;
+        cpu_policy=2Ebasic=2Evendor_ecx =3D X86_VENDOR_INTEL_ECX;
+        cpu_policy=2Ebasic=2Evendor_edx =3D X86_VENDOR_INTEL_EDX;
     }
-    cpu_policy=2Ex86_vendor =3D vendor_native;
+    cpu_policy=2Ebasic=2Eraw[0] =3D vendor_native;
=20
     printf("%-40s", "Testing cmpbxadd %rbx,%r9,(%rdx)=2E=2E=2E");
     if ( stack_exec && cpu_has_cmpccxadd )
diff --git a/xen/arch/x86/cpu-policy=2Ec b/xen/arch/x86/cpu-policy=2Ec
index e797585528d0=2E=2E9e70ffe6c3be 100644
--- a/xen/arch/x86/cpu-policy=2Ec
+++ b/xen/arch/x86/cpu-policy=2Ec
@@ -279,7 +279,7 @@ static void recalculate_misc(struct cpu_policy *p)
=20
     p->extd=2Eraw[0x8]=2Ed =3D 0;
=20
-    switch ( p->x86_vendor )
+    switch ( boot_cpu_data=2Ex86_vendor )
     {
     case X86_VENDOR_INTEL:
         p->basic=2El2_nr_queries =3D 1; /* Fixed to 1 query=2E */
@@ -341,9 +341,6 @@ void calculate_raw_cpu_policy(void)
=20
     x86_cpu_policy_fill_native(p);
=20
-    /* Nothing good will come from Xen and libx86 disagreeing on vendor=
=2E */
-    ASSERT(p->x86_vendor =3D=3D boot_cpu_data=2Evendor);
-
     /*
      * Clear the truly dynamic fields=2E
      *
@@ -994,14 +991,12 @@ void recalculate_cpuid_policy(struct domain *d)
         return;
     }
=20
-    p->x86_vendor =3D x86_cpuid_lookup_vendor(
-        p->basic=2Evendor_ebx, p->basic=2Evendor_ecx, p->basic=2Evendor_e=
dx);
-
     p->basic=2Emax_leaf   =3D min(p->basic=2Emax_leaf,   max->basic=2Emax=
_leaf);
     p->feat=2Emax_subleaf =3D min(p->feat=2Emax_subleaf, max->feat=2Emax_=
subleaf);
     p->extd=2Emax_leaf    =3D 0x80000000U | min(p->extd=2Emax_leaf & 0xff=
ff,
-                                            ((p->x86_vendor & (X86_VENDOR=
_AMD |
-                                                               X86_VENDOR=
_HYGON))
+                                            ((boot_cpu_data=2Ex86_vendor =
&
+                                              (X86_VENDOR_AMD |
+                                               X86_VENDOR_HYGON))
                                              ? CPUID_GUEST_NR_EXTD_AMD
                                              : CPUID_GUEST_NR_EXTD_INTEL)=
 - 1);
=20
diff --git a/xen/arch/x86/cpu/mcheck/mce_intel=2Ec b/xen/arch/x86/cpu/mche=
ck/mce_intel=2Ec
index 673e608376d0=2E=2E440a6f84c97b 100644
--- a/xen/arch/x86/cpu/mcheck/mce_intel=2Ec
+++ b/xen/arch/x86/cpu/mcheck/mce_intel=2Ec
@@ -1018,7 +1018,6 @@ int vmce_intel_wrmsr(struct vcpu *v, uint32_t msr, u=
int64_t val)
=20
 int vmce_intel_rdmsr(const struct vcpu *v, uint32_t msr, uint64_t *val)
 {
-    const struct cpu_policy *cp =3D v->domain->arch=2Ecpu_policy;
     unsigned int bank =3D msr - MSR_IA32_MC0_CTL2;
=20
     switch ( msr )
@@ -1036,7 +1035,7 @@ int vmce_intel_rdmsr(const struct vcpu *v, uint32_t =
msr, uint64_t *val)
         return 1;
     }
=20
-    if ( !(cp->x86_vendor & X86_VENDOR_INTEL) )
+    if ( !(boot_cpu_data=2Ex86_vendor & X86_VENDOR_INTEL) )
         return 0;
=20
     if ( bank < GUEST_MC_BANK_NUM )
diff --git a/xen/arch/x86/cpuid=2Ec b/xen/arch/x86/cpuid=2Ec
index a9aeb2d268ad=2E=2E9ba57d68475e 100644
--- a/xen/arch/x86/cpuid=2Ec
+++ b/xen/arch/x86/cpuid=2Ec
@@ -483,7 +483,7 @@ void guest_cpuid(const struct vcpu *v, uint32_t leaf,
=20
     case 0x80000001U:
         /* SYSCALL is hidden outside of long mode on Intel=2E */
-        if ( p->x86_vendor =3D=3D X86_VENDOR_INTEL &&
+        if ( boot_cpu_data=2Ex86_vendor =3D=3D X86_VENDOR_INTEL &&
              is_hvm_domain(d) && !hvm_long_mode_active(v) )
             res->d &=3D ~cpufeat_mask(X86_FEATURE_SYSCALL);
=20
diff --git a/xen/arch/x86/domain=2Ec b/xen/arch/x86/domain=2Ec
index 2407c575d9fb=2E=2E5a0ec3d9ad37 100644
--- a/xen/arch/x86/domain=2Ec
+++ b/xen/arch/x86/domain=2Ec
@@ -424,7 +424,8 @@ void domain_cpu_policy_changed(struct domain *d)
              * If not emulating AMD or Hygon, clear the duplicated featur=
es
              * in e1d=2E
              */
-            if ( !(p->x86_vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
+            if ( !(boot_cpu_data=2Ex86_vendor &
+                   (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
                 edx &=3D ~CPUID_COMMON_1D_FEATURES;
=20
             switch ( boot_cpu_data=2Evendor )
diff --git a/xen/arch/x86/hvm/hvm=2Ec b/xen/arch/x86/hvm/hvm=2Ec
index 95247e772d09=2E=2E3dc18ec2c9b6 100644
--- a/xen/arch/x86/hvm/hvm=2Ec
+++ b/xen/arch/x86/hvm/hvm=2Ec
@@ -2681,7 +2681,7 @@ bool hvm_vcpu_virtual_to_linear(
         else if ( last_byte > reg->limit )
             goto out; /* last byte is beyond limit */
         else if ( last_byte < offset &&
-                  v->domain->arch=2Ecpuid->x86_vendor =3D=3D X86_VENDOR_A=
MD )
+                  boot_cpu_data=2Ex86_vendor =3D=3D X86_VENDOR_AMD )
             goto out; /* access wraps */
     }
=20
diff --git a/xen/arch/x86/hvm/ioreq=2Ec b/xen/arch/x86/hvm/ioreq=2Ec
index a5fa97e149ba=2E=2E8705bc22c260 100644
--- a/xen/arch/x86/hvm/ioreq=2Ec
+++ b/xen/arch/x86/hvm/ioreq=2Ec
@@ -17,6 +17,7 @@
 #include <xen/trace=2Eh>
 #include <xen/vpci=2Eh>
=20
+#include <asm/cpufeature=2Eh>
 #include <asm/hvm/emulate=2Eh>
 #include <asm/hvm/hvm=2Eh>
 #include <asm/hvm/vmx/vmx=2Eh>
@@ -286,7 +287,7 @@ bool arch_ioreq_server_get_type_addr(const struct doma=
in *d,
         *addr =3D ((uint64_t)sbdf=2Esbdf << 32) | reg;
         /* AMD extended configuration space access? */
         if ( CF8_ADDR_HI(cf8) &&
-             d->arch=2Ecpuid->x86_vendor =3D=3D X86_VENDOR_AMD &&
+             boot_cpu_data=2Ex86_vendor =3D=3D X86_VENDOR_AMD &&
              (x86_fam =3D get_cpu_family(
                  d->arch=2Ecpuid->basic=2Eraw_fms, NULL, NULL)) >=3D 0x10=
 &&
              x86_fam < 0x17 )
diff --git a/xen/arch/x86/include/asm/guest_pt=2Eh b/xen/arch/x86/include/=
asm/guest_pt=2Eh
index 21473f9bbc74=2E=2Eb204340f8d45 100644
--- a/xen/arch/x86/include/asm/guest_pt=2Eh
+++ b/xen/arch/x86/include/asm/guest_pt=2Eh
@@ -20,6 +20,8 @@
 #error GUEST_PAGING_LEVELS not defined
 #endif
=20
+#include <asm/cpufeature=2Eh>
+
 /* Override get_gfn to work with gfn_t */
 #undef get_gfn
 #define get_gfn(d, g, t) get_gfn_type((d), gfn_x(g), (t), P2M_ALLOC)
@@ -314,7 +316,7 @@ static always_inline bool guest_l4e_rsvd_bits(const st=
ruct vcpu *v,
                                               guest_l4e_t l4e)
 {
     return l4e=2El4 & (guest_rsvd_bits(v) | GUEST_L4_PAGETABLE_RSVD |
-                     ((v->domain->arch=2Ecpuid->x86_vendor =3D=3D X86_VEN=
DOR_AMD)
+                     ((boot_cpu_data=2Ex86_vendor =3D=3D X86_VENDOR_AMD)
                       ? _PAGE_GLOBAL : 0));
 }
 #endif /* GUEST_PAGING_LEVELS >=3D 4 */
diff --git a/xen/arch/x86/lib/cpu-policy/copy-from-buffer=2Ec b/xen/arch/x=
86/lib/cpu-policy/copy-from-buffer=2Ec
index 24f7bc79d2bd=2E=2E09d7a845da45 100644
--- a/xen/arch/x86/lib/cpu-policy/copy-from-buffer=2Ec
+++ b/xen/arch/x86/lib/cpu-policy/copy-from-buffer=2Ec
@@ -143,8 +143,6 @@ int x86_cpuid_copy_from_buffer(struct cpu_policy *p,
         }
     }
=20
-    x86_cpu_policy_recalc_synth(p);
-
     return 0;
=20
  out_of_range:
diff --git a/xen/arch/x86/lib/cpu-policy/cpuid=2Ec b/xen/arch/x86/lib/cpu-=
policy/cpuid=2Ec
index 3162e795bc21=2E=2E44f3468e7f70 100644
--- a/xen/arch/x86/lib/cpu-policy/cpuid=2Ec
+++ b/xen/arch/x86/lib/cpu-policy/cpuid=2Ec
@@ -108,12 +108,6 @@ void x86_cpu_featureset_to_policy(
     p->extd=2Ee21c             =3D fs[FEATURESET_e21c];
 }
=20
-void x86_cpu_policy_recalc_synth(struct cpu_policy *p)
-{
-    p->x86_vendor =3D x86_cpuid_lookup_vendor(
-        p->basic=2Evendor_ebx, p->basic=2Evendor_ecx, p->basic=2Evendor_e=
dx);
-}
-
 void x86_cpu_policy_fill_native(struct cpu_policy *p)
 {
     unsigned int i;
@@ -234,8 +228,6 @@ void x86_cpu_policy_fill_native(struct cpu_policy *p)
     if ( p->feat=2Earch_caps )
         rdmsrl(MSR_ARCH_CAPABILITIES, p->arch_caps=2Eraw);
 #endif
-
-    x86_cpu_policy_recalc_synth(p);
 }
=20
 void x86_cpu_policy_clear_out_of_range_leaves(struct cpu_policy *p)
diff --git a/xen/arch/x86/msr=2Ec b/xen/arch/x86/msr=2Ec
index e9fa02a03f71=2E=2Ea9f29e136e52 100644
--- a/xen/arch/x86/msr=2Ec
+++ b/xen/arch/x86/msr=2Ec
@@ -158,8 +158,8 @@ int guest_rdmsr(struct vcpu *v, uint32_t msr, uint64_t=
 *val)
          * The MSR has existed on all Intel parts since before the 64bit =
days,
          * and is implemented by other vendors=2E
          */
-        if ( !(cp->x86_vendor & (X86_VENDOR_INTEL | X86_VENDOR_CENTAUR |
-                                 X86_VENDOR_SHANGHAI)) )
+        if ( !(boot_cpu_data=2Ex86_vendor &
+               (X86_VENDOR_INTEL | X86_VENDOR_CENTAUR | X86_VENDOR_SHANGH=
AI)) )
             goto gp_fault;
=20
         *val =3D IA32_FEATURE_CONTROL_LOCK;
@@ -235,7 +235,8 @@ int guest_rdmsr(struct vcpu *v, uint32_t msr, uint64_t=
 *val)
          */
     case MSR_IA32_PERF_STATUS:
     case MSR_IA32_PERF_CTL:
-        if ( !(cp->x86_vendor & (X86_VENDOR_INTEL | X86_VENDOR_CENTAUR)) =
)
+        if ( !(boot_cpu_data=2Ex86_vendor &
+               (X86_VENDOR_INTEL | X86_VENDOR_CENTAUR)) )
             goto gp_fault;
=20
         *val =3D 0;
@@ -244,7 +245,7 @@ int guest_rdmsr(struct vcpu *v, uint32_t msr, uint64_t=
 *val)
         goto gp_fault;
=20
     case MSR_IA32_THERM_STATUS:
-        if ( cp->x86_vendor !=3D X86_VENDOR_INTEL )
+        if ( boot_cpu_data=2Ex86_vendor !=3D X86_VENDOR_INTEL )
             goto gp_fault;
         *val =3D 0;
         break;
@@ -301,7 +302,8 @@ int guest_rdmsr(struct vcpu *v, uint32_t msr, uint64_t=
 *val)
     case MSR_K8_IORR_MASK1:
     case MSR_K8_TSEG_BASE:
     case MSR_K8_TSEG_MASK:
-        if ( !(cp->x86_vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
+        if ( !(boot_cpu_data=2Ex86_vendor &
+               (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
             goto gp_fault;
         if ( !is_hardware_domain(d) )
             return X86EMUL_UNHANDLEABLE;
@@ -313,14 +315,16 @@ int guest_rdmsr(struct vcpu *v, uint32_t msr, uint64=
_t *val)
         break;
=20
     case MSR_K8_HWCR:
-        if ( !(cp->x86_vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
+        if ( !(boot_cpu_data=2Ex86_vendor &
+               (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
             goto gp_fault;
         *val =3D 0;
         break;
=20
     case MSR_FAM10H_MMIO_CONF_BASE:
         if ( !is_hardware_domain(d) ||
-             !(cp->x86_vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON)) ||
+             !(boot_cpu_data=2Ex86_vendor &
+               (X86_VENDOR_AMD | X86_VENDOR_HYGON)) ||
              rdmsr_safe(msr, val) )
             goto gp_fault;
=20
@@ -337,7 +341,8 @@ int guest_rdmsr(struct vcpu *v, uint32_t msr, uint64_t=
 *val)
         break;
=20
     case MSR_AMD64_DE_CFG:
-        if ( !(cp->x86_vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
+        if ( !(boot_cpu_data=2Ex86_vendor &
+               (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
             goto gp_fault;
         *val =3D AMD64_DE_CFG_LFENCE_SERIALISE;
         break;
@@ -460,7 +465,7 @@ int guest_wrmsr(struct vcpu *v, uint32_t msr, uint64_t=
 val)
          * for backwards compatiblity, the OS should write 0 to it before
          * trying to access the current microcode version=2E
          */
-        if ( cp->x86_vendor !=3D X86_VENDOR_INTEL || val !=3D 0 )
+        if ( boot_cpu_data=2Ex86_vendor !=3D X86_VENDOR_INTEL || val !=3D=
 0 )
             goto gp_fault;
         break;
=20
@@ -470,7 +475,7 @@ int guest_wrmsr(struct vcpu *v, uint32_t msr, uint64_t=
 val)
          * to AMD CPUs as well (at least the architectural/CPUID part doe=
s)=2E
          */
         if ( is_pv_domain(d) ||
-             cp->x86_vendor !=3D X86_VENDOR_AMD )
+             boot_cpu_data=2Ex86_vendor !=3D X86_VENDOR_AMD )
             goto gp_fault;
         break;
=20
@@ -482,7 +487,7 @@ int guest_wrmsr(struct vcpu *v, uint32_t msr, uint64_t=
 val)
          * by any CPUID bit=2E
          */
         if ( is_pv_domain(d) ||
-             cp->x86_vendor !=3D X86_VENDOR_INTEL )
+             boot_cpu_data=2Ex86_vendor !=3D X86_VENDOR_INTEL )
             goto gp_fault;
         break;
=20
@@ -552,7 +557,8 @@ int guest_wrmsr(struct vcpu *v, uint32_t msr, uint64_t=
 val)
          * a cpufreq controller dom0 which has full access=2E
          */
     case MSR_IA32_PERF_CTL:
-        if ( !(cp->x86_vendor & (X86_VENDOR_INTEL | X86_VENDOR_CENTAUR)) =
)
+        if ( !(boot_cpu_data=2Ex86_vendor &
+               (X86_VENDOR_INTEL | X86_VENDOR_CENTAUR)) )
             goto gp_fault;
=20
         if ( likely(!is_cpufreq_controller(d)) || wrmsr_safe(msr, val) =
=3D=3D 0 )
@@ -662,7 +668,8 @@ int guest_wrmsr(struct vcpu *v, uint32_t msr, uint64_t=
 val)
          * OpenBSD 6=2E7 will panic if writing to DE_CFG triggers a #GP:
          * https://www=2Eillumos=2Eorg/issues/12998 - drop writes=2E
          */
-        if ( !(cp->x86_vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
+        if ( !(boot_cpu_data=2Ex86_vendor &
+               (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
             goto gp_fault;
         break;
=20
diff --git a/xen/arch/x86/x86_emulate/private=2Eh b/xen/arch/x86/x86_emula=
te/private=2Eh
index ff0f3eba0e72=2E=2Eaf4ec5979af2 100644
--- a/xen/arch/x86/x86_emulate/private=2Eh
+++ b/xen/arch/x86/x86_emulate/private=2Eh
@@ -520,7 +520,10 @@ in_protmode(
 static inline bool
 _amd_like(const struct cpu_policy *cp)
 {
-    return cp->x86_vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON);
+    unsigned int vendor =3D x86_cpuid_lookup_vendor(
+        cp->basic=2Evendor_ebx, cp->basic=2Evendor_ecx, cp->basic=2Evendo=
r_edx);
+
+    return vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON);
 }
=20
 static inline bool
diff --git a/xen/arch/x86/x86_emulate/x86_emulate=2Ec b/xen/arch/x86/x86_e=
mulate/x86_emulate=2Ec
index 20d90904b5f7=2E=2Ec45a1db20ac6 100644
--- a/xen/arch/x86/x86_emulate/x86_emulate=2Ec
+++ b/xen/arch/x86/x86_emulate/x86_emulate=2Ec
@@ -3185,8 +3185,11 @@ x86_emulate(
          * in fact risking to make guest OSes vulnerable to the equivalen=
t of
          * XSA-7 (CVE-2012-0217)=2E
          */
-        generate_exception_if(cp->x86_vendor =3D=3D X86_VENDOR_INTEL &&
-                              op_bytes =3D=3D 8 && !is_canonical_address(=
_regs=2Ercx),
+        generate_exception_if(x86_cpuid_lookup_vendor(
+                                   cp->basic=2Evendor_ebx, cp->basic=2Eve=
ndor_ecx,
+                                   cp->basic=2Evendor_edx) =3D=3D X86_VEN=
DOR_INTEL &&
+                              op_bytes =3D=3D 8 &&
+                              !is_canonical_address(_regs=2Ercx),
                               X86_EXC_GP, 0);
 #endif
=20
diff --git a/xen/include/xen/lib/x86/cpu-policy=2Eh b/xen/include/xen/lib/=
x86/cpu-policy=2Eh
index d29e3803591d=2E=2E455397233401 100644
--- a/xen/include/xen/lib/x86/cpu-policy=2Eh
+++ b/xen/include/xen/lib/x86/cpu-policy=2Eh
@@ -385,9 +385,6 @@ struct cpu_policy
=20
     /* Toolstack selected Hypervisor max_leaf (if non-zero)=2E */
     uint8_t hv_limit, hv2_limit;
-
-    /* Value calculated from raw data above=2E */
-    uint8_t x86_vendor;
 };
=20
 struct cpu_policy_errors
@@ -429,11 +426,6 @@ static inline uint64_t cpu_policy_xstates(const struc=
t cpu_policy *p)
  */
 const uint32_t *x86_cpu_policy_lookup_deep_deps(uint32_t feature);
=20
-/**
- * Recalculate the content in a CPU policy which is derived from raw data=
=2E
- */
-void x86_cpu_policy_recalc_synth(struct cpu_policy *p);
-
 /**
  * Fill CPU policy using the native CPUID/RDMSR instruction=2E
  *
--=20
2=2E56=2E1



-- 
Thomas Odin | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.307.1bdb42b926cf8996.1a2362287bf.45739470ec7f4fc8=---

