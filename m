Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B2C606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLKaeLnJ
Received: from list by lists.xenproject.org with outflank-mailman.1533383.1715270 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdbbh-0000OZ-SB; Tue, 15 Dec 2026 23:06:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533383.1715270; Tue, 15 Dec 2026 23:06:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdbbh-0000OS-Oo; Tue, 15 Dec 2026 23:06:53 +0000
Received: by outflank-mailman (input) for mailman id 1533383;
 Tue, 15 Dec 2026 23:06:51 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdbbf-0000OM-Te
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 23:06:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdbbf-00Gi4z-9I
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:06:51 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21c7b8-8faa-0a2a0a5109dd-0a2a450b864a-34
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:06:51 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21c809-b7e8-0a2a450b0019-aceafc1f8a42-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:06:51 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1E378438F8;
 Tue, 15 Dec 2026 23:06:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD57E1F00936;
 Tue, 15 Dec 2026 23:06:47 +0000 (UTC)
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
	s=k20260515; t=1797376009;
	bh=JPMMPSRpuKc8uX3vods+SbwnJJmzq2SMrioNFmjFj2w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=oLKaeLnJdyt4bH6HhynXW3TnrBq9cI0C1ZKFDrdpRFpJqHkUAhhGzrseqypTIoqSa
	 DIqX/nH3ad72cdWcy95BheJ+L0iHYAM+RZ1PBC5paDaQaVMPYSVzRInVzukd8i/fEl
	 zI47Fpwtiz2cb4upIfNkZZoxo9uozvOQDGDFUIIV/ylEg4BiJ8Kwvkaor9x1SlpsG5
	 /5qR6aasrUO6XsFBMJ2Dxrc7v8sfxK6+1Xiek6gwjnj3Nh/DD2C3D/Oaq2RcclYQfD
	 4NTUf/+1DfGC/T5i3nSoNsWR1r9Wa1BfHhpXQEbBGTFlnUL7JdKWnzWzIECO4z/Gq/
	 ziKiONpo1nL6w==
Date: Tue, 15 Dec 2026 15:06:46 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>
Subject: Re: [PATCH v2] xen/arm: its: avoid truncating BASER table sizes
In-Reply-To: <20261214234532.216831-1-mykola_kvach@epam.com>
Message-ID: <b4e3ca6d-444d-d79b-6648-ee21f7e1bddd@kernel.org>
References: <20261214234532.216831-1-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797376011-A92CC9EA-6D6AF90A/0/0
X-purgate-type: clean
X-purgate-size: 1141
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Mykola Kvach wrote:
> An ITS can advertise up to 32 DeviceID bits and entry sizes up to 32
> bytes. Storing the entry count and byte size in unsigned int can
> overflow before the 256-page GITS_BASER<n> cap is applied.
> 
> When the truncated table_size wraps to 0, only one page is allocated,
> but (table_size >> BASER_PAGE_BITS(pagesz)) - 1 evaluates to 0xffffffffU
> and sets bits [31:0] of GITS_BASER<n>, corrupting Size, Page_Size,
> Shareability, and Physical_Address[31:12].
> 
> Use unsigned long for nr_items and table_size, and a UL constant in
> min(). The Arm64-only ITS driver can then represent up to 2^32 entries
> of 32 bytes and round the size up to an ITS page before capping it at
> 256 pages. Also drop the now-redundant max() around table_size in the
> get_order_from_bytes() call, since nr_items and entry_size are non-zero
> and ROUNDUP() already guarantees at least one ITS page.
> 
> Fixes: 05238012b86d ("ARM: GICv3 ITS: allocate device and collection table")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

