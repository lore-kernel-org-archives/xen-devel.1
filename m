Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46589606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=LdzuItlE
Received: from list by lists.xenproject.org with outflank-mailman.1526789.1711807 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPbh-0002b1-6W; Sat, 12 Dec 2026 16:05:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526789.1711807; Sat, 12 Dec 2026 16:05:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPbh-0002au-27; Sat, 12 Dec 2026 16:05:57 +0000
Received: by outflank-mailman (input) for mailman id 1526789;
 Sat, 12 Dec 2026 16:05:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPbg-0002aZ-3B
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:05:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPbf-0084aC-GT
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:05:55 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d70b5-bab6-0a2a0a5309dd-0a2a450b800e-28
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:05:55 +0100
Received: from [79.135.106.98] (helo=mail-10698.protonmail.ch)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d70e3-b7e8-0a2a450b0019-4f876a62fd4d-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:05:55 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797091554; x=1797350754;
	bh=T68PdJU77a0ZIj6CidsaUrxpUvzkjd9CUbZfGvuxvJc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LdzuItlEtdqyC9EL4VtrUv745P1UILDH4k+/RRa3xoccIFln9VaHed4m0QXPd0D0J
	 3K8eSUxZ0PoIVrdf0kZSLdthXOnfa3dobZ4BHEX4Ogx4NRDelFBWeTsubSiHWjmP5c
	 GZdNmLO/FSqTgjr/99cvKL3J4Gy0N2r/di/uhgPAryE7XbPR7GIPBJ+MuB1j+Rr6J0
	 ZwTczk7C3JjMzH7xefn+iVBPRqVacyvcvxCjZYA6QWu+QhXSCn5Vgj7UTz+qo6QFxe
	 Dq2ql2Xoc4Hb5fm61RhvN6wCI8ObFk8TfBLRUrXwh403FU0R8oIipeIpwEV/qfu44C
	 oUDJ7mOLlWUmg==
Date: Sat, 12 Dec 2026 16:05:49 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 1/2] xen-blkfront: do not set up the rings of a closed device again
Message-ID: <179709153031.3608826.18347299251790263926@proton.me>
In-Reply-To: <179709153031.3608826.8683214719522128383@proton.me>
References: <179709153031.3608826.8683214719522128383@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 8daa4686afa618c20579a38cdae9a2127c9103d6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1797091555-A88C99EA-186B2C1F/0/0
X-purgate-type: clean
X-purgate-size: 3265
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the backend switches to Closing or Closed, blkfront_closing()
marks the disk dead and moves the frontend to Closed, but the rings
stay allocated until the device is removed. If the backend then
switches to Connected again, blkback_changed() sees a frontend state
that is neither Initialised nor Connected and calls talk_to_blkback()
a second time, which hits BUG_ON(info->nr_rings) in negotiate_mq().

The backend writes its own state node, so a block backend running in
another guest can crash the frontend kernel with two xenstore writes.

Refuse to negotiate while the device still has rings. blkfront_resume()
and the error paths of an earlier attempt free them before
talk_to_blkback() runs, so nothing else changes.

Fixes: c31ecf6c126d ("xen/blkfront: Fix crash if backend doesn't follow the=
 right states.")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance.

Tested on Qubes OS 4.3.2 (Xen 4.19.6, bare metal) with two PVH guests:
a storage guest running xen-blkback on a 64 MiB loop device and a
frontend guest that gets it as xvdi. The misbehaving backend was
simulated by writing the backend's own state node from the storage
guest:

  xenstore-write backend/vbd/$FRONT/51840/state 5; sleep 1
  xenstore-write backend/vbd/$FRONT/51840/state 4

Frontend on c7e6e95444f8 (unpatched):

  kernel BUG at drivers/block/xen-blkfront.c:1903!
  Oops: invalid opcode: 0000 [#1] SMP NOPTI
  RIP: 0010:negotiate_mq+0x352/0x570 [xen_blkfront]
  Call Trace:
   talk_to_blkback+0xa6/0x990 [xen_blkfront]
   blkback_changed+0x55/0x137 [xen_blkfront]
   xenwatch_thread+0x92/0x1c0
  Kernel panic - not syncing: Fatal exception

With this patch: no BUG or warning, the frontend state stays Closed and
the guest keeps running. After the backend wrote Closed again, the disk
detached and a new attach worked. A normal-use run (mkfs, 32 MiB
write/read with checksums, detach/re-attach, online grow and shrink,
guest restart with the disk attached) gave the same results with and
without the patch. Resume after save/restore was not exercised.
Commands and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/b28570cd493f1d=
ec9df33078d0e5da2bfd9000f4/proofs/linux__xen-blk__e2e-2026-12-12/xen-blkfro=
nt-1/README.md


 drivers/block/xen-blkfront.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/block/xen-blkfront.c b/drivers/block/xen-blkfront.c
index 17d08c66d108..09adf65532a7 100644
--- a/drivers/block/xen-blkfront.c
+++ b/drivers/block/xen-blkfront.c
@@ -1782,6 +1782,14 @@ static int talk_to_blkback(struct xenbus_device *dev=
,
 =09if (!info)
 =09=09return -ENODEV;
=20
+=09/*
+=09 * A device that was closed keeps its rings until it is removed, and
+=09 * the backend can switch to Connected again at any time. Such a
+=09 * device is not set up a second time.
+=09 */
+=09if (info->nr_rings)
+=09=09return -EBUSY;
+
 =09/* Check if backend is trusted. */
 =09info->bounce =3D !xen_blkif_trusted ||
 =09=09       !xenbus_read_unsigned(dev->nodename, "trusted", 1);


