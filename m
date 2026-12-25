Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD47606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 00:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuyFJU8E
Received: from list by lists.xenproject.org with outflank-mailman.1549023.1722817 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgsuP-0001ZN-Nm; Fri, 25 Dec 2026 00:11:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549023.1722817; Fri, 25 Dec 2026 00:11:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgsuP-0001ZC-Hw; Fri, 25 Dec 2026 00:11:45 +0000
Received: by outflank-mailman (input) for mailman id 1549023;
 Fri, 25 Dec 2026 00:11:43 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xgsuN-0001Z6-P9
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 00:11:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgsuN-00BFFB-6A
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 01:11:43 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wei.liu@kernel.org>)
 id 6b2db3e8-bab6-0a2a0a5309dd-0a2a4505910c-48
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 01:11:43 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wei.liu@kernel.org>)
 id 6b2db4be-6ecc-0a2a45050019-ac6904fee260-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 01:11:43 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 83FDD60AB4;
 Fri, 25 Dec 2026 00:11:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057161F000D9;
 Fri, 25 Dec 2026 00:11:41 +0000 (UTC)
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
	s=k20260515; t=1798157501;
	bh=uzzCpu0oy/qNlOsFpU3Rhxf/OTE/GmL/3GxdUQcR4Y4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NuyFJU8Eex8R6epucpILVyW5i8D2PpomInw3J+8GHWrsKU+NTXCcx7Lgo3Sqipu/6
	 DAwPyEuwahGDLp1ZEkvP2tvXKqTlK9f25EfrNKPiPoC1Z59QymnSi8qZJJgOusXFco
	 QfXl7GCJtdJmypKV/YbvXhVXv39aYru4Z7/GvU+pis0pUaI46KfJh+2uYoSdjvBxfo
	 qOKHHaDlP7YijG6MyJdIfCB3Gg8LUbo8ImyHl2hKsR4nuxqQazIJuj8a2TxUx+uY0S
	 6gCgnSxnVuEevx0duu18S98H1FR+cv2UTdvaD0SbgYAThJxjaReCnCacGHTXrE84H8
	 mV08Ev7KnX5+g==
Date: Thu, 24 Dec 2026 16:11:39 -0800
From: Wei Liu <wei.liu@kernel.org>
To: chunjie.zhu@citrix.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	xen-devel@lists.xenproject.org, jgross@suse.com, jbeulich@aol.com,
	sstabellini@kernel.org, wei.liu@kernel.org, paul@xen.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
Message-ID: <20261225001139.GB3036933@liuwe-devbox-debian-v2.local>
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>
X-purgate-ID: tlsNG-c201ff/1798157503-85B5D0FD-1B1CB3D5/10/79456720319
X-purgate-type: spam
X-purgate-size: 1172
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 03:29:18PM +0800, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> Wei Liu and Paul Durrant are listed as maintainers of the Xen network
> backend driver, but neither of them is active on it any more:
> 
> - Wei Liu confirmed by private email that he no longer works on
>   xen-netback and agreed to be removed.
> 
> - Paul Durrant stated in his QEMU MAINTAINERS patch that he is no
>   longer actively involved in the Xen Project:
>   https://patchew.org/QEMU/20260224112215.83355-1-paul@xen.org/
> 
> Remove both from the XEN NETWORK BACKEND DRIVER entry and add them to
> CREDITS for their work on the driver.
> 
> Thank you both for maintaining xen-netback for so many years.
> 
> Juergen Gross, who has reviewed and fixed xen-netback patches for a
> long time, agreed to take over as maintainer. Add myself as reviewer.
> 
> Link: https://lore.kernel.org/qemu-devel/20260224112215.83355-1-paul@xen.org/
> Link: https://lore.kernel.org/xen-devel/73655b31-46ef-4492-aad0-11302e3c30d8@suse.com/
> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>

Acked-by: Wei Liu <wei.liu@kernel.org>

