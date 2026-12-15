Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A954606A321
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QefpfG+K
Received: from list by lists.xenproject.org with outflank-mailman.1533441.1715339 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdcID-0002uB-3i; Tue, 15 Dec 2026 23:50:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533441.1715339; Tue, 15 Dec 2026 23:50:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdcID-0002u4-16; Tue, 15 Dec 2026 23:50:49 +0000
Received: by outflank-mailman (input) for mailman id 1533441;
 Tue, 15 Dec 2026 23:50:47 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdcIB-0002td-0x
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 23:50:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdcIA-00CNJs-Cx
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:50:46 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d222-e002-0a2a0a5209dd-0a2a450bbb10-24
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:50:46 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d255-b7e8-0a2a450b0019-ac6904feaf34-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:50:46 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8765362619;
 Tue, 15 Dec 2026 23:50:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591BC1F00936;
 Tue, 15 Dec 2026 23:50:42 +0000 (UTC)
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
	s=k20260515; t=1797378644;
	bh=1Qeb1Uypzd2ivclTaGNl2vh81VQ3eRBlXi7I5TN8r0w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=QefpfG+Ke69DVHtcQHH1yOyNPPShMha3hxfjHkaDESuvg+VaWPOkyydL0iL4Jr9k9
	 tTi6oBpIzoEdV7arM54ZZDrLTORsUrp7IwEfImsZnJjlxkaA4/j5zb7xbre29eUks7
	 I0jqDTm+xj8CCblfPzW+Xejja/+LLJL9+3UJ4gAb3z8cXy7ro/LU3PTZ6LAJVxmNCu
	 ZpxvhcQVmV+YqonGtzQnkIGr42BYzbfZPu7AWHZJzwLkKk6HJSjiTuqH+EXVYy2XiV
	 kwSXonkVdpY3iFYrZZ3qYoRPhGsFt42BVasJszc+61ETe0hPok0K8OKMxuixwpfwOF
	 aqDLDwzEXhQSA==
Date: Tue, 15 Dec 2026 15:50:41 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Kuan-Wei Chiu <visitorckw@gmail.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, michal.orzel@amd.com, jan@xenproject.org, 
    julien@xen.org, roger.pau@amd.com, sstabellini@kernel.org, 
    jserv@ccns.ncku.edu.tw, marscheng@google.com, eleanor15x@gmail.com
Subject: Re: [PATCH 4/4] lib/list-sort: remove dummy cmp() calls to speed up
 merge_final()
In-Reply-To: <20261214165937.1940511-5-visitorckw@gmail.com>
Message-ID: <adfa5ecf-c978-03f7-8a7d-98b32ed0b340@kernel.org>
References: <20261214165937.1940511-1-visitorckw@gmail.com> <20261214165937.1940511-5-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797378646-AA4DB9EA-2D012B34/0/0
X-purgate-type: clean
X-purgate-size: 2398
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Kuan-Wei Chiu wrote:
> Historically, list_sort() implemented a hack in merge_final():
>     if (unlikely(!++count))
>         cmp(priv, b, b);
> 
> This was introduced 16 years ago in commit 835cc0c8477f ("lib: more
> scalable list_sort()") so that callers could periodically invoke
> cond_resched() within their comparison functions when merging highly
> unbalanced lists.
> 
> An audit of the kernel tree reveals that fs/ubifs/ was the sole user of
> this mechanism.  Recent discussions and inspections by Richard Weinberger
> confirm that UBIFS lists are strictly bounded in size (a few thousand
> elements at most), meaning it does not strictly rely on these dummy
> callbacks to prevent soft lockups.
> 
> For the vast majority of list_sort() users (such as block layer IO
> schedulers and file systems), this hack results in completely wasted
> function calls.  In the worst-case scenario (merging an already sorted
> list where 'a' is exhausted quickly), it results in approximately
> (N/2)/256 unnecessary cmp() invocations.
> 
> Remove the dummy cmp(priv, b, b) fallback from merge_final().  This saves
> unnecessary function calls, avoids branching overhead in the tight loop,
> and slightly speeds up the final merge step for all generic list_sort()
> users.
> 
> [akpm@linux-foundation.org: remove now-unused local]
> Link: https://lkml.kernel.org/r/20260320180938.1827148-3-visitorckw@gmail.com
> Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> Cc: Ching-Chun (Jim) Huang <jserv@ccns.ncku.edu.tw>
> Cc: Mars Cheng <marscheng@google.com>
> Cc: Richard Weinberger <richard@nod.at>
> Cc: Yu-Chun Lin <eleanor15x@gmail.com>
> Cc: Zhihao Cheng <chengzhihao1@huawei.com>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 86bda539fbcf
> 
> Xen has no caller relying on cond_resched() callbacks either, and
> calling cmp() with the same element twice can self-deadlock
> vgic_irq_cmp() because it locks both elements without checking for
> equality.
> 
> Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>

This is also a bug fix for Xen, so please add:

Fixes: 73a10cb91a4e ("ARM: new VGIC: Add IRQ sorting")


With that:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

