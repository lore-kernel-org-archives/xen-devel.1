Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22532606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=OeD4kJgk
Received: from list by lists.xenproject.org with outflank-mailman.1526848.1711860 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPxr-0000LZ-UZ; Sat, 12 Dec 2026 16:28:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526848.1711860; Sat, 12 Dec 2026 16:28:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPxr-0000LQ-Rv; Sat, 12 Dec 2026 16:28:51 +0000
Received: by outflank-mailman (input) for mailman id 1526848;
 Sat, 12 Dec 2026 16:28:50 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPxq-0000Hx-UG
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:28:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPxq-00871L-BP
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:28:50 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d75d8-e002-0a2a0a5209dd-0a2a450cdf12-42
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:28:50 +0100
Received: from [79.135.106.99] (helo=mail-10699.protonmail.ch)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d7642-f479-0a2a450c0019-4f876a635ad1-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:28:50 +0100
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
	s=protonmail2; t=1797092928; x=1797352128;
	bh=KW3BqXB6WLo8TrmhkQ8+exnrrhgWISgDgxmJJKkJHOA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=OeD4kJgkKHYKZB/Vwm+2zLRT7tMkxq+p/sAToR4KVZTlggnZAX5mi7qunZP0EaJ/K
	 N4rbxsBk5IgLjZ9HiCAkyhifc+kgxnGKo8LxDcZbYuzQAB74qeBw69Q5BCje6yvejR
	 xMkSA7chnsnWIL5EWTEc0GKJ9pJsAqXMXl41l1pcR36ovqNijBvTEat4jegOmqwFKU
	 8eDZuq5aXYme16NQ20uba6IzQ834JWwyz+o3RkbnJ4C96hgCgmBtXICH1lXzd5RH5n
	 D/s+QVuGgAudAx8M38CbYOftAKKI4sVCUBJFZ/CBv6Pzx2LqKfMHLJMjOsc4OK4UoO
	 92o09AoBnZdAg==
Date: Sat, 12 Dec 2026 08:18:25 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>, security@xenproject.org
Subject: Re: [RFC PATCH] tools/xenstored: charge queued watch events before scanning for duplicates
Message-ID: <179706349954.2832371.18017839594614428137@proton.me>
In-Reply-To: <179702201014.2145917.10148309666026579964@proton.me>
References: <179702201014.2145917.10148309666026579964@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: fa772784c0ea268e23dc1cfc4235711c93f9ecae
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d25034/1797092930-02EDAA5B-23CFE62C/0/0
X-purgate-type: clean
X-purgate-size: 818
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding security@ on Cc. I should have done that when I posted this.

The stall this patch fixes can be triggered by any unprivileged guest
with default quotas, and it blocks xenstored for every other domain while
it lasts. One XS_TRANSACTION_END took about 30 s in an earlier run of
our harness (real tools/xenstored code, -O2, staging). Going by Xen's
own triage rules, that may count as a security issue. It has been
public since this posting and in our audit repository, so there is
nothing left to embargo.
The code dates from commit b5c0bdb96d33 ("tools/xenstore: don't buffer
multiple identical watch events"), first released in 4.17.0.

The patch applies to current staging (fd1959f8f6f5) on its own and
builds there. It doesn't depend on any other patch from us.

Written with AI assistance.


