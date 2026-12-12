Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0671606A32E
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtqMAHIA
Received: from list by lists.xenproject.org with outflank-mailman.1525354.1711375 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcAxG-0002pL-B2; Sat, 12 Dec 2026 00:27:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525354.1711375; Sat, 12 Dec 2026 00:27:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcAxG-0002pD-7o; Sat, 12 Dec 2026 00:27:14 +0000
Received: by outflank-mailman (input) for mailman id 1525354;
 Sat, 12 Dec 2026 00:27:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcAxE-0002ou-GY
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 00:27:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcAxD-0088eq-Tf
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:27:11 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c94ae-bab6-0a2a0a5309dd-0a2a4502bda6-6
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:27:11 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c94de-4900-0a2a45020019-ac6904feba36-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:27:11 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 21AFC60DE4;
 Sat, 12 Dec 2026 00:27:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E95F11F00936;
 Sat, 12 Dec 2026 00:27:08 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035229;
	bh=rGZEjJ6YKM3W1TGk7rqnZiT/FVW8HW2gfw4l8L1KSMA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=DtqMAHIAbvA1YoP0FCWAs/xTpVZt+BKXWPsacnJXiqIcsn5Tq9fzbUjApgmsTKqE9
	 Fo2Q7XxU7+CpiDZB8LRKrPO9uQmBxgM95elqcOCt5vfYcc0eoeiCyu+7Pzd2e5efXV
	 syBs92IxdrCjrWtZz1Y6XaZY0H8liLH+lNnAlXcEvSLs1a3XyL+aIN3buABy6lLOKj
	 ibVlpBQcGEUprRBKvZl3VxWDQuV8G8dg2Gh1kW1EdfWpRZm/o1eyfQ0cdZNXkugq+5
	 BR7Zm+Z/otcIMBgx1V7+yj8K7WViVpl5o4L+VEs/8E5OGv14WAiG4eAHcc3nIW9cxX
	 GUikU5396n5ug==
Date: Fri, 11 Dec 2026 16:27:08 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, Jan Beulich <jbeulich@suse.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Teddy Astie <teddy.astie@vates.tech>, 
    Anthony PERARD <anthony.perard@vates.tech>
Subject: Re: [PATCH 1/6] x86emul: move two definitions that the decoder uses
 to util.c
In-Reply-To: <20261211134732.68134-2-roger.pau@amd.com>
Message-ID: <927503a6-2fa3-95f0-7540-59159ba4a5e9@kernel.org>
References: <20261211134732.68134-1-roger.pau@amd.com> <20261211134732.68134-2-roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-975978544-1797035229=:3321280"
X-purgate-ID: tlsNG-720697/1797035231-32B976C6-0C306458/0/0
X-purgate-type: clean
X-purgate-size: 1165
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-975978544-1797035229=:3321280
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Fri, 11 Dec 2026, Roger Pau Monne wrote:
> decode.c and util.c make up the instruction decoder: x86_decode_insn()
> and the x86_insn_*() helpers.  Together they use two things that are
> defined in x86_emulate.c: the table cpu_user_regs_gpr_offsets[], which
> decode_gpr() indexes, and x86emul_unhandleable_rw(), the read hook that
> x86_decode_insn() installs.
> 
> Move both to util.c, so that the decoder can be linked without the
> emulator proper.  A fuzzing harness for the decoder that is built for a
> host other than x86 cannot build x86_emulate.c, which executes
> instructions on the host.
> 
> The emulator's fuzzing harness did not link util.o so far, and has to
> now.
> 
> No functional change.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

--8323329-975978544-1797035229=:3321280--

