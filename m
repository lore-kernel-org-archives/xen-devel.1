Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDA6606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=n4XOQRWw
Received: from list by lists.xenproject.org with outflank-mailman.1524160.1710712 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2AC-0006Xs-7J; Fri, 11 Dec 2026 15:04:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524160.1710712; Fri, 11 Dec 2026 15:04:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2AC-0006Xl-3t; Fri, 11 Dec 2026 15:04:00 +0000
Received: by outflank-mailman (input) for mailman id 1524160;
 Fri, 11 Dec 2026 15:03:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a1dcc60002dc8@swg.vates.tech>)
 id 1xc2AA-0006Xf-SV
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:03:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc2AA-0052VA-9J
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:03:58 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a1dcc60002dc8@swg.vates.tech>)
 id 6b1c10c7-2eae-0a2a0a5409dd-0a2a4504cb90-44
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:03:58 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265a1dcc60002dc8@swg.vates.tech>)
 id 6b1c10de-b57f-0a2a45040019-b9ff1c238843-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:03:58 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a265a1dcc60002dc8.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 15:03:56 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 5697E836AB;
 Fri, 11 Dec 2026 16:03:55 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=iKniMhJFQ0ffyyiHbsT2+gTsyGeQjRca2Nm6+7AApgw=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=n4XOQRWwclJxd2AnPvNToNVLJ4o5JEpKsxFpWiGTH4SB8ptM9oMOHL1UXd6L0XaISzuwSmZJJ
 Gzisyz5wq9cvQ/th2DuvZ1fcy0w2PpgHJlpQitK0fdjM2/IaldYsk7SNtEY1LNqtT0IhbFOo/A3
 FVoLwTkMRlm5sMP104EUekEafxVx+jFq5T2h3okzhlDbjZ0tbguYUUOo1oDV+bbja89sRMCWBsD
 bIdxqB97LMALm5F86Chet2WlfBBBGwsHnx89aPf6UtWo8a6d7E1P/k/4rDUwqkEileLh+mz0qt0
 hUp67ui/8lz+y1dgIxMOSjken1Ng6woocRm2mEqMrB0g==
X-Zone-Loop: d896c83f9d7013809a90d31e3f4a3245686dbc689616
x-campaign-type: default
x-transaction-id: 13117c4d-9cfe-4d24-b3e4-dd77b76ea198
x-swg-uid: 01-e590ec72-72ec-4c22-8c1e-04ff58cdf61c
X-Mailer: Sweego
Message-ID:
 <1797001436.8631fc262581453bbf619ec5b2062170.1a265a1dcc60002dc8@vates.tech>
x-swg-bid: 1797001436.8631fc262581453bbf619ec5b2062170.1a265a1dcc60002dc8
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>
Subject: [RFC PATCH 1/4] x86: Remove support to cpufreq=dom0-kernel
Date: Fri, 11 Dec 2026 16:03:45 +0100
In-Reply-To: <1797001287.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@vates.tech>
References: <1797001287.8631fc262581453bbf619ec5b2062170.1a2659f983d0002dc8@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.5b7.d376023d2d765511.1a265a1d9ce.f16352fee25afe50=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797001435598
X-purgate-ID: tlsNG-ebf023/1797001438-C3CC7B50-9B9458FB/0/0
X-purgate-type: clean
X-purgate-size: 16563
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.5b7.d376023d2d765511.1a265a1d9ce.f16352fee25afe50=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This interface is already deprecated, and happens to have no known
user other than "classic-xen" Linux=2E

Along with the removal of this option come the removal of
XENPF_change_freq and XENPF_getidletime that were gated behind having
the Dom0 as cpufreq controller=2E

