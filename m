Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496A9606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kfnd62r+
Received: from list by lists.xenproject.org with outflank-mailman.1545839.1720918 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgB02-0000T6-2E; Wed, 23 Dec 2026 01:18:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545839.1720918; Wed, 23 Dec 2026 01:18:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgB01-0000Sz-Vy; Wed, 23 Dec 2026 01:18:37 +0000
Received: by outflank-mailman (input) for mailman id 1545839;
 Wed, 23 Dec 2026 01:18:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgB00-0000Sq-N1
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:18:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAzz-000Ydd-C0
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:18:35 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2108-8faa-0a2a0a5109dd-0a2a45098b86-42
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:18:35 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2169-be1a-0a2a45090019-aceafc1fd9f8-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:18:35 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE9134449C;
 Wed, 23 Dec 2026 01:18:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3B5B1F000D9;
 Wed, 23 Dec 2026 01:18:31 +0000 (UTC)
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
	s=k20260515; t=1797988712;
	bh=038GlB2bD2v2TggxrRRLZBYm12dlZtQi5uYIMWXL7BY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Kfnd62r+6PFFK2YRkDe7eXPudNuxKGNZQpKDKn5JlCkrkGUJ3LWLctUBa3PkT8XWm
	 c2eINcVuhjTocyWFtrWTTmcXsiaT7maCnGKSdlnr5mMT5xOh+w4kTMyVSsYt34DnDT
	 wdottauD0RM01XafiXkRbvPq8D9ZFV8LyMjRFxn4OkfpD5YQSZYITChjnWJy2zDPuM
	 AALdjHT4Rde/fOwKMef5mZtfOvK/aDo9mvPHOmvsJ2OhtnUov4MyU5Too/EomeRM6T
	 yZTzQQedNYvRpmwu/UzW0IhPDBQew5JCuMvsSuSnRz+EqGPICgS0PB9QUZmQKVloj3
	 AYAoqaqgRCrAA==
Date: Tue, 22 Dec 2026 17:18:30 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: jgross@suse.com, sstabellini@kernel.org, oleksandr_tyshchenko@epam.com, 
    oleksandr_andrushchenko@epam.com, xen-devel@lists.xenproject.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xen/front-pgdir-shbuf: allocate the page directory with
 alloc_pages_exact()
In-Reply-To: <20261217205040.1285857-2-oss.patchbox@gmail.com>
Message-ID: <9230995c-21ff-7add-34c2-78e2adf9f17d@kernel.org>
References: <20261217205040.1285857-2-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-bad1c0/1797988715-3B6D2034-D8EA61EA/0/0
X-purgate-type: clean
X-purgate-size: 753
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Yuho Choi wrote:
> The page directory is granted to the backend but allocated with
> kcalloc(). If the backend still maps it at free time,
> gnttab_end_foreign_access() defers the grant and takes a page reference
> to keep the memory, but get_page() refuses slab and large kmalloc pages
> with a warning, so kfree() returns memory the backend can still write.
> 
> Use alloc_pages_exact()/free_pages_exact() as grant_table.h requires,
> like commit 5cadd4bb1d7f ("xen/9p: use alloc/free_pages_exact()") did
> for 9p.
> 
> Fixes: b3383974fee2 ("xen: Introduce shared buffer helpers for page directory...")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


