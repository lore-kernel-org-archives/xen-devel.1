Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6163606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihe4zbkb
Received: from list by lists.xenproject.org with outflank-mailman.1545920.1721046 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBmC-0006RP-Lm; Wed, 23 Dec 2026 02:08:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545920.1721046; Wed, 23 Dec 2026 02:08:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBmC-0006RI-Hc; Wed, 23 Dec 2026 02:08:24 +0000
Received: by outflank-mailman (input) for mailman id 1545920;
 Wed, 23 Dec 2026 02:08:23 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBmB-0006RC-Mf
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:08:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBmA-00EghD-Id
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:08:22 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2cea-bab6-0a2a0a5309dd-0a2a450bc896-46
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:08:22 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2d15-b7e8-0a2a450b0019-ac6904fedfb6-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:08:22 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DABFE6147A;
 Wed, 23 Dec 2026 02:08:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05361F000D9;
 Wed, 23 Dec 2026 02:08:19 +0000 (UTC)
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
	s=k20260515; t=1797991700;
	bh=TgerrMwnd7TWQrqukNZKznonB/Ng5CZ7JJqbO1A7b4M=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ihe4zbkbNihBgWNo/0TrrpMJLJl7P9gzZZx6Wheu0dsGHaw4hLSSvBGHexqnV9Taz
	 ZspYOwy4MH7M/KALWE2LKGRoDp75Fn0XnBhuHSeZuxfsWCR1V5R1K1SQnj95Wfwptg
	 Oz4cyM7dxt8hQreTfZz9O972J+kBbWRB2HGxPD0pNrhd769jpgn6+iODhYiCvA4VrN
	 hB9hobU+A75Hdr6SofS8T9aX8nIUwY8SzCM+3cO90JMEzGvTNIpvtfPYOL2iRNIOI3
	 eWagmbbYeKL3WeYsHVuh7WnDvPUaIK4fq50D4/HRCLv/0sLpR9G3Yn2A58nWkn+zoy
	 fe2w6iSqWzvxw==
Date: Tue, 22 Dec 2026 18:08:18 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xen/pvcalls: don't trust data grant refs and ring order
 from the backend
In-Reply-To: <20261212155943.905304-2-oss.patchbox@gmail.com>
Message-ID: <f121b34d-73bb-46fb-e8d1-7b1068a7883d@kernel.org>
References: <20261212155943.905304-2-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797991702-A90CD9EA-4D16042E/0/0
X-purgate-type: clean
X-purgate-size: 848
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026, Yuho Choi wrote:
> The data interface page of an active socket is granted to the backend
> writable, and the frontend keeps the data grant refs and the ring order
> only in that page. On release and remove it reads them back to end the
> data grants and to free the data ring. A malicious backend can rewrite
> them, so the frontend ends other grants, frees the still-granted data
> pages for reuse, or frees a wrongly sized range. Keep a private copy of
> the data grant refs, and free the ring with the order the frontend
> allocated it with.
> 
> Fixes: 235a71c53903 ("xen/pvcalls: implement release command")
> Fixes: 9f51c05dc41a ("pvcalls-front: Avoid get_free_pages(GFP_KERNEL) under spinlock")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

