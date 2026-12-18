Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA38E606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glRH+kuZ
Received: from list by lists.xenproject.org with outflank-mailman.1541181.1718489 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehjD-0000hr-Gq; Fri, 18 Dec 2026 23:51:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541181.1718489; Fri, 18 Dec 2026 23:51:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehjD-0000hk-Du; Fri, 18 Dec 2026 23:51:11 +0000
Received: by outflank-mailman (input) for mailman id 1541181;
 Fri, 18 Dec 2026 23:51:10 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xehjC-0000gP-BD
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:51:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehjB-00EAQp-9E
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:51:09 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c6de-2eae-0a2a0a5409dd-0a2a4509d9f4-12
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:51:09 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c6eb-be1a-0a2a45090019-aceafc1fe6d2-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:51:09 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 13D5D4443E;
 Fri, 18 Dec 2026 23:51:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2E31F000D9;
 Fri, 18 Dec 2026 23:51:05 +0000 (UTC)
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
	s=k20260515; t=1797637867;
	bh=/Ke9XXOXN5GgW0lQ7/9CFmmnciEArjjxf9tv/uQZ21g=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=glRH+kuZqHkHfueA/XIbTMuVXcO7Lwg4h3bNolQpgHYsqq57UzHGfAzbEr19EyK2O
	 ZjYsM2KysJtrimTonxe5hWXB3/I9do9/zz0d35NLsblTu9JYuea+MOrpegMfb7Hz46
	 4vBc3XVFCmNdZhatcW6+0zdOk3y12ogNKL2CTv2BOpMaIeSGqSrdYil0XXiJfraliw
	 QhXJcyaKCmOIN/XjPbJSST9JFHjju59agihhdLBmk5sPJMCvxneD5kVWouM3jVBk95
	 5aoLXJUvOw109nJnj3sgVecdgvJC/XvA8ncCON1ODwdK15cmYOlPn17VDVcg0kkwwU
	 Owrj8ABuph6eg==
Date: Fri, 18 Dec 2026 15:51:05 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v3 2/2] xen/arm: vITS: ignore INV for an unbound event
In-Reply-To: <20261218221922.270169-3-mykola_kvach@epam.com>
Message-ID: <20bab14c-9e51-f646-7773-8df943ebbe05@kernel.org>
References: <20261218221922.270169-1-mykola_kvach@epam.com> <20261218221922.270169-3-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-bad1c0/1797637869-BC8C9034-013CE377/0/0
X-purgate-type: clean
X-purgate-size: 939
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Mykola Kvach wrote:
> INV rejects INVALID_LPI in the guest's translation table, but a nonzero
> entry does not mean Xen has bound the event to that LPI. MAPD allocates
> a zeroed pending_irq for every event, with p->irq set to 0 and NULL
> queue list pointers until MAPTI or MAPI binds it.
> 
> update_lpi_property() uses p->irq to index the property table. For an
> unbound slot this reads below the table base, and if that address is
> mapped, update_lpi_vgic_status() can dereference NULL in
> gic_remove_from_lr_pending() and crash Xen. If the slot was reset by
> DISCARD or belongs to another LPI, INV updates the wrong interrupt.
> 
> Check that the slot is bound to the translated LPI before refreshing
> its properties.
> 
> Fixes: e115e7c3e04e ("ARM: vITS: handle INV command")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

