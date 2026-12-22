Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BB6606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr2ChRUF
Received: from list by lists.xenproject.org with outflank-mailman.1544747.1719931 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfqGC-00071Z-Ao; Tue, 22 Dec 2026 03:09:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544747.1719931; Tue, 22 Dec 2026 03:09:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfqGC-00071S-6y; Tue, 22 Dec 2026 03:09:56 +0000
Received: by outflank-mailman (input) for mailman id 1544747;
 Tue, 22 Dec 2026 03:09:54 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xfqGA-00071L-Kx
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 03:09:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfqG9-00Eh1l-CM
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 04:09:53 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29e9d3-8faa-0a2a0a5109dd-0a2a4505b900-12
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 04:09:53 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29e9ff-4cb1-0a2a45050019-aceafc1fa8ae-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 04:09:53 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0FB0741377;
 Tue, 22 Dec 2026 03:09:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49FD1F000D9;
 Tue, 22 Dec 2026 03:09:49 +0000 (UTC)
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
	s=k20260515; t=1797908990;
	bh=Afjr5JFAVltGNE54yiAv3hF7graUdDG5UVw5/K/V3Js=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=nr2ChRUFPGzRUHfg9/5spfYXGxD4G8RcYu9gUr1Vblb0y9B5wHcTnqd5WeR8JP0M8
	 mq0/7OcoYuC6Ix4qAtZFs0DaOEyAW9HnGKjmlQgX8kh7pMoyqo0VPokOKXmM3eQ4yc
	 Olkev6/UiWZ2FeWbT5SIi6GZeTlkTX2Q9obvwzgaYg2zGvpG7TtI5dumYdQ0MoymIB
	 ju/sxpmN4JAyRTKObuyg/4BwrJL1jOGweeaf3fh5t6zJoJbpH5+otfNrx/eDshTAb7
	 9xAdVC9GtRmre17SB+DYAUNR8NbUWmlpl7IEnAPQcJm1tNhuDEwLEXR2rwdpgzS2ZG
	 PeasN50AIPAiA==
Date: Mon, 21 Dec 2026 19:09:48 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, alejandro.garciavallejo@amd.com, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v4 4/4] xen/rcu: remove references to grace periods
In-Reply-To: <4e8cae85986614010509dce74cff38262262a3cc.1797859711.git.roger.pau@amd.com>
Message-ID: <2a46bc92-f3dd-25ed-ec0f-cc3c7a67e0f4@kernel.org>
References: <cover.1797859711.git.roger.pau@amd.com> <4e8cae85986614010509dce74cff38262262a3cc.1797859711.git.roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-2113289728-1797908990=:287239"
X-purgate-ID: tlsNG-c201ff/1797908993-245122A1-7501AB59/0/0
X-purgate-type: clean
X-purgate-size: 806
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-2113289728-1797908990=:287239
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Mon, 21 Dec 2026, Roger Pau Monne wrote:
> The RCU implementation no longer has grace periods.  A callback is
> executed once no CPU is inside an RCU critical section entered before the
> callback was queued.
> 
> Adjust the comments and the documentation of the rcu-idle-timer-period-ms
> option, which still mention grace periods.
> 
> No functional change.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
--8323329-2113289728-1797908990=:287239--

