Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43464606A339
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqChsmr0
Received: from list by lists.xenproject.org with outflank-mailman.1524442.1710833 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc4Fy-0000pL-37; Fri, 11 Dec 2026 17:18:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524442.1710833; Fri, 11 Dec 2026 17:18:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc4Fy-0000pE-00; Fri, 11 Dec 2026 17:18:06 +0000
Received: by outflank-mailman (input) for mailman id 1524442;
 Fri, 11 Dec 2026 17:18:04 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <david@kernel.org>) id 1xc4Fw-0000o3-P5
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 17:18:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc4Fv-009rwD-U5
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 18:18:03 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <david@kernel.org>)
 id 6b1c303c-2eae-0a2a0a5409dd-0a2a450aa2ee-26
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 18:18:03 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <david@kernel.org>)
 id 6b1c304a-f2d2-0a2a450a0019-ac6904febdba-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 18:18:03 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C8819629DA;
 Fri, 11 Dec 2026 17:18:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE521F01563;
 Fri, 11 Dec 2026 17:17:55 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="From:To:Cc:In-Reply-To:References:Subject:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009481;
	bh=GjoetQsaLWiiDvc8gtfvM71nouttWWw+fO+4x4z4LoI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KqChsmr0iVJrqkvCx1BSHMA73avTLt6oS+pBjRry95qI4JU/itvuBehdlQqTw04Vd
	 86mmFSWO7l1+F2kiJkJPknFUby0xAME4952rwn23Wy+01KH+9HKZ8SVgWzAXifjb/g
	 sJvc2S0Qqy9wyXzp7e8iodDyXImh7wQjlRNDwKh5cWfTP12ySA0nPSmHkbBu5sPCnt
	 A9HHQEqhjUIPxv/9xxq1M/qumRdifR7FHES1TbbJSdGVV2OvxT31w1dDX1i5PkLxWM
	 1aAaULoTaJ/jyJBJASzcT0eGu3qQR9rgvucN52eUVjNg4J4BE6ZOh5YiokFJr73pTC
	 X8O7R5q6cFT6w==
From: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Down <chris@chrisdown.name>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org, 
 Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org, 
 Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>, 
 kernel-team@meta.com
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any
 more users
Message-Id: <179700947511.2758.16466174603911840036.b4-ty@b4>
Date: Fri, 11 Dec 2026 18:17:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-purgate-ID: tlsNG-4011c0/1797009483-53CD3CFC-1661A4E8/0/0
X-purgate-type: clean
X-purgate-size: 1244
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 23:38:10 -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/memory: don't let apply_to_page_range() get any more users
      https://git.kernel.org/mm/core/c/576b1e39

-- 
Cheers,

David


