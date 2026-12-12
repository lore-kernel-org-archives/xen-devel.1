Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3D0606A31D
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=vqdwaocvw5bhvey24tpdal6lcm.protonmail2 header.b=NgSOMDrG
Received: from list by lists.xenproject.org with outflank-mailman.1526862.1711870 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPyN-00013h-7U; Sat, 12 Dec 2026 16:29:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526862.1711870; Sat, 12 Dec 2026 16:29:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPyN-00013Z-36; Sat, 12 Dec 2026 16:29:23 +0000
Received: by outflank-mailman (input) for mailman id 1526862;
 Sat, 12 Dec 2026 16:29:22 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPyM-00013I-6c
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:29:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPyL-006MXB-Jl
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:29:21 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d7661-bab6-0a2a0a5309dd-0a2a4501e6f8-4
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:29:21 +0100
Received: from [185.70.43.166] (helo=mail-43166.protonmail.ch)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d7649-5bcc-0a2a45010019-b9462ba6419f-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:28:57 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=vqdwaocvw5bhvey24tpdal6lcm.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=vqdwaocvw5bhvey24tpdal6lcm.protonmail2; t=1797092937;
	x=1797352137; bh=FOjeJO/j9/L7XRBCnOwKzolp92y8wh3GvmKovdTgXNY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=NgSOMDrG/geMNnEcI8BTaJaR6EcLNBoCic86+RaWAW5Yl6uKGEpcFWhRB41fKZ+V8
	 kI3dntkcRfjwkl7oreDoPTkOwySvV1V7pAplfj33SObuuBcfnuJsJM4VnHrVgPCizt
	 0YGBCBLiaszaimO64PFn/PpZJHPH1yKl8YQvrLRfynSk6ahyX7N+L27Ow0CBzPZFcn
	 0uMjRsJh2304JA2q/RcRq0dNmh1FX/OcLdZT4TODd0wqEhpvD376m7evJr3ra2wQ8T
	 pzph3PGxMwc/6KePIc5yXSbLM8AUz1vwDj8RKaoFoA81u1UY9ub5KSu5J2r6l95IC0
	 FbIvoKFrBc0Tg==
Date: Sat, 12 Dec 2026 08:18:33 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>, security@xenproject.org
Subject: Re: [RFC PATCH] tools/xenstored: add missing pad field to struct xs_state_watch_ext
Message-ID: <179706350778.2832444.2870362529386535794@proton.me>
In-Reply-To: <179702205200.2146249.12105238401246341791@proton.me>
References: <179702205200.2146249.12105238401246341791@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 7e94f512e106ce1f3c130d98aaf09320473476b2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d62444/1797092937-4FF485FD-861DEE94/0/0
X-purgate-type: clean
X-purgate-size: 911
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding security@ on Cc. I should have done that when I posted this.

Any guest can register a watch with a depth, because
XENSTORE_SERVER_FEATURE_WATCHDEPTH is in the default features. The next
live update of C xenstored then reads the watch record at the wrong
offset. Depending on two uninitialised bytes, xenstored either aborts
or restores watches with the wrong path and token. In an earlier run of
our harness, unpatched staging stopped with "FATAL: allocation error
for read watch". C xenstored live update is listed as supported. The
bug came with the XSA-514 fix, commit 6b30eca0e388, so it is in staging
and in 4.22.1 (1672ef1a5fd4 on stable-4.22). It has been public since
this posting, so there is nothing left to embargo.

The patch applies to current staging (fd1959f8f6f5) on its own and
builds there. It doesn't depend on any other patch from us.

Written with AI assistance.


