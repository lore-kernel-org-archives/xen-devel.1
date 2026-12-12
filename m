Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D3C606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Vg3xbKn4
Received: from list by lists.xenproject.org with outflank-mailman.1527247.1711971 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcULc-0002I4-1Z; Sat, 12 Dec 2026 21:09:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1527247.1711971; Sat, 12 Dec 2026 21:09:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcULb-0002Hw-Ua; Sat, 12 Dec 2026 21:09:39 +0000
Received: by outflank-mailman (input) for mailman id 1527247;
 Sat, 12 Dec 2026 21:09:39 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcULb-0002Hq-4q
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 21:09:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcULZ-008Z14-98
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 22:09:37 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1db73a-bab6-0a2a0a5309dd-0a2a45068bda-44
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 22:09:37 +0100
Received: from [185.70.43.167] (helo=mail-43167.protonmail.ch)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1db811-195a-0a2a45060019-b9462ba7b1b3-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 22:09:37 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797109776; x=1797368976;
	bh=MJr2aAtKuyT8UE96zLt/m/90YWOf/P1OSzLqrmtL084=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Vg3xbKn4IyIYlYUOc+j8NZ/Y5lN1e6VGBgZfsn8H6tI0hBNTpEjlZ1sZhCRuxcVIB
	 kgQTeyi00X3Ko3zmHntxhGUhjV/C8ypey6J5C0PgHxmgEm2PA08Km1vo24R3AC54IT
	 QQ0/yaMI/hmZWX6JLpHoD6x23cxOSR3R2TxQxjOJRKWIg+N0ZiUWSOixrhhGlhBVDR
	 osSW9Sxa9rBnsu7fkfDbHYtnQ1Xa26CXLePNHgBjHsa2KDO08kxXnh+vAEGI+AGTeo
	 zTgwPOkOhwg0hHuNgizqXI+XRyCrFyptZgQMKRkhdkRZtrV2lAeWv/ueNn66P8e4x3
	 7dkh+VbwwKU1w==
Date: Sat, 12 Dec 2026 21:09:32 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Paul Durrant <paul@xen.org>, Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>, "Xen.org security team" <security@xenproject.org>
Subject: [RFC PATCH] x86/viridian: prevent overflow and zero interval in start_stimer()
Message-ID: <179710976338.3732406.5946460840315570186@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: afafe09246462bef0bf6011a8e67cdbabc7ab260
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-16d1c6/1797109777-FE07177B-C36A495B/0/0
X-purgate-type: clean
X-purgate-size: 7271
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An HVM guest with the Viridian stimer enlightenment enabled can stall a
host pCPU on a release build by writing one large value to
HV_X64_MSR_STIMER0_COUNT. On debug builds, other values fail
ASSERT(expiration - now > 0) and crash the host.

start_stimer() adds the guest-controlled 64-bit vs->count to the signed
int64_t now, multiplies the difference by 100 and passes it to
set_timer(). This breaks in three ways:

1. vs->count =3D 1ULL << 63 makes expiration - now negative (signed
   overflow), and debug builds fail ASSERT(expiration - now > 0).

2. On release builds, vs->count =3D 0x00a3d70a3d70a3d8 gives a positive
   timeout of about 0x4000000000000020 ns. stime2tsc() then overflows
   at delta <<=3D scale->shift (shift is 2 on the 2.70 GHz test CPU), so
   MSR_IA32_TSC_DEADLINE is programmed in the past while vs->timer is
   still in the future. The APIC timer fires continuously and the pCPU
   makes no progress: dom0 reported a soft lockup on that CPU and did
   not recover within the 35 s test window.

3. For a non-lazy periodic timer with vs->count < missed <=3D 3,
   vs->count / missed is 0, so expiration =3D=3D now and the same ASSERT
   fails.

Cap the per-timer delta at DAYS(365) / 100 (one year in 100 ns ticks,
below 2^55 ns, so neither the multiplication nor stime2tsc() can
overflow), count missed periodic expirations with unsigned arithmetic,
and keep the catch-up period at least 1 tick.
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a
known identity. If the change looks right, could a maintainer take it
over and sign it off under their own name? The patch was written with
AI assistance.

security@xenproject.org is in Cc because case 2 is a guest-to-host DoS
on a release build: an unprivileged HVM guest stalls a host pCPU with
one MSR write. It needs the "stimer" viridian group, which is not in
libxl's default set. The proof below is already public.

stime2tsc() itself doesn't saturate when delta <<=3D scale->shift
overflows. This patch fixes the Viridian caller only; making
stime2tsc() saturate may be worth a separate patch.

One behaviour change to check: when a started, non-lazy periodic timer
is re-armed while vs->expiration is still in the future (for example
from time_vcpu_thaw() after a short pause), the next expiry becomes
now + count instead of vs->expiration + count. That avoids the
unsigned underflow in the missed-count maths. Keeping
vs->expiration + count in that branch would also be safe with the cap,
if you prefer the old timing.

