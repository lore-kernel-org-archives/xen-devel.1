Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B44606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=eydzxo3i4fgm5gq5b52lxt7viy.protonmail2 header.b=Ir3mShDP
Received: from list by lists.xenproject.org with outflank-mailman.1526766.1711787 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPXA-0001XL-9j; Sat, 12 Dec 2026 16:01:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526766.1711787; Sat, 12 Dec 2026 16:01:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPXA-0001XE-72; Sat, 12 Dec 2026 16:01:16 +0000
Received: by outflank-mailman (input) for mailman id 1526766;
 Sat, 12 Dec 2026 16:01:14 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPX8-0001W3-FT
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:01:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPX7-009uL5-M4
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:01:13 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d6fa4-bab6-0a2a0a5309dd-0a2a4504c5d8-24
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:01:13 +0100
Received: from [185.70.43.167] (helo=mail-43167.protonmail.ch)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d6fc9-b57f-0a2a45040019-b9462ba7b131-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:01:13 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=eydzxo3i4fgm5gq5b52lxt7viy.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=eydzxo3i4fgm5gq5b52lxt7viy.protonmail2; t=1797091272;
	x=1797350472; bh=dZ6OrUE0oA0WFHhBpKtbQM6waaQdYVzJy4sZimpTdC4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ir3mShDPadtw6tK0oi7HDCMwHG+lWey74gbBIx9Apz33f2tr4dlCOOWeXVtpNk+vH
	 KXKmBNP00IiPwz7R2mrFbz6X1B+YbwYHVD7AWKiu3YhBqmQw6EBijhwWqqW0Fntb5Z
	 K6QnpL15TLuGSjXJ4ICKkuvykiV5p5TiFCFo2jiQorjIhsnVrNESNa7ATFS7nHu8pV
	 SRzVz3Re1sDtWOO5v63x921mh0V8gHwrujVEssKNJfk1kp4+nt8IFUyUFJ9w0Sx6r9
	 X6iPUjMMqJTmtxKktjBs4bvHY9AJyjmFG8XBrFl5EpA8et4N8bo3MDCxr0MTeFuhEl
	 s6K5pTbgfe/cQ==
Date: Sat, 12 Dec 2026 16:00:58 +0000
To: Juergen Gross <jgross@suse.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Boris Ostrovsky <boris.ostrovsky@oracle.com>, "H. Peter Anvin" <hpa@zytor.com>, xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH] x86/xen: free the unused discontig frames array with its own order
Message-ID: <179709124982.3606079.13368049057778547303@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 3c649e4368a9d09934fee82ecf3ff26db574b954
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ebf023/1797091273-C06DAB50-78A666F5/0/0
X-purgate-type: clean
X-purgate-size: 4868
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a latent bug: no in-tree caller can hit it today (see below).

xen_create_contiguous_region() compares the requested order with
discontig_frames_order without holding xen_reservation_lock and calls
alloc_discontig_frames() when the array is too small. Two callers with
different orders can both get there. If the one with the larger order
installs its array first, alloc_discontig_frames() finds for the other
one that nothing needs replacing and frees the array it has just
allocated, but with old_order, the order of the installed array. That
is larger than the order the pages were allocated with, so
free_pages() hands back pages that were never part of the allocation.

Free the unused array with the order it was allocated with.

On x86 the only caller that can grow the array,
xen_swiotlb_alloc_coherent(), allocates the region with
__get_free_pages() first, so it never asks for more than MAX_PAGE_ORDER
(10), and two callers that both ask for order 10 free correctly. The
wrong free needs two different orders above the current size, for
example a future caller with a region larger than MAX_PAGE_ORDER.

Fixes: e93ec87286bd ("x86/xen: allow larger contiguous memory regions in PV=
 guests")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance. Since nothing hits the bug today, stable is not Cc'd.

Tested on Qubes OS 4.3.2 (Xen 4.19.6, bare metal) in a 2-vCPU PV domU
running c7e6e95444f8 with and without this patch (CONFIG_DEBUG_VM=3Dy).
Because no in-tree caller can produce the race, a test module calls the
unexported xen_create_contiguous_region() directly (address found
through kallsyms): two kthreads bound to vCPU 0 and 1 meet at a
spinning barrier, then ask for order 11 (A) and order 10 (B) on regions
the module allocated itself. Both orders are above the boot-time array
(order 9), so both enter alloc_discontig_frames(); B allocates its array
with order 1. A kprobe on free_pages() records the order each thread
frees with. One race per boot, because the array only grows.

  kernel     boots  B lost  B freed with  then
  unpatched     47      29  order 2       24x "BUG: Bad page state", 3x ker=
nel BUG
                                          in the page allocator + panic, 2x=
 nothing
  patched       30      16  order 1       nothing

Unpatched, verbatim:

  BUG: Bad page state in process dcrace-B  pfn:162ea
  page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x162e=
a
  page dumped because: nonzero _refcount
  Call Trace:
   bad_page+0x62/0x80
   __free_frozen_pages+0x74d/0x800
   alloc_discontig_frames+0x88/0xf0
   xen_create_contiguous_region+0x188/0x1b0
  discontig_race:   thread=3DB free_pages(order=3D2)
  discontig_race: RESULT B_LOST_WRONG_ORDER (B allocated its array with ord=
er 1, freed with order 2)

and in one of the three boots that died a second later:

  page dumped because: VM_BUG_ON_PAGE(pfn & ((1 << order) - 1))
  kernel BUG at mm/page_alloc.c:950!
  RIP: e030:__free_one_page+0x5ec/0x6f0
  Kernel panic - not syncing: Fatal exception

Patched:

  discontig_race:   thread=3DB free_pages(order=3D1)
  discontig_race: RESULT B_LOST_RIGHT_ORDER (B allocated its array with ord=
er 1, freed with order 1)

Boot, qrexec and single-thread calls with order 9 and order 10 (which
grows the array once and frees the old one with order 0) behaved the
same on both kernels. The memory exchange itself failed in this domU
on both kernels for every order tried (9, 10, 11), so
xen_create_contiguous_region() returned -ENOMEM each time; only the
array handling before the exchange was exercised, not a successful
exchange. Both kernels log the same two pgtable.h warnings from
xen_{start,end}_context_switch() at boot, unrelated to this change.
Commands, module source and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/9819d1d20ec353=
b69f10bbe24ce3631bcb0b5dbf/proofs/linux__xen-gntalloc-x86__e2e-2026-12-12/x=
en-1/README.md

 arch/x86/xen/mmu_pv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/x86/xen/mmu_pv.c b/arch/x86/xen/mmu_pv.c
index 377c3c0d9f20..29827851ea00 100644
--- a/arch/x86/xen/mmu_pv.c
+++ b/arch/x86/xen/mmu_pv.c
@@ -157,7 +157,9 @@ static int alloc_discontig_frames(unsigned int order)
 =09=09discontig_frames_order =3D order;
 =09=09discontig_frames_dyn =3D true;
 =09} else {
+=09=09/* Somebody else was faster: drop the array allocated above. */
 =09=09old_array =3D new_array;
+=09=09old_order =3D order;
 =09}
=20
 =09spin_unlock_irqrestore(&xen_reservation_lock, flags);

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
--=20
2.43.0



