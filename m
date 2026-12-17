Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A635606A33A
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=H2NOSTL2
Received: from list by lists.xenproject.org with outflank-mailman.1536713.1716630 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe7Vo-0005Di-Ok; Thu, 17 Dec 2026 09:10:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536713.1716630; Thu, 17 Dec 2026 09:10:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe7Vo-0005Db-Ls; Thu, 17 Dec 2026 09:10:56 +0000
Received: by outflank-mailman (input) for mailman id 1536713;
 Thu, 17 Dec 2026 09:10:55 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xe7Vn-0005DV-S4
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 09:10:55 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xe7Vm-00000003MNQ-3toL;
 Thu, 17 Dec 2026 09:10:54 +0000
Received: from gw1.octic.net ([88.97.20.152] helo=[10.0.1.142])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xe7Vm-0000000HPyJ-2SFE;
 Thu, 17 Dec 2026 09:10:54 +0000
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
	bh=jB9fvkKjOl1kye0qZeFdk5XRUjr1vXT5zRqYOYNRhCc=; b=H2NOSTL2NWoNHmULtS4bE/fCfU
	HASa1O4CTtueQjYAfcxbjD5Wf8dwq7PVewmLXq97+YS4LXZsTwjiIOrMc+zT0GtxyY9qKEb/y2xgE
	fl8QumkxiILza0gcryWeytv10zSdYd8eAgeTId6QVGLHPe5Py1PMfGP2sdKRqbpYGFcM=;
Message-ID: <058edd0a-1dd7-477a-abdd-a79605bfa94f@xen.org>
Date: Thu, 17 Dec 2026 09:10:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XEN][PATCH v8 3/3] xen/memory: bulk-copy add_to_physmap batch
 entries
To: Haseeb Ashraf <haseebashraf091@gmail.com>, xen-devel@lists.xenproject.org
Cc: haseeb.ashraf@siemens.com, sstabellini@kernel.org,
 bertrand.marquis@arm.com, michal.orzel@amd.com, Volodymyr_Babchuk@epam.com,
 andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com,
 roger@xenproject.org, oleksii.kurochko@gmail.com,
 community.manager@xenproject.org, dpsmith@apertussolutions.com
References: <cover.1797310505.git.haseeb.ashraf@siemens.com>
 <20261217075036.173978-1-haseebashraf091@gmail.com>
 <20261217075036.173978-4-haseebashraf091@gmail.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261217075036.173978-4-haseebashraf091@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Haseeb,

When sending a new revision, would you be able to create a new thread 
rather than linking to the old version? This would make easier to track 
in the inbox.

On 16/12/2026 23:50, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> xenmem_add_to_physmap_batch() copies two inputs and one result for every
> entry. Copy a chunk at a time instead: stage the chunk inputs, process
> its entries in order, then copy the results back in bulk.
> 
> The XENMEM_ATPB_CHUNK option controls the chunk size from 1 to 128. It
> defaults to one, where the guest copies, processing and preemption
> checks retain their original order. At 128 entries, the buffers use
> 2 KiB of stack.
> 
> Guest copies are costly when Xen runs nested: on Arm each one translates
> the guest address with an AT instruction, which traps to the outer
> hypervisor. In a nested test (Xen under KVM on AmpereOne), a 128-entry
> call that maps 128 pages took 2067 us with a chunk of one entry and 128
 > us with 128 (medians of five runs of 1,000 calls).

I understand that the performance of AT is bad in nested but I am not 
convinced this is the right place to optimize it. AT instruction is used 
virtually by all the hypercallls in Xen as this is part of copy_{to, 
from}_guest(). So it would be beneficials to reduce the use of AT across 
all the hypercalls.

The good news is we already have fallback in get_page_from_gva() to walk 
the page-tables manually. Can you try the fallback? If it helps with the 
performance, then we just need to find a way to detect Xen is running in 
nested environment.

> 
> With more than one entry per chunk, results are copied after the entries
> are handled. EFAULT is not transactional, and partial-copy ordering and
> overlapping-buffer behavior differ from the element-at-a-time
> implementation.
 > > Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> ---
> Changes in v8:
> - Default the chunk size to one on all architectures, as the batching
>    helps mostly the nested case and the corner cases differ (Jan Beulich).
> - Share the space of errs[] with idxs[], which reduces the stack use at
>    128 entries to 2 KiB (Jan Beulich).
> - Increment i once in the loop, and drop the test for zero entries with
>    its U suffix, which is not needed any more (Jan Beulich).
> - Drop the INVALID_GFN check instead of keeping it in the loop:
>    xenmem_add_to_physmap_one() fails such an entry on its own, with
>    -EINVAL as the result of that entry (Jan Beulich).
> - Drop Stefano Stabellini's Reviewed-by, as the patch changed.
> 
> Changes in v7:
> - Correct the stack-use note: 2.5 KiB applied to both Arm32 and Arm64
>    (Stefano Stabellini).
> - Add Stefano's Reviewed-by.
> 
> Changes in v6:
> - Make the chunk size a Kconfig option, 128 on Arm and one elsewhere
>    (Jan Beulich).
> 
>   xen/common/Kconfig  | 12 +++++++++++
>   xen/common/memory.c | 50 +++++++++++++++++++++++++++++++--------------
>   2 files changed, 47 insertions(+), 15 deletions(-)
> 
> diff --git a/xen/common/Kconfig b/xen/common/Kconfig
> index e687b59e8f..cecc65cb59 100644
> --- a/xen/common/Kconfig
> +++ b/xen/common/Kconfig
> @@ -29,6 +29,18 @@ config DOM0LESS_BOOT
>   config DOMAIN_BUILD_HELPERS
>   	bool
>   
> +config XENMEM_ATPB_CHUNK
> +	int "Add-to-physmap batch copy chunk size" if EXPERT

Regardless what I wrote above, distros will tend to ship a single Xen 
binary and I am not convinced they will use EXPERT (as this is not 
security supported). So if we want Xen to be adopted widely in nested 
environment then we need sensible default on Arm.

Cheers,

-- 
Julien Grall


