Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DBF606A31D
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=35wn63nperhvpdcbudbhwk4pte.protonmail2 header.b=ES7t606z
Received: from list by lists.xenproject.org with outflank-mailman.1526798.1711823 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPc3-0003NX-IQ; Sat, 12 Dec 2026 16:06:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526798.1711823; Sat, 12 Dec 2026 16:06:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPc3-0003NM-FZ; Sat, 12 Dec 2026 16:06:19 +0000
Received: by outflank-mailman (input) for mailman id 1526798;
 Sat, 12 Dec 2026 16:06:18 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPc2-0003JK-8N
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:06:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPc1-009iLH-LW
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:06:17 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d70ec-e002-0a2a0a5209dd-0a2a4507bad4-16
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:06:17 +0100
Received: from [79.135.106.101] (helo=mail-106101.protonmail.ch)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d70f9-b4ea-0a2a45070019-4f876a6598f7-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:06:17 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=35wn63nperhvpdcbudbhwk4pte.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=35wn63nperhvpdcbudbhwk4pte.protonmail2; t=1797091576;
	x=1797350776; bh=01j7DtMiyz/5uEgXxqgapIKYWNpNqsPPeov0BbLk1kI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ES7t606zrmM65X0vFHomVYudIkF2yHLkSw0C8++l7SaVJ/kV7Z91yHYL/G2mAHcC1
	 R4TICYzZmj7oqNUXZD+rfb1dSaxpORN/QIq++94lXNA+RpNAhSz1tEYSD7lmpdeBJN
	 DOuqn/H6Thj4+eEni4Qrp5YRe9//EwRCYRFZ2FEU52+Dhqc8WcxlC55zlQNRkRDksZ
	 3LVMSlh/eKXppAFKi06rBJG5S+CLitf+izIbrXJlUOEwDwbujNaScRR9Pp9Q+pfKZB
	 UcMN1fvf23VD30LM6z9CTNDDSu+q5Vly/jcWbJi9MNZS3pNEjmk70ltpdzj/bS7ks/
	 LP7EMPUTb15ZA==
Date: Sat, 12 Dec 2026 16:06:11 +0000
To: =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH] xen-blkback: mark a ring active only after it was set up
Message-ID: <179709156683.3609145.14175158136253596696@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 9d29952117bf9ba86e632e4f2670f73ea173ca58
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ef75cf/1797091577-A4CCFAE4-9452635D/0/0
X-purgate-type: clean
X-purgate-size: 3799
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xen_blkif_alloc_rings() marks every ring active before
read_per_ring_refs() has filled its pending_free list. If the frontend
leaves out event-channel or a ring-ref, or gives values that cannot be
mapped, read_per_ring_refs() fails with pending_free empty, and
frontend_changed() calls xen_blkif_disconnect(). That function counts
the pending_free entries of every active ring and hits
WARN_ON(i !=3D XEN_BLKIF_REQS_PER_PAGE * blkif->nr_ring_pages), so any
frontend can put a warning into the backend's log at will, or crash a
backend that runs with panic_on_warn.

Set ring->active once read_per_ring_refs() has succeeded. A ring that
failed has already freed its requests and unmapped its ring, so
xen_blkif_disconnect() has nothing to do for it.

Fixes: 464644113077 ("xen/blkback: fix disconnect while I/Os in flight")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance.

Tested on Qubes OS 4.3.2 (Xen 4.19.6, bare metal) with xen-blkback in a
PVH storage guest exporting a 64 MiB loop device, and a frontend guest
where the new vbd was left without a driver (drivers_autoprobe set to
0 before the attach), so its xenstore nodes could be written by hand:

  xenstore-write device/vbd/51840/state 3   # no event-channel or ring-ref

Backend on c7e6e95444f8 (unpatched):

  vbd vbd-1652-51840: 22 reading /local/domain/1652/device/vbd/51840/event-=
channel
  ------------[ cut here ]------------
  WARNING: drivers/block/xen-blkback/xenbus.c:338 at xen_blkif_disconnect+0=
x29a/0x2d0 [xen_blkback], CPU#1: xenwatch/66
  Call Trace:
   xenwatch_thread+0x92/0x1c0

With this patch only the first line is logged. The same holds for a
ring-ref that cannot be mapped (ring-ref 999999, event-channel 1:
"2 mapping ring-ref port 1", then the WARN without the patch, nothing
with it). With the patch, the device then detached, the backend device
was released, a normal attach read back fine, and kmemleak reported
nothing. A normal-use run (mkfs, 32 MiB write/read with checksums,
detach/re-attach, online resize, frontend restart with the disk
attached) gave the same results with and without the patch. The
patched test kernel also carried two xen-blkfront fixes and four
unrelated Xen driver fixes in other files. Only one ring was used; a
failure on a later ring of a multi-queue frontend was not exercised.
Commands and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/b28570cd493f1d=
ec9df33078d0e5da2bfd9000f4/proofs/linux__xen-blk__e2e-2026-12-12/xen-blkbac=
k-1/README.md

The patch is against Linus' tree (c7e6e95444f8), which is what was
tested. On the linux-next branch of xen/tip.git the first hunk does not
apply as is, because ba32fc11f07e ("xen-blkback: Remove statistics
logging on console") removed the ring->st_print line next to it. The
change itself is the same there.


 drivers/block/xen-blkback/xenbus.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/xen-blkback/xenbus.c b/drivers/block/xen-blkback=
/xenbus.c
index 63b8d5b743d2..ca543666c8c3 100644
--- a/drivers/block/xen-blkback/xenbus.c
+++ b/drivers/block/xen-blkback/xenbus.c
@@ -160,7 +160,6 @@ static int xen_blkif_alloc_rings(struct xen_blkif *blki=
f,
 =09=09init_waitqueue_head(&ring->shutdown_wq);
 =09=09ring->blkif =3D blkif;
 =09=09ring->st_print =3D jiffies;
-=09=09ring->active =3D true;
 =09}
=20
 =09return 0;
@@ -1056,6 +1055,7 @@ static int read_per_ring_refs(struct xen_blkif_ring *=
ring, const char *dir)
 =09=09goto fail;
 =09}
=20
+=09ring->active =3D true;
 =09return 0;
=20
 fail:


