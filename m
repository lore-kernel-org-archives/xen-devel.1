Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E486606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:25:18 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1518206.1707053 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xasNH-0005RA-7p; Tue, 08 Dec 2026 10:24:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518206.1707053; Tue, 08 Dec 2026 10:24:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xasNH-0005R3-51; Tue, 08 Dec 2026 10:24:43 +0000
Received: by outflank-mailman (input) for mailman id 1518206;
 Tue, 08 Dec 2026 10:24:41 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <james@dingwall.me.uk>) id 1xasNF-0005Qw-B0
 for xen-devel@lists.xen.org; Tue, 08 Dec 2026 10:24:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xasNC-00DPiK-Pm
 for xen-devel@lists.xen.org; Tue, 08 Dec 2026 11:24:38 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <james@dingwall.me.uk>)
 id 6b17dad4-8faa-0a2a0a5109dd-0a2a450bd798-20
 for <xen-devel@lists.xen.org>; Tue, 08 Dec 2026 11:24:38 +0100
Received: from [212.23.1.21] (helo=smarthost01b.ixn.mail.zen.net.uk)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <james@dingwall.me.uk>)
 id 6b17dae6-b7e8-0a2a450b0019-d4170115d46e-3
 for <xen-devel@lists.xen.org>; Tue, 08 Dec 2026 11:24:38 +0100
Received: from [217.155.64.189] (helo=mail0.xen.dingwall.me.uk)
 by smarthost01b.ixn.mail.zen.net.uk with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.97)
 (envelope-from <james@dingwall.me.uk>) id 1xasNB-0000000D95w-3MyQ;
 Tue, 08 Dec 2026 10:24:37 +0000
Received: from localhost (localhost [IPv6:::1])
 by mail0.xen.dingwall.me.uk (Postfix) with ESMTP id 69774FB2702;
 Tue,  8 Dec 2026 10:24:37 +0000 (GMT)
Received: from mail0.xen.dingwall.me.uk ([127.0.0.1])
 by localhost (mail0.xen.dingwall.me.uk [127.0.0.1]) (amavis, port 10024)
 with ESMTP id 29wqyru9oPnb; Tue,  8 Dec 2026 10:24:37 +0000 (GMT)
Received: from ghoul.dingwall.me.uk (ghoul.dingwall.me.uk [192.168.1.200])
 by dingwall.me.uk (Postfix) with ESMTPS id 10486FB26FC;
 Tue,  8 Dec 2026 10:24:37 +0000 (GMT)
Received: by ghoul.dingwall.me.uk (Postfix, from userid 1000)
 id C3D7F17A; Tue,  8 Dec 2026 10:24:36 +0000 (GMT)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-Virus-Scanned: Debian amavis at dingwall.me.uk
Date: Tue, 8 Dec 2026 10:24:36 +0000
From: James Dingwall <james-xen@dingwall.me.uk>
To: xen-devel@lists.xen.org
Cc: Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger.pau@citrix.com>
Subject: guest clock drift with viridian and hap=1
Message-ID: <axfa5Pag_BRrTiMq@dingwall.me.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Originating-smarthost01b-IP: [217.155.64.189]
Feedback-ID: 217.155.64.189
X-purgate-ID: tlsNG-42698a/1796725478-198C19EA-9CD1D232/0/0
X-purgate-type: clean
X-purgate-size: 7452
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is a follow up on an issue originally raised here:

https://lists.xen.org/archives/html/xen-devel/2025-05/msg01201.html


Since then we've be updating guest VMs to Windows 11 which suffers
significantly more when the viridian timer enlightenments are not enabled.
We have found that changing the guest `hap` option influences the clock
drift when viridian is set as:

viridian = ['base', 'freq', 'time_ref_count', 'apic_assist', 'crash_ctl', 'no_vp_limit', 'cpu_hotplug', 'reference_tsc', 'synic', 'stimer']

