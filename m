Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F4A606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 17:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BM/pIuOd
Received: from list by lists.xenproject.org with outflank-mailman.1525939.1711917 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcRCG-0005v0-Nl; Sat, 12 Dec 2026 17:47:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525939.1711917; Sat, 12 Dec 2026 17:47:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcRCG-0005ut-K3; Sat, 12 Dec 2026 17:47:48 +0000
Received: by outflank-mailman (input) for mailman id 1525939;
 Sat, 12 Dec 2026 06:03:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <netdev-bot+sinfo@kernel.org>) id 1xcGCq-0005Fb-Sn
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 06:03:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcGCp-006YmM-Ie
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 07:03:39 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <netdev-bot+sinfo@kernel.org>)
 id 6b1ce39d-8faa-0a2a0a5109dd-0a2a4501b524-40
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 07:03:39 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <netdev-bot+sinfo@kernel.org>)
 id 6b1ce3ba-5bcc-0a2a45010019-ac6904feb1fc-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 07:03:39 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF0D5605E0;
 Sat, 12 Dec 2026 06:03:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 352E11F00936;
 Sat, 12 Dec 2026 06:03:37 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="From:To:Cc:Subject:Date:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055417;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BM/pIuOd7l+SjezDNCFR+6iS4ZY00QG4tnaILSzsZVMbFlJjULESZCcPVivu78zAH
	 sZ29mePoFhPAf0WnFx2Dx6nDuc+3pfMLU3YrdTK9+Ozv41xEm/8hd4c2+tP4bA57Ug
	 Yq2VKSnWhj6EmPjqVJg0Vfh16w/lOCYwaLbkTI4R0LsRepsazI5fhwnWamEfgo/VET
	 KnxZJCjcNei4kB29HzNh6WihVjImPzxZnBCdidgoCzSJRwdLgNTeK8+YzXOsNAFhg+
	 A35t44b5kwaO3/F7aIrPrnTcvw8VLj2c1XevQ1CF6Bs6uK6l7Gw0Pf6oX5p8ULgub9
	 +UMJN4FBSkT0w==
From: netdev-bot+sinfo@kernel.org
To: faycalbaklouti <uugzozefng@proton.me>
Cc: Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>,
 Juergen Gross <jgross@suse.com>, xen-devel@lists.xenproject.org,
 netdev@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-netback: bound frontend xdp-headroom and
 snapshot per-SKB RX headroom
Date: Sat, 12 Dec 2026 06:03:36 +0000
Message-ID: <179705541671.3307.6318156072338782197@kernel.org>
In-Reply-To: <179702565712.2219494.5777281738138446436@proton.me>
References: <179702565712.2219494.5777281738138446436@proton.me>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-purgate-ID: tlsNG-d62444/1797055419-BD6EE5FD-36C8F9FC/0/0
X-purgate-type: clean
X-purgate-size: 923
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

