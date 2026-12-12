Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F5E606A680
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 08:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=iJ0xsmZE
Received: from list by lists.xenproject.org with outflank-mailman.1526093.1711653 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcIJS-0007fk-EK; Sat, 12 Dec 2026 08:18:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526093.1711653; Sat, 12 Dec 2026 08:18:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcIJS-0007fd-B5; Sat, 12 Dec 2026 08:18:38 +0000
Received: by outflank-mailman (input) for mailman id 1526093;
 Sat, 12 Dec 2026 08:18:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcIJP-0007fQ-Fo
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 08:18:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcIJO-000m91-Lv
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 09:18:34 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d0332-8faa-0a2a0a5109dd-0a2a4502d10a-18
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 09:18:34 +0100
Received: from [109.224.244.31] (helo=mail-24431.protonmail.ch)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d0359-4900-0a2a45020019-6de0f41fbbb1-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 09:18:34 +0100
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
	s=protonmail2; t=1797063513; x=1797322713;
	bh=V1CPOk4F7lT8+42iWnBkOQlNnmkzlJD97oR83jqwHhA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=iJ0xsmZEMkN/tJEWQ7EnYMOnE6QZwXyxwc+c/TlJQeeUBF4g8mFYy3c+g+iFranGH
	 e4iWvSts6P3ZnJroVRPhraIKhOJu1oG4APenefMBotlbshrnviP4PqLkOUCi8V6xsh
	 FWq/DbGYgoLJmO2xKPftRcb3Bbv0ALqz3O6yMQ6SyEigvmQz9+sSv3Xn0cQUOF4Ctg
	 sLZQt6hQ8BQcUemol7Rmr6wVeJS1pQnbhKySmgFyxau92OIhUx4Ld31CCGrhQ0MQid
	 UaKwwxYWzmlgNVgjURx6ZwOu0Z29hb78sf0rapqPhmcxGOr7qDqQJuUKUb/kbVmOtS
	 Rug83Ihs+XWpg==
Date: Sat, 12 Dec 2026 08:18:29 +0000
To: Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>, Juergen Gross <jgross@suse.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: xen-devel@lists.xenproject.org, netdev@vger.kernel.org, netdev-bot+sinfo@kernel.org
Subject: Re: [RFC PATCH 1/2] xen-netback: bound frontend xdp-headroom and snapshot per-SKB RX headroom
Message-ID: <179706350352.2832411.1599940989058904216@proton.me>
In-Reply-To: <179705559329.2698305.13793904024539925263@proton.me>
References: <179702565712.2219494.5777281738138446436@proton.me> <179705541671.3307.6318156072338782197@kernel.org> <179705559329.2698305.13793904024539925263@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 45519ea20bd965b088ab4f9ebe95da46ffbe7a90
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1797063514-F87266C6-CBE56D1B/0/0
X-purgate-type: clean
X-purgate-size: 1635
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Correction to my reply above. I checked it against the 7.3.7 source,
and it overstated what was shown. Both commit messages also have
errors.

The userspace harness I mentioned is a standalone model of this code,
not the driver source. It replaces the grant copies with memcpy into
fixed buffers and leaves out checks the driver already has. None of
the out-of-bounds reports it produced can happen in the real driver:
Xen rejects a grant copy that crosses the end of the page with
GNTST_bad_copy_arg, the hash tag length is bounded by the callers,
and the mapping index is hash % size with size <=3D 128.

1/2: the frontend xdp-headroom is not unbounded.
read_xenbus_frontend_xdp() clamps it to XEN_NETIF_MAX_XDP_HEADROOM
(0x7fff), which is still larger than XEN_PAGE_SIZE. What the patch
actually changes is a lower cap, counting the headroom and the XDP
extra slot in xenvif_update_needed_slots() (which ignores both today),
and reading vif->xdp_headroom once per skb instead of several times.

2/2: the tag length and hash_cache_size =3D=3D 0 items are not reachable
from a frontend. The callers bound the length, and the zero case only
happens if an admin changes the module parameter at runtime. The part
that stands is that the hash configuration (alg, flags, key, mapping)
survives a disconnect: xenvif_deinit_hash() only flushes the cache,
and it is skipped when the frontend had no control ring.

Nothing here was triggered on a running Xen system, and no
memory-safety or security impact was demonstrated. Please treat both
patches as untested cleanups. Sorry for the noise.

faycalbaklouti


