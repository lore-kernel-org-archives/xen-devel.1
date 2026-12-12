Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BFB606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQRj4diN
Received: from list by lists.xenproject.org with outflank-mailman.1525401.1711430 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBL3-0003Io-GB; Sat, 12 Dec 2026 00:51:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525401.1711430; Sat, 12 Dec 2026 00:51:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBL3-0003Ih-Ct; Sat, 12 Dec 2026 00:51:49 +0000
Received: by outflank-mailman (input) for mailman id 1525401;
 Sat, 12 Dec 2026 00:51:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcBL2-0003HB-9R
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 00:51:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcBL1-00050f-LQ
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:51:47 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c98e7-bab6-0a2a0a5309dd-0a2a4504e34c-42
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:51:47 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c9aa2-b57f-0a2a45040019-ac6904fee6e0-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:51:47 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2D9836117F;
 Sat, 12 Dec 2026 00:51:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65C121F0156E;
 Sat, 12 Dec 2026 00:51:45 +0000 (UTC)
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
	s=k20260515; t=1797036705;
	bh=c5D9OEzflZRdYDiaMU1c+LRkMIYzVtX1vh/BljR5mQw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=lQRj4diN39zP2I9iR/qHO8BUwcuMtCQPCBywcTWSEN6ScS5BZmLSzhadr0OeRVfjG
	 IiwenzmoxQdGPWrexBweNoMScUKAvq47yPXnEOz+W2dG50Cl9QkyrY4tCQpD6axcus
	 66/aJdajIHlpase0n9KQku9AW6JmosIpg6Ksg22VkvtKtR4NAbe763Wwid3NLXBmUG
	 7nw6ZRqg0jwCJb5X7kdFdxSeqyzd5sP2wfes4Uziw8ZGE5XXu4NF5HJlIHLW+9shdZ
	 6p/n0IcPzDoF76lrq+gK+m74hjikNq+pQ+AdvG8ZBZLhSzGLQi0+qTdqkkwisOsTEU
	 t7QMeepWD6Xyw==
Date: Fri, 11 Dec 2026 16:51:44 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, Anthony PERARD <anthony.perard@vates.tech>
Subject: Re: [PATCH 4/6] tools/fuzz: add a harness for PDX compression
In-Reply-To: <20261211134732.68134-5-roger.pau@amd.com>
Message-ID: <89738da3-9bdf-c3b2-3925-5a288e5fa1b5@kernel.org>
References: <20261211134732.68134-1-roger.pau@amd.com> <20261211134732.68134-5-roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1471465879-1797036705=:3321280"
X-purgate-ID: tlsNG-ebf023/1797036707-532CCB50-98C61BC1/0/0
X-purgate-type: clean
X-purgate-size: 1821
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1471465879-1797036705=:3321280
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Fri, 11 Dec 2026, Roger Pau Monne wrote:
> PDX compression is set up at boot from the memory map of the machine.  A
> wrong translation between a page frame and its PDX would make Xen use
> the wrong entry of the frame table or the wrong page of the direct map.
> tools/tests/pdx tests the first and the last page frame of each region of
> a few memory maps.
> 
> Add a fuzzing harness that takes the memory map from its input: up to 20
> regions in any order, overlapping or not, and the address that
> compression starts from.  It registers the regions and sets compression
> up as the x86 and Arm code does.  Then, for page frames inside the
> regions, it checks that a region which was registered can use the
> compression, that a region stays in one piece, that no page frame moves
> up, that no two page frames get the same PDX, that each translation can
> be undone, and that the direct map uses the same compression.
> 
> As the unit test, the harness includes pdx.c and is built once for each
> compression scheme, on harness.h of the unit test.  The messages of
> pdx.c are compiled out, because a fuzzing harness should not write.
> 
> In a 32-bit build the page frames stay below 2^28, which is what the 40
> bits of an Arm32 physical address allow, and the translations of the
> direct map are not checked: they give an unsigned long, and only 64-bit
> Xen uses them.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>

same quoted headers issue again

--8323329-1471465879-1797036705=:3321280--

