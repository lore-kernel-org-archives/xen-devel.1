Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54B1606A330
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=DGQGS/mz
Received: from list by lists.xenproject.org with outflank-mailman.1526793.1711816 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPbt-0002vQ-D1; Sat, 12 Dec 2026 16:06:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526793.1711816; Sat, 12 Dec 2026 16:06:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPbt-0002vJ-8Q; Sat, 12 Dec 2026 16:06:09 +0000
Received: by outflank-mailman (input) for mailman id 1526793;
 Sat, 12 Dec 2026 16:06:08 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPbs-0002uX-2D
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:06:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPbr-009iLH-Dw
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:06:07 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d70ec-e002-0a2a0a5209dd-0a2a4507bad4-2
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:06:07 +0100
Received: from [185.70.43.166] (helo=mail-43166.protonmail.ch)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d70ef-b4ea-0a2a45070019-b9462ba63859-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:06:07 +0100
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
	s=protonmail2; t=1797091566; x=1797350766;
	bh=RczXYXjhO1hSKvKojd8Zvf1CHar5XoK/hBUEr0P3qgw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=DGQGS/mzuYYEjWvIbuK/VFsmnZj0UPl+Dh3hR90pO4nlIuB26OaelGWVXaPePUaAt
	 jpGSVoa/fHOa14A9dNiGf6QIue85kSYUZWzGJhW1or8HAmf3oecO9ZJhKCRplNc+ol
	 0jmPm0pRgMSRbD0mV3RTAXlg+3Swc7r0DbyD80mXEdOFCvygyl+yo8mIzsdhPjjQ3z
	 Vy436JKtJS4MymAwyP5okfnisyc1rNRwFvdOki4QGWMBWP8Fs29dwDOiUQnuM7JDGi
	 p+RdjJkkr5+3Brx2hwrk/Ks0Rgoiqng624/XsMeIGdTKmETTjQN2xi5mn166nro7/d
	 WbERJZ+lzCypw==
Date: Sat, 12 Dec 2026 16:05:59 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 2/2] xen-blkfront: do not connect a device again after an error
Message-ID: <179709153031.3608826.1499759960238440153@proton.me>
In-Reply-To: <179709153031.3608826.8683214719522128383@proton.me>
References: <179709153031.3608826.8683214719522128383@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 24b27c3683101cd65d38e0c2de74ddfe2e1aac57
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ef75cf/1797091567-356C2AE4-CABBA22B/0/0
X-purgate-type: clean
X-purgate-size: 2833
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

blkif_interrupt() puts the device into BLKIF_STATE_ERROR when the
backend sends a response that cannot be valid, and the device is meant
to stay disabled. blkfront_connect() has no case for that state. When
the backend writes Connected once more, which it may do at any time to
announce a capacity change, the code falls through to the initial setup
of a device that is already set up: blkfront_setup_indirect() replaces
the shadow state of requests still in flight or hits
BUG_ON(!list_empty(&rinfo->indirect_pages)), and xlvbd_alloc_gendisk()
hits BUG_ON(info->gd !=3D NULL).

So a misbehaving backend that was supposed to be contained can still
crash the frontend with one more xenstore write. Return early for a
device in BLKIF_STATE_ERROR.

Fixes: b94e4b147fd1 ("xen/blkfront: don't trust the backend response data b=
lindly")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance.

Tested on the same Qubes OS 4.3.2 setup as patch 1. A small test module
in the storage guest moved the shared ring's rsp_prod 1000 entries ahead
and notified the frontend, then the storage guest wrote state 4 to its
backend node.

Frontend on c7e6e95444f8 (unpatched):

  xvdi: illegal number of responses 1000
  xvdi disabled for further use
  kernel BUG at drivers/block/xen-blkfront.c:1083!
  RIP: 0010:xlvbd_alloc_gendisk+0x487/0x710 [xen_blkfront]
  Call Trace:
   blkfront_connect+0x1a2/0x3a0 [xen_blkfront]
   xenwatch_thread+0x92/0x1c0
  Kernel panic - not syncing: Fatal exception

With this patch: the same first two lines, then nothing. The guest
keeps running, and the disk can be detached and a new one attached. The
backend was untrusted (bounce buffers), so the indirect_pages BUG_ON was
not reached; the gd BUG_ON was. Resume after save/restore was not
exercised. Commands, test module and logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/b28570cd493f1d=
ec9df33078d0e5da2bfd9000f4/proofs/linux__xen-blk__e2e-2026-12-12/xen-blkfro=
nt-2/README.md


 drivers/block/xen-blkfront.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/block/xen-blkfront.c b/drivers/block/xen-blkfront.c
index 09adf65532a7..6f958053b5a1 100644
--- a/drivers/block/xen-blkfront.c
+++ b/drivers/block/xen-blkfront.c
@@ -2357,6 +2357,12 @@ static void blkfront_connect(struct blkfront_info *i=
nfo)
 =09=09 */
 =09=09blkif_recover(info);
 =09=09return;
+=09case BLKIF_STATE_ERROR:
+=09=09/*
+=09=09 * The device was disabled after a bogus response and stays
+=09=09 * that way: the setup below must not run a second time.
+=09=09 */
+=09=09return;
=20
 =09default:
 =09=09break;


