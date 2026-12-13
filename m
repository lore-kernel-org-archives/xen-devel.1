Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67320606A31D
	for <xen-devel@archiver.kernel.org>; Sun, 13 Dec 2026 15:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=otM5lvYT
Received: from list by lists.xenproject.org with outflank-mailman.1528523.1712088 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcle3-0005NL-LB; Sun, 13 Dec 2026 15:37:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1528523.1712088; Sun, 13 Dec 2026 15:37:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcle3-0005NC-I6; Sun, 13 Dec 2026 15:37:51 +0000
Received: by outflank-mailman (input) for mailman id 1528523;
 Sun, 13 Dec 2026 15:37:50 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcle0-0005N6-SM
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 15:37:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcle0-00EPkG-9M
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 16:37:48 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1ebbc6-8faa-0a2a0a5109dd-0a2a45088ff2-2
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 16:37:48 +0100
Received: from [79.135.106.101] (helo=mail-106101.protonmail.ch)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1ebbcb-f659-0a2a45080019-4f876a6574a5-3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 16:37:47 +0100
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
	s=protonmail2; t=1797176267; x=1797435467;
	bh=j13WawC9oam+4aS03UNdLMsGUppg3eaO4QwOQu1W2lk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=otM5lvYTB4gfRqX5zbVCF8g5HLr1KziK/knrHo5FPdSPwIV5q2cE0DBp6PAzdAJ8F
	 rpeZpUKv9yL061S1kTazqFtfQ63H9ipXXeMRRi2npb+YIcJnkRzANl+urrHtUUYkBM
	 vmapXQVAwUN3/blsLK/2wUeZHcmQVss4XDEyiJJxar0cQS9uAEzudcP098fFx7vzDU
	 bGIw3uuFkErgPauZKyhISEkP8NxnNnfpue+0H983xfVx9e4B027kRzc+nYgyzzs30q
	 k4isSWslKrsFzT+beHvqIIGYqn2yISHPfTmCmcQId24ByocPFgdVi5i6Sy4UBpAL9g
	 HPWpokDhQ9Pgg==
Date: Sun, 13 Dec 2026 15:37:40 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>
Subject: [RFC PATCH] x86/vhpet: handle concurrent re-arming of level-triggered timers
Message-ID: <179717625169.142450.15517976683774617437@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 7becaeab2f28bb8c76cbe4587b10faaa5874c0a3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c1860d/1797176268-CF35D87B-06BF676E/0/0
X-purgate-type: clean
X-purgate-size: 5934
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An HVM guest that rewrites the comparator of a level-triggered HPET
timer on one vCPU while the timer fires on another can crash a
CONFIG_DEBUG=3Dy hypervisor: hpet_timer_fired() finds the ISR bit
already set and hits ASSERT_UNREACHABLE().  On release builds the
assertion compiles out, but gsi_assert_count for the timer's GSI is
left one too high, so the vIOAPIC keeps treating that line as
asserted.

pt_update_irq() and pt_intr_post() run the timer callback after
dropping pt_vcpu_lock(), and hpet_timer_fired() only takes h->lock
after that.  In this window another vCPU writing HPET_Tn_CMP still
sees isr[tn] clear, so hpet_set_timer() re-arms the timer.  When the
re-armed timer fires, the pin is asserted again and the callback finds
the bit already set.

pt_update_irq() can also leave an assertion behind in its level path
for vectors that did not reach IRR (for example because the pin is
masked).  If the timer is stopped or re-armed between
hvm_ioapic_assert() and the lookup under pt_vcpu_lock(), which checks
the generation added by ad987b59ba7b, neither pt_irq_fired() nor the
callback runs, and nothing undoes the assertion.

Deassert the duplicate in hpet_timer_fired() instead of asserting it
can't happen, and deassert in pt_update_irq() when the timer was
removed or re-armed before it could fire.

