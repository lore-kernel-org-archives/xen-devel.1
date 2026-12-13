Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9EB606A31D
	for <xen-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=tij3vhtxwva3hes457mzk4p2gm.protonmail2 header.b=R9En37FV
Received: from list by lists.xenproject.org with outflank-mailman.1528558.1712096 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcm7j-0001mz-UP; Sun, 13 Dec 2026 16:08:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1528558.1712096; Sun, 13 Dec 2026 16:08:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcm7j-0001ms-RV; Sun, 13 Dec 2026 16:08:31 +0000
Received: by outflank-mailman (input) for mailman id 1528558;
 Sun, 13 Dec 2026 16:08:31 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcm7h-0001mi-Ua
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 16:08:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcm7h-009tuV-3a
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 17:08:29 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1ec29b-2eae-0a2a0a5409dd-0a2a45018e6e-34
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 17:08:28 +0100
Received: from [185.70.43.166] (helo=mail-43166.protonmail.ch)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1ec2fc-5bcc-0a2a45010019-b9462ba6ac47-3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 17:08:28 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=tij3vhtxwva3hes457mzk4p2gm.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=tij3vhtxwva3hes457mzk4p2gm.protonmail2; t=1797178107;
	x=1797437307; bh=N0qiEzK2DbeRriecWYEd21piX4vORKtNm5fnISKYQSg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=R9En37FVFinTc+Gu/DjmLluxDFgb6hWwuVC/iGAtmuChwyKgiQSP5DsfOWoJwxRKA
	 vuQSudS4qN1jqSfxzIg8tS8den+Xz8YG8mxV3Ko7D5qGj1Rvs0dtchUbOpvptInMWb
	 wvm+HC9nFimK8UoIwSdLNq+e556xSa0q48o6/tYVX3i7D1nFR2O2sgzH3z5SQUZ6eV
	 B0Mws8s6JREWZ/J08YVfuuZ1Z/o2Vr9Z5JtoFv5IPBqkNoBq696xKCGZE5wvsvt/cQ
	 gP+XcZXuyhbEqcmaFtZlFQm5f1BlVkn/ZkUe7uILkqiERnAKdK9T03im1+g9CLIGdF
	 AxoJMidRFoa5A==
Date: Sun, 13 Dec 2026 15:38:18 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>, Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: [RFC PATCH] x86/PoD: restrict MAX_ORDER bypass to control domain and coalesce chunks
Message-ID: <179717629095.143140.6931142555598883112@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: d8addc3a79c086d4d6204e27ad5cd6d4cb682efe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d62444/1797178108-4DD595FD-DA8A0CD9/0/0
X-purgate-type: clean
X-purgate-size: 5891
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A device-model stubdomain can have Xen mark a whole 1 GiB range of its
target as populate-on-demand in one XENMEM_populate_physmap extent.
When the range is unaligned or already split into 4 KiB entries, that
extent runs without a preemption check.  On the test machine, an
order=3D18 extent at an odd GFN took 51-59 ms on a release build and
297-376 ms with CONFIG_DEBUG=3Dy.

populate_physmap() raises the extent_order limit to MAX_ORDER (18 on
x86_64, 1 GiB) whenever MEMF_populate_on_demand is set, whoever the
caller is.  A non-control domain with XSM_TARGET permission over an
HVM guest without passthrough devices, such as a device-model
stubdomain, can therefore bypass max_order(curr_d) (9 by default,
2 MiB).

guest_physmap_mark_populate_on_demand() computes chunk_order once,
from ffsl(gfn | left) - 1, before its loop.  With an odd GFN, an
order=3D18 request becomes 262,144 single-page
mark_populate_on_demand() calls.  Coalescing alone isn't enough: an
aligned order=3D18 request over a range already split into 4 KiB
entries still scans all 262,144 entries under gfn_lock(p2m) in
mark_populate_on_demand().

Allow MAX_ORDER for PoD only when curr_d is the control domain, reject
order > PAGE_ORDER_1G in guest_physmap_mark_populate_on_demand(), and
recompute chunk_order on each iteration from the GFN's alignment and
the remaining page count, so a 1 GiB range needs at most 19 chunks.
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a
known identity.  If the change looks right, could a maintainer take it
over and sign it off under their own name?  The patch was written with
AI assistance.

Two points worth a look.  With the default memop-max-order
(9,18,12,12 on x86), max_order() of the control domain is already 18,
so the PoD exemption kept here only matters when ctldom is lowered on
the command line.  Dropping the special case entirely would work too,
unless something relies on that.

