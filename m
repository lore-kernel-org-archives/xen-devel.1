Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8710D606A337
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAkoytUG
Received: from list by lists.xenproject.org with outflank-mailman.1545609.1720618 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8uG-00083t-ES; Tue, 22 Dec 2026 23:04:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545609.1720618; Tue, 22 Dec 2026 23:04:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8uG-00083l-BZ; Tue, 22 Dec 2026 23:04:32 +0000
Received: by outflank-mailman (input) for mailman id 1545609;
 Tue, 22 Dec 2026 23:04:30 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg8uE-00083f-Py
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:04:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg8uD-00AXyI-9g
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:04:29 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b01d6-2eae-0a2a0a5409dd-0a2a45038fa0-40
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:04:29 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b01fb-fae8-0a2a45030019-aceafc1f8050-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:04:29 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E65BC40C30;
 Tue, 22 Dec 2026 23:04:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13B51F000DB;
 Tue, 22 Dec 2026 23:04:25 +0000 (UTC)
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
	s=k20260515; t=1797980666;
	bh=rFAM/uxr9fmyJC7ulQv9vBZONlPsWXQ7vVcuv3SHO98=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=DAkoytUGOXtad7ZdWUo4aaGoYtWPgQtzg5Qc57XlKWesakwvUlLM9BCRLpkpPbM+e
	 TMmlv9oB9Tl3esb8GWC/Id70ui6AgXjjsxTLzezG911kI/qWZa2X30j+99F47pdXyS
	 yZqgS4nlJX7vtntv78TnK/eCACKuD9TIhY3H1Mdv/crwij65Psqf5WAKeo8YOezFfO
	 /qDdilTAcmlB0llSG+kt4lrukn37QOW+kgDC7DmSwv+eF5P3F6+WiGzFX/4AEdu7RM
	 blYAWQFbDE2AxlfR3zF8fAk81Qioa/FsKoHxK/fhNQjTIbH9Tu+fZhMGD6E56mBwdN
	 agF3r169bkvfg==
Date: Tue, 22 Dec 2026 15:04:24 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Saajid Basheer <Saajid.Basheer@electrifex.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <volodymyr_babchuk@epam.com>, 
    Anas Nadukandiyil <Anas.Nadukandiyil@electrifex.com>
Subject: Re: [PATCH v2] xen/arm: resume relinquish_memory() where it
 stopped
In-Reply-To: <MA0PR01MB84202BA7AB7EE2EA8E711413FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM>
Message-ID: <ffe6e9ea-5edf-728b-4a31-c9c1cb04d575@kernel.org>
References: <MA0PR01MB84202BA7AB7EE2EA8E711413FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-33051d/1797980669-75EFF4E9-5419095F/0/0
X-purgate-type: clean
X-purgate-size: 964
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026, Saajid Basheer wrote:
> Destroying an Arm domain whose RAM another domain still has mapped
> can be very slow: a 3.9 GB guest mapped by dom0 took over 5 minutes.
> 
> relinquish_memory() restarts from the head of the page list on every
> continuation. Pages that are still mapped can't be freed, so they stay
> on the list and every run walks them again while holding
> page_alloc_lock. dom0's unmaps need the same lock to free those pages,
> so they slow down too.
> 
> Do as x86 does: move each processed page to d->arch.relmem_list, so a
> continuation resumes where the previous run stopped. A page that is
> being freed concurrently can still be taken off relmem_list: on Arm
> the default arch_free_heap_page() is a plain list_del().
> 
> With this the same guest is destroyed in under 30 s.
> 
> Signed-off-by: Saajid Basheer <saajid.basheer@electrifex.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

