Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32083606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DJ1iGUHS
Received: from list by lists.xenproject.org with outflank-mailman.1520911.1708450 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZJO-0003jr-EH; Thu, 10 Dec 2026 08:15:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520911.1708450; Thu, 10 Dec 2026 08:15:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZJO-0003jk-BS; Thu, 10 Dec 2026 08:15:34 +0000
Received: by outflank-mailman (input) for mailman id 1520911;
 Thu, 10 Dec 2026 08:15:33 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gregkh@linuxfoundation.org>) id 1xbZJM-0003jZ-1e
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:15:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbZJL-004hrY-EY
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:15:31 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gregkh@linuxfoundation.org>)
 id 6b1a5fa0-bab6-0a2a0a5309dd-0a2a4501b994-42
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:15:30 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gregkh@linuxfoundation.org>)
 id 6b1a5fa0-5bcc-0a2a45010019-ac6904feeb6a-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:15:29 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8460260E63;
 Thu, 10 Dec 2026 08:15:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B48F1F0092B;
 Thu, 10 Dec 2026 08:15:26 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=korg header.d=linuxfoundation.org header.i="@linuxfoundation.org" header.h="Date:From:To:Cc:Subject:References:In-Reply-To"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796890527;
	bh=Qh5QMFBnXA2vpetbNr0Ku5Tz69GDkCkDbxuxw4RWe7w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DJ1iGUHSfDAaOg+Zyo1aWRZK7w9RDI5C6BAhFGKcxrWEFteUrpi+HnWiWkAE8pZUy
	 b/2cqjaWaaMYi1D5wLfzPCteeGPy4Xr81g6L3DRQbuiaUMDapWZJq0FAsmXlY1ZrPK
	 iy2cN0AktuMR2eznHlqjJxqgnmVFS6CpGKfXZTm0=
Date: Thu, 10 Dec 2026 09:15:23 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: uugzozefng@proton.me
Cc: stable@vger.kernel.org, Juergen Gross <jgross@suse.com>,
	xen-devel@lists.xenproject.org
Subject: Re: Stable backport request (XSA-544): d03e35d8317a and 9a4a429a9682
 (xen/events & xen/blkback)
Message-ID: <2026121036-hence-suave-9b41@gregkh>
References: <179688860738.736059.16294977363918112958@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179688860738.736059.16294977363918112958@proton.me>
X-purgate-ID: tlsNG-d62444/1796890530-CBB4E5FD-2A802A47/0/0
X-purgate-type: clean
X-purgate-size: 1160
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:43:44AM +0000, uugzozefng@proton.me wrote:
> Hello stable team,
> 
> Please queue the following two mainline commits (Xen Security Advisory
> XSA-544, merged into mainline via a05103f55401 on 9 December 2026
> without Cc: stable tags) for the active supported stable trees:
> 
> 1. Commit ID: d03e35d8317a1bf2d8c0878472c37fb0aa181307
>    Subject:   xen/events: take xenbus device reference for events
>    Fixes:     06f45fe96fcd ("xen/events: add per-xenbus device event statistics and settings")
>    Target stable trees: 7.3.y, 6.18.y, 6.12.y, 6.6.y, 6.1.y, 5.15.y, 5.10.y
> 
> 2. Commit ID: 9a4a429a9682a019397fe138615ea4aa99c6203b
>    Subject:   xen/blkback: avoid freeing xenbus-device before end of use
>    Fixes:     814d04e7dfc4 ("xen-blkback: defer freeing blkif to avoid blocking xenwatch")
>    Target stable trees: 7.3.y, 6.18.y, 6.12.y, 6.6.y, 6.1.y, 5.15.y, 5.10.y

Thes 5.15.y and 5.10.y trees are end-of-life, don't use them anymore.

> Why they should be applied:

<snip>

I just got off of a 14 1/2 hour flight.  Give us a chance to catch up
please, this was just reported.

greg k-h

