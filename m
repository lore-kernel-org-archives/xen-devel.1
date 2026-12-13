Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D639606A31D
	for <xen-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8qRlir2
Received: from list by lists.xenproject.org with outflank-mailman.1528172.1712034 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcgwj-0007Ir-DO; Sun, 13 Dec 2026 10:36:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1528172.1712034; Sun, 13 Dec 2026 10:36:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcgwj-0007Ij-9Z; Sun, 13 Dec 2026 10:36:49 +0000
Received: by outflank-mailman (input) for mailman id 1528172;
 Sun, 13 Dec 2026 10:36:47 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <rppt@kernel.org>) id 1xcgwh-0007Id-H1
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 10:36:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcgwg-00BiYl-T7
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 11:36:46 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <rppt@kernel.org>)
 id 6b1e7526-e002-0a2a0a5209dd-0a2a4504b0fa-16
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 11:36:46 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <rppt@kernel.org>)
 id 6b1e753d-b57f-0a2a45040019-ac6904fee50c-3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 11:36:46 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C4FF9600D9;
 Sun, 13 Dec 2026 10:36:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D081F00936;
 Sun, 13 Dec 2026 10:36:38 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:Cc:Subject:References:In-Reply-To"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158204;
	bh=OfSOelIpIaKnpPC41U6JVtEzB7I5j+AA+4WzfkGek0I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e8qRlir2wSvc4PqzQw0eG9qQHM037nuBYRbhu7HtLn/XF7OPwPo0Jlin5v9cQewqJ
	 VNOH/E9gPoObpsLjGzVJnF4Ya1wV2HHC5QZSiW5kbeWlIUmmkxAGusoKKmbQIOt7gh
	 NAXBOA6OB1G3Yml8UI4G1wz6AM+E0zvt4KyxQo1nu7942KCLBCMwL7Ebj2rK/DLsjc
	 AyVMzs4mgEmo05OIcztn9mKSyiv2dUrKKagsBVkDTrX7tjDbLJfrChbd3VppeyLpyc
	 SZ0RCQ34gatI6RxIklSnUD0a6Ixb/YYy1hbWinFbNEaZF6+0t/TXQYqO58rRSPOfri
	 ST1khN0km0BCA==
Date: Sun, 13 Dec 2026 12:36:35 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	intel-gfx@lists.freedesktop.org, Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org,
	Peter Zijlstra <peterz@infradead.org>,
	Christoph Hellwig <hch@lst.de>, kernel-team@meta.com
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
Message-ID: <ax51M7DlxnRt7hMh@kernel.org>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
X-purgate-ID: tlsNG-ebf023/1797158206-C38C1B50-A4D2C6FF/0/0
X-purgate-type: clean
X-purgate-size: 1248
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:38:10PM -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
>  mm/memory.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 7a0ed3a9ed2d..9abcc4e3a06a 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
>  {
>  	return __apply_to_page_range(mm, addr, size, fn, data, true);
>  }
> -EXPORT_SYMBOL_GPL(apply_to_page_range);
> +EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");
>  
>  /*
>   * Scan a region of virtual memory, calling a provided function on
> 
> base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.

