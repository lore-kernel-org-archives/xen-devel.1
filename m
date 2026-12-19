Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65449606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=FnXtLlYq
Received: from list by lists.xenproject.org with outflank-mailman.1542406.1718708 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xf26K-0001Nr-NV; Sat, 19 Dec 2026 21:36:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1542406.1718708; Sat, 19 Dec 2026 21:36:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xf26K-0001Nk-Ky; Sat, 19 Dec 2026 21:36:24 +0000
Received: by outflank-mailman (input) for mailman id 1542406;
 Sat, 19 Dec 2026 21:36:23 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xf26J-0001Nd-6o
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 21:36:23 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xf26I-00000008Zsf-1iYA;
 Sat, 19 Dec 2026 21:36:22 +0000
Received: from 2a01cb08929da0000dfe569e36e0b2a7.ipv6.abo.wanadoo.fr
 ([2a01:cb08:929d:a000:dfe:569e:36e0:b2a7])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xf26I-00000007Tqe-0X0z;
 Sat, 19 Dec 2026 21:36:22 +0000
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
	bh=e6sywkfivpKPIH+f9ctRlrpw01LuSSpic77MeMhe9pE=; b=FnXtLlYq7ZYpB5mAtw/A2e3+WK
	auqWKNWW5eUPMgwaMC4MKM2Lxs5B/d0pPnL/USVMzZdjBvtPHDpSrcug1xu81UNpMjj9zo5A99/ZT
	tcku3ekAX47k3K14RBgKbSCO6zHoTYyTiWQexThX5JvH020vI09WA+PejjJfKaixXBYU=;
Message-ID: <a0cb31be-4f07-4b9f-9732-b9341567972d@xen.org>
Date: Sat, 19 Dec 2026 22:36:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/22] xen/arm: vsmmuv3: Add support for cmdqueue
 handling
To: Milan Djokic <milan_djokic@epam.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Michal Orzel <michal.orzel@arm.com>, Mykola Kvach <mykola_kvach@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Rahul Singh <rahul.singh@arm.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com>
 <4c199306-a372-b083-c998-875f40805885@kernel.org>
 <f8a39e90-797d-4d9e-a486-b66fbe0feff1@xen.org>
 <ffc5e67f-0795-710b-e807-c4b2958411ca@kernel.org>
 <68e69f5b-f9b0-4867-8bc6-297c9ce7e254@xen.org>
 <87c59e6d-071e-47fa-86b7-4437b4a08eff@epam.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <87c59e6d-071e-47fa-86b7-4437b4a08eff@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(+ Mykola)

Hi Milan,

On 19/12/2026 17:36, Milan Djokic wrote:
> Hi Julien, Stefano,
> 
> On 12/15/26 05:43, Julien Grall wrote:
>> Hi Stefano,
>>
>> On 13/12/2026 17:19, Stefano Stabellini wrote:
>>> On Fri, 11 Dec 2026, Julien Grall wrote:
>>>> Hi Stefano,
>>>>
>>>> On 11/12/2026 18:25, Stefano Stabellini wrote:
>>>>> On Tue, 3 Nov 2026, Milan Djokic wrote:
>>>>>> From: Rahul Singh <rahul.singh@arm.com>
>>>>>>
>>>>>> Add support for virtual cmdqueue handling for guests
>>>>>>
>>>>>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>>>>>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>>>>>
>>>>> arm_vsmmu_handle_cmds() should handle at most VSMMU_CMDQ_BUDGET (256)
>>>>> commands per call and leaves the rest in the queue. Otherwise one 
>>>>> write
>>>>> to CMDQ_PROD could run up to 2^19 commands inside Xen. Reads of
>>>>> CMDQ_CONS should call arm_vsmmu_handle_cmds() too so that the queued
>>>>> commands still make progress. See below.
>>>>
>>>> Can you explain how you came up with the budget? A lot of the 
>>>> commands will be
>>>> forwarded to the physical SMMUs. From my experience, this can be quite
>>>> expensive depending on how we emulate it (e.g. we may want to add a 
>>>> SYNC after
>>>> each command). So preempting after 256 commands seems quite high to 
>>>> me. It
>>>> might be better to preempt every 5 commands at most.
>>>
>>> Yes we can change the value. While reviewing, I have been running tests
>>> on QEMU and managed to reproduce the issue I described above. The budget
>>> fixes the issue but I have no frame of reference on real hardware and I
>>> think you are right that it might be expensive. I am happy to go lower,
>>> e.g. your 5.
>>
>> Thanks! While reviewing the vGIC ITS command queue patch from Mykola
>> [1], it made me wonder why we need to keep the command process in both
>> PROD and CONS? Wouldn't it be enough in just the CONS branch?
>>
> 
> Are we safe relying exclusively on ``CMDQ_CONS`` reads to trigger 
> command processing? Arm IHI 0070 H.a, Section 4.1.2 describes the 
> expected guest behavior when checking queue availability, but it does 
> not guarantee that the guest will read ``CMDQ_CONS`` after updating 
> ``CMDQ_PROD``.

Thanks for the pointers. I think the command completion is described in 
4.1.4. You are right that there are other way to expecte the completion. 
For instance, CMD_SYNC can take a MSI doorbell so the OS doesn't have to 
poll. Looking at the implementation in this series, CMD_SYNC is a NOP.

For the SMMU, without the MSI support, I don't see how an OS can 
sensibly know when a command has completed without reading CMDQ_CONS. Do 
you have any pointer?

For the vGICv3 ITS, you could in theory wait for an interrupt. So I 
would agree we can't use the CMDQ_CONS approach.

> 
> My initial thought was to keep command processing triggered by 
> ``CMDQ_PROD`` writes and introduce deferred processing through a tasklet 
> once the current processing budget is exhausted. I was planning to 
> address this in a follow-up patch series, as outlined in the design and 
> cover letter.

Tasklets would be an option but it is tricky to use them in this 
context. From my understanding, they will run until completion. So if 
you need preemption, then you will need to set a timer and create a new 
one when the timer fires. We would also want to ensure the tasklet 
follows the vCPU so it doesn't take time from other domain.

Another option to consider is to add code in check_for_vcpu_work() for 
handling the command queue. This would still block a vCPU (not Xen) but 
I am not sure why a normal OS would queue a lot of command. So this 
might another acceptable option.

Cheers,

-- 
Julien Grall