Drop the code=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 CHANGELOG=2Emd                        |  3 ++
 docs/misc/xen-command-line=2Epandoc   |  5 +--
 tools/flask/policy/modules/dom0=2Ete  |  2 -
 xen/arch/x86/include/asm/time=2Eh     |  2 -
 xen/arch/x86/msr=2Ec                  | 15 ++-----
 xen/arch/x86/platform_hypercall=2Ec   | 68 -----------------------------
 xen/arch/x86/pv/emul-priv-op=2Ec      | 12 +----
 xen/arch/x86/time=2Ec                 | 36 ---------------
 xen/drivers/cpufreq/cpufreq=2Ec       |  8 ----
 xen/include/public/platform=2Eh       |  3 ++
 xen/include/xen/sched=2Eh             | 18 +-------
 xen/xsm/flask/hooks=2Ec               |  6 ---
 xen/xsm/flask/policy/access_vectors |  4 --
 13 files changed, 15 insertions(+), 167 deletions(-)

diff --git a/CHANGELOG=2Emd b/CHANGELOG=2Emd
index b6c3193e13=2E=2E1dcae7e844 100644
--- a/CHANGELOG=2Emd
+++ b/CHANGELOG=2Emd
@@ -40,6 +40,9 @@ The format is based on [Keep a Changelog](https://keepac=
hangelog=2Ecom/en/1=2E0=2E0/)
      removed support in hardware in 2019, and Xen 4=2E14 (2020) stopped o=
ffering
      it to VMs by default=2E  VMs with MPX cannot be migrated or restored=
 onto
      this version of Xen, and need reconfiguring without MPX first=2E
+   - The `cpufreq=3Ddom0-kernel` command line option, and the
+     XENPF_change_freq / XENPF_getidletime platform ops it enabled=2E
+     The only known user was the classic-xen fork of Linux=2E
=20
 ## [4=2E22=2E0](https://xenbits=2Exenproject=2Eorg/gitweb/?p=3Dxen=2Egit;=
a=3Dshortlog;h=3Dstaging) - 2026-07-30
=20
diff --git a/docs/misc/xen-command-line=2Epandoc b/docs/misc/xen-command-l=
ine=2Epandoc
index f14a989fe8=2E=2E5093f9fa9b 100644
--- a/docs/misc/xen-command-line=2Epandoc
+++ b/docs/misc/xen-command-line=2Epandoc
@@ -523,12 +523,11 @@ character, but for xen to keep the console=2E
 > Default: `power`
=20
 ### cpufreq
-> `=3D none | {{ <boolean> | xen } { [:[powersave|performance|ondemand|us=
erspace][,[<maxfreq>]][,[<minfreq>]]] } [,verbose]} | dom0-kernel | hwp[:[<=
hdc>][,verbose]] | amd-cppc[:[active][,verbose]]`
+> `=3D none | {{ <boolean> | xen } { [:[powersave|performance|ondemand|us=
erspace][,[<maxfreq>]][,[<minfreq>]]] } [,verbose]} | hwp[:[<hdc>][,verbose=
]] | amd-cppc[:[active][,verbose]]`
=20
 > Default: `xen`
=20
-Indicate where the responsibility for driving power states lies=2E  Note =
that the
-choice of `dom0-kernel` is deprecated and not supported by all Dom0 kerne=
ls=2E
+Indicate where the responsibility for driving power states lies=2E
=20
 * Default governor policy is ondemand=2E
 * `<maxfreq>` and `<minfreq>` are integers which represent max and min pr=
