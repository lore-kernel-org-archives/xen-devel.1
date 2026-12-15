Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D725606A32C
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dt5qSo2V
Received: from list by lists.xenproject.org with outflank-mailman.1531150.1713706 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHOv-0000dG-PS; Tue, 15 Dec 2026 01:32:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531150.1713706; Tue, 15 Dec 2026 01:32:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHOv-0000d9-Mt; Tue, 15 Dec 2026 01:32:21 +0000
Received: by outflank-mailman (input) for mailman id 1531150;
 Tue, 15 Dec 2026 01:32:20 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHOu-0000cy-I9
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:32:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHOt-004NUB-V2
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:32:19 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209881-8faa-0a2a0a5109dd-0a2a4503ae62-32
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:32:19 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2098a2-fae8-0a2a45030019-ac6904febbc2-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:32:19 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5733C60E4E;
 Tue, 15 Dec 2026 01:32:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A52F11F00936;
 Tue, 15 Dec 2026 01:32:16 +0000 (UTC)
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
	s=k20260515; t=1797298338;
	bh=Wdv82EP9v5cIZJJjecJILcdBccOl56QQe7wJMeOT19Q=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=dt5qSo2V5wBVBQND3kD4swhj4gEb2uSioIN4H8U43cahhrmNDNmfcOL8bc2rpGVoz
	 NQz7UszmDc4hmHHAuVOoIRG24V2r5Whg5jrxT3AeMW/EBFpiYpfoIOi1gm72FwJ2y9
	 Adj1nTeMOpk2pyf7QpQcFCgtBDE/nvoGqvRoVZKs8zRI3nNl7+zybZgDoREZdnHmvR
	 jkRX6DxX+6FmY3oMYsRpOVAKjOZLit2mpG3f7z4yQd3zlktHLkWdGGk2FtLlr2UOOY
	 3n1k6IezjCSOHyGAEkg+401A5A67oJzbIjJtJbMQQY/0mdYwrCJCCfbDQOXmPpCw1K
	 wt1M7Y4hWFUMg==
Date: Mon, 14 Dec 2026 17:32:15 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
Subject: Re: [PATCH v4] arm/smmuv3: clean stream tables for non-coherent
 hardware
In-Reply-To: <878q1re5ms.fsf@epam.com>
Message-ID: <fcfe0c59-f6ad-9074-ce27-260162c0da38@kernel.org>
References: <20261207104523.100753-1-mykola_kvach@epam.com> <878q1re5ms.fsf@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-33051d/1797298339-6F0C94E9-B37320FD/0/0
X-purgate-type: clean
X-purgate-size: 1226
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Volodymyr Babchuk wrote:
> Hi Mykola,
> 
> Looks like I missed v4 and reviewed v3...
> 
> Mykola Kvach <Mykola_Kvach@epam.com> writes:
> 
> > Xen's dmam_alloc_coherent() returns cacheable memory. A non-coherent
> > SMMU cannot see writes that remain in the CPU cache.
> >
> > On Orange Pi 5 (RK3588S), NVMe initialization failed with C_BAD_STREAMID
> > for SID 0x4100 while the CPU saw a populated L1 descriptor.
> >
> > Clean new stream tables before use. Clean updated STE or L1 descriptor
> > data in arm_smmu_sync_ste_for_sid() before issuing CFGI_STE and CMD_SYNC.
> > Keep both sync points around the dst[0] update.
> >
> > Clean the L2 table before writing its L1 pointer, then clean the pointer.
> > Skip these cache operations on coherent SMMUs.
> >
> > See Arm IHI 0070G.b, sections 3.15 and 3.21.3.1.
> >
> > Fixes: 452ddbe3592b ("xen/arm: smmuv3: Add support for SMMUv3 driver")
> > Assisted-by: Codex:GPT-6.1
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > Reviewed-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
> 
> Reviewed-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>



