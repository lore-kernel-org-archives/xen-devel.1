Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35939606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m75n/xTE
Received: from list by lists.xenproject.org with outflank-mailman.1545935.1721073 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBsa-0000QU-LR; Wed, 23 Dec 2026 02:15:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545935.1721073; Wed, 23 Dec 2026 02:15:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBsa-0000QN-I7; Wed, 23 Dec 2026 02:15:00 +0000
Received: by outflank-mailman (input) for mailman id 1545935;
 Wed, 23 Dec 2026 02:14:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBsY-0000Ok-P1
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:14:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBsY-005dOX-61
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:14:58 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2e59-e002-0a2a0a5209dd-0a2a450ce0f8-28
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:14:58 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2ea0-f479-0a2a450c0019-ac6904fea936-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:14:57 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B8A46154C;
 Wed, 23 Dec 2026 02:14:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0C9C1F000DB;
 Wed, 23 Dec 2026 02:14:54 +0000 (UTC)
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
	s=k20260515; t=1797992095;
	bh=W2wV/WVpeSRpCtWBh6/3SRsNADGn5nsZY6/gmQZIrZ4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=m75n/xTExFQtTnotxeA8SvGMprWQZBsSI7KcpgWPjCcOmDd9Czz7AhyWCR2iGG8Ow
	 Ien/YT74fVjkA64KxtNsXIkhDXsUyO0n4FzzizIdu42j1pz14RmJ0hjiNcfeC6GB9U
	 CGZliF1x4+CuOELbaBeQyEDxFYcwU8FdPp89ikXBmkbUcYqp321VrooYMFJE0I5xwZ
	 50u/uoLPWPrsxJLX0AI8cH3XcG/CCrN7MHlvCpyLPG/w5Y2E4wtBEeRhdUyjL8MbRr
	 xs3XKBivEGH0gUI44D85LmHaQh6HZ/Q+rl5+pKKj3ZE8V+34nYg/uQw4AxAbPrWU8D
	 9KnpPUqRdn08A==
Date: Tue, 22 Dec 2026 18:14:54 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
cc: qemu-devel@nongnu.org, Stefano Stabellini <sstabellini@kernel.org>, 
    Markus Armbruster <armbru@redhat.com>, xen-devel@lists.xenproject.org, 
    Anthony PERARD <anthony@xenproject.org>, 
    "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
Subject: Re: [RFC PATCH] hw/xen: Remove dead xen_set_dynamic_sysbus()
In-Reply-To: <20261215213322.71121-1-philmd@oss.qualcomm.com>
Message-ID: <3269ccf2-acff-edc1-bc1b-ec556c4d7c2f@kernel.org>
References: <20261215213322.71121-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1967137287-1797992095=:287239"
X-purgate-ID: tlsNG-d25034/1797992098-034D7A5B-73F98776/0/0
X-purgate-type: clean
X-purgate-size: 886
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1967137287-1797992095=:287239
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Tue, 15 Dec 2026, Philippe Mathieu-Daudé wrote:
> Since commit b1b68e1094af ("xen: Add only xen-sysdev to
> dynamic sysbus device list") xen_set_dynamic_sysbus()
> allows only TYPE_XENSYSDEV, and then with commit
> 74c505c6fde4 ("xen-sysdev: Remove user_creatable flag")
> that type can only be used internally by xen_be_init(),
> so the allow list entry is dead. No machine allowed
> TYPE_XENBACKEND either. Remove the function.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>
--8323329-1967137287-1797992095=:287239--