Larger chunks also change one failure case.  mark_populate_on_demand()
crashes the target domain when p2m_set_entry() fails for order > 0, so
a request at an odd GFN that fails there now crashes the domain, where
the old order-0 chunks returned the error.

Sent to xen-devel only: on a release build the slowest single extent
seen was 59 ms, and populate_physmap() checks for preemption between
extents.

Tested on Xen staging fd1959f8f6f5, CONFIG_DEBUG=3Dn and CONFIG_DEBUG=3Dy
(gcc 13.3.0), running nested under KVM/QEMU (4 vCPUs, 2.70 GHz x86_64;
KSM on in the outer host, off in dom0).  dom0 issues
XENMEM_populate_physmap through privcmd.  The stubdomain is a PV64 XTF
domain made the target's device model with XEN_DOMCTL_set_target.
Also built for arm64, but not run there or on bare-metal Xen.

dom0 (control domain), CONFIG_DEBUG=3Dn, one order=3D18 extent per call:

                                       stock      patched
  odd gfn 0x100001, unmarked range   51.003 ms    0.076 ms
  aligned gfn 0x100000, same range    7.570 ms    0.031 ms
  odd gfn 0x100001 again             58.923 ms   10.671 ms

The last call is still slow with the patch because the range is one
1 GiB PoD entry by then: the first order-0 chunk makes
ept_split_super_page() split all of it down to 4 KiB entries, which
isn't specific to PoD.

Non-control XSM_TARGET stubdomain, CONFIG_DEBUG=3Dy (rc =3D extents done,
TSC cycles at 2.7 GHz):

                                stock                       patched
  order=3D18, odd gfn             rc=3D1  820,883,052 (304 ms)  rc=3D0  5,8=
48
  order=3D18, aligned, pre-split  rc=3D1  304,216,450 (113 ms)  rc=3D0  3,5=
42
  order=3D9, aligned              rc=3D1  16,006                rc=3D1  14,=
626

On CONFIG_DEBUG=3Dn only the stubdomain's total run time was recorded
(173 ms stock, 20 ms patched): release builds don't print its console
output.

A normal PoD HVM guest (memory=3D128, maxmem=3D512) running the XTF hvm64
selftest passes stock and patched, on both builds.

Full logs and test sources:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/2176727090c46d=
d9c1f535269ca7eb34623b7cd2/proofs/xenproject__xen__pod-order-and-chunk/READ=
ME.md

diff --git a/xen/arch/x86/mm/p2m-pod.c b/xen/arch/x86/mm/p2m-pod.c
index ee5a7aa..0334be0 100644
--- a/xen/arch/x86/mm/p2m-pod.c
+++ b/xen/arch/x86/mm/p2m-pod.c
@@ -1385,17 +1385,21 @@ int
 guest_physmap_mark_populate_on_demand(struct domain *d, unsigned long gfn,
                                       unsigned int order)
 {
-    unsigned long left =3D 1UL << order;
-    unsigned int chunk_order =3D ffsl(gfn | left) - 1;
+    unsigned long left;
     int rc;
=20
-    if ( !paging_mode_translate(d) )
+    if ( !paging_mode_translate(d) || order > PAGE_ORDER_1G )
         return -EINVAL;
=20
     if ( has_arch_pdevs(d) || has_arch_io_resources(d) )
         return -ENOTEMPTY;
=20
+    left =3D 1UL << order;
     do {
+        unsigned int align_order =3D gfn ? ffsl(gfn) - 1 : PAGE_ORDER_1G;
+        unsigned int rem_order =3D flsl(left) - 1;
+        unsigned int chunk_order =3D min(align_order, rem_order);
+
         rc =3D mark_populate_on_demand(d, gfn, chunk_order);
=20
         left -=3D 1UL << chunk_order;
diff --git a/xen/common/memory.c b/xen/common/memory.c
index 8f4561c..e5a978d 100644
--- a/xen/common/memory.c
+++ b/xen/common/memory.c
@@ -238,7 +238,8 @@ static void populate_physmap(struct memop_args *a)
                                      a->nr_extents-1) )
         return;
=20
-    if ( a->extent_order > (a->memflags & MEMF_populate_on_demand ? MAX_OR=
DER :
+    if ( a->extent_order > ((a->memflags & MEMF_populate_on_demand) &&
+                            is_control_domain(curr_d) ? MAX_ORDER :
                             max_order(curr_d)) )
         return;
=20
--=20
2.43.0


