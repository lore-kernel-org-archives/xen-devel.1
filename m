Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AA0606A332
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=JCTrwb46
Received: from list by lists.xenproject.org with outflank-mailman.1536790.1716638 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe7mJ-00083N-3y; Thu, 17 Dec 2026 09:27:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536790.1716638; Thu, 17 Dec 2026 09:27:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe7mJ-00083E-1L; Thu, 17 Dec 2026 09:27:59 +0000
Received: by outflank-mailman (input) for mailman id 1536790;
 Thu, 17 Dec 2026 09:27:57 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xe7mH-00082v-KP
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 09:27:57 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xe7mG-00000003MlV-19w0;
 Thu, 17 Dec 2026 09:27:56 +0000
Received: from gw1.octic.net ([88.97.20.152] helo=[10.0.1.142])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xe7mG-00000000I93-0ESX;
 Thu, 17 Dec 2026 09:27:56 +0000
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
	bh=Eg93Wx4eRDQQkLZ60ypIRM1bVU/jl9Ii0xGZJIvJVDk=; b=JCTrwb46C9ZBSeEMmJL0+iCF+u
	2w340zQUxDu6TifES8CsxmfScCD2LvDXRWNWP4ayP5ZtKYwrUPq8VP8W7Gc/Y7r5C2Xcy192jaDOm
	JvKfTHwZFUsv8vEvhl+aa1R23Y+8PqxAsycIEYHdjCAB7mIsfIRZTRfW9dhcYunUR2Jc=;
Message-ID: <6432783d-0142-44cc-beca-e73b7dcb6e55@xen.org>
Date: Thu, 17 Dec 2026 09:27:52 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XEN][PATCH v7 0/2] xen/arm: batch physmap updates
To: Haseeb Ashraf <haseebashraf091@gmail.com>, Jan Beulich <jbeulich@aol.com>
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
 xen-devel@lists.xenproject.org, sstabellini@kernel.org,
 bertrand.marquis@arm.com, michal.orzel@amd.com, Volodymyr_Babchuk@epam.com,
 andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com,
 roger@xenproject.org, oleksii.kurochko@gmail.com,
 community.manager@xenproject.org, dpsmith@apertussolutions.com
References: <931b1ecc-86cb-4e03-96b7-424144cd036e@aol.com>
 <20261217075135.174383-1-haseebashraf091@gmail.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261217075135.174383-1-haseebashraf091@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Haseeb,

On 16/12/2026 23:51, Haseeb Ashraf wrote:
> Hi Jan,
> 
>> Question is whether optimizing for cases like this one really
>> warrants (common) hypercall additions in the first place: Is this an
>> environment expected to be used in production?
> 
> Fair question. The hypercall is not specific to nesting; nesting is the
> environment where I could measure it.
> 
> - XENMEM_add_to_physmap_batch already exists for the same reason: one
>    hypercall and one p2m lock round trip per page is overhead on any
>    platform. XENMEM_remove_from_physmap_batch is its counterpart, with the
>    same shape (per-entry errs[], not transactional).
> 
> - For removal there is a second cost, the TLB invalidation per page. The
>    merged series made Xen invalidate by IPA, and by range with
>    FEAT_TLBIRANGE, instead of the whole VMID. With one page per hypercall
>    the range helper is only ever given a one-page range, so it can never
>    use a range operation. Batching lets Xen choose per chunk: one range
>    operation with FEAT_TLBIRANGE, per-page IPA invalidation and a single
>    stage-1 invalidation without it, and the whole VMID only beyond the
>    limits.
> 
> - The number of TLBI instructions issued does not depend on the platform.
>    With Xen as L1 each of them traps, so the count shows up directly as a
>    trap count (22,258 down to 189 for creating a guest in the v7 cover
>    letter). Natively the same instructions are issued, each at lower cost,
>    so I expect a smaller gain in time. I have not measured bare metal and I
>    do not claim a figure for it; if someone can test on hardware, a
>    Tested-by would be welcome.
> 
> In short, batching lets Xen issue fewer and narrower TLBIs for removals on
> any Arm system; the nested setup just makes the difference easy to see.

I agree that in theory this hypercall make sense. But in practice, it is 
not clear how this will fit in the Linux / toolstack usage. Do you have 
a bit more details?

Cheers,

-- 
Julien Grall


