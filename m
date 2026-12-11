Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739A7606A695
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=dRxgaZD1
Received: from list by lists.xenproject.org with outflank-mailman.1523488.1710238 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbwOb-0006sL-9B; Fri, 11 Dec 2026 08:54:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523488.1710238; Fri, 11 Dec 2026 08:54:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbwOb-0006sC-4y; Fri, 11 Dec 2026 08:54:29 +0000
Received: by outflank-mailman (input) for mailman id 1523488;
 Fri, 11 Dec 2026 08:54:28 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <roger@xenproject.org>) id 1xbwOZ-0006s6-Vn
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 08:54:27 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <roger@xenproject.org>) id 1xbwOY-00000007fkp-3mNc;
 Fri, 11 Dec 2026 08:54:26 +0000
Received: from 224.pool85-54-217.dynamic.orange.es ([85.54.217.224]
 helo=localhost) by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98.2)
 (envelope-from <roger@xenproject.org>) id 1xbwOY-00000001r2V-2N36;
 Fri, 11 Dec 2026 08:54:26 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date;
	bh=rfTgcF3aeRuWdGNJNUw855+ZluJOdvc/37Me5sslXCo=; b=dRxgaZD1ePQ0q5YWqx/cZsaYdn
	W+Z3fGDO8YlsZSPb5on5l0hZoAHdSy5+U4abFD3fvvMCtwHZp2Yi135h6W1Wwfu3/hqr30xUhUYD8
	jRZ9dY7fRYTmmdXOQ7oJil6aI81lBYBmNNi0unqSJnO2jYXiQQJbmLTjy9B9wy3a9Svw=;
Date: Fri, 11 Dec 2026 09:54:21 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>
To: faycalbaklouti <uugzozefng@proton.me>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Kosina <jikos@kernel.org>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-blkback: make the halted-ring wait freezable
Message-ID: <axu6PdEqHoXHDX8a@Mac.lan>
References: <179697602708.1478284.7239849330416841768@proton.me>
 <179697602708.1478284.8174483922264450108@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179697602708.1478284.8174483922264450108@proton.me>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 08:00:45AM +0000, faycalbaklouti wrote:
> When a frontend publishes an impossible request producer index,
> __do_block_io_op() logs "Frontend provided bogus ring requests ...
> Halting ring processing" and the ring thread then waits on shutdown_wq
> until the backend is disconnected.  The thread called set_freezable(),
> but that wait is not freezable, so the freezer can neither freeze the
> thread nor make it reach try_to_freeze(): suspend of the backend domain
> fails with "Freezing remaining freezable tasks failed ... (1 tasks
> refusing to freeze)" until the frontend reconnects or goes away.
> 
> Wait in a freezable state instead; kthread_stop() still ends the wait.
> 
> Found in an AI-assisted review of the driver. An AI coding assistant
> wrote the patch and this text.
> 
> Fixes: a6e7af1288ee ("xen-blkback: clear PF_NOFREEZE for xen_blkif_schedule()")
> ---
> Not signed off: see the cover letter.

I got no cover letter I'm afraid.  Regardless, I don't think we can
take a patch without a SoB.

Regards, Roger.

