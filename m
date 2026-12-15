Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C739606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=JRBMX4+V
Received: from list by lists.xenproject.org with outflank-mailman.1531340.1713842 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdKNe-0003OV-DG; Tue, 15 Dec 2026 04:43:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531340.1713842; Tue, 15 Dec 2026 04:43:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdKNe-0003OO-9z; Tue, 15 Dec 2026 04:43:14 +0000
Received: by outflank-mailman (input) for mailman id 1531340;
 Tue, 15 Dec 2026 04:43:13 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xdKNd-0003OI-80
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 04:43:13 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xdKNd-0000000GP7b-0CkV;
 Tue, 15 Dec 2026 04:43:13 +0000
Received: from [199.36.244.205] (helo=[10.8.27.212])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xdKNc-0000000Fant-3TU7;
 Tue, 15 Dec 2026 04:43:12 +0000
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
	bh=Nq1FN4MFT4Fvs4ytDnfkR27PzEDy6we/87l8V7N1WFI=; b=JRBMX4+VCo/BNPsMqTL0ZrYZJq
	TfFoTafNrIGCkw8cXiGO+pn1sst08Qzy4fmyqgXjs+gcwIQALdgnHdYAcXnxFGX2Mt8hytAkDqqeZ
	UALHKnFCTwNb2KoPEijB9KIT0MWNwJbhaqliHqXfMQ7yPxLVnELGYGuFZv1MtzeynRw4=;
Message-ID: <68e69f5b-f9b0-4867-8bc6-297c9ce7e254@xen.org>
Date: Mon, 14 Dec 2026 20:43:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/22] xen/arm: vsmmuv3: Add support for cmdqueue
 handling
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Milan Djokic <milan_djokic@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Rahul Singh <rahul.singh@arm.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com>
 <4c199306-a372-b083-c998-875f40805885@kernel.org>
 <f8a39e90-797d-4d9e-a486-b66fbe0feff1@xen.org>
 <ffc5e67f-0795-710b-e807-c4b2958411ca@kernel.org>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <ffc5e67f-0795-710b-e807-c4b2958411ca@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

On 13/12/2026 17:19, Stefano Stabellini wrote:
> On Fri, 11 Dec 2026, Julien Grall wrote:
>> Hi Stefano,
>>
>> On 11/12/2026 18:25, Stefano Stabellini wrote:
>>> On Tue, 3 Nov 2026, Milan Djokic wrote:
>>>> From: Rahul Singh <rahul.singh@arm.com>
>>>>
>>>> Add support for virtual cmdqueue handling for guests
>>>>
>>>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>>>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>>>
>>> arm_vsmmu_handle_cmds() should handle at most VSMMU_CMDQ_BUDGET (256)
>>> commands per call and leaves the rest in the queue. Otherwise one write
>>> to CMDQ_PROD could run up to 2^19 commands inside Xen. Reads of
>>> CMDQ_CONS should call arm_vsmmu_handle_cmds() too so that the queued
>>> commands still make progress. See below.
>>
>> Can you explain how you came up with the budget? A lot of the commands will be
>> forwarded to the physical SMMUs. From my experience, this can be quite
>> expensive depending on how we emulate it (e.g. we may want to add a SYNC after
>> each command). So preempting after 256 commands seems quite high to me. It
>> might be better to preempt every 5 commands at most.
> 
> Yes we can change the value. While reviewing, I have been running tests
> on QEMU and managed to reproduce the issue I described above. The budget
> fixes the issue but I have no frame of reference on real hardware and I
> think you are right that it might be expensive. I am happy to go lower,
> e.g. your 5.

Thanks! While reviewing the vGIC ITS command queue patch from Mykola 
[1], it made me wonder why we need to keep the command process in both 
PROD and CONS? Wouldn't it be enough in just the CONS branch?

>> Also, even if the preemption is lower, a guest could in theory call CMQD_PROD
>> in a loop. So I think we need to understand whether we also need to add a
>> budget per pIOMMU. I am not asking to add it now, but I feel it is a bit
>> premature to remove the TODO for preemption.
> 
> Yes good idea. Milan, please keep the TODO somewhere.

There is one more thing we need to take care of. With the current logic, 
we are taking the lock for every read to CONS (or write to PROD). So 
worse case scenario is all the vCPUs doing the operations together. We 
could have enough commands so all the vCPUs (let say N) will have a 
batch to handle. This means that the last vCPU taking the lock may spend 
up N times the batch time.

I think we would want a fallback if the lock is taken and read 
smmu->cmdq.cons atomically (it would need to be written atomically as 
well).

Cheers,

[1] 
https://lore.kernel.org/xen-devel/1d7677bd-7261-4090-bf55-02f4b054d936@xen.org/T/#t


-- 
Julien Grall


