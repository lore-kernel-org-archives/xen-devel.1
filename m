Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDC3606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeNXq4z8
Received: from list by lists.xenproject.org with outflank-mailman.1533432.1715331 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdcHc-0002FA-Oc; Tue, 15 Dec 2026 23:50:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533432.1715331; Tue, 15 Dec 2026 23:50:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdcHc-0002F3-M3; Tue, 15 Dec 2026 23:50:12 +0000
Received: by outflank-mailman (input) for mailman id 1533432;
 Tue, 15 Dec 2026 23:50:11 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdcHb-0002Ea-ED
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 23:50:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdcHa-00CNBG-RL
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:50:10 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d1f4-e002-0a2a0a5209dd-0a2a45029de0-26
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:50:10 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d231-4900-0a2a45020019-aceafc1fdd44-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:50:10 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0813D40F35;
 Tue, 15 Dec 2026 23:50:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4B91F00936;
 Tue, 15 Dec 2026 23:50:07 +0000 (UTC)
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
	s=k20260515; t=1797378608;
	bh=uqxepTdiNWrgA7tHGn3YUvsLOxwz0QcO3D8StZ23UjU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=WeNXq4z8930lVPcT1RwYU35yJ0rK/YC/JcCfVHn9frQ2bh5YO3F0lVgarwUE36bdO
	 F+ZQHoRJ9gYT4SqbeaPxATOboMmsRVRx80u3lyLOeCz6yUHywWZsckQu0s2rZzFlrG
	 dd80qvlwV+00UbxO09wGdJUUNPZnY5b9jPolTtN0WNeSUehnq3XCEo8YxKKHxWu5ME
	 NhnZh5wJIANRmNGlG+IzftpOIZKPI/0xEBcIY3HN0De1YvGb0NYnmmRcv7hHuXTi+5
	 DspuTNZvWAe4W0UGXN9Rtepzkliw+RRcM3/5AkZ4YCJKwy9W+cfVZpcdu6OhwUGCxP
	 ZcEXB9Kn1X5Bg==
Date: Tue, 15 Dec 2026 15:50:06 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Kuan-Wei Chiu <visitorckw@gmail.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, michal.orzel@amd.com, jan@xenproject.org, 
    julien@xen.org, roger.pau@amd.com, sstabellini@kernel.org, 
    jserv@ccns.ncku.edu.tw, marscheng@google.com, eleanor15x@gmail.com
Subject: Re: [PATCH 3/4] lib/list-sort: clarify comparison function requirements
 in list_sort()
In-Reply-To: <20261214165937.1940511-4-visitorckw@gmail.com>
Message-ID: <a129b138-0012-e9b4-652e-99919431ebca@kernel.org>
References: <20261214165937.1940511-1-visitorckw@gmail.com> <20261214165937.1940511-4-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797378610-F932C6C6-8F351A94/0/0
X-purgate-type: clean
X-purgate-size: 1539
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Kuan-Wei Chiu wrote:
> Add a detailed explanation in the list_sort() kernel doc comment
> specifying that the comparison function must satisfy antisymmetry and
> transitivity.  These properties are essential for the sorting algorithm to
> produce correct results.
> 
> Issues have arisen in the past [1][2][3][4] where comparison functions
> violated the transitivity property, causing sorting algorithms to fail to
> correctly order elements.  While these requirements may seem
> straightforward, they are commonly misunderstood or overlooked, leading to
> bugs.  Highlighting these properties in the documentation will help
> prevent such mistakes in the future.
> 
> Link: https://lore.kernel.org/lkml/20240701205639.117194-1-visitorckw@gmail.com [1]
> Link: https://lore.kernel.org/lkml/20241203202228.1274403-1-visitorckw@gmail.com [2]
> Link: https://lore.kernel.org/lkml/20241209134226.1939163-1-visitorckw@gmail.com [3]
> Link: https://lore.kernel.org/lkml/20241209145728.1975311-1-visitorckw@gmail.com [4]
> Link: https://lkml.kernel.org/r/20250106170104.3137845-3-visitorckw@gmail.com
> Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
> Cc: Ching-Chun (Jim) Huang <jserv@ccns.ncku.edu.tw>
> Cc: <chuang@cs.nycu.edu.tw>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git e420460ba443
> Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

