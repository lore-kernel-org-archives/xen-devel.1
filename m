Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1495A606A334
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=emksDZL1
Received: from list by lists.xenproject.org with outflank-mailman.1526764.1711778 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPWw-0001GM-3c; Sat, 12 Dec 2026 16:01:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526764.1711778; Sat, 12 Dec 2026 16:01:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPWw-0001GF-10; Sat, 12 Dec 2026 16:01:02 +0000
Received: by outflank-mailman (input) for mailman id 1526764;
 Sat, 12 Dec 2026 16:01:01 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPWu-0001G9-4l
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:01:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPWt-009uL5-Hr
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:00:59 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d6f90-bab6-0a2a0a5309dd-0a2a450ad48c-48
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:00:59 +0100
Received: from [79.135.106.103] (helo=mail-106103.protonmail.ch)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d6fba-f2d2-0a2a450a0019-4f876a67316f-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:00:59 +0100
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
	s=protonmail2; t=1797091250; x=1797350450;
	bh=RSeSkAtj4pExWXOJAt7j0rAuxF9FM3t80tHu4sxgoh0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=emksDZL1hm5BnRMsdx3B8cZTKeC11Aug7d2h5o5sDdwaXESAQs2fV86OBEktudUaj
	 qx0247mq/C53zJs27dEDZ1iSK0wjoVnoMaXdpIA+WUIjwYxzWwIKqWWsN9YDDctCTi
	 FIAMxZ17J0tp0qHWgy8lXV7qPdwTB75ERtwE7k+BvqXwn2ut/rh6xaU5yGdcSupPtp
	 NyqCCBkxE14U2BPi9S4+i3YFHPpw1haBM7ZVOpv/KOchlSAcXMYVRpKdm80lCvyUBv
	 rpnpzaViCi7cTHaayXpqiHjbx/pjE/D22tmYrRbDZw5BeOQHZeTRuodJJQdlPtG5Lz
	 NsibtMbJq5Msg==
Date: Sat, 12 Dec 2026 16:00:42 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH] xen/gntalloc: fix page leak and gref_size underflow in add_grefs()
Message-ID: <179709123459.3605882.12490489379420868693@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 674742106dd96700648d78e774347e60ef6af14d
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-4011c0/1797091259-50ECACFC-F5C92B01/0/0
X-purgate-type: clean
X-purgate-size: 5149
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

add_grefs() puts each new gref on the queue lists before it allocates
the page and grants access to it. If alloc_page() or
gnttab_grant_foreign_access() fails for gref i, the undo path subtracts
op->count - i from gref_size and then calls __del_gref(), which
decrements gref_size once more for each of the i + 1 queued grefs. That
is one more than gntalloc_ioctl_alloc() added, so every such failure
leaves gref_size one lower than the number of grefs that exist. Once
the failures outnumber the grefs in use, gref_size wraps around and
from then on every IOCTL_GNTALLOC_ALLOC_GREF in the domain fails with
-ENOSPC. If the grant failed, gref->gref_id is still 0, so __del_gref()
does not free the page and it leaks.

Queue a gref only after its page is granted, and free the page and the
gref directly when one of the two steps fails.

Fixes: dd3140588d95 ("xen-gntalloc: Userspace grant allocation driver")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance. No security impact is claimed: it needs a full grant table
(or a failed alloc_page()) in a domain and only affects gntalloc users
in that domain.

Tested on Qubes OS 4.3.2 (Xen 4.19.6, bare metal) in a PVH domU running
c7e6e95444f8 with and without this patch, booted with page_owner=3Don and
a 16-frame grant table (8192 refs, <controller type=3D'xenbus'
maxGrantFrames=3D'16'/> in its libvirt config). Six gntalloc grefs were
already in use before the test (page_owner shows their pages allocated
by qrexec-agent). The module's limit parameter was set to 20000. Each
round a small program asks /dev/xen/gntalloc for 10000 refs in one
IOCTL_GNTALLOC_ALLOC_GREF, which fails part way when the grant table is
full ("max_grant_frames reached", -ENOSPC), then opens the device again
and asks for one ref. "pages" counts pages allocated by add_grefs() that
are still allocated (page_owner, slab and grant-list pages not counted):

  kernel     rounds  big request  single request afterwards   pages
  unpatched       7  ENOSPC       served, REFUSED in round 7  6 -> 13
  patched        40  ENOSPC       served in all 40 rounds     6 -> 6

