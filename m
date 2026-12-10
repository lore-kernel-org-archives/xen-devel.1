Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063EC606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=DwG6dQLe
Received: from list by lists.xenproject.org with outflank-mailman.1520830.1708414 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZFl-0001oF-8h; Thu, 10 Dec 2026 08:11:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520830.1708414; Thu, 10 Dec 2026 08:11:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZFl-0001o6-4z; Thu, 10 Dec 2026 08:11:49 +0000
Received: by outflank-mailman (input) for mailman id 1520830;
 Thu, 10 Dec 2026 07:43:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xbYoh-0004Ow-7b
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 07:43:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbYog-000HMc-KZ
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:43:50 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1a5836-2eae-0a2a0a5409dd-0a2a4502a38e-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:43:50 +0100
Received: from [109.224.244.24] (helo=mail-24424.protonmail.ch)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1a5836-4900-0a2a45020019-6de0f418e9a9-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:43:50 +0100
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
	s=protonmail2; t=1796888629; x=1797147829;
	bh=7wzIjh4DscaF0D5IJHDQCgGr0IV6uY7Mb4P/fBNMAFQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DwG6dQLeahalX7JeiB+FU0ObFvi0oQv0f+IC5LuL+Ich+FFfD14GYaSt0RHKhYMnT
	 1iVoixJmxqQsXreD8geYm6hjHSRBI847VvIeLZCLdoLLsIP8PNtrUs4q7mbfMgaBfm
	 TZpM2beVaLMkUlGK+gBCz3iXskOVKT2SHvb9ZgGhgLMLgMgDjW1Q0igiYZHYvV/Dea
	 j3k0Q0vhSPQvz+gCPotbkHut1Z+12QhHODbW/WmrAqXBoNZBwJQ0oQ7syNF73ez1W9
	 5h/yK2KCNM29F1Eu2Qm+enk2AL0OsrebgRpaaWrn0Dw6Pe7LdzqQ3Qfj4n9LtDt9My
	 jZ6icH1cVrFag==
Date: Thu, 10 Dec 2026 07:43:44 +0000
To: stable@vger.kernel.org
From: uugzozefng@proton.me
Cc: Juergen Gross <jgross@suse.com>, xen-devel@lists.xenproject.org
Subject: Stable backport request (XSA-544): d03e35d8317a and 9a4a429a9682 (xen/events & xen/blkback)
Message-ID: <179688860738.736059.16294977363918112958@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 34b79bb4c5a3cfb0660a45463f5114506d0e4603
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1796888630-3238B6C6-BDFD1B91/0/0
X-purgate-type: clean
X-purgate-size: 1259
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello stable team,

Please queue the following two mainline commits (Xen Security Advisory
XSA-544, merged into mainline via a05103f55401 on 9 December 2026
without Cc: stable tags) for the active supported stable trees:

1. Commit ID: d03e35d8317a1bf2d8c0878472c37fb0aa181307
   Subject:   xen/events: take xenbus device reference for events
   Fixes:     06f45fe96fcd ("xen/events: add per-xenbus device event statis=
tics and settings")
   Target stable trees: 7.3.y, 6.18.y, 6.12.y, 6.6.y, 6.1.y, 5.15.y, 5.10.y

2. Commit ID: 9a4a429a9682a019397fe138615ea4aa99c6203b
   Subject:   xen/blkback: avoid freeing xenbus-device before end of use
   Fixes:     814d04e7dfc4 ("xen-blkback: defer freeing blkif to avoid bloc=
king xenwatch")
   Target stable trees: 7.3.y, 6.18.y, 6.12.y, 6.6.y, 6.1.y, 5.15.y, 5.10.y

Why they should be applied:
Both commits fix guest-triggerable struct xenbus_device use-after-free
bugs in Linux Xen PV event handling and xen-blkback when a peer resets
its XenBus connection state to "0" while delayed events or block I/O
teardown are still in flight (https://xenbits.xenproject.org/xsa/advisory-5=
44.html).
Both commits are small (< 35 lines each) and self-contained.

Thank you,
faycalbaklouti