Tested on Xen staging fd1959f8f6f5, CONFIG_DEBUG=3Dn and CONFIG_DEBUG=3Dy
(gcc 13.3.0), running nested under KVM/QEMU (4 vCPUs, 2.70 GHz x86_64;
KSM on in the outer host, off in dom0), with an HVM64 XTF guest using
viridian =3D [ "base", "time_ref_count", "synic", "stimer",
"stimer_direct" ]. Not tested on bare-metal Xen or with Windows
guests.

Stock, CONFIG_DEBUG=3Dy, periodic count =3D 0x8000000000000000:
  (XEN) Panic on CPU 1:
  (XEN) Assertion 'expiration - now > 0' failed at arch/x86/hvm/viridian/ti=
me.c:215

Stock, CONFIG_DEBUG=3Dn, periodic count =3D 0x00a3d70a3d70a3d8 (dom0
console; the guest hung and the test timed out after 35 s):
  [   45.335394] watchdog: BUG: soft lockup - CPU#1 stuck for 26s! [sshd:94=
9]

Patched, both CONFIG_DEBUG=3Dy and CONFIG_DEBUG=3Dn:
  Pre-edge normal periodic STIMER (5ms): received 5 periodic interrupts (wa=
nt >=3D 5)
  Edge case 1 (0x8000000000000000ULL periodic): survived cleanly
  Edge case 2 (0x00a3d70a3d70a3d8ULL stime2tsc boundary): completed 50ms wa=
it in 50.35ms
  Edge case 3 (0x8000000000000000ULL one-shot): survived cleanly (premature=
 irqs=3D0)
  Edge case 4 (non-lazy periodic count=3D1): survived cleanly
  Post-edge normal periodic STIMER (5ms): received 5 periodic interrupts (w=
ant >=3D 5)
  XTF hvm64 selftest: Test result: SUCCESS

Full logs and test sources:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/435f9e1c623b26=
9d6f67517363f500527464a05e/proofs/xenproject__xen__viridian-stimer-overflow=
/README.md

diff --git a/xen/arch/x86/hvm/viridian/time.c b/xen/arch/x86/hvm/viridian/t=
ime.c
index 65654cf..99d54fe 100644
--- a/xen/arch/x86/hvm/viridian/time.c
+++ b/xen/arch/x86/hvm/viridian/time.c
@@ -150,6 +150,9 @@ static void start_stimer(struct viridian_stimer *vs)
     int64_t now =3D time_ref_count(v->domain);
     int64_t expiration;
     s_time_t timeout;
+    /* Cap to 1 year (in 100ns ticks) so * 100ULL and stime2tsc() cannot o=
verflow. */
+    const uint64_t max_ticks =3D DAYS(365) / 100;
+    uint64_t unow =3D max_t(int64_t, now, 0);
=20
     if ( !test_and_set_bit(stimerx, &vv->stimer_enabled) )
         printk(XENLOG_G_INFO "%pv: VIRIDIAN STIMER%u: enabled\n", v,
@@ -165,27 +168,28 @@ static void start_stimer(struct viridian_stimer *vs)
=20
     if ( vs->config.periodic )
     {
+        uint64_t count =3D min(vs->count, max_ticks);
+
         /*
          * The specification says that if the timer is lazy then we
          * skip over any missed expirations so we can treat this case
          * as the same as if the timer is currently stopped, i.e. we
          * just schedule expiration to be 'count' ticks from now.
          */
-        if ( !vs->started || vs->config.lazy )
-            expiration =3D now + vs->count;
+        if ( !vs->started || vs->config.lazy || vs->expiration > unow )
+            expiration =3D now + count;
         else
         {
-            unsigned int missed =3D 0;
+            uint64_t behind =3D unow - vs->expiration;
+            uint64_t missed =3D 0;
=20
             /*
              * The timer is already started, so we're re-scheduling.
              * Hence advance the timer expiration by one tick.
              */
-            expiration =3D vs->expiration + vs->count;
-
-            /* Now check to see if any expirations have been missed */
-            if ( expiration - now <=3D 0 )
-                missed =3D ((now - expiration) / vs->count) + 1;
+            if ( behind >=3D count )
+                missed =3D behind / count;
+            expiration =3D vs->expiration + count;
=20
             /*
              * The specification says that if the timer is not lazy then
@@ -197,20 +201,23 @@ static void start_stimer(struct viridian_stimer *vs)
              * here is a pure guess.
              */
             if ( missed > 3 )
-                expiration =3D now + vs->count;
+                expiration =3D now + count;
             else if ( missed )
-                expiration =3D now + (vs->count / missed);
+                expiration =3D now + max_t(uint64_t, count / missed, 1);
         }
     }
     else
     {
-        expiration =3D vs->count;
-        if ( expiration - now <=3D 0 )
+        uint64_t delta;
+
+        if ( vs->count <=3D unow )
         {
-            vs->expiration =3D expiration;
+            vs->expiration =3D vs->count;
             stimer_expire(vs);
             return;
         }
+        delta =3D min(vs->count - unow, max_ticks);
+        expiration =3D now + delta;
     }
     ASSERT(expiration - now > 0);
=20
--=20
2.43.0


