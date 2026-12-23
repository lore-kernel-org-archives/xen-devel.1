Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C000606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2qcd3h8
Received: from list by lists.xenproject.org with outflank-mailman.1545845.1720929 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgB37-00021w-Iv; Wed, 23 Dec 2026 01:21:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545845.1720929; Wed, 23 Dec 2026 01:21:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgB37-00021p-FW; Wed, 23 Dec 2026 01:21:49 +0000
Received: by outflank-mailman (input) for mailman id 1545845;
 Wed, 23 Dec 2026 01:21:49 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgB37-00021j-30
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:21:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgB36-000Z0N-G8
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:21:48 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b21e7-2eae-0a2a0a5409dd-0a2a4509a10e-28
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:21:48 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b222b-be1a-0a2a45090019-ac6904fe9056-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:21:48 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7CB65611E8;
 Wed, 23 Dec 2026 01:21:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A911F000D9;
 Wed, 23 Dec 2026 01:21:44 +0000 (UTC)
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
	s=k20260515; t=1797988906;
	bh=CjFaNxFmJfQyEvpJNuZdlREQ3lwWcTCENuEjSSp3cjM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Q2qcd3h8eJT0I7rqJPACmAJVc4IrLMnwR38E1FBz5NHMqGDwqgzXt1Kqr/wdENRPJ
	 sGfLGKPOMOujrrt27LwxFARBaL+yxF6W1bjKnVq1gLiznbJmo5CCmxzQIjF8YOiDf0
	 QKHmSFjjbmbAaN9TPayTOR3bycbGpBpHnTGD7tShzEzw6RLBqtBMZSm8ATK9Fwh8jG
	 Lv0qdXF2WpF8AackivSokF+KTbws+p0RY04tBa02PiPaf7XX4okwHuvlcsX4Ecs8Ap
	 8o/sRxykQJCd7QQYmku4X2cnUt3NBiK/U69tP+6cc56q17bWUNmMZpuc5McQQNNCL5
	 Je0czAJ4sxE3A==
Date: Tue, 22 Dec 2026 17:21:44 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    Bjorn Helgaas <bhelgaas@google.com>, xen-devel@lists.xenproject.org, 
    linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xen/pcifront: Cancel the AER work after unbinding the
 event channel
In-Reply-To: <20261222012334.1125418-2-oss.patchbox@gmail.com>
Message-ID: <e238cca3-87e0-35b7-7a92-d9790cb6adcf@kernel.org>
References: <20261222012334.1125418-2-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-bad1c0/1797988908-FC212034-C55EE985/0/0
X-purgate-type: clean
X-purgate-size: 562
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026, Yuho Choi wrote:
> free_pdev() cancels op_work before it unbinds the event channel. A
> backend event that arrives in between makes pcifront_handler_aer()
> queue the work again, and the work then runs after pdev and the shared
> info page have been freed.
> 
> Cancel the work after unbind_from_irqhandler(), when nothing can queue
> it any more.
> 
> Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


