Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66539606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=JQFNII90
Received: from list by lists.xenproject.org with outflank-mailman.1524184.1710740 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2Ag-0007VZ-Vw; Fri, 11 Dec 2026 15:04:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524184.1710740; Fri, 11 Dec 2026 15:04:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2Ag-0007VP-Ra; Fri, 11 Dec 2026 15:04:30 +0000
Received: by outflank-mailman (input) for mailman id 1524184;
 Fri, 11 Dec 2026 15:04:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a253170002dc8@swg.vates.tech>)
 id 1xc2Ag-0007Ur-5q
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:04:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc2Af-0075UJ-Im
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:04:29 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a253170002dc8@swg.vates.tech>)
 id 6b1c10f9-bab6-0a2a0a5309dd-0a2a4502a56e-14
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:04:29 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a253170002dc8@swg.vates.tech>)
 id 6b1c10fd-4900-0a2a45020019-b9ff1c128799-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:04:29 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a265a253170002dc8.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 15:04:26 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 1BFD883768;
 Fri, 11 Dec 2026 16:04:26 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=CyJRW4mY9ByXKpPJbRzL/3wwq3rLf/qRmQuCGQHJobE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=JQFNII90yWVxLIJ4fOG0Bna3CrSuS1Ytgn1PpH/02EcuECvRCRRUtr+r5Zd9nl6DMa7gzsxNc
 O2vLxkfT9OtU5BGUJEHK3lX8mtqqY+e2EbajcnZ3Ihk7Y8CQ6FscqcZsRkrj8QuARsQLc9ohf3/
 GLczU5TUgwfe/WFr83iTN3E8VSml3oIE1QPm5ZyikPpha3UQuQHpQTJBuaD8bIDfLdrDF443ESk
 nvYpnBOL75y8Rd8TU/N5RHEsKoCkmFNCSux7WfdSvgBdBji1MLbN+NhmW8o146BX77pO1fzYAap
 QpYIY3hh4sJuthJGIP63Lz5SHd9NUIYhueAfT0CH2LQw==
X-Zone-Loop: cf6a74db8f76e9d85b3f3f64051144ab2b66bacf93b4
x-campaign-type: default
x-transaction-id: 3dbfb33d-59ec-4bb5-a99b-eb2d50aeec9c
x-swg-uid: 01-3948db2b-caac-401c-8c92-4509305daa39
X-Mailer: Sweego
Message-ID:
 <1797001466.8631fc262581453bbf619ec5b2062170.1a265a253170002dc8@vates.tech>
x-swg-bid: 1797001466.8631fc262581453bbf619ec5b2062170.1a265a253170002dc8
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [RFC PATCH 4/4] x86: Remove disable_tsc_sync
Date: Fri, 11 Dec 2026 16:04:20 +0100
In-Reply-To: <1797001287.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@vates.tech>
References: <1797001287.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.5ba.2339e7bebd113db2.1a265a25180.282ddddf1c61f888=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797001466240
X-purgate-ID: tlsNG-720697/1797001469-F25946C6-91F34A7F/0/0
X-purgate-type: clean
X-purgate-size: 5322
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.5ba.2339e7bebd113db2.1a265a25180.282ddddf1c61f888=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

No pre-Prescott Intel CPUs are supported on Xen=2E
Moreover, both Intel SDM and AMD APM state that TSC is writable=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
Intel SDM (June 2026) says
> Software can modify the value of the time-stamp counter (TSC) of a
> logical processor by using the WRMSR instruction to write to the
> IA32_TIME_STAMP_COUNTER MSR (address 10H)=2E

AMD APM (October 2026) says
> The TSC register can be read and written using the RDMSR and WRMSR
> instructions, respectively=2E
---
 xen/arch/x86/smpboot=2Ec | 12 -------
 xen/arch/x86/time=2Ec    | 71 ------------------------------------------
 2 files changed, 83 deletions(-)

diff --git a/xen/arch/x86/smpboot=2Ec b/xen/arch/x86/smpboot=2Ec
index 285215b615=2E=2E2e5786d342 100644
--- a/xen/arch/x86/smpboot=2Ec
+++ b/xen/arch/x86/smpboot=2Ec
@@ -121,12 +121,6 @@ static bool smp_store_cpu_info(unsigned int id)
     return true;
 }
=20
-/*
- * TSC's upper 32 bits can't be written in earlier CPUs (before
- * Prescott), there is no way to resync one AP against BP=2E
- */
-bool disable_tsc_sync;
-
 static atomic_t tsc_count;
 static uint64_t tsc_value;
 static cpumask_t tsc_sync_cpu_mask;
