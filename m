Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B31606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cwt07QF9
Received: from list by lists.xenproject.org with outflank-mailman.1523433.1710209 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbvYy-0007Kf-Vg; Fri, 11 Dec 2026 08:01:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523433.1710209; Fri, 11 Dec 2026 08:01:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbvYy-0007KY-Si; Fri, 11 Dec 2026 08:01:08 +0000
Received: by outflank-mailman (input) for mailman id 1523433;
 Fri, 11 Dec 2026 08:01:07 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xbvYx-0007KF-Dd
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 08:01:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbvYw-004EUF-Q9
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:01:06 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1badbe-2eae-0a2a0a5409dd-0a2a4506ed50-26
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 09:01:06 +0100
Received: from [109.224.244.29] (helo=mail-24429.protonmail.ch)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1badc2-195a-0a2a45060019-6de0f41dc477-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 09:01:06 +0100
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
	s=protonmail2; t=1796976056; x=1797235256;
	bh=7/5j63y9tHoiOtq0q/A1ROY3eCYdC36+17YLBWkSgYw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cwt07QF9gGfaDbPZKwh/AjO3HbxHrGw7HmstwQetnaPR6LLja7USeAGUdMfZIEaTW
	 J0kklbC4AX+oqTjStfZ3E/64P/gYNyqHkgkMQ7KllWc0KogyFtOop2WR6BMVAltwsP
	 vJo882bGfsSsDcTCYQfo5YhF2iIpKlZuYaF41PMDxoPXCBXDHsT6yfXGv5u7sYGcR8
	 NLO9/P7VW7z1KBWqI4VMdZIc0XnAyyquoRyHbVWKb8M4GASSxfov29j1KtdopReKVE
	 FHoAOewNu2yED7PgvKJSUN9tVOXYT2oBlfdKvII03hryl+SAYVLLhLu62dobvWnnmr
	 nr/usO1lzRLCA==
Date: Fri, 11 Dec 2026 08:00:45 +0000
To: =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jiri Kosina <jikos@kernel.org>, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 1/2] xen-blkback: make the halted-ring wait freezable
Message-ID: <179697602708.1478284.8174483922264450108@proton.me>
In-Reply-To: <179697602708.1478284.7239849330416841768@proton.me>
References: <179697602708.1478284.7239849330416841768@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 884ef7c28531430b514fda6f459888c5b7afc9de
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-16d1c6/1796976066-FD00977B-B26B5E1E/0/0
X-purgate-type: clean
X-purgate-size: 1643
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a frontend publishes an impossible request producer index,
__do_block_io_op() logs "Frontend provided bogus ring requests ...
Halting ring processing" and the ring thread then waits on shutdown_wq
until the backend is disconnected.  The thread called set_freezable(),
but that wait is not freezable, so the freezer can neither freeze the
thread nor make it reach try_to_freeze(): suspend of the backend domain
fails with "Freezing remaining freezable tasks failed ... (1 tasks
refusing to freeze)" until the frontend reconnects or goes away.

Wait in a freezable state instead; kthread_stop() still ends the wait.

Found in an AI-assisted review of the driver. An AI coding assistant
wrote the patch and this text.

Fixes: a6e7af1288ee ("xen-blkback: clear PF_NOFREEZE for xen_blkif_schedule=
()")
---
Not signed off: see the cover letter.

 drivers/block/xen-blkback/blkback.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/xen-blkback/blkback.c b/drivers/block/xen-blkbac=
k/blkback.c
index 88526e349ce1..af980407845c 100644
--- a/drivers/block/xen-blkback/blkback.c
+++ b/drivers/block/xen-blkback/blkback.c
@@ -593,8 +593,8 @@ int xen_blkif_schedule(void *arg)
 =09=09if (ret > 0)
 =09=09=09ring->waiting_reqs =3D 1;
 =09=09if (ret =3D=3D -EACCES)
-=09=09=09wait_event_interruptible(ring->shutdown_wq,
-=09=09=09=09=09=09 kthread_should_stop());
+=09=09=09wait_event_freezable(ring->shutdown_wq,
+=09=09=09=09=09     kthread_should_stop());
=20
 =09=09if (do_eoi && !ring->waiting_reqs) {
 =09=09=09xen_irq_lateeoi(ring->irq, eoi_flags);
--=20
2.43.0



