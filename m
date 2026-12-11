Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF7F606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=55bngpdkqzc2lfbhs2hlcrj2c4.protonmail2 header.b=mY0gOExl
Received: from list by lists.xenproject.org with outflank-mailman.1523656.1710355 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxu3-00010x-QO; Fri, 11 Dec 2026 10:31:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523656.1710355; Fri, 11 Dec 2026 10:31:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxu3-00010q-Mg; Fri, 11 Dec 2026 10:31:03 +0000
Received: by outflank-mailman (input) for mailman id 1523656;
 Fri, 11 Dec 2026 10:31:02 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xbxu1-00010k-JL
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:31:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbxu1-0032a4-0A
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 11:31:01 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1bd0d2-2eae-0a2a0a5409dd-0a2a45058152-46
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 11:31:00 +0100
Received: from [109.224.244.26] (helo=mail-24426.protonmail.ch)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1bd0e4-4cb1-0a2a45050019-6de0f41a4829-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 11:31:00 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=55bngpdkqzc2lfbhs2hlcrj2c4.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=55bngpdkqzc2lfbhs2hlcrj2c4.protonmail2; t=1796985059;
	x=1797244259; bh=497K82z5kBxlyPkYXE/PmQh8MCJNIuiWM1ofDS1UZnQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=mY0gOExldgciwwle9dhS12yVgiDlkZm/Wf1EgnobsGdyGc3pI8Dm0aGb9fXzw8DUd
	 xP5Jgonj0oeuv1aFACW3QntsQR1JL3E8HUEEnTm0qHgK7tlxa7gmSE8rcbZ15suK2A
	 3dPc719CgH3gaTLDZhCtSiX0g1+28A/GSm1+ZdQjX0FdnmNQ3DrHhjFG94eLnaR/uj
	 uNsEhxcgRGJR8W0fI51b6LD3OFKYN6ldml3ZGUSLa2UU9fOQfge+g/hZGmKNlbemQB
	 kxNYXVIAk26h23eP6oZPfqUfDvg9bgEPk21Lz4c7pFT5N9oFM0eu/UcXJodKOHgMYN
	 yvKDnK0YGQVRA==
Date: Fri, 11 Dec 2026 08:00:34 +0000
To: =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, Jens Axboe <axboe@kernel.dk>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jiri Kosina <jikos@kernel.org>, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: [RFC PATCH 0/2] xen-blkback: freezable halted ring, no idle wakeups
Message-ID: <179697602708.1478284.7239849330416841768@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 518d0ba9f555137e4418643388c57c0d80b35f14
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1796985060-F54AC2A1-4647AD17/0/0
X-purgate-type: clean
X-purgate-size: 2762
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 fixes a case where suspend cannot freeze the backend's tasks.
A ring thread that halts after a bogus request index waits where the
freezer cannot reach it, for as long as that guest stays connected.

Patch 2 stops idle ring threads from waking up 10 times a second.
They sleep until a request, a grant expiry or a kick.  One 100 ms
poll for the whole backend now detects resizes.

Tested on bare metal (Xeon E-2386G, Xen 4.19.6), dom0 as backend on
Linux 6.18.64 (Qubes OS 4.3), 17 idle guests, 80 rings.  Stock and
patched modules came from one tree and were swapped at run time, two
alternating runs each, five 60 s windows per run.  The first two had
guest boot I/O; mean (min-max) of the other six windows per module:

                               stock               patched
  wakeups/s per ring thread    9.621 (9.615-9.633) 0.020 (0.006-0.045)
  dom0 context switches/s      1938 (1865-2002)    546 (522-575)
  physical CPU idle entries/s  2892 (2737-3106)    1577 (1504-1639)

Over all ten windows per module, the first row reads 10.70 and 1.00.
It leaves out the new poll (10 wakeups/s by design).  Xen reports no
package C-states on this CPU, so I have no power figures.

Both modules also ran, once each: checksummed guest I/O, 10 attach and
detach cycles, an HVM guest with a stubdomain, an online resize and
parameter writes on 16 idle rings, memory pressure in dom0 and 100
reconnects.  All checksums matched; dom0 logged no warning or oops.

Patch 1: after a test frontend published an out-of-range index, "echo
freeze > /sys/power/state" with pm_test=3Dfreezer failed after 20 s on
the stock module (1 task refusing to freeze) and completed with patch
1 alone and with both.  A reproducer is available to the maintainers
on request.

Not tested: a real suspend (the server has no S3), lockdep, KASAN, any
run on mainline (only compiled there, W=3D1, x86-64; mainline's driver
has a barrier and a device reference that 6.18.64 lacks), 32-bit,
frontends other than Linux.

I can't add a Signed-off-by to these: I'm an anonymous reporter, and the
kernel needs a known identity. If you find them useful, please take them
over under your own name.

The patches, their changelogs and the tests were written and run with
an AI coding assistant.

faycalbaklouti (2):
  xen-blkback: make the halted-ring wait freezable
  xen-blkback: don't wake up idle ring threads every 100 ms

 drivers/block/xen-blkback/blkback.c | 178 +++++++++++++++++++++++++---
 drivers/block/xen-blkback/common.h  |   9 ++
 drivers/block/xen-blkback/xenbus.c  | 117 ++++++++++++++++--
 3 files changed, 274 insertions(+), 30 deletions(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
--=20
2.43.0