@@ -135,9 +129,6 @@ static void synchronize_tsc_master(unsigned int slave)
 {
     unsigned int i;
=20
-    if ( disable_tsc_sync )
-        return;
-
     if ( boot_cpu_has(X86_FEATURE_TSC_RELIABLE) &&
          !cpumask_test_cpu(slave, &tsc_sync_cpu_mask) )
         return;
@@ -159,9 +150,6 @@ static void synchronize_tsc_slave(unsigned int slave)
 {
     unsigned int i;
=20
-    if ( disable_tsc_sync )
-        return;
-
     if ( boot_cpu_has(X86_FEATURE_TSC_RELIABLE) &&
          !cpumask_test_cpu(slave, &tsc_sync_cpu_mask) )
         return;
diff --git a/xen/arch/x86/time=2Ec b/xen/arch/x86/time=2Ec
index 6ca737c063=2E=2E2f8e52100a 100644
--- a/xen/arch/x86/time=2Ec
+++ b/xen/arch/x86/time=2Ec
@@ -2331,63 +2331,6 @@ void init_percpu_time(void)
     t->stamp=2Elocal_stime =3D now;
 }
=20
-/*
- * On certain older Intel CPUs writing the TSC MSR clears the upper 32 bi=
ts=2E=20
- * Obviously we must not use write_tsc() on such CPUs=2E
- *
- * Additionally, AMD specifies that being able to write the TSC MSR is no=
t an=20
- * architectural feature (but, other than their manual says, also cannot =
be=20
- * determined from CPUID bits)=2E
- */
-static void __init tsc_check_writability(void)
-{
-    const char *what =3D NULL;
-    uint64_t tsc;
-
-    /*
-     * If all CPUs are reported as synchronised and in sync, we never wri=
te
-     * the TSCs (except unavoidably, when a CPU is physically hot-plugged=
)=2E
-     * Hence testing for writability is pointless and even harmful=2E
-     */
-    if ( boot_cpu_has(X86_FEATURE_TSC_RELIABLE) )
-        return;
-
-    tsc =3D rdtsc();
-    if ( wrmsr_safe(MSR_IA32_TSC, 0) =3D=3D 0 )
-    {
-        uint64_t tmp, tmp2 =3D rdtsc();
-
-        write_tsc(tsc | (1ULL << 32));
-        tmp =3D rdtsc();
-        if ( ABS((int64_t)tmp - (int64_t)tmp2) < (1LL << 31) )
-            what =3D "only partially";
-    }
-    else
-    {
-        what =3D "not";
-    }
-
-    /* Nothing to do if the TSC is fully writable=2E */
-    if ( !what )
-    {
-        /*
-         * Paranoia - write back original TSC value=2E However, APs get s=
ynced
-         * with BSP as they are brought up, so this doesn't much matter=
=2E
-         */
-        write_tsc(tsc);
-        return;
-    }
-
-    printk(XENLOG_WARNING "TSC %s writable\n", what);
-
-    /* cstate_restore_tsc() must not be used (or do nothing) */
-    if ( !boot_cpu_has(X86_FEATURE_NONSTOP_TSC) )
-        cpuidle_disable_deep_cstate();
-
-    /* synchronize_tsc_slave() must do nothing */
-    disable_tsc_sync =3D true;
-}
-
 static void __init cf_check reset_percpu_time(void *unused)
 {
     struct cpu_time *t =3D &this_cpu(cpu_time);
@@ -2449,21 +2392,9 @@ static int __init cf_check verify_tsc_reliability(v=
oid)
=20
             printk("Switched to Platform timer %s TSC\n",
                    freq_string(plt_src=2Efrequency));
-
-            time_calibration(NULL);
-
-            return 0;
         }
     }
=20
-    /*
-     * Re-run the TSC writability check if it didn't run to completion, a=
s
-     * X86_FEATURE_TSC_RELIABLE may have been cleared by now=2E This is n=
eeded
-     * for determining which rendezvous function to use (below)=2E
-     */
-    if ( !disable_tsc_sync )
-        tsc_check_writability();
-
     /*
      * While with constant-rate TSCs the scale factor can be shared, when=
 TSCs
      * are not marked as 'reliable', re-sync during rendezvous=2E
@@ -2482,8 +2413,6 @@ int __init init_xen_time(void)
 {
     unsigned long wc;
=20
-    tsc_check_writability();
-
     open_softirq(TIME_CALIBRATE_SOFTIRQ, local_time_calibration);
=20
     /*
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.5ba.2339e7bebd113db2.1a265a25180.282ddddf1c61f888=---

