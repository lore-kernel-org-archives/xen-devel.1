Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D75606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmBkt4eA
Received: from list by lists.xenproject.org with outflank-mailman.1533457.1715352 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdch4-0008JD-Hb; Wed, 16 Dec 2026 00:16:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533457.1715352; Wed, 16 Dec 2026 00:16:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdch4-0008J5-EA; Wed, 16 Dec 2026 00:16:30 +0000
Received: by outflank-mailman (input) for mailman id 1533457;
 Wed, 16 Dec 2026 00:16:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdch3-0008Iz-1n
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:16:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdch2-00GpQv-6e
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:16:28 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d83c-e002-0a2a0a5209dd-0a2a450193de-32
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 01:16:28 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d85b-5bcc-0a2a45010019-ac6904fec322-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 01:16:28 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3610F60213;
 Wed, 16 Dec 2026 00:16:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3988D1F00936;
 Wed, 16 Dec 2026 00:16:24 +0000 (UTC)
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
	s=k20260515; t=1797380185;
	bh=zzcM1FwVPLSCQIdlUS5ldFgNAZBklYJaBExoPQ4Px9c=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=dmBkt4eA8E1bCW1c0ETdGTuEowOPYi8rs3lKmndKD24hVMKUTqGyyD1cA6e0kjc+5
	 jvR+gWRPVpkGQ/v/fbKhIYcM+Uml71PC40EjkL0nz9eLMjgAmMRsxn7tpPjlin9Ger
	 +E9yt2w8jGqLlRNjPe1zpq9emWmu5MEkslc58diL5LiL/Mg05gswAmM591JOVe50Wc
	 qr6JyQflIqoVL2svtDrh3JhQSIvHktnS6TSp+bJpiiMDDr6Wlz5+9m3b3REw6LEv3j
	 2whsMktlqq18WsWWalGAeCZyi+uRrOnea90Bn+7zns/LUGHNgHlXaEKbZNJh92E11r
	 aERqk29zw91iQ==
Date: Tue, 15 Dec 2026 16:16:23 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Kuan-Wei Chiu <visitorckw@gmail.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, michal.orzel@amd.com, jan@xenproject.org, 
    julien@xen.org, roger.pau@amd.com, sstabellini@kernel.org, 
    jserv@ccns.ncku.edu.tw, marscheng@google.com, eleanor15x@gmail.com
Subject: Re: [PATCH 0/5] xen/sort: sync with Linux
In-Reply-To: <20261214172708.1971765-1-visitorckw@gmail.com>
Message-ID: <255a4581-e525-96d7-aa94-ca660eef44ce@kernel.org>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797380188-4EB465FD-CC3B28B0/0/0
X-purgate-type: clean
X-purgate-size: 1251
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Kuan-Wei Chiu wrote:
> Sync Xen's sort() implementation with upstream Linux to pick up
> bottom-up heapsort, the double-pop and final element optimizations, and
> the comparison function documentation.
> 
> Build tested per patch on x86, arm64, arm32, and riscv64.
> 
> Below are comparison and swap counts sorting 10000 elements:
> 
>   pattern    old cmps   new cmps   delta   old swaps   new swaps   delta
>   random       235468     136712  -41.9%      124239      119219   -4.0%
>   sorted       244460     137425  -43.8%      131957      126872   -3.9%
>   reverse      226682     140687  -37.9%      116697      112047   -4.0%
> 
> On arm64 hardware with -O2, calling sort() out of line on 10000 random
> elements dropped from 7643.3 us to 6485.7 us, a 15.1% reduction.
> 
> George Spelvin (1):
>   xen/sort: use more efficient bottom-up heapsort variant
> 
> Kuan-Wei Chiu (4):
>   xen/sort: optimize heapsort for equal elements in sift-down path
>   xen/sort: optimize heapsort with double-pop variation
>   xen/sort: optimize heapsort for handling final 2 or 3 elements
>   xen/sort: clarify comparison function requirements in sort()

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

