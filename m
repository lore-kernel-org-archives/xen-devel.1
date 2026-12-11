Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1413606A330
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=lBLLl95s
Received: from list by lists.xenproject.org with outflank-mailman.1524176.1710730 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2AZ-0007B6-Nd; Fri, 11 Dec 2026 15:04:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524176.1710730; Fri, 11 Dec 2026 15:04:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2AZ-0007Ay-K4; Fri, 11 Dec 2026 15:04:23 +0000
Received: by outflank-mailman (input) for mailman id 1524176;
 Fri, 11 Dec 2026 15:04:21 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a22eb20002dc8@swg.vates.tech>)
 id 1xc2AX-00077W-CL
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:04:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc2AW-0075Qs-PK
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:04:20 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a22eb20002dc8@swg.vates.tech>)
 id 6b1c10ec-bab6-0a2a0a5309dd-0a2a45028c64-30
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:04:20 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a22eb20002dc8@swg.vates.tech>)
 id 6b1c10f3-4900-0a2a45020019-b9ff1c2388a3-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:04:19 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a265a22eb20002dc8.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 15:04:17 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 9354E83768;
 Fri, 11 Dec 2026 16:04:16 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=1ocCWVdq4jEdhTNqWlm6Q/II29gSpI9xES/Zw+Fd02E=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=lBLLl95sIzR3Et81wkNR1UqRI0G2hk8GdioT6vqaJXU5OTaDBMb1nqnGIrSiId31DWb1oIGza
 dApfhZ1o3CwE8t+3DNw0WHXir4W7Ry6/lBon/wa1oUP2OjTZqJMnbgv+ytqeaXLtpvyU6uqp6U7
 zsCK/WUcP/8MmWBJAagIpTYxnc9wsTQF/bFid5yMleMrqzxXOCW/uzEz7Bht8BALatfFqNXKTSY
 6g+ADduizCGR68Ece4/HfdI+SNgqSDRuWN2R+Sun7WbmRlCY+d5SmNyxfUjLEoKqZK0M1VFPNLv
 zhUaI0YCahGtAkF4h11+JMTz37lr5xhGyeQPTNFbdFag==
X-Zone-Loop: 0f48400c2e28ca0f8d22d83f55b36435f5b32ca32541
x-campaign-type: default
x-transaction-id: 4f5b4c46-87ee-46e4-a8a9-bd274e684b79
x-swg-uid: 01-df70ed76-1b72-49c0-99dc-91be842a1f95
X-Mailer: Sweego
Message-ID:
 <1797001457.8631fc262581453bbf619ec5b2062170.1a265a22eb20002dc8@vates.tech>
x-swg-bid: 1797001457.8631fc262581453bbf619ec5b2062170.1a265a22eb20002dc8
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [RFC PATCH 3/4] x86: Assume TSC is always constant
Date: Fri, 11 Dec 2026 16:04:08 +0100
In-Reply-To: <1797001287.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@vates.tech>
References: <1797001287.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.5b9.ff4cb020175112ac.1a265a22c57.b012b67cefed8a72=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797001456727
X-purgate-ID: tlsNG-720697/1797001459-F13836C6-AC60A744/0/0
X-purgate-type: clean
X-purgate-size: 15276
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.5b9.ff4cb020175112ac.1a265a22c57.b012b67cefed8a72=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

We set CONSTANT_TSC on all Intel CPUs since Prescott, which is the
first generation with Intel64, hence that can run Xen=2E

The vast majority of AMD also have constant TSC, and ITSC is generally
available to ensure it=2E On K8 hardware (where it may not), P-State can
make the TSC rate vary [1], but Xen has no support for P-State on K8,
so it is always constant in practice=2E

[1] https://lkml=2Eiu=2Eedu/0511=2E0/1419=2Ehtml
    Clock-modulation on "overheat" (STPCLK-Throttling) can also
    make the TSC vary, but "is by nature an infrequent platform event",
    we probably don't want to over-engineer TSC handling for this
    corner case=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
There may be other cases where we set !constant_tsc (that are
now removed), but these probably want cleaning up as well=2E
---
 xen/arch/x86/cpu/amd=2Ec                 |   1 -
 xen/arch/x86/cpu/centaur=2Ec             |   4 +-
 xen/arch/x86/cpu/hygon=2Ec               |   1 -
 xen/arch/x86/cpu/intel=2Ec               |   5 +-
 xen/arch/x86/cpu/shanghai=2Ec            |   1 -
 xen/arch/x86/include/asm/cpufeatures=2Eh |   1 -
 xen/arch/x86/time=2Ec                    | 170 +++----------------------
 7 files changed, 17 insertions(+), 166 deletions(-)

