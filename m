Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063F3606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=s+8REGAI
Received: from list by lists.xenproject.org with outflank-mailman.1531326.1713832 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdK43-0000Cv-Rk; Tue, 15 Dec 2026 04:22:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531326.1713832; Tue, 15 Dec 2026 04:22:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdK43-0000Co-Ob; Tue, 15 Dec 2026 04:22:59 +0000
Received: by outflank-mailman (input) for mailman id 1531326;
 Tue, 15 Dec 2026 04:22:58 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xdK42-0000Ci-Kn
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 04:22:58 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xdK42-0000000GOct-1r2Y;
 Tue, 15 Dec 2026 04:22:58 +0000
Received: from [199.36.244.205] (helo=[10.8.27.212])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xdK42-0000000F1pr-1EyM;
 Tue, 15 Dec 2026 04:22:58 +0000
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
	bh=8zi0ZT0zGhEV8kFldqexsDdBAmvVQwAG1FigjBTv7F4=; b=s+8REGAIX/0d8QC+L7iBNhvzWL
	voLHFCA9R0Sx7jh1UQkLviCFdo5tk3dEH5NnCWYLj3aH7qqU9fRU5ZBtjD6KYmhhYv9kvC/nDHXgF
	0M3ridn7xIXYFSihqtwhd1b5UjYW6ZzslCaosvjY9QdpvF5c/v4XfPqm7GAoEmmv3kC8=;
Message-ID: <1d7677bd-7261-4090-bf55-02f4b054d936@xen.org>
Date: Mon, 14 Dec 2026 20:22:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: vITS: process queued commands when enabling the
 ITS
To: Mykola Kvach <xakep.amatop@gmail.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261210191952.382937-1-mykola_kvach@epam.com>
 <532e0f2e-b3d6-4525-b08f-bb8e144c9f95@xen.org>
 <CAGeoDV-h0d5jLmb=ARyQJyrUn70m=kOjqfhiYV=6mfDoM-169Q@mail.gmail.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <CAGeoDV-h0d5jLmb=ARyQJyrUn70m=kOjqfhiYV=6mfDoM-169Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 14/12/2026 09:06, Mykola Kvach wrote:
> Hi Julien,
> 
> On Fri, Dec 11, 2026 at 5:27 AM Julien Grall <julien@xen.org> wrote:
>>
>> Hi Mykola,
>>
>> On 10/12/2026 11:20, Mykola Kvach wrote:
>>> Software may program CWRITER while the ITS is disabled. Under Arm IHI
>>> 0069H.b section 12.19.4, setting GITS_CTLR.Enabled to 1 means "the
>>> command queue is processed". Previously, two issues broke this flow:
>>>
>>> - GITS_CTLR reads only set Quiescent when CWRITER == CREADR. With queued
>>>     commands in a disabled ITS, Quiescent stayed 0 indefinitely, even
>>>     though section 12.19.4 requires Quiescent == 1 before changing Enabled
>>>     from 0 to 1.
>>
>> Reading the specification, it is not clear to me that the ITS should be
>> considered quiescent when there are still commands in flight. Also,
> 
> I agree that outstanding operations must complete first. In my test,
> I posted both commands *after* the ITS had reported Quiescent == 1.
> 
> Using a small AArch64 Dom0 on QEMU virt, I disabled the ITS with an
> empty queue, verified Enabled == 0 and Quiescent == 1, then queued
> MAPC and SYNC and wrote 0x40 to CWRITER. CREADR was still zero.

Thanks for the details! I think it is a bit odd to try to queue commands 
before enabling the ITS. (see more below)

 > > On unpatched Xen, Quiescent stayed clear for the entire 100 ms poll.
> I stopped there in that run because enabling the ITS with Quiescent
> clear is UNPREDICTABLE.
> 
> With just the CTLR read change, Quiescent read as 1. I enabled the ITS,
> but CREADR stayed at zero for 100 ms. Rewriting 0x40 to CWRITER advanced
> CREADR to 0x40. With both changes, CREADR reached 0x40 on enable alone.
> 
> My reading of sections 5.6.2 and 12.19.4 is that quiescence requires
> outstanding operations to complete and mapping data to be consistent
> with memory. Xen serializes command processing and disable with
> vcmd_lock. Neither command could have started while the ITS was
> disabled, so I would expect Quiescent to remain set in this case.

Right, I can see how you interpret it that way. Unfortunately the GIC 
specification is not that explicitly of what "outstanding" meaning, so I 
think it would be fine to say that there are pending commands if CWRITER 
!= CREADR regardless of whether the ITS is enabled or disabled.

Your change is mostly self-contained, so I would be ok if we check 
->enabled.

 > >> looking at the vGIC in Linux they don't seem to check for enable.
> 
> I see the same in KVM's vgic_mmio_read_its_ctlr(). It checks pointer
> equality regardless of Enabled, so I'd expect the same polling
> behaviour in KVM.
> 
> On the write side, KVM already handles the case addressed by the
> second hunk of this patch. Commit
> a5e1e6ca94a8 ("KVM: arm/arm64: VGIC: Fix command handling while ITS
> being disabled")
> explicitly accounts for CWRITER advancing while the ITS is disabled
> and the need to process those commands when it is enabled.
> 
> In particular, vgic_mmio_write_its_ctlr() calls
> vgic_its_process_commands(), which checks its->enabled before
> processing the command queue.

I think this works well for Linux because they can reschedule the vCPU 
task easily. For Xen, similar to what Stefano proposed for the vIOMMU. I 
think it would be preferable if we instead call 
vgic_its_process_commands() from a read to CREADR. So we can easily 
preempt in the future.

We could even get rid of the call from a write to CWRITER as the one in 
CREADR should be enough.

Cheers,

-- 
Julien Grall


