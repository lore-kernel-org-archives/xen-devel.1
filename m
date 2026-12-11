Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9A9606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=G8FVHbAQ
Received: from list by lists.xenproject.org with outflank-mailman.1523140.1710055 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqIs-0006ay-Le; Fri, 11 Dec 2026 02:24:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523140.1710055; Fri, 11 Dec 2026 02:24:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqIs-0006ar-I8; Fri, 11 Dec 2026 02:24:10 +0000
Received: by outflank-mailman (input) for mailman id 1523140;
 Fri, 11 Dec 2026 02:24:09 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xbqIr-0006al-5x
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 02:24:09 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqIq-00000007WhM-3r8p;
 Fri, 11 Dec 2026 02:24:08 +0000
Received: from [158.140.56.121] (helo=[10.30.129.112])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqIq-0000000BCTi-3FOK;
 Fri, 11 Dec 2026 02:24:08 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=xen.org;
	s=20200302mail; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=/8ispNP+Q95iHSNDnOVj76/76jK8fjSKLqxl+4GO26U=; b=G8FVHbAQhKqFNwqGTrXVmMLQhQ
	0IDBlVV4OY9Ire6B9d4euR2o6BisvS/h4UCD9EKbv3Ua51PVaL6kBu0MJ/WpM+Nw3XUr+OPjNpMg8
	uk1BuO9f9+Pncp2Yno/YzCfDratlZkKFClv5DCrRHmK/L1GZ5BB4h9DAC/chbWBZWynE=;
Message-ID: <b119b6ae-03f7-48e4-9618-0341947d4601@xen.org>
Date: Thu, 10 Dec 2026 18:24:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] xen/arm: gic-v3: read the 64-bit DT redistributor
 stride
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261210211712.552861-1-mykola_kvach@epam.com>
 <20261210211712.552861-3-mykola_kvach@epam.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261210211712.552861-3-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 10/12/2026 13:17, Mykola Kvach wrote:
> The GICv3 DT binding encodes redistributor-stride as a 64-bit value in

Can you add a link to the device-tree binding? This would be easier for 
the reviewer and future reader to confirm the correctness of the patch.

> two 32-bit cells and requires it to be a multiple of 64 KiB. Reading it
> with dt_property_read_u32() only reads the upper cell, which yields zero
> on typical padded layouts so discovery falls back to the architectural
> frame spacing and can miss secondary CPUs.
> 
> Widen gicv3.rdist_stride to uint64_t, read the property with
> dt_property_read_u64(), reject strides that are not 64 KiB-aligned, and
> update the initialization log format accordingly.
> 
> Fixes: bc183a0235e0 ("xen/arm: Add support for GIC v3")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

With the change above:

Reviewed-by: Julien Grall <julien@xen.org>

Cheers,

-- 
Julien Grall


