Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B954C606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=z2UplzhG
Received: from list by lists.xenproject.org with outflank-mailman.1536817.1716660 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe8Ce-0005Tb-JS; Thu, 17 Dec 2026 09:55:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536817.1716660; Thu, 17 Dec 2026 09:55:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe8Ce-0005TU-Gh; Thu, 17 Dec 2026 09:55:12 +0000
Received: by outflank-mailman (input) for mailman id 1536817;
 Thu, 17 Dec 2026 09:55:11 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xe8Cd-0005TK-QQ
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 09:55:11 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xe8Cc-00000003NU7-32or;
 Thu, 17 Dec 2026 09:55:10 +0000
Received: from gw1.octic.net ([88.97.20.152] helo=[10.0.1.142])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xe8Cc-000000012a4-1i1f;
 Thu, 17 Dec 2026 09:55:10 +0000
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
	bh=azxaKh0iWYzW84QLFE58g9CjZsYoiY/3VXmF3w0BddA=; b=z2UplzhGTJU8guVjPPx29Eszau
	SVXxHr4VATjl7RTerpjvIZlpQaqjpHGhFIyf0rZsO3t+rVLipblOGpPsufoU0sMrzqQYgFbT6xz5K
	xIDj647jt/CTsdRTfyP218mxZNIIQbUGzmdzbn0BpufB1A7L+ZX9YFcFKvt8gDaqPEdg=;
Message-ID: <f756bde1-8d4a-45fd-9b8b-3561ffd6cbbb@xen.org>
Date: Thu, 17 Dec 2026 09:55:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XEN][PATCH v8 1/3] xen/memory: add
 XENMEM_remove_from_physmap_batch
To: Haseeb Ashraf <haseebashraf091@gmail.com>, xen-devel@lists.xenproject.org
Cc: haseeb.ashraf@siemens.com, sstabellini@kernel.org,
 bertrand.marquis@arm.com, michal.orzel@amd.com, Volodymyr_Babchuk@epam.com,
 andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com,
 roger@xenproject.org, oleksii.kurochko@gmail.com,
 community.manager@xenproject.org, dpsmith@apertussolutions.com
References: <cover.1797310505.git.haseeb.ashraf@siemens.com>
 <20261217075036.173978-1-haseebashraf091@gmail.com>
 <20261217075036.173978-2-haseebashraf091@gmail.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261217075036.173978-2-haseebashraf091@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Haseeb,

On 16/12/2026 23:50, Haseeb Ashraf wrote:
> +    /*
> +     * With range operations, invalidate with one call the range from the
> +     * lowest to the highest GFN that may have changed, which are those that
> +     * had a page. The GFNs in between are invalidated too, which is
> +     * harmless. The range helper selects the method: range TLBI, or a

I agree this is harmless, but this is potentially quite expensive if we 
have GFNs that are not contiguous. Let say we have GFN 0 and GFN 
0xFFFFF. How will the operation work in nested environment? Will this 
requires the L0 hypervisor to walk every GFNs?

Could this actually become more expensive than two single 
XENMEM_remove_from_physmap? If so, it is a bit unclear how a user would 
know which hypercall to choose...

Cheers,
-- 
Julien Grall


