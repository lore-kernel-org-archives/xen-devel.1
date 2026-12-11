Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58882606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=nOfWNLAJ
Received: from list by lists.xenproject.org with outflank-mailman.1523623.1710335 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxge-0005v0-Fm; Fri, 11 Dec 2026 10:17:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523623.1710335; Fri, 11 Dec 2026 10:17:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxge-0005ut-DF; Fri, 11 Dec 2026 10:17:12 +0000
Received: by outflank-mailman (input) for mailman id 1523623;
 Fri, 11 Dec 2026 10:17:10 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xbxgc-0005un-Qn
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:17:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbxgb-008jR1-WA
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 11:17:10 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1bcd97-e002-0a2a0a5209dd-0a2a4505e0dc-46
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 11:17:09 +0100
Received: from [109.224.244.28] (helo=mail-24428.protonmail.ch)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1bcda5-4cb1-0a2a45050019-6de0f41cce59-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 11:17:09 +0100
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
	s=protonmail2; t=1796984228; x=1797243428;
	bh=7ixlv9sny03TJI/1zDzTKl5QrkzCr8GibyUcFVWiEJc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nOfWNLAJ/XdToZgM02+O0oEavgJkD42JfU1qC4ODw9vqK3HQNO5Yno4LrPangb/l9
	 L1G/tkDWYLlL4Mtv83C42YY0eNAjx2mTxOIGtux+6Pxxg4iuYjimZSHxVPIXXNa2yo
	 OIm7a4PFonwlFPple6tmUto4OqmRUz/dAn2GE/X+0J45f8lDTWoA2N6MkgjFeI1IcN
	 0j+hwhycGcqh8KFq+HFby05QCoF0DU5j0MN8B/u8jmyKWl+ZAjKowI3yAnU+MHxF2M
	 iTyZTZKEr8BKyxTDiQCsMucNvPo7d4XJhOdDzBxPFbFHomFnBA4KTcRV5zKOxSuEXn
	 sMAgg6YYdCuaQ==
Date: Fri, 11 Dec 2026 09:47:02 +0000
To: =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Kosina <jikos@kernel.org>, xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-blkback: make the halted-ring wait freezable
Message-ID: <179698241464.1622666.104092949738764528@proton.me>
In-Reply-To: <axu6PdEqHoXHDX8a@Mac.lan>
References: <179697602708.1478284.7239849330416841768@proton.me> <179697602708.1478284.8174483922264450108@proton.me> <axu6PdEqHoXHDX8a@Mac.lan>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 83d31fe5825efa345fb3380edb222bb22767eaa6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1796984229-24D1E2A1-7EE55101/0/0
X-purgate-type: clean
X-purgate-size: 892
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 09:54:21AM +0100, Roger Pau Monn=C3=A9 wrote:
> I got no cover letter I'm afraid.  Regardless, I don't think we can
> take a patch without a SoB.

My mail provider keeps holding the cover letter back, sorry. Its main
point is the one you raise: I'm an anonymous reporter and can't give a
Signed-off-by, since the kernel needs a known identity. If the patches
look useful to someone, please take them over under your own name.

On bare metal with 80 idle rings, patch 2 cut wakeups per ring thread
from 9.6 to 0.02 per second, plus one 100 ms resize poll for the whole
backend. The full cover letter, with the tests and what wasn't tested,
is here:
https://github.com/faycalbaklouti/qubes-os-performance-review/blob/4dadb15b=
9baa/patches/platform-linux-xen-blkback-series-v3-0of2-cover-letter.txt

This mail was written with an AI coding assistant.


