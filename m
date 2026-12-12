Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40921606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=sptbmi5ylvetxiqawu63mivcge.protonmail2 header.b=pL0N2Xzm
Received: from list by lists.xenproject.org with outflank-mailman.1526788.1711797 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPbY-0002M7-Q6; Sat, 12 Dec 2026 16:05:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526788.1711797; Sat, 12 Dec 2026 16:05:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPbY-0002Ly-NB; Sat, 12 Dec 2026 16:05:48 +0000
Received: by outflank-mailman (input) for mailman id 1526788;
 Sat, 12 Dec 2026 16:05:46 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPbW-0002Ls-Ob
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:05:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPbV-0084b9-TN
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:05:46 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d70d7-2eae-0a2a0a5409dd-0a2a4509c87a-2
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:05:45 +0100
Received: from [79.135.106.104] (helo=mail-106104.protonmail.ch)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d70d9-be1a-0a2a45090019-4f876a688c03-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:05:45 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=sptbmi5ylvetxiqawu63mivcge.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=sptbmi5ylvetxiqawu63mivcge.protonmail2; t=1797091544;
	x=1797350744; bh=OcuZKAjTASFIWApBHTj1D5csxcrnwNGszv986HvL61g=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=pL0N2XzmPNxbRAd9R1OX7C7lMfQkEjd0FMsdbrXmQcfOC5IZk4h08oIHWptXDh3VO
	 maQM7YOnIF8udqSRRZBfLe0naHgDK1yVDwpyXZ6lf9AZ0cwr0Vpp70R07GxrD6QLM4
	 m8AW41sD2R2UNmKG+c5yE/8vXlzfquHYwVG10QCGiWFCC7vIEocpFXOHFP8v4gdo3H
	 hIWsZJFOr01AcuKIOGKMP60fUHfo6qWcBM2Yq9IXPOwEOWeh4118JQ1j3bwq0UBDQs
	 t9wSqLmRzmziMmjqKwgRQXe/+vtfDJlwA6fX5D8aN14e5FLs30CSBpNRS7toE8fIVr
	 aJ+NBKUum+iCQ==
Date: Sat, 12 Dec 2026 16:05:39 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 0/2] xen-blkfront: survive a misbehaving backend
Message-ID: <179709153031.3608826.8683214719522128383@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 84eb4f5d71241b27acd69d498a87fc661a7232f7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-bad1c0/1797091545-BDAC0034-EA063D7F/0/0
X-purgate-type: clean
X-purgate-size: 1959
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two small fixes that stop a block backend running in another guest from
crashing the frontend kernel with a BUG_ON() just by writing its xenbus
state again: after the device was closed (patch 1), and after the device
was disabled because of a bogus response (patch 2).

The backend-in-another-guest case is common in Qubes OS, where a USB or
storage qube exports block devices to other qubes with qvm-block.

Both crashes and both fixes were checked on Qubes OS 4.3.2 (Xen 4.19.6,
bare metal) with PVH guests running c7e6e95444f8 with and without the
series. The backend side was simulated from a throwaway storage guest:
xenstore-write on its own backend nodes, plus a small test module for
the bogus response in patch 2.

Unpatched, the frontend panics at xen-blkfront.c:1903 (patch 1) and
xen-blkfront.c:1083 (patch 2). Patched, it keeps running. The crash of
patch 1 also reproduces on the 6.18 kernel Qubes ships today. Normal
use (mkfs, write/read with checksums, detach/re-attach, online resize,
guest restart with the disk attached) was the same with and without the
series. The patched test kernel also carried four unrelated Xen driver
fixes in other files. Each patch has the key output below its "---".
Commands, kernel config and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/b28570cd493f1d=
ec9df33078d0e5da2bfd9000f4/proofs/linux__xen-blk__e2e-2026-12-12/README.md

No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The series was written with AI
assistance.

faycalbaklouti (2):
  xen-blkfront: do not set up the rings of a closed device again
  xen-blkfront: do not connect a device again after an error

 drivers/block/xen-blkfront.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)


base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a