Fixes: 0bcbc971feaa ("x86/vpt: add support for level interrupts")
Fixes: be07023be115 ("x86/vhpet: add support for level triggered interrupts=
")
Fixes: ad987b59ba7b ("x86/vpt: Validate timer object with generation number=
")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a
known identity.  If the change looks right, could a maintainer take it
over and sign it off under their own name?  The patch was written with
AI assistance.

Open question: pt_intr_post() also looks the timer up again after the
pin was asserted, when the vector did reach IRR.  As far as I can
tell it has the same gap if the timer is stopped or re-armed before
the interrupt is acked.  The hpet_timer_fired() change covers a
duplicate on that path, but this patch doesn't undo a skipped
assertion there.  Should it, or is there a better single place to
keep the count balanced?

Sent to xen-devel only: CONFIG_DEBUG isn't security supported
(SUPPORT.md), and from reading the code, on release builds this only
affects the guest's own HPET interrupt line.

Tested on Xen staging fd1959f8f6f5 with CONFIG_DEBUG=3Dy (gcc 13.3.0),
running nested under KVM/QEMU (4 vCPUs, 2.70 GHz x86_64; KSM on in
the outer host, off in dom0).  The guest is a 3-vCPU HVM32 XTF test
(hpet =3D 1): vCPU0 loops on CPUID while vCPU1 and vCPU2 keep writing
HPET_Tn_CMP of three level-triggered timers, and vCPU2 also clears
HPET_STATUS.  The IO-APIC pins are masked during the race, so the
callback runs from pt_update_irq().  The CONFIG_DEBUG=3Dn build was only
compile-tested.  Not tested on bare-metal Xen.

Stock, CONFIG_DEBUG=3Dy (host panic during the race):
  (XEN) Xen call trace:
  (XEN)    [<ffff82d040302f3d>] R arch/x86/hvm/hpet.c#hpet_timer_fired+0x92=
/0xe1
  (XEN)    [<ffff82d04031d8e0>] F pt_update_irq+0x3b3/0x3ee
  (XEN) Panic on CPU 1:
  (XEN) Assertion 'unreachable' failed at arch/x86/hvm/hpet.c:222

Patched, CONFIG_DEBUG=3Dy:
  Pre-race normal HPET level IRQ: hpet_irqs=3D1 HPET_STATUS=3D0x0 RTE20=3D0=
x8061
  Completed 250000 BSP race iterations (ap1_writes=3D117024, ap2_writes=3D9=
6003, ap_clears=3D10666)
  Post-race normal HPET level IRQ: hpet_irqs=3D1 HPET_STATUS=3D0x0 RTE20=3D=
0x8061
  Test result: SUCCESS

The pre- and post-race lines are a normal level-triggered interrupt on
GSI 20, which the race used too: after the race it is still delivered
and acknowledged.  An XTF hvm64 selftest run afterwards also passes.

Full logs and the test source:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/c7b2f1ee9ef4b0=
5b13f821cdf1c36cda64c938a8/proofs/xenproject__xen__hpet-isr-race/README.md

diff --git a/xen/arch/x86/hvm/hpet.c b/xen/arch/x86/hvm/hpet.c
index bdd6fa3..d1e8c42 100644
--- a/xen/arch/x86/hvm/hpet.c
+++ b/xen/arch/x86/hvm/hpet.c
@@ -217,9 +217,15 @@ static void cf_check hpet_timer_fired(struct vcpu *v, =
void *data)
     unsigned int tn =3D (unsigned long)data;
     HPETState *h =3D vcpu_vhpet(v);
=20
+    /*
+     * vpt drops pt_vcpu_lock before invoking pt->cb, so another vCPU writ=
ing
+     * HPET_Tn_CMP can observe isr[tn] still clear and re-arm the level ti=
mer
+     * before the first callback acquires h->lock.  Drop the duplicate IO-=
APIC
+     * assertion so gsi_assert_count stays balanced with HPET_STATUS.
+     */
     write_lock(&h->lock);
     if ( __test_and_set_bit(tn, &h->hpet.isr) )
-        ASSERT_UNREACHABLE();
+        hvm_ioapic_deassert(v->domain, timer_int_route(h, tn));
     write_unlock(&h->lock);
 }
=20
diff --git a/xen/arch/x86/hvm/vpt.c b/xen/arch/x86/hvm/vpt.c
index 8e317db..b14b3c0 100644
--- a/xen/arch/x86/hvm/vpt.c
+++ b/xen/arch/x86/hvm/vpt.c
@@ -406,6 +406,7 @@ int pt_update_irq(struct vcpu *v)
                  */
                 time_cb *cb =3D NULL;
                 void *cb_priv =3D NULL;
+                bool fired =3D false;
=20
                 pt_vcpu_lock(v);
                 /* Make sure the timer is still on the list. */
@@ -418,12 +419,15 @@ int pt_update_irq(struct vcpu *v)
                         pt_irq_fired(v, pt);
                         cb =3D pt->cb;
                         cb_priv =3D pt->priv;
+                        fired =3D true;
                         break;
                     }
                 pt_vcpu_unlock(v);
=20
                 if ( cb !=3D NULL )
                     cb(v, cb_priv);
+                else if ( !fired )
+                    hvm_ioapic_deassert(v->domain, irq);
             }
         }
         break;
--=20
2.43.0


