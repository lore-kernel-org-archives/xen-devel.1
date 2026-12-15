Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A98606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JT6MBom6
Received: from list by lists.xenproject.org with outflank-mailman.1533425.1715313 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdcGZ-0000Wh-9f; Tue, 15 Dec 2026 23:49:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533425.1715313; Tue, 15 Dec 2026 23:49:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdcGZ-0000WZ-6f; Tue, 15 Dec 2026 23:49:07 +0000
Received: by outflank-mailman (input) for mailman id 1533425;
 Tue, 15 Dec 2026 23:49:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdcGY-0000WT-GE
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 23:49:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdcGX-001IuW-Ny
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:49:05 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d192-8faa-0a2a0a5109dd-0a2a45029078-48
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:49:05 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d1ef-4900-0a2a45020019-aceafc1fb424-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:49:05 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5E9D0404E1;
 Tue, 15 Dec 2026 23:49:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F4111F01565;
 Tue, 15 Dec 2026 23:49:01 +0000 (UTC)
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
	s=k20260515; t=1797378543;
	bh=H9ISaZPVDtIUXSeeRZegqFN2OQGAaFUX+aDhxt/5E30=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=JT6MBom64HWXZjc0m6Fda5DOA0BRFKGceQP3rz43UdYldG1R6dFWoJ5jw6FDDdQ3X
	 lxUDI8HcRlpFC116nqWIdXPX1g2eDtExA7F6sfXhF66Jtbb+JrZLDwthcODmpqeFk5
	 1zZEOPez3ZZcGD1IoC2uGjMr/Q+BR9X8Ik++tVCo+yMOcmnce8skeFQl4uBYbJJP0B
	 2KLaKVEv1e1QDQFnUkSKdsosPmDMTgxT5SvWiERXgIv4tCUmkvsd4blQbAtmQANdTF
	 8YjAGqL7XKnikq596WS2KqJ6Y5SjaKDpTReASfSSgA4jYoPXS6yx6Vp3X6rICtoIC8
	 SMYsrhaCvczkQ==
Date: Tue, 15 Dec 2026 15:49:00 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Kuan-Wei Chiu <visitorckw@gmail.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, michal.orzel@amd.com, jan@xenproject.org, 
    julien@xen.org, roger.pau@amd.com, sstabellini@kernel.org, 
    jserv@ccns.ncku.edu.tw, marscheng@google.com, eleanor15x@gmail.com
Subject: Re: [PATCH 1/4] lib/list-sort: simplify and remove
 MAX_LIST_LENGTH_BITS
In-Reply-To: <20261214165937.1940511-2-visitorckw@gmail.com>
Message-ID: <f21ea1b5-a2f5-7f11-5ef7-4673173797d7@kernel.org>
References: <20261214165937.1940511-1-visitorckw@gmail.com> <20261214165937.1940511-2-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797378545-33B9F6C6-D7FA534F/0/0
X-purgate-type: clean
X-purgate-size: 2509
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Kuan-Wei Chiu wrote:
> From: George Spelvin <lkml@sdf.org>
> 
> Rather than a fixed-size array of pending sorted runs, use the ->prev
> links to keep track of things.  This reduces stack usage, eliminates
> some ugly overflow handling, and reduces the code size.
> 
> Also:
> * merge() no longer needs to handle NULL inputs, so simplify.
> * The same applies to merge_and_restore_back_links(), which is renamed
>   to the less ponderous merge_final().  (It's a static helper function,
>   so we don't need a super-descriptive name; comments will do.)
> * Document the actual return value requirements on the (*cmp)()
>   function; some callers are already using this feature.
> 
> x86-64 code size 1086 -> 739 bytes (-347)
> 
> (Yes, I see checkpatch complaining about no space after comma in
> "__attribute__((nonnull(2,3,4,5)))".  Checkpatch is wrong.)
> 
> Feedback from Rasmus Villemoes, Andy Shevchenko and Geert Uytterhoeven.
> 
> [akpm@linux-foundation.org: remove __pure usage due to mysterious warning]
> Link: http://lkml.kernel.org/r/f63c410e0ff76009c9b58e01027e751ff7fdb749.1552704200.git.lkml@sdf.org
> Signed-off-by: George Spelvin <lkml@sdf.org>
> Acked-by: Andrey Abramov <st5pub@yandex.ru>
> Acked-by: Rasmus Villemoes <linux@rasmusvillemoes.dk>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: Daniel Wagner <daniel.wagner@siemens.com>
> Cc: Dave Chinner <dchinner@redhat.com>
> Cc: Don Mullis <don.mullis@gmail.com>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 043b3f7b6388
> 
> Define list_cmp_func_t in <xen/list_sort.h> with non-const
> struct list_head * parameters instead of casting cmp, since
> vgic_irq_cmp() locks the elements. Use Xen's __nonnull() macro and
> replace the now-unused <xen/lib.h> include with <xen/compiler.h>.
> 
> Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>


This patch is more than 043b3f7b6388. It also carries:

- f35a1abd9e7a ("lib/list_sort: fix kerneldoc build error")
- 9dbbc3b9d09d ("lib: fix spelling mistakes")
- the list_cmp_func_t typedef from 4f0f586bf0c8 (minus the const)
- "cacheing" -> "caching", which is in no Linux commit

Please list them in the Xen paragraph. With that:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


