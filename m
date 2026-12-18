Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55725606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ia37LCJj
Received: from list by lists.xenproject.org with outflank-mailman.1541209.1718533 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehrW-0003ke-V9; Fri, 18 Dec 2026 23:59:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541209.1718533; Fri, 18 Dec 2026 23:59:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehrW-0003kT-Qx; Fri, 18 Dec 2026 23:59:46 +0000
Received: by outflank-mailman (input) for mailman id 1541209;
 Fri, 18 Dec 2026 23:59:46 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xehrV-0003kH-V6
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:59:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehrV-00GKzf-C8
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:59:45 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c8b1-8faa-0a2a0a5109dd-0a2a4508aa42-32
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:59:45 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c8f0-f659-0a2a45080019-ac6904fea4aa-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:59:45 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0E8D761141;
 Fri, 18 Dec 2026 23:59:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0C851F000D9;
 Fri, 18 Dec 2026 23:59:42 +0000 (UTC)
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
	s=k20260515; t=1797638383;
	bh=OOeJakpRRN3Td3q0lC8PGZL6pe5/LHzETPZUwCCFE8U=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Ia37LCJjZnhWQJ79soTcl0icfG4taJnyem2VJyuvWx7UU50VuTqPUijMizqDQB0P8
	 1AWmBBm/DMm9EkD1rILDnWKJm+WhY0sqDor86YSXB90dw6rRgVAe7qtQChSvpVCmk8
	 +Cuu/gWXTDeyCFCY64x+m2yfMO9eFlcjjxsCc1xDFrJUGx7HFI8niKzqhl0AkeIi1t
	 a1AO5/saZie8phK976oNTfpbpm56boGeFuWIMFQCgWLwEON0JXndIRtsAquIdZJvIo
	 b3vk6amNNSgRe2dZwzv7tx5mMzaD6Kz5pg0V6xiJxEJ953zmhxXIPX3TxhC5+/B79f
	 CKvGW+UR9XV/Q==
Date: Fri, 18 Dec 2026 15:59:41 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v2 2/2] xen/arm: gic-v3: read the 64-bit DT redistributor
 stride
In-Reply-To: <20261218233308.336960-3-mykola_kvach@epam.com>
Message-ID: <c6ac1fe9-30dc-f57f-3821-8746992ea508@kernel.org>
References: <20261218233308.336960-1-mykola_kvach@epam.com> <20261218233308.336960-3-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797638385-DF6D687B-E5C98B49/0/0
X-purgate-type: clean
X-purgate-size: 920
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Mykola Kvach wrote:
> The GICv3 DT binding [1] encodes redistributor-stride as a 64-bit value in
> two 32-bit cells and requires it to be a multiple of 64 KiB. Reading it
> with dt_property_read_u32() only reads the upper cell, which yields zero
> on typical padded layouts so discovery falls back to the architectural
> frame spacing and can miss secondary CPUs.
> 
> Widen gicv3.rdist_stride to uint64_t, read the property with
> dt_property_read_u64(), reject strides that are not 64 KiB-aligned, and
> update the initialization log format accordingly.
> 
> [1] https://www.kernel.org/doc/Documentation/devicetree/bindings/interrupt-controller/arm,gic-v3.yaml
> 
> Fixes: bc183a0235e0 ("xen/arm: Add support for GIC v3")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> Reviewed-by: Julien Grall <julien@xen.org>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