ocessor frequencies
diff --git a/tools/flask/policy/modules/dom0=2Ete b/tools/flask/policy/mod=
ules/dom0=2Ete
index aae69041a9=2E=2E77e4f5b864 100644
--- a/tools/flask/policy/modules/dom0=2Ete
+++ b/tools/flask/policy/modules/dom0=2Ete
@@ -24,8 +24,6 @@ allow dom0_t xen_t:xen {
 	kexec
 	firmware
 	sleep
-	frequency
-	getidle
 	debug
 	getcpuinfo
 	heap
diff --git a/xen/arch/x86/include/asm/time=2Eh b/xen/arch/x86/include/asm/=
time=2Eh
index 6c8f0fe58c=2E=2Ea04e6dde40 100644
--- a/xen/arch/x86/include/asm/time=2Eh
+++ b/xen/arch/x86/include/asm/time=2Eh
@@ -30,8 +30,6 @@ void time_latch_stamps(void);
 struct ioreq;
 int hwdom_pit_access(struct ioreq *ioreq);
=20
-int cpu_frequency_change(u64 freq);
-
 void cf_check pit_broadcast_enter(void);
 void cf_check pit_broadcast_exit(void);
=20
diff --git a/xen/arch/x86/msr=2Ec b/xen/arch/x86/msr=2Ec
index 3d906384b3=2E=2E319de6c22d 100644
--- a/xen/arch/x86/msr=2Ec
+++ b/xen/arch/x86/msr=2Ec
@@ -231,8 +231,7 @@ int guest_rdmsr(struct vcpu *v, uint32_t msr, uint64_t=
 *val)
          *
          * Some versions of Windows try reading these before setting up a=
 #GP
          * handler, and Linux has several unguarded reads as well=2E  Pro=
vide
-         * RAZ semantics, in general, but permit a cpufreq controller dom=
0 to
-         * have full access=2E
+         * RAZ semantics=2E
          */
     case MSR_IA32_PERF_STATUS:
     case MSR_IA32_PERF_CTL:
@@ -240,9 +239,7 @@ int guest_rdmsr(struct vcpu *v, uint32_t msr, uint64_t=
 *val)
             goto gp_fault;
=20
         *val =3D 0;
-        if ( likely(!is_cpufreq_controller(d)) || rdmsr_safe(msr, val) =
=3D=3D 0 )
-            break;
-        goto gp_fault;
+        break;
=20
     case MSR_IA32_THERM_STATUS:
         if ( cp->x86_vendor !=3D X86_VENDOR_INTEL )
@@ -545,16 +542,12 @@ int guest_wrmsr(struct vcpu *v, uint32_t msr, uint64=
_t val)
          * This MSR is not enumerated in CPUID=2E  It has been around sin=
ce the
          * Pentium 4, and implemented by other vendors=2E
          *
-         * To match the RAZ semantics, implement as write-discard, except=
 for
-         * a cpufreq controller dom0 which has full access=2E
+         * To match the RAZ semantics, implement as write-discard=2E
          */
     case MSR_IA32_PERF_CTL:
         if ( !(cp->x86_vendor & (X86_VENDOR_INTEL | X86_VENDOR_CENTAUR)) =
)
             goto gp_fault;
-
-        if ( likely(!is_cpufreq_controller(d)) || wrmsr_safe(msr, val) =
=3D=3D 0 )
-            break;
-        goto gp_fault;
+        break;
=20
     case MSR_PKRS:
         if ( !cp->feat=2Epks || val !=3D (uint32_t)val )
diff --git a/xen/arch/x86/platform_hypercall=2Ec b/xen/arch/x86/platform_h=
ypercall=2Ec
index 7257044441=2E=2E8b0a075c66 100644
--- a/xen/arch/x86/platform_hypercall=2Ec
+++ b/xen/arch/x86/platform_hypercall=2Ec
@@ -49,7 +49,6 @@ struct resource_access {
     xenpf_resource_entry_t *entries;
 };
=20
-long cf_check cpu_frequency_change_helper(void *data);
 void check_resource_access(struct resource_access *ra);
 void cf_check resource_access(void *info);
=20
@@ -63,11 +62,6 @@ DEFINE_SPINLOCK(xenpf_lock);
 # undef guest_from_compat_handle
 # define guest_from_compat_handle(x,y) ((x)=3D(y))
=20
-long cf_check cpu_frequency_change_helper(void *data)
-{
-    return cpu_frequency_change((uint64_t)data);
-}
-
 static bool msr_read_allowed(unsigned int msr)
 {
     switch ( msr )
@@ -502,66 +496,6 @@ ret_t do_platform_op(
         ret =3D acpi_enter_sleep(&op->u=2Eenter_acpi_sleep);
         break;
=20
-    case XENPF_change_freq:
-        ret =3D -ENOSYS;
-        if ( cpufreq_controller !=3D FREQCTL_dom0_kernel )
-            break;
-        ret =3D -EINVAL;
-        if ( op->u=2Echange_freq=2Eflags || !cpu_online(op->u=2Echange_fr=
eq=2Ecpu) )
-            break;
-        ret =3D continue_hypercall_on_cpu(op->u=2Echange_freq=2Ecpu,
-                                        cpu_frequency_change_helper,
-                                        (void *)op->u=2Echange_freq=2Efre=
q);
-        break;
-
-    case XENPF_getidletime:
-    {
-        uint32_t cpu;
-        uint64_t idletime, now =3D NOW();
-        struct xenctl_bitmap ctlmap;
-        cpumask_var_t cpumap;
-        XEN_GUEST_HANDLE(uint8) cpumap_bitmap;
-        XEN_GUEST_HANDLE(uint64) idletimes;
-
-        ret =3D -ENOSYS;
-        if ( cpufreq_controller !=3D FREQCTL_dom0_kernel )
-            break;
-
-        ctlmap=2Enr_bits  =3D op->u=2Egetidletime=2Ecpumap_nr_cpus;
-        guest_from_compat_handle(cpumap_bitmap,
-                                 op->u=2Egetidletime=2Ecpumap_bitmap);
-        ctlmap=2Ebitmap=2Ep =3D cpumap_bitmap=2Ep; /* handle -> handle_64=
 conversion */
-        if ( (ret =3D xenctl_bitmap_to_cpumask(&cpumap, &ctlmap)) !=3D 0 =
)
-            goto out;
-        guest_from_compat_handle(idletimes, op->u=2Egetidletime=2Eidletim=
e);
-
-        for_each_cpu ( cpu, cpumap )
-        {
-            idletime =3D get_cpu_idle_time(cpu);
-
-            if ( !idletime )
-            {
-                __cpumask_clear_cpu(cpu, cpumap);
-                continue;
-            }
-
-            if ( copy_to_guest_offset(idletimes, cpu, &idletime, 1) )
-            {
-                ret =3D -EFAULT;
-                break;
-            }
-        }
-
-        op->u=2Egetidletime=2Enow =3D now;
-        if ( ret =3D=3D 0 )
-            ret =3D cpumask_to_xenctl_bitmap(&ctlmap, cpumap);
-        free_cpumask_var(cpumap);
-
-        if ( ret =3D=3D 0 && __copy_field_to_guest(u_xenpf_op, op, u=2Ege=
tidletime) )
-            ret =3D -EFAULT;
-        break;
-    }
-
     case XENPF_set_processor_pminfo:
         switch ( op->u=2Eset_pminfo=2Etype )
         {
@@ -949,9 +883,7 @@ ret_t do_platform_op(
         break;
     }
=20
- out:
     spin_unlock(&xenpf_lock);
-
     return ret;
 }
=20
diff --git a/xen/arch/x86/pv/emul-priv-op=2Ec b/xen/arch/x86/pv/emul-priv-=
op=2Ec
index 9d41f787f2=2E=2Ec88380b79e 100644
--- a/xen/arch/x86/pv/emul-priv-op=2Ec
+++ b/xen/arch/x86/pv/emul-priv-op=2Ec
@@ -964,8 +964,6 @@ static int cf_check read_msr(
     case MSR_K8_PSTATE7:
         if ( boot_cpu_data=2Evendor !=3D X86_VENDOR_AMD )
             break;
-        if ( unlikely(is_cpufreq_controller(currd)) )
-            goto normal;
         *val =3D 0;
         return X86EMUL_OKAY;
=20
@@ -1112,10 +1110,7 @@ static int cf_check write_msr(
         if ( !(boot_cpu_data=2Evendor &
                (X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
             break;
-        if ( likely(!is_cpufreq_controller(currd)) ||
-             wrmsr_safe(reg, val) =3D=3D 0 )
-            return X86EMUL_OKAY;
-        break;
+        return X86EMUL_OKAY;
=20
     case MSR_AMD64_NB_CFG:
         if ( !is_hwdom_pinned_vcpu(curr) )
@@ -1160,10 +1155,7 @@ static int cf_check write_msr(
         if ( !(boot_cpu_data=2Evendor &
                (X86_VENDOR_INTEL | X86_VENDOR_AMD | X86_VENDOR_HYGON)) )
             break;
-        if ( likely(!is_cpufreq_controller(currd)) ||
-             wrmsr_safe(reg, val) =3D=3D 0 )
-            return X86EMUL_OKAY;
-        break;
+        return X86EMUL_OKAY;
=20
     case MSR_IA32_THERM_CONTROL:
     case MSR_IA32_ENERGY_PERF_BIAS:
diff --git a/xen/arch/x86/time=2Ec b/xen/arch/x86/time=2Ec
index 7a99f1dfe0=2E=2Ea884dd0009 100644
--- a/xen/arch/x86/time=2Ec
+++ b/xen/arch/x86/time=2Ec
@@ -1948,42 +1948,6 @@ void domain_set_time_offset(struct domain *d, int64=
_t time_offset_seconds)
     update_domain_wallclock_time(d);
 }
=20
-int cpu_frequency_change(u64 freq)
-{
-    struct cpu_time *t =3D &this_cpu(cpu_time);
-    u64 curr_tsc;
-
-    /* Sanity check: CPU frequency allegedly dropping below 1MHz? */
-    if ( freq < 1000000u )
-    {
-        printk(XENLOG_WARNING "Rejecting CPU frequency change "
-               "to %"PRIu64" Hz\n", freq);
-        return -EINVAL;
-    }
-
-    local_irq_disable();
-    /* Platform time /first/, as we may be delayed by platform_timer_lock=
=2E */
-    t->stamp=2Emaster_stime =3D read_platform_stime(NULL);
-    curr_tsc =3D rdtsc_ordered();
-    /* TSC-extrapolated time may be bogus after frequency change=2E */
-    /*t->stamp=2Elocal_stime =3D get_s_time_fixed(curr_tsc);*/
-    t->stamp=2Elocal_stime =3D t->stamp=2Emaster_stime;
-    t->stamp=2Elocal_tsc =3D curr_tsc;
-    set_time_scale(&t->tsc_scale, freq);
-    local_irq_enable();
-
-    update_vcpu_system_time(current);
-
-    /* A full epoch should pass before we check for deviation=2E */
-    if ( smp_processor_id() =3D=3D 0 )
-    {
-        set_timer(&calibration_timer, NOW() + EPOCH);
-        platform_time_calibration();
-    }
-
-    return 0;
-}
-
 /* Per-CPU communication between rendezvous IRQ and softirq handler=2E */
 static DEFINE_PER_CPU(struct cpu_time_stamp, cpu_calibration);
=20
diff --git a/xen/drivers/cpufreq/cpufreq=2Ec b/xen/drivers/cpufreq/cpufreq=
=2Ec
index 9476ac23b9=2E=2Eb95fd27fe0 100644
--- a/xen/drivers/cpufreq/cpufreq=2Ec
+++ b/xen/drivers/cpufreq/cpufreq=2Ec
@@ -124,14 +124,6 @@ static int __init cf_check setup_cpufreq_option(const=
 char *str)
         arg =3D strchr(str, '\0');
     choice =3D parse_bool(str, arg);
=20
-    if ( choice < 0 && !cmdline_strcmp(str, "dom0-kernel") )
-    {
-        xen_processor_pmbits &=3D ~XEN_PROCESSOR_PM_PX;
-        cpufreq_controller =3D FREQCTL_dom0_kernel;
-        opt_dom0_vcpus_pin =3D 1;
-        return 0;
-    }
-
     if ( choice =3D=3D 0 || !cmdline_strcmp(str, "none") )
     {
         xen_processor_pmbits &=3D ~XEN_PROCESSOR_PM_PX;
diff --git a/xen/include/public/platform=2Eh b/xen/include/public/platform=
=2Eh
index 94349fc5f5=2E=2E1e8123bf81 100644
--- a/xen/include/public/platform=2Eh
+++ b/xen/include/public/platform=2Eh
@@ -316,6 +316,7 @@ struct xenpf_enter_acpi_sleep {
 typedef struct xenpf_enter_acpi_sleep xenpf_enter_acpi_sleep_t;
 DEFINE_XEN_GUEST_HANDLE(xenpf_enter_acpi_sleep_t);
=20
+/* Removed in Xen 4=2E23; always returns -ENOSYS=2E */
 #define XENPF_change_freq         52
 struct xenpf_change_freq {
     /* IN variables */
@@ -327,6 +328,8 @@ typedef struct xenpf_change_freq xenpf_change_freq_t;
 DEFINE_XEN_GUEST_HANDLE(xenpf_change_freq_t);
=20
 /*
+ * Removed in Xen 4=2E23; always returns -ENOSYS=2E
+ *=20
  * Get idle times (nanoseconds since boot) for physical CPUs specified in=
 the
  * @cpumap_bitmap with range [0=2E=2E@cpumap_nr_cpus-1]=2E The @idletime =
array is
  * indexed by CPU number; only entries with the corresponding @cpumap_bit=
map
diff --git a/xen/include/xen/sched=2Eh b/xen/include/xen/sched=2Eh
index 29ecc97c11=2E=2E7b2df9b52c 100644
--- a/xen/include/xen/sched=2Eh
+++ b/xen/include/xen/sched=2Eh
@@ -1286,25 +1286,9 @@ extern bool sched_smt_power_savings;
 extern bool sched_disable_smt_switching;
=20
 extern enum cpufreq_controller {
-    FREQCTL_none, FREQCTL_dom0_kernel, FREQCTL_xen
+    FREQCTL_none, FREQCTL_xen
 } cpufreq_controller;
=20
-static always_inline bool is_cpufreq_controller(const struct domain *d)
-{
-    /*
-     * A PV dom0 can be nominated as the cpufreq controller, instead of u=
sing
-     * Xen's cpufreq driver, at which point dom0 gets direct access to ce=
rtain
-     * MSRs=2E
-     *
-     * This interface only works when dom0 is identity pinned and has the=
 same
-     * number of vCPUs as pCPUs on the system=2E
-     *
-     * It would be far better to paravirtualise the interface=2E
-     */
-    return (is_pv_domain(d) && is_hardware_domain(d) &&
-            cpufreq_controller =3D=3D FREQCTL_dom0_kernel);
-}
-
 int cpupool_move_domain(struct domain *d, struct cpupool *c);
 int cpupool_do_sysctl(struct xen_sysctl_cpupool_op *op);
 unsigned int cpupool_get_id(const struct domain *d);
diff --git a/xen/xsm/flask/hooks=2Ec b/xen/xsm/flask/hooks=2Ec
index 27d07dd2e7=2E=2E5860566540 100644
--- a/xen/xsm/flask/hooks=2Ec
+++ b/xen/xsm/flask/hooks=2Ec
@@ -1575,12 +1575,6 @@ static int cf_check flask_platform_op(uint32_t op)
     case XENPF_enter_acpi_sleep:
         return domain_has_xen(current->domain, XEN__SLEEP);
=20
-    case XENPF_change_freq:
-        return domain_has_xen(current->domain, XEN__FREQUENCY);
-
-    case XENPF_getidletime:
-        return domain_has_xen(current->domain, XEN__GETIDLE);
-
     case XENPF_set_processor_pminfo:
     case XENPF_core_parking:
         return domain_has_xen(current->domain, XEN__PM_OP);
diff --git a/xen/xsm/flask/policy/access_vectors b/xen/xsm/flask/policy/ac=
cess_vectors
index bbb9c117ec=2E=2E577a869ad1 100644
--- a/xen/xsm/flask/policy/access_vectors
+++ b/xen/xsm/flask/policy/access_vectors
@@ -44,10 +44,6 @@ class xen
     firmware
 # XENPF_enter_acpi_sleep
     sleep
-# XENPF_change_freq
-    frequency
-# XENPF_getidletime
-    getidle
 # XEN_SYSCTL_debug_keys
     debug
 # XEN_SYSCTL_getcpuinfo, XENPF_get_cpu_version, XENPF_get_cpuinfo
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.5b7.d376023d2d765511.1a265a1d9ce.f16352fee25afe50=---

