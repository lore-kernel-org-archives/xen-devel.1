Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA08606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 03:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=fUmDEeZF
Received: from list by lists.xenproject.org with outflank-mailman.1525719.1711546 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcE1g-0000dK-RU; Sat, 12 Dec 2026 03:44:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525719.1711546; Sat, 12 Dec 2026 03:44:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcE1g-0000d9-M0; Sat, 12 Dec 2026 03:44:00 +0000
Received: by outflank-mailman (input) for mailman id 1525719;
 Sat, 12 Dec 2026 03:43:59 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xcE1f-0000cz-Bt
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 03:43:59 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xcE1f-00000009lY2-0HQk;
 Sat, 12 Dec 2026 03:43:59 +0000
Received: from [72.12.245.162] (helo=[172.20.1.33])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xcE1e-0000000Dk9b-3W2e;
 Sat, 12 Dec 2026 03:43:58 +0000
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
	bh=qRGZy7mTLM8epa3hISN/f9/OVfbVMSEkgdgI+1wNrDg=; b=fUmDEeZFu4bYVuqc8EnHTq019u
	HAqGwOr1M6xjjxKhhZPS5ifMojoL8mEWHQKmPQW8gqGnTioHwgXl0jw3bdgtsduil725CtTAxNqO1
	hfKQE4E9xNaHEOZOKthj0Qadmbqcdfedx8G9FghscEylkLLZaSSty5NS7FUyeELpk7wk=;
Message-ID: <f8a39e90-797d-4d9e-a486-b66fbe0feff1@xen.org>
Date: Fri, 11 Dec 2026 20:43:57 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/22] xen/arm: vsmmuv3: Add support for cmdqueue
 handling
To: Stefano Stabellini <sstabellini@kernel.org>,
 Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Rahul Singh <rahul.singh@arm.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com>
 <4c199306-a372-b083-c998-875f40805885@kernel.org>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <4c199306-a372-b083-c998-875f40805885@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

On 11/12/2026 18:25, Stefano Stabellini wrote:
> On Tue, 3 Nov 2026, Milan Djokic wrote:
>> From: Rahul Singh <rahul.singh@arm.com>
>>
>> Add support for virtual cmdqueue handling for guests
>>
>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> 
> arm_vsmmu_handle_cmds() should handle at most VSMMU_CMDQ_BUDGET (256)
> commands per call and leaves the rest in the queue. Otherwise one write
> to CMDQ_PROD could run up to 2^19 commands inside Xen. Reads of
> CMDQ_CONS should call arm_vsmmu_handle_cmds() too so that the queued
> commands still make progress. See below.

Can you explain how you came up with the budget? A lot of the commands 
will be forwarded to the physical SMMUs. From my experience, this can be 
quite expensive depending on how we emulate it (e.g. we may want to add 
a SYNC after each command). So preempting after 256 commands seems quite 
high to me. It might be better to preempt every 5 commands at most.

Also, even if the preemption is lower, a guest could in theory call 
CMQD_PROD in a loop. So I think we need to understand whether we also 
need to add a budget per pIOMMU. I am not asking to add it now, but I 
feel it is a bit premature to remove the TODO for preemption.

> 
> ---
> 
> xen/arm: vsmmuv3: Add support for cmdqueue handling
> 
> From: Rahul Singh <rahul.singh@arm.com>
> 
> Add support for virtual cmdqueue handling for guests

This commit message is very light. It could contain some details on the 
decision taken in this patch (see below).

> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> [stefano: handle at most VSMMU_CMDQ_BUDGET commands per trap and
>   continue on CMDQ_CONS reads, so a guest cannot keep a pCPU in Xen
>   for a whole command queue]
> Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> Link: https://lore.kernel.org/r/0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com
> ---
>   xen/drivers/passthrough/arm/vsmmu-v3.c | 136 +++++++++++++++++++++++++
>   1 file changed, 136 insertions(+)
> 
> diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
> index e471b3c44e68..d0ad8eebc711 100644
> --- a/xen/drivers/passthrough/arm/vsmmu-v3.c
> +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
> @@ -8,6 +8,7 @@
>    * This needs to be fully handled in the future.
>    */
>   
> +#include <xen/guest_access.h>
>   #include <xen/param.h>
>   #include <xen/sched.h>
>   #include <xen/domain-layout.h>
> @@ -57,6 +58,56 @@
>   #define SMMU_EVTQS          19
>   #define DWORDS_BYTES        8
>   
> +/*
> + * SMMUv3 command definitions
> + * Some commands are fully handled by the emulation layer, while others are
> + * currently treated as architectural no-ops because the required behavior
> + * is either implicitly guaranteed by Xen or not yet modeled explicitly.
> + *
> + * Emulation handled commands:
> + *
> + * - CMD_CFGI_STE
> + * - CMD_TLBI_NH_ASID
> + * - CMD_TLBI_NSNH_ALL
> + * - CMD_TLBI_NH_VA
 > + *> + * No-op/Implicitly handled commands:
> + *
> + * - CMD_SYNC
> + * - CMD_PREFETCH_CFG
> + * - CMD_CFGI_CD
> + * - CMD_CFGI_CD_ALL
> + * - CMD_CFGI_ALL

I think this would deserve a bit more explanation on why they are no-op. 
The comment could be a summary of the long version in the commit message.

Cheers,

-- 
Julien Grall