Two independent AI models have landed on the same conclusion that the timer
freeze/thaw in hap_track_dirty_vram() could be the cause:

  1. When spice = 1 is active, QEMU's SPICE display listener
     (ui/spice-display.c) polls graphic_hw_update() ->
     xc_hvm_track_dirty_vram() continuously.

  2. When hap = 1 is active, xc_hvm_track_dirty_vram() enters Xen's HAP
     log-dirty path (hap_track_dirty_vram() in xen/arch/x86/mm/hap/hap.c),
     which repeatedly calls domain_pause() / vcpu_pause() and EPT TLB
     shootdowns to read and reset EPT dirty bits.

  3. Every vcpu_pause() / vcpu_unpause() cycle triggers pt_freeze_time()
     / pt_thaw_time() in Xen's Virtual Platform Timer code
     (xen/arch/x86/hvm/vpt.c), which accelerates periodic timer delivery
     (HPET by +1.2%, PIT by +2.4%) when called hundreds of times per second.

  4. With hap = 0, Xen uses shadow paging dirty tracking instead of
     hap_track_dirty_vram() domain_pause() cycles—so vpt.c periodic timers
     are never repeatedly frozen/thawed, and the Windows clock stays
     completely steady (-0.185s flat across every sample).

Using spice=1 accelerates the drift because the frequency this code path
is called is significantly higher.

One of the models has generated a patch which prevents the timer freeze/thaw
through hap_track_dirty_vram.  Feeding this in to the other suggested there
are some edge cases and generated a modified version (added arch_pause_count
reference counting) which is below.  With this applied the guest clock is
steady.

While the explanation seems reasonable to me and the patch fixes the observed
issue in limited testing, whether it is the correct diagnosis and if the
proposed resolution is appropriate isn't something I can answer.

Thanks,
James


On top of 4.22.1:

