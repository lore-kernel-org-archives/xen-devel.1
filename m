Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEAC606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 01:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7EbCYkU
Received: from list by lists.xenproject.org with outflank-mailman.1529124.1712125 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcuRR-0002Fn-BR; Mon, 14 Dec 2026 01:01:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529124.1712125; Mon, 14 Dec 2026 01:01:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcuRR-0002El-76; Mon, 14 Dec 2026 01:01:25 +0000
Received: by outflank-mailman (input) for mailman id 1529124;
 Mon, 14 Dec 2026 01:01:24 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcuRQ-0001ei-0R
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 01:01:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcuRP-00FMKe-6g
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 02:01:23 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f3fa4-bab6-0a2a0a5309dd-0a2a450c85d0-30
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 02:01:23 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f3fe1-f479-0a2a450c0019-aceafc1fe11a-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 02:01:22 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CC0EF41927;
 Mon, 14 Dec 2026 01:01:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F9781F00936;
 Mon, 14 Dec 2026 01:01:19 +0000 (UTC)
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
	s=k20260515; t=1797210080;
	bh=iId5cPU3iSoFHiJoF4r5WAQ5jojYrL7rGHHeLXwS5lg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=X7EbCYkUAhRnm4kFmNB7soYCQjivY27uxPitE9RHTb3ONaJr48a7DU0akA5q1/NOQ
	 DmuC+pKNIkqAnPnv6CAdcQAn3BKnO41SMrlrIYPzk0oeFtZcnJOEnx8DE25TCwD4II
	 yCb4jSIHillEENRtNvhvmDXDrNSmynbjo/1+UG4fxaLmHBC4scTAkVn9PrKgFVb/Gg
	 zi3gidRGv3S7BmesXOLEHsBpuFj3hF3bOViyo/4I3cUpUA5fVZc7QbgYQP4vvZTNH2
	 x/OyV1RYkMOQL8ev8cWpJLxuc2RxdEHs/ILMysY7bZig5jXiUFG4nF0Rw4KMQ58NfD
	 9CkY6NdaiOKbQ==
Date: Sun, 13 Dec 2026 17:01:18 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v5 12/22] xen/arm: vsmmuv3: Add support for event queue
 and global error
In-Reply-To: <bbed62ef1ad451168223bcd05a9236696afca2d6.1793726692.git.milan_djokic@epam.com>
Message-ID: <f5433e44-0e1e-97a8-3b90-fa170dafafff@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <bbed62ef1ad451168223bcd05a9236696afca2d6.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797210083-50520A5B-86AEFD38/0/0
X-purgate-type: clean
X-purgate-size: 721
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 3 Nov 2026, Milan Djokic wrote:
> From: Rahul Singh <rahul.singh@arm.com>
> 
> Event queue is used to send the events to guest when there is an events/
> faults. Add support for event queue to send events to guest.
> 
> Global error in SMMUv3 hw will be updated in smmu_gerror and
> smmu_gerrorn register. Add support for global error registers to send
> global error to guest.
> 
> Add architectural error handling to the emulated command queue,
> updating the global error register and stopping command consumption
> on error.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