diff --git a/xen/arch/x86/cpu/amd=2Ec b/xen/arch/x86/cpu/amd=2Ec
index 9135f2a8f7=2E=2Ec4b3bf3ba5 100644
--- a/xen/arch/x86/cpu/amd=2Ec
+++ b/xen/arch/x86/cpu/amd=2Ec
@@ -1143,7 +1143,6 @@ static void cf_check init_amd(struct cpuinfo_x86 *c)
=20
 	if (c->extended_cpuid_level >=3D 0x80000007U) {
 		if (cpu_has(c, X86_FEATURE_ITSC)) {
-			__set_bit(X86_FEATURE_CONSTANT_TSC, c->x86_capability);
 			__set_bit(X86_FEATURE_NONSTOP_TSC, c->x86_capability);
 			if (c->family !=3D 0x11)
 				__set_bit(X86_FEATURE_TSC_RELIABLE,
diff --git a/xen/arch/x86/cpu/centaur=2Ec b/xen/arch/x86/cpu/centaur=2Ec
index e4aa1628dc=2E=2E5615e9d6c6 100644
--- a/xen/arch/x86/cpu/centaur=2Ec
+++ b/xen/arch/x86/cpu/centaur=2Ec
@@ -41,10 +41,8 @@ static void init_c3(struct cpuinfo_x86 *c)
 		}
 	}
=20
-	if (c->family =3D=3D 0x6 && c->model >=3D 0xf) {
+	if (c->family =3D=3D 0x6 && c->model >=3D 0xf)
 		c->x86_cache_alignment =3D c->x86_clflush_size * 2;
-		__set_bit(X86_FEATURE_CONSTANT_TSC, c->x86_capability);
-	}
=20
 	get_model_name(c);
 	display_cacheinfo(c);
diff --git a/xen/arch/x86/cpu/hygon=2Ec b/xen/arch/x86/cpu/hygon=2Ec
index 1f88275ce2=2E=2E9a0e7b3ed3 100644
--- a/xen/arch/x86/cpu/hygon=2Ec
+++ b/xen/arch/x86/cpu/hygon=2Ec
@@ -71,7 +71,6 @@ static void cf_check init_hygon(struct cpuinfo_x86 *c)
=20
 	if (c->extended_cpuid_level >=3D 0x80000007U) {
 		if (cpu_has(c, X86_FEATURE_ITSC)) {
-			__set_bit(X86_FEATURE_CONSTANT_TSC, c->x86_capability);
 			__set_bit(X86_FEATURE_NONSTOP_TSC, c->x86_capability);
 			__set_bit(X86_FEATURE_TSC_RELIABLE, c->x86_capability);
 		}
diff --git a/xen/arch/x86/cpu/intel=2Ec b/xen/arch/x86/cpu/intel=2Ec
index 1006126bc3=2E=2E9c23c3c82f 100644
--- a/xen/arch/x86/cpu/intel=2Ec
+++ b/xen/arch/x86/cpu/intel=2Ec
@@ -652,12 +652,9 @@ static void cf_check init_intel(struct cpuinfo_x86 *c=
)
 	Intel_errata_workarounds(c);
=20
 	if (cpu_has(c, X86_FEATURE_ITSC)) {
-		__set_bit(X86_FEATURE_CONSTANT_TSC, c->x86_capability);
 		__set_bit(X86_FEATURE_NONSTOP_TSC, c->x86_capability);
 		__set_bit(X86_FEATURE_TSC_RELIABLE, c->x86_capability);
-	} else if ((c->vfm >=3D INTEL_P4_PRESCOTT && c->vfm <=3D INTEL_P4_CEDARM=
ILL) ||
-	           (c->vfm >=3D INTEL_CORE_YONAH && c->vfm <=3D INTEL_IVYBRIDGE)=
)
-		__set_bit(X86_FEATURE_CONSTANT_TSC, c->x86_capability);
+	}=09
=20
 	if ((opt_cpu_info && !(c->apicid & (c->x86_num_siblings - 1))) ||
 	    c =3D=3D &boot_cpu_data )
diff --git a/xen/arch/x86/cpu/shanghai=2Ec b/xen/arch/x86/cpu/shanghai=2Ec
index 910f2c32f3=2E=2Eef05b8893c 100644
--- a/xen/arch/x86/cpu/shanghai=2Ec
+++ b/xen/arch/x86/cpu/shanghai=2Ec
@@ -7,7 +7,6 @@ static void cf_check init_shanghai(struct cpuinfo_x86 *c)
 {
     if ( cpu_has(c, X86_FEATURE_ITSC) )
     {
-        __set_bit(X86_FEATURE_CONSTANT_TSC, c->x86_capability);
         __set_bit(X86_FEATURE_NONSTOP_TSC, c->x86_capability);
         __set_bit(X86_FEATURE_TSC_RELIABLE, c->x86_capability);
     }
diff --git a/xen/arch/x86/include/asm/cpufeatures=2Eh b/xen/arch/x86/inclu=
de/asm/cpufeatures=2Eh
index f7958110af=2E=2E2f283f29d5 100644
--- a/xen/arch/x86/include/asm/cpufeatures=2Eh
+++ b/xen/arch/x86/include/asm/cpufeatures=2Eh
@@ -10,7 +10,6 @@
 #define X86_SYNTH(x) (FSCAPINTS * 32 + (x))
=20
 /* Synthetic features */
-XEN_CPUFEATURE(CONSTANT_TSC,      X86_SYNTH( 0)) /* TSC ticks at a consta=
nt rate */
 XEN_CPUFEATURE(NONSTOP_TSC,       X86_SYNTH( 1)) /* TSC does not stop in =
C states */
 XEN_CPUFEATURE(XEN_ARAT,          X86_SYNTH( 2)) /* Xen may utilize alway=
s running APIC timer */
 XEN_CPUFEATURE(ARCH_PERFMON,      X86_SYNTH( 3)) /* Intel Architectural P=
erfMon */
diff --git a/xen/arch/x86/time=2Ec b/xen/arch/x86/time=2Ec
index a884dd0009=2E=2E6ca737c063 100644
--- a/xen/arch/x86/time=2Ec
+++ b/xen/arch/x86/time=2Ec
@@ -1957,135 +1957,12 @@ static void cf_check local_time_calibration(void)
     struct cpu_time *t =3D &this_cpu(cpu_time);
     const struct cpu_time_stamp *c =3D &this_cpu(cpu_calibration);
=20
-    /*
-     * System (extrapolated from local and master oscillators) and TSC
-     * timestamps, taken during this calibration and the previous one=2E
-     */
-    struct cpu_time_stamp prev, curr;
-
-    /*
-     * System time and TSC ticks elapsed during the previous calibration
-     * 'epoch'=2E These values are down-shifted to fit in 32 bits=2E
-     */
-    u64 stime_elapsed64, tsc_elapsed64;
-    u32 stime_elapsed32, tsc_elapsed32;
-
-    /* Error correction to slow down a fast local clock=2E */
-    u32 error_factor =3D 0;
-
-    /* Calculated TSC shift to ensure 32-bit scale multiplier=2E */
-    int tsc_shift =3D 0;
-
-    /* The overall calibration scale multiplier=2E */
-    u32 calibration_mul_frac;
-
-    if ( boot_cpu_has(X86_FEATURE_CONSTANT_TSC) )
-    {
-        /* Atomically read cpu_calibration struct and write cpu_time stru=
ct=2E */
-        local_irq_disable();
-        t->stamp =3D *c;
-        local_irq_enable();
-        update_vcpu_system_time(current);
-        goto out;
-    }
-
-    prev =3D t->stamp;
-
-    /* Disabling IRQs ensures we atomically read cpu_calibration struct=
=2E */
-    local_irq_disable();
-    curr =3D *c;
-    local_irq_enable();
-
-#if 0
-    printk("PRE%d: tsc=3D%"PRIu64" stime=3D%"PRIu64" master=3D%"PRIu64"\n=
",
-           smp_processor_id(), prev=2Elocal_tsc, prev=2Elocal_stime, prev=
=2Emaster_stime);
-    printk("CUR%d: tsc=3D%"PRIu64" stime=3D%"PRIu64" master=3D%"PRIu64
-           " -> %"PRId64"\n",
-           smp_processor_id(), curr=2Elocal_tsc, curr=2Elocal_stime, curr=
=2Emaster_stime,
-           curr=2Emaster_stime - curr=2Elocal_stime);
-#endif
-
-    /* Local time warps forward if it lags behind master time=2E */
-    if ( curr=2Elocal_stime < curr=2Emaster_stime )
-        curr=2Elocal_stime =3D curr=2Emaster_stime;
-
-    stime_elapsed64 =3D curr=2Emaster_stime - prev=2Emaster_stime;
-    tsc_elapsed64   =3D curr=2Elocal_tsc - prev=2Elocal_tsc;
-
-    /*
-     * Weirdness can happen if we lose sync with the platform timer=2E
-     * We could be smarter here: resync platform timer with local timer?
-     */
-    if ( ((int64_t)stime_elapsed64 < (EPOCH / 2)) )
-        goto out;
-
-    /*
-     * Calculate error-correction factor=2E This only slows down a fast l=
ocal
-     * clock (slow clocks are warped forwards)=2E The scale factor is cla=
mped
-     * to >=3D 0=2E5=2E
-     */
-    if ( curr=2Elocal_stime !=3D curr=2Emaster_stime )
-    {
-        u64 local_stime_err =3D curr=2Elocal_stime - curr=2Emaster_stime;
-
-        if ( local_stime_err > EPOCH )
-            local_stime_err =3D EPOCH;
-        error_factor =3D div_frac(EPOCH, EPOCH + (u32)local_stime_err);
-    }
-
-    /*
-     * We require 0 < stime_elapsed < 2^31=2E
-     * This allows us to binary shift a 32-bit tsc_elapsed such that:
-     * stime_elapsed < tsc_elapsed <=3D 2*stime_elapsed
-     */
-    while ( ((uint32_t)stime_elapsed64 !=3D stime_elapsed64) ||
-            ((int32_t)stime_elapsed64 < 0) )
-    {
-        stime_elapsed64 >>=3D 1;
-        tsc_elapsed64   >>=3D 1;
-    }
-
-    /* stime_master_diff now fits in a 32-bit word=2E */
-    stime_elapsed32 =3D (u32)stime_elapsed64;
-
-    /* tsc_elapsed <=3D 2*stime_elapsed */
-    while ( tsc_elapsed64 > (stime_elapsed32 * 2) )
-    {
-        tsc_elapsed64 >>=3D 1;
-        tsc_shift--;
-    }
-
-    /* Local difference must now fit in 32 bits=2E */
-    ASSERT((u32)tsc_elapsed64 =3D=3D tsc_elapsed64);
-    tsc_elapsed32 =3D (u32)tsc_elapsed64;
-
-    /* tsc_elapsed > stime_elapsed */
-    ASSERT(tsc_elapsed32 !=3D 0);
-    while ( tsc_elapsed32 <=3D stime_elapsed32 )
-    {
-        tsc_elapsed32 <<=3D 1;
-        tsc_shift++;
-    }
-
-    calibration_mul_frac =3D div_frac(stime_elapsed32, tsc_elapsed32);
-    if ( error_factor !=3D 0 )
-        calibration_mul_frac =3D mul_frac(calibration_mul_frac, error_fac=
tor);
-
-#if 0
-    printk("---%d: %08x %08x %d\n", smp_processor_id(),
-           error_factor, calibration_mul_frac, tsc_shift);
-#endif
-
-    /* Record new timestamp information, atomically w=2Er=2Et=2E interrup=
ts=2E */
+    /* Atomically read cpu_calibration struct and write cpu_time struct=
=2E */
     local_irq_disable();
-    t->tsc_scale=2Emul_frac =3D calibration_mul_frac;
-    t->tsc_scale=2Eshift    =3D tsc_shift;
-    t->stamp              =3D curr;
+    t->stamp =3D *c;
     local_irq_enable();
-
     update_vcpu_system_time(current);
=20
- out:
     if ( smp_processor_id() =3D=3D 0 )
     {
         set_timer(&calibration_timer, NOW() + EPOCH);
@@ -2241,8 +2118,6 @@ static void cf_check time_calibration_tsc_rendezvous=
(void *_r)
                  * iteration=2E
                  */
                 r->master_tsc_stamp =3D r->max_tsc_stamp;
-            else if ( !boot_cpu_has(X86_FEATURE_CONSTANT_TSC) && i =3D=3D=
 0 )
-                r->master_stime =3D read_platform_stime(NULL);
=20
             atomic_inc(&r->semaphore);
=20
@@ -2315,11 +2190,6 @@ static void cf_check time_calibration_std_rendezvou=
s(void *_r)
     {
         while ( atomic_read(&r->semaphore) !=3D (total_cpus - 1) )
             cpu_relax();
-        if ( !boot_cpu_has(X86_FEATURE_CONSTANT_TSC) )
-        {
-            r->master_stime =3D read_platform_stime(NULL);
-            smp_wmb(); /* write r->master_stime /then/ signal */
-        }
         atomic_inc(&r->semaphore);
     }
     else
@@ -2452,13 +2322,11 @@ void init_percpu_time(void)
      * to be in perfect sync), initialization here needs to match up with
      * local_time_calibration()'s decision whether to use its fast path=
=2E
      */
-    if ( boot_cpu_has(X86_FEATURE_CONSTANT_TSC) )
-    {
-        if ( system_state < SYS_STATE_smp_boot )
-            now =3D get_s_time_fixed(tsc);
-        else
-            now +=3D ap_bringup_ref=2Elocal_stime - ap_bringup_ref=2Emast=
er_stime;
-    }
+    if ( system_state < SYS_STATE_smp_boot )
+        now =3D get_s_time_fixed(tsc);
+    else
+        now +=3D ap_bringup_ref=2Elocal_stime - ap_bringup_ref=2Emaster_s=
time;
+
     t->stamp=2Elocal_tsc   =3D tsc;
     t->stamp=2Elocal_stime =3D now;
 }
@@ -2512,9 +2380,6 @@ static void __init tsc_check_writability(void)
=20
     printk(XENLOG_WARNING "TSC %s writable\n", what);
=20
-    /* time_calibration_tsc_rendezvous() must not be used */
-    setup_clear_cpu_cap(X86_FEATURE_CONSTANT_TSC);
-
     /* cstate_restore_tsc() must not be used (or do nothing) */
     if ( !boot_cpu_has(X86_FEATURE_NONSTOP_TSC) )
         cpuidle_disable_deep_cstate();
@@ -2603,8 +2468,7 @@ static int __init cf_check verify_tsc_reliability(vo=
id)
      * While with constant-rate TSCs the scale factor can be shared, when=
 TSCs
      * are not marked as 'reliable', re-sync during rendezvous=2E
      */
-    if ( boot_cpu_has(X86_FEATURE_CONSTANT_TSC) &&
-         !boot_cpu_has(X86_FEATURE_TSC_RELIABLE) )
+    if ( !boot_cpu_has(X86_FEATURE_TSC_RELIABLE) )
         time_calibration_rendezvous_fn =3D time_calibration_tsc_rendezvou=
s;
=20
     time_calibration(NULL);
@@ -2899,7 +2763,6 @@ static int __init cf_check tsc_parse(const char *s)
 {
     if ( !strcmp(s, "unstable") )
     {
-        setup_clear_cpu_cap(X86_FEATURE_CONSTANT_TSC);
         setup_clear_cpu_cap(X86_FEATURE_NONSTOP_TSC);
         setup_clear_cpu_cap(X86_FEATURE_TSC_RELIABLE);
     }
@@ -3052,12 +2915,11 @@ int tsc_set_info(struct domain *d,
         if ( v && !incarnation )
         {
             /*
-             * set_tsc_offset() is called from hvm_vcpu_initialise() befo=
re
-             * tsc_set_info()=2E New vtsc mode may require recomputing TS=
C
-             * offset=2E
-             * We only need to do this for BSP during initial boot=2E APs=
 will
-             * call set_tsc_offset() later from hvm_vcpu_reset_state() an=
d they
-             * will sync their TSC to BSP's sync_tsc=2E
+             * hvm_vcpu_initialise() zeroed the BSP's TSC before the gues=
t's
+             * TSC mode and frequency were known=2E  The offset it comput=
ed is
+             * only valid for the previous vtsc mode and scaling ratio, s=
o
+             * zero the TSC again under the new ones=2E  APs inherit the =
BSP's
+             * offset in hvm_vcpu_reset_state() / arch_set_info_hvm_guest=
()=2E
              */
             d->arch=2Ehvm=2Esync_tsc =3D rdtsc();
             hvm_set_tsc_offset(v, v->arch=2Ehvm=2Ecache_tsc_offset);
@@ -3077,7 +2939,7 @@ static void cf_check dump_softtsc(unsigned char key)
     if ( boot_cpu_has(X86_FEATURE_TSC_RELIABLE) )
         printk("TSC marked as reliable, "
                "warp =3D %lu (count=3D%lu)\n", tsc_max_warp, tsc_check_co=
unt);
-    else if ( boot_cpu_has(X86_FEATURE_CONSTANT_TSC ) )
+    else
     {
         printk("TSC has constant rate, ");
         if ( max_usable_cstate <=3D ACPI_STATE_C2 && tsc_max_warp =3D=3D =
0 )
@@ -3085,9 +2947,7 @@ static void cf_check dump_softtsc(unsigned char key)
         else
             printk("deep Cstates possible, so not reliable, ");
         printk("warp=3D%lu (count=3D%lu)\n", tsc_max_warp, tsc_check_coun=
t);
-    } else
-        printk("TSC not marked as either constant or reliable, "
-               "warp=3D%lu (count=3D%lu)\n", tsc_max_warp, tsc_check_coun=
t);
+    }
=20
     rcu_read_lock(&domlist_read_lock);
=20
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.5b9.ff4cb020175112ac.1a265a22c57.b012b67cefed8a72=---

