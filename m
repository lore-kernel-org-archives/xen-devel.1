Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1040606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3Q7bbcB
Received: from list by lists.xenproject.org with outflank-mailman.1529178.1712161 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcvR7-0004d6-Ec; Mon, 14 Dec 2026 02:05:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529178.1712161; Mon, 14 Dec 2026 02:05:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcvR7-0004cv-A3; Mon, 14 Dec 2026 02:05:09 +0000
Received: by outflank-mailman (input) for mailman id 1529178;
 Mon, 14 Dec 2026 02:05:07 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcvR5-0004co-Ip
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 02:05:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcvR4-00CcyW-Na
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 03:05:06 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f4ecf-8faa-0a2a0a5109dd-0a2a4503c35e-2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 03:05:06 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f4ed1-fae8-0a2a45030019-ac6904fec5c4-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 03:05:06 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2776661387;
 Mon, 14 Dec 2026 02:05:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA081F00936;
 Mon, 14 Dec 2026 02:05:03 +0000 (UTC)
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
	s=k20260515; t=1797213904;
	bh=c1r/+g//3sgvWHTqgLtHwBSz5q6B0z1GjGOcGAlnCrM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=k3Q7bbcBcRP1Q8s6JFhFl03rmPpb3PImfn67vIjYzpFRJwZz9eksG1f/Qf4G7gjAh
	 8mtuAgG5oNl+kCuk90VUHJ1uhmHz9sbcNRE4GHkEehPbPcZi66Wf3K8IVOHoQfmKiF
	 Z2UyoQX3VO8QQW7CVl9nYX0cRZ8ICuWylCt/dJlObf5/ZQTg33uVmwX8wHX/jz6sRM
	 hpsoWTPM/9uDZGyB6LY1MfZfGXi+LkBFNZuGL3pYpohTGOmlAGwRF59dFZgQCwJeP/
	 sp3LVy8Yr+iaCaVPBI3pYqrW7lA9PHHzYcXMytiXy8sLmbnP4T+Y20qaO7+e4JzGBU
	 PEpZGiLUu0SXQ==
Date: Sun, 13 Dec 2026 18:05:02 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v5 15/22] arm/libxl: vsmmuv3: Emulated SMMUv3 device tree
 node in libxl
In-Reply-To: <4b4f2a9af32e1dd10ff8f21134b4be344ae61d83.1793726692.git.milan_djokic@epam.com>
Message-ID: <9d78a943-d007-f43a-489c-806b0188f12a@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <4b4f2a9af32e1dd10ff8f21134b4be344ae61d83.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-33051d/1797213906-6CADC4E9-12788119/0/0
X-purgate-type: clean
X-purgate-size: 534
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 3 Nov 2026, Milan Djokic wrote:
> From: Rahul Singh <rahul.singh@arm.com>
> 
> libxl will create an Emulated SMMUv3 device tree node in the device
> tree to enable the guest OS to discover the virtual SMMUv3 during guest
> boot.
> 
> Emulated SMMUv3 device tree node will only be created when
> "viommu=smmuv3" is set in xl domain configuration.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

