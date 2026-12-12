Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B096606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 06:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=dv9YFIJk
Received: from list by lists.xenproject.org with outflank-mailman.1525941.1711644 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcGFw-0005Ni-0N; Sat, 12 Dec 2026 06:06:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525941.1711644; Sat, 12 Dec 2026 06:06:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcGFv-0005Nb-Tt; Sat, 12 Dec 2026 06:06:51 +0000
Received: by outflank-mailman (input) for mailman id 1525941;
 Sat, 12 Dec 2026 06:06:50 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcGFu-0005MQ-Aw
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 06:06:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcGFt-008rZ5-HQ
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 07:06:49 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1ce477-8faa-0a2a0a5109dd-0a2a450bd42e-2
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 07:06:49 +0100
Received: from [79.135.106.101] (helo=mail-106101.protonmail.ch)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1ce479-b7e8-0a2a450b0019-4f876a652a3d-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 07:06:49 +0100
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
	s=protonmail2; t=1797055608; x=1797314808;
	bh=rahzy9YXRHK9mfRER+8MtCDcdoC+B1874jpJWtJSE8Q=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dv9YFIJkRFJGbTrvbYpfTgy7Fmobb89yk8Yf/7BRxbSA8hhdgJJDPJOtTfm4CVViR
	 xstZt1uaFPo2t7I1hfskfJvNDU2XvIuAaTjRGQEKULLDm0aqnJ7uuuqOriMNP0xrFj
	 sggNEH/drEIwBs7f/Waj4nO7AA2cuibUnKKLJl0FRGYhnbSw1015JrzFRcu0bpcLI2
	 Pw22Tyc+8bTF3MQgfbf9/vcgbUQDlArjQLwJSKPJ7GfvL7s3W5Vu9mtSRUgJiJ21Nh
	 GesY7v6P6cgF9uwZInZ+hcB2qX3yYSqxd6OMmpStButjfitfPv0bhAQJRPJ3nMaeHl
	 xfNhrkoR2CCRQ==
Date: Sat, 12 Dec 2026 06:06:42 +0000
To: netdev-bot+sinfo@kernel.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>, Juergen Gross <jgross@suse.com>, xen-devel@lists.xenproject.org, netdev@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-netback: bound frontend xdp-headroom and snapshot per-SKB RX headroom
Message-ID: <179705559329.2698305.13793904024539925263@proton.me>
In-Reply-To: <179705541671.3307.6318156072338782197@kernel.org>
References: <179702565712.2219494.5777281738138446436@proton.me> <179705541671.3307.6318156072338782197@kernel.org>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 5d5971b63ce33c321516cb521be362c16b038b3e
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1797055609-1B8D19EA-CA46FC7C/0/0
X-purgate-type: clean
X-purgate-size: 920
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Adding the missing discovery and testing details for this 2-patch RFC serie=
s:

- How it was discovered: found by AI-assisted code audit and manual
  inspection of drivers/net/xen-netback/.

- Trigger / testing status: these two patches were not triggered on a
  live booted Xen host/guest kernel. The underlying logic defects
  (unbounded/racy frontend xdp-headroom in rx.c/xenbus.c and Toeplitz
  hash cache/reset handling in hash.c/interface.c) were reproduced in a
  userspace ASan/UBSan test harness, and the patches were compile-tested
  against Linux 7.3.7 with:
  make M=3Ddrivers/net/xen-netback/ KCFLAGS=3D"-Werror" xen-netback.o

Note also that these were sent as anonymous RFC patches without
Signed-off-by (I contribute anonymously and the kernel DCO requires a
known identity); if they look useful, please feel free to adopt them
under your own name.

Thanks,
faycalbaklouti


