Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B135A606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=oxofqyu2w5fl5cpof3qd23cgfa.protonmail2 header.b=A3TSoFyb
Received: from list by lists.xenproject.org with outflank-mailman.1525834.1711564 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFA0-0004Pk-9t; Sat, 12 Dec 2026 04:56:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525834.1711564; Sat, 12 Dec 2026 04:56:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFA0-0004PX-5E; Sat, 12 Dec 2026 04:56:40 +0000
Received: by outflank-mailman (input) for mailman id 1525834;
 Sat, 12 Dec 2026 04:56:39 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcF9z-0004PH-5i
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 04:56:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcF9y-008jyq-J4
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 05:56:38 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd3ea-8faa-0a2a0a5109dd-0a2a4504b9e0-4
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:56:38 +0100
Received: from [79.135.106.96] (helo=mail-10696.protonmail.ch)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd406-b57f-0a2a45040019-4f876a60808d-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:56:38 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=oxofqyu2w5fl5cpof3qd23cgfa.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=oxofqyu2w5fl5cpof3qd23cgfa.protonmail2; t=1797051397;
	x=1797310597; bh=IT7cOjJtz0fV+MSSZSk3oerNGiXpoH5lEFPRPIgjDqk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=A3TSoFybzUwu0x9HGCK+bNdPEu3xeV3LrGk5EM8JL9Hwl2sqQCWraMzo9kuAkgiWb
	 KJBQJy/7T8MH/uRiWYfGIXCUcL7ad5acvwz76MLTuMr16sBjIV71wa3nYkP1vFdZTz
	 4cqaSZsRKVh5/7I3h1GT3z62IgE0+gA1eSlTZnZJYlKMgrbZGVX7giGCBAH5uNTLQ5
	 HhGHD/iOMe3vgiIFSZiQx/OPYfeH9AkqlTK7RJ4wvmCEkN1qoyd6I+n407Khzxz9fL
	 b82dcZNL6QYP6xVSO8P2C6kmUu59QCwmE5hpPlpCXMZVtgfygDQ3aVji5FFSmrUZyn
	 KNFF7f8LI3Rxw==
Date: Fri, 11 Dec 2026 20:46:12 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>
Subject: [RFC PATCH] x86/hvm: reject straddling MMIO accesses after domain_crash()
Message-ID: <179702196653.2145731.1021571642061709653@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 6acadcb7ce34ff3c788fe2d5c003f97a34945751
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ebf023/1797051398-C04DBB50-7B6B3DD6/0/0
X-purgate-type: clean
X-purgate-size: 3599
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In hvm_mmio_accept(), when the first byte of an MMIO access matches a
handler's check() callback and the last byte falls outside that range,
Xen calls domain_crash(current->domain) and then still returns 1 (true).

Because domain_crash() marks the domain shutting down asynchronously
without aborting the in-flight instruction emulation on the current
vCPU, hvm_io_intercept() immediately invokes the handler's read() or
write() callback on the out-of-range slice. For an 8-byte HVM guest
access at 0xfec00ffc..0xfec01003 straddling the end of the vIO-APIC page
(or two 4-byte segments after hvm_mmio_internal() splits an unaligned
access), addr_vioapic() returns NULL on the 0xfec01000 slice. In debug
builds ASSERT(vioapic) panics the hypervisor; in release builds
(CONFIG_DEBUG=3Dn) vioapic_read() and vioapic_write() dereference
NULL + 0x18 (vioapic->base_address) and crash the host.

Return false from hvm_mmio_accept() after domain_crash(), and guard
against a NULL addr_vioapic() return in vioapic_read() and
vioapic_write().

Found and fixed with an AI coding assistant.

Fixes: 1e0d090f9df4 ("x86/hvm: add length to mmio check op")
Fixes: 9f44b08f7d0e ("x86/vioapic: introduce support for multiple vIO APICS=
")
---
Not signed off: I contribute anonymously, and a Xen Signed-off-by needs
the author's real name. If the change looks right to you, please take it
over under your own name.

Note: this issue was also sent to security@xenproject.org on 2026-12-10.

Tested: hypervisor builds cleanly with -Wall -Werror (CONFIG_DEBUG=3Dn and
CONFIG_DEBUG=3Dy) on staging (f0afc445e945) and stable-4.19; reproduced
pre-fix Ring -1 page fault at NULL+0x18 and post-fix guest domain_crash
survival on a booted CONFIG_DEBUG=3Dn Xen 4.19.6 hypervisor.

An AI coding assistant prepared this patch and email.

 xen/arch/x86/hvm/intercept.c | 7 +++++--
 xen/arch/x86/hvm/vioapic.c   | 9 +++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/xen/arch/x86/hvm/intercept.c b/xen/arch/x86/hvm/intercept.c
index da22c38676..bd7e4b3c8b 100644
--- a/xen/arch/x86/hvm/intercept.c
+++ b/xen/arch/x86/hvm/intercept.c
@@ -28,15 +28,18 @@ static bool cf_check hvm_mmio_accept(
     BUG_ON(handler->type !=3D IOREQ_TYPE_COPY);
=20
     if ( !handler->mmio.ops->check(current, first) )
-        return 0;
+        return false;
=20
     /* Make sure the handler will accept the whole access. */
     last =3D ioreq_mmio_last_byte(p);
     if ( last !=3D first &&
          !handler->mmio.ops->check(current, last) )
+    {
         domain_crash(current->domain);
+        return false;
+    }
=20
-    return 1;
+    return true;
 }
=20
 static int cf_check hvm_mmio_read(
diff --git a/xen/arch/x86/hvm/vioapic.c b/xen/arch/x86/hvm/vioapic.c
index 995fae7b3c..211c1c57a6 100644
--- a/xen/arch/x86/hvm/vioapic.c
+++ b/xen/arch/x86/hvm/vioapic.c
@@ -145,7 +145,11 @@ static int cf_check vioapic_read(
     HVM_DBG_LOG(DBG_LEVEL_IOAPIC, "addr %lx", addr);
=20
     vioapic =3D addr_vioapic(v->domain, addr);
-    ASSERT(vioapic);
+    if ( !vioapic )
+    {
+        *pval =3D ~0UL;
+        return X86EMUL_UNHANDLEABLE;
+    }
=20
     switch ( addr & 0xff )
     {
@@ -358,7 +362,8 @@ static int cf_check vioapic_write(
     struct hvm_vioapic *vioapic;
=20
     vioapic =3D addr_vioapic(v->domain, addr);
-    ASSERT(vioapic);
+    if ( !vioapic )
+        return X86EMUL_UNHANDLEABLE;
=20
     switch ( addr & 0xff )
     {

base-commit: f0afc445e94540f0ebc60905225b11b28da822c6
--=20
2.43.0



