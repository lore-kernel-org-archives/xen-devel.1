Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C91606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqwlmPEs
Received: from list by lists.xenproject.org with outflank-mailman.1533400.1715287 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdbqL-0004CI-2r; Tue, 15 Dec 2026 23:22:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533400.1715287; Tue, 15 Dec 2026 23:22:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdbqK-0004CB-W4; Tue, 15 Dec 2026 23:22:00 +0000
Received: by outflank-mailman (input) for mailman id 1533400;
 Tue, 15 Dec 2026 23:21:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdbqI-0004C5-Q7
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 23:21:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdbqI-001FW8-7F
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:21:58 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21cb62-bab6-0a2a0a5309dd-0a2a450c820e-40
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:21:58 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21cb94-f479-0a2a450c0019-aceafc1fe6f6-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:21:58 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EB80F4464B;
 Tue, 15 Dec 2026 23:21:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87D281F00936;
 Tue, 15 Dec 2026 23:21:54 +0000 (UTC)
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
	s=k20260515; t=1797376915;
	bh=2vbYM6PVx+uTad+uFxkXEu1V6c6YSrrY9k6vG6yICvo=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=BqwlmPEsWvz0koZ8nURGqpUloXbwUdVq+2pv1+8JuApSLXcSNn2Dqxkzypy/zY7Zb
	 x6IZTUa2qEiivw5C4oZHGsGEL1a1wV5THl8yoEaEjOOAppPvTkr5eod7HFmpIrtoMx
	 RGzIPtr3Y8+dIMnRgvigg84jXhT2GqDkHZc83PQQeqpF46Kb8L5tzecjIJNV2X4UhG
	 Rn39+Gn7ToV73ZFDZI73u05Lqk+7ll+ENqNXLrgab4HuCSE1VmQuLcEY5x1stSV+o4
	 /Bqoecr7YkQhpPIKaxT4wTLLpQiiGz+hz6tzipgW6B5u/PrO7kGRSlscMIrlw6Bztk
	 ZO8RL5/fnxO2w==
Date: Tue, 15 Dec 2026 15:21:53 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 1/2] xen/arm: smmuv3: Fix ioremap failure detection
In-Reply-To: <20261214145336.2173339-2-oleksandr_tyshchenko@epam.com>
Message-ID: <a396a4eb-84c6-e366-83c0-fe753eb3ed28@kernel.org>
References: <20261214145336.2173339-1-oleksandr_tyshchenko@epam.com> <20261214145336.2173339-2-oleksandr_tyshchenko@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797376918-03ED2A5B-E4191162/0/0
X-purgate-type: clean
X-purgate-size: 464
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Oleksandr Tyshchenko wrote:
> ioremap_nocache() returns NULL on failure, not an ERR_PTR, so the
> IS_ERR() checks in arm_smmu_device_probe() never trigger and probing
> continues with a NULL register base. Check for NULL instead.
> 
> Fixes: 452ddbe3592b ("xen/arm: smmuv3: Add support for SMMUv3 driver")
> Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