Unpatched, verbatim:

  round 6: big alloc count=3D10000: rc=3D-1 errno=3D28 (No space left on de=
vice) | single alloc on a new fd: SERVED | add_grefs pages now: 12
  round 7: big alloc count=3D10000: rc=3D-1 errno=3D28 (No space left on de=
vice) | single alloc on a new fd: REFUSED | add_grefs pages now: 13
  add_grefs pages allocated after (all test fds closed): 13 (delta 7)
  alloc count=3D16: FAILED errno=3D28 (No space left on device)

Patched:

  round 40: big alloc count=3D10000: rc=3D-1 errno=3D28 (No space left on d=
evice) | single alloc on a new fd: SERVED | add_grefs pages now: 6
  add_grefs pages allocated after (all test fds closed): 6 (delta 0)
  alloc count=3D16: OK (first gref 713, mmap/write/read ok)

So the count went down by one per failed request until it wrapped after
the seventh (six grefs in use), and one page leaked per failed request.
kmemleak reported nothing on either kernel; it does not track pages
from alloc_page(). Normal use was the same on both kernels: boot,
qrexec calls before and after the test, and allocate/mmap/write/read/
unmap-notify/dealloc cycles of 16 refs (x20) and 512 refs (x4) with the
default limit. The alloc_page() failure path was not exercised live.
Commands, test program and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/9819d1d20ec353=
b69f10bbe24ce3631bcb0b5dbf/proofs/linux__xen-gntalloc-x86__e2e-2026-12-12/x=
en-2/README.md

 drivers/xen/gntalloc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/xen/gntalloc.c b/drivers/xen/gntalloc.c
index c0dffabbf1b3..c7c3bf8de0d2 100644
--- a/drivers/xen/gntalloc.c
+++ b/drivers/xen/gntalloc.c
@@ -133,12 +133,11 @@ static int add_grefs(struct ioctl_gntalloc_alloc_gref=
 *op,
 =09=09=09rc =3D -ENOMEM;
 =09=09=09goto undo;
 =09=09}
-=09=09list_add_tail(&gref->next_gref, &queue_gref);
-=09=09list_add_tail(&gref->next_file, &queue_file);
 =09=09gref->users =3D 1;
 =09=09gref->file_index =3D op->index + i * PAGE_SIZE;
 =09=09gref->page =3D alloc_page(GFP_KERNEL|__GFP_ZERO);
 =09=09if (!gref->page) {
+=09=09=09kfree(gref);
 =09=09=09rc =3D -ENOMEM;
 =09=09=09goto undo;
 =09=09}
@@ -147,9 +146,14 @@ static int add_grefs(struct ioctl_gntalloc_alloc_gref =
*op,
 =09=09rc =3D gnttab_grant_foreign_access(op->domid,
 =09=09=09=09=09=09 xen_page_to_gfn(gref->page),
 =09=09=09=09=09=09 readonly);
-=09=09if (rc < 0)
+=09=09if (rc < 0) {
+=09=09=09__free_page(gref->page);
+=09=09=09kfree(gref);
 =09=09=09goto undo;
+=09=09}
 =09=09gref_ids[i] =3D gref->gref_id =3D rc;
+=09=09list_add_tail(&gref->next_gref, &queue_gref);
+=09=09list_add_tail(&gref->next_file, &queue_file);
 =09}
=20
 =09/* Add to gref lists. */

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
--=20
2.43.0