diff --git a/xen/arch/x86/mm/hap/hap.c b/xen/arch/x86/mm/hap/hap.c
index 5ccb80bda5d..3a2fa590b92 100644
--- a/xen/arch/x86/mm/hap/hap.c
+++ b/xen/arch/x86/mm/hap/hap.c
@@ -49,6 +49,9 @@ struct hap_dirty_vram {
  * Collect the guest_dirty bitmask, a bit mask of the dirty vram pages, by
  * calling p2m_log_dirty_range(), which interrogates each vram
  * page's p2m type looking for pages that have been made writable.
+ *
+ * Keep guest time running across these transient display-bookkeeping pauses
+ * so that repeated refreshes do not accumulate reference-time drift.
  */
 
 int hap_track_dirty_vram(struct domain *d,
@@ -95,9 +98,9 @@ int hap_track_dirty_vram(struct domain *d,
 
             paging_unlock(d);
 
-            domain_pause(d);
+            domain_pause_noarch(d);
             p2m_enable_hardware_log_dirty(d);
-            domain_unpause(d);
+            domain_unpause_noarch(d);
 
             if ( oend > ostart )
                 p2m_change_type_range(d, ostart, oend,
@@ -118,7 +121,7 @@ int hap_track_dirty_vram(struct domain *d,
         {
             paging_unlock(d);
 
-            domain_pause(d);
+            domain_pause_noarch(d);
 
             /* Flush dirty GFNs potentially cached by hardware. */
             p2m_flush_hardware_cached_dirty(d);
@@ -126,7 +129,7 @@ int hap_track_dirty_vram(struct domain *d,
             /* get the bitmap */
             p2m_log_dirty_range(d, begin_pfn, nr_frames, dirty_bitmap);
 
-            domain_unpause(d);
+            domain_unpause_noarch(d);
         }
 
         rc = -EFAULT;
diff --git a/xen/common/domain.c b/xen/common/domain.c
index 7d26f101426..70bd3955f97 100644
--- a/xen/common/domain.c
+++ b/xen/common/domain.c
@@ -1621,7 +1621,7 @@ int vcpu_unpause_by_systemcontroller(struct vcpu *v)
     return 0;
 }
 
-static void _domain_pause(struct domain *d, bool sync)
+static void _domain_pause(struct domain *d, bool sync, bool notify_arch)
 {
     struct vcpu *v;
     bool was_paused = atomic_inc_return(&d->pause_count) - 1;
@@ -1633,33 +1633,52 @@ static void _domain_pause(struct domain *d, bool sync)
         for_each_vcpu ( d, v )
             vcpu_sleep_nosync(v);
 
-    if ( !was_paused )
-        arch_domain_pause(d);
+    if ( !was_paused ) {
+        if ( notify_arch && atomic_inc_return(&d->arch_pause_count) == 1 )
+            arch_domain_pause(d);
+    }
 }
 
 void domain_pause(struct domain *d)
 {
     ASSERT(d != current->domain);
-    _domain_pause(d, true /* sync */);
+    _domain_pause(d, true /* sync */, true /* notify_arch */);
+}
+
+void domain_pause_noarch(struct domain *d)
+{
+    ASSERT(d != current->domain);
+    _domain_pause(d, true /* sync */, false /* notify_arch */);
 }
 
 void domain_pause_nosync(struct domain *d)
 {
-    _domain_pause(d, false /* nosync */);
+    _domain_pause(d, false /* nosync */, true /* notify_arch */);
 }
 
-void domain_unpause(struct domain *d)
+static void _domain_unpause(struct domain *d, bool notify_arch)
 {
     struct vcpu *v;
 
     if ( atomic_dec_and_test(&d->pause_count) )
     {
-        arch_domain_unpause(d);
+        if ( notify_arch && atomic_dec_and_test(&d->arch_pause_count) )
+            arch_domain_unpause(d);
         for_each_vcpu( d, v )
             vcpu_wake(v);
     }
 }
 
+void domain_unpause(struct domain *d)
+{
+    _domain_unpause(d, true /* notify_arch */);
+}
+
+void domain_unpause_noarch(struct domain *d)
+{
+    _domain_unpause(d, false /* notify_arch */);
+}
+
 static int _domain_pause_by_systemcontroller(struct domain *d, bool sync)
 {
     int old, new, prev = d->controller_pause_count;
@@ -1679,7 +1698,7 @@ static int _domain_pause_by_systemcontroller(struct domain *d, bool sync)
         prev = cmpxchg(&d->controller_pause_count, old, new);
     } while ( prev != old );
 
-    _domain_pause(d, sync);
+    _domain_pause(d, sync, true /* notify_arch */);
 
     return 0;
 }
diff --git a/xen/include/xen/sched.h b/xen/include/xen/sched.h
index df9a8b2ae46..a92d3d5f4ed 100644
--- a/xen/include/xen/sched.h
+++ b/xen/include/xen/sched.h
@@ -567,6 +567,7 @@ struct domain
     evtchn_port_t    suspend_evtchn;
 
     atomic_t         pause_count;
+    atomic_t         arch_pause_count;
     atomic_t         refcnt;
 
     unsigned long    vm_assist;
@@ -1063,6 +1064,14 @@ void domain_pause(struct domain *d);
 void domain_pause_nosync(struct domain *d);
 void domain_unpause(struct domain *d);
 
+/*
+ * Synchronously stop vCPUs without architecture pause/unpause notifications.
+ * For temporary internal quiescing only, not suspend or save/restore.
+ * Each domain_pause_noarch() must be paired with domain_unpause_noarch().
+ */
+void domain_pause_noarch(struct domain *d);
+void domain_unpause_noarch(struct domain *d);
+
 int domain_pause_by_systemcontroller(struct domain *d);
 int domain_pause_by_systemcontroller_nosync(struct domain *d);
 int domain_unpause_by_systemcontroller(struct domain *d);

