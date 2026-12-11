Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5508F606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=5OG3KBeW
Received: from list by lists.xenproject.org with outflank-mailman.1523214.1710120 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqtm-0006nq-Hs; Fri, 11 Dec 2026 03:02:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523214.1710120; Fri, 11 Dec 2026 03:02:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqtm-0006ni-Eh; Fri, 11 Dec 2026 03:02:18 +0000
Received: by outflank-mailman (input) for mailman id 1523214;
 Fri, 11 Dec 2026 03:02:17 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xbqtl-0006nc-4H
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 03:02:17 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqtk-00000007XSG-48NO;
 Fri, 11 Dec 2026 03:02:16 +0000
Received: from [158.140.56.121] (helo=[10.30.129.112])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqtk-0000000Btrt-3XY3;
 Fri, 11 Dec 2026 03:02:16 +0000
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
	bh=cXehXKq/PL06e1mXSu9k4Oep8bVqltaXYGg7EBXLdzM=; b=5OG3KBeWayGie4wQDlp6OkVSSt
	6W843V+TQeLrn/LbBMzEvgteot0HupRJiBA8Jfay2avhsR8+yhgdygF/+71fDnMXpSVrpK0+AmqLW
	9lBMcQe6LedS0aC8pLollfwY56QuKTNFcatIAT1nPVus9UTzsU10sN9RI61hIOBX/wGw=;
Message-ID: <b210e314-9b6e-4649-8d00-fccc97436a2e@xen.org>
Date: Thu, 10 Dec 2026 19:02:15 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: vITS: keep a partially initialized virtual ITS
 on the cleanup list
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261210181418.271810-1-mykola_kvach@epam.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261210181418.271810-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 10/12/2026 10:14, Mykola Kvach wrote:
> In vgic_v3_its_init_virtual(), domain creation can fail while mapping
> the ITS doorbell or flushing the IOTLB.

(Not a request for you)

I wish we were preventing mapping replacement during creation. They 
don't make sense and would avoid having to worry about potential 
failures while flushing the IOTLBs.

> Because the virtual ITS is
> only added to d->arch.vgic.vits_list at the end of the function,
> vgic_v3_its_free_domain() never frees struct virt_its on that error
> path

I agree this is a real problem. But I am not sure...

, and its MMIO handler has already been registered.

... this is a real problem. The ITS is not hotpluggable, so if you can't 
register it, then you can only destroy the domain.

Anyway, I am fine with the re-order. But I would like to ask the 
sentence to be reworded so we don't conflict real and theoretical problem.

> 
> Add the virtual ITS to d->arch.vgic.vits_list before the IOMMU
> doorbell setup so domain cleanup always frees it, and register the
> MMIO handler only after the setup succeeds.
> 
> Fixes: f9f6b22abf1d ("xen/arm: Map ITS doorbell register to IOMMU page tables")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

With a reworded commit message:

Reviewed-by: Julien Grall <julien@xen.org>

Cheers,

-- 
Julien Grall


