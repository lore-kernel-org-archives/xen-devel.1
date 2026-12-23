Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1E1606A333
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irnpE9Yz
Received: from list by lists.xenproject.org with outflank-mailman.1545931.1721062 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBsG-0008VD-Ec; Wed, 23 Dec 2026 02:14:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545931.1721062; Wed, 23 Dec 2026 02:14:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBsG-0008V6-Bo; Wed, 23 Dec 2026 02:14:40 +0000
Received: by outflank-mailman (input) for mailman id 1545931;
 Wed, 23 Dec 2026 02:14:39 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBsF-0008V0-B6
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:14:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBsE-00EhTd-Kp
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:14:38 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2e47-2eae-0a2a0a5409dd-0a2a450581ec-36
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:14:38 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2e8c-4cb1-0a2a45050019-aceafc1fedf4-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:14:38 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4A04F450C1;
 Wed, 23 Dec 2026 02:14:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425E71F000DB;
 Wed, 23 Dec 2026 02:14:35 +0000 (UTC)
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
	s=k20260515; t=1797992076;
	bh=5L5ROIop3DGWr+yyqXxKqHLrZ5sQECqnifPHyIVk9Yk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=irnpE9YzZ0aBse70twZAdoqr7z0p7VXmHhHAOotqFlnXlsXqb1pXxrJldjk5OvTHR
	 KhXrgY6n1XE9CUI9Em7hBpoGkVfgUQ8YZZUet0CD+kjtFnROrMd1zCMk5NZNKkMtRL
	 WAzKmAkdkhY4gzCS1UhClErahGMr9M0ys8w5DVKcc/xifG73mCibH8ZUryhVFuqeEo
	 upSR7+wf2pvoO2gIzoRA8/MifurclM5TssBUfomiRVeeg1kdAXeGzrm8r44bEeZVrs
	 LkXlVo570qbkvdIru8EL8qllTnYeOL2CIKvFtdxt7gsbGWZ6hglgYzEPXFLuDMkJFj
	 6S7c8PbwUaFJA==
Date: Tue, 22 Dec 2026 18:14:34 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Keqin Zhang <2024302183046@whu.edu.cn>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] xen/pvcalls: deadlock in backend_disconnect() holding
 socket_lock across destroy_workqueue()
In-Reply-To: <179792717634.243262.9598188321358830915@whu.edu.cn>
Message-ID: <2a985161-27c3-0a71-7baf-a304cfe6f596@kernel.org>
References: <179792717634.243262.9598188321358830915@whu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797992078-72CB02A1-870F327C/0/0
X-purgate-type: clean
X-purgate-size: 5377
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026, Keqin Zhang wrote:
> Hi,
> 
> During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
> deadlock in the Xen pvcalls backend driver when backend_disconnect()
> tears down passive socket mappings while holding fedata->socket_lock.
> 
> I am sending this as a bug report rather than a patch because simply
> dropping fedata->socket_lock around teardown while fedata->irq is still
> bound opens concurrent request-ring races, whereas moving
> unbind_from_irqhandler() earlier conflicts with work items still calling
> notify_remote_via_irq(fedata->irq).
> 
> 1. Deadlock between backend_disconnect() and __pvcalls_back_accept()
> --------------------------------------------------------------------
> In drivers/xen/pvcalls-back.c:1003, backend_disconnect() acquires
> fedata->socket_lock via down(&fedata->socket_lock) at line 1014 and
> iterates fedata->socketpass_mappings (lines 1020-1032), calling
> pvcalls_back_release_passive() (line 1030) while still holding
> fedata->socket_lock:
> 
>   backend_disconnect() (drivers/xen/pvcalls-back.c:1014, holds fedata->socket_lock)
>   -> pvcalls_back_release_passive() (pvcalls-back.c:467)
>   -> destroy_workqueue(mappass->wq) (pvcalls-back.c:478)
> 
> Meanwhile, pvcalls_back_accept() (pvcalls-back.c:754) queues
> mappass->register_work (__pvcalls_back_accept) onto mappass->wq.
> __pvcalls_back_accept() (pvcalls-back.c:522) calls
> pvcalls_new_active_socket() (line 567), which attempts to acquire
> fedata->socket_lock:
> 
>   __pvcalls_back_accept() (drivers/xen/pvcalls-back.c:567)
>   -> pvcalls_new_active_socket() (pvcalls-back.c:316)
>   -> down(&fedata->socket_lock) (pvcalls-back.c:372)
> 
> If __pvcalls_back_accept() is pending or running on mappass->wq when
> backend_disconnect() calls pvcalls_back_release_passive(),
> destroy_workqueue(mappass->wq) waits for __pvcalls_back_accept() while
> __pvcalls_back_accept() blocks on fedata->socket_lock held by
> backend_disconnect().
> 
> Note also that backend_disconnect() currently drains
> fedata->socket_mappings (lines 1015-1018) before
> fedata->socketpass_mappings (lines 1020-1032), so any active
> sock_mapping created by __pvcalls_back_accept() during passive
> teardown would be added to fedata->socket_mappings after active sockets
> were already drained.
> 
> 2. Why a simple lock-drop in backend_disconnect() is unsafe
> -----------------------------------------------------------
> In backend_disconnect(), unbind_from_irqhandler(fedata->irq, dev) is
> called at line 1035, after the socket teardown loops and up(&fedata->socket_lock)
> at line 1033.
> 
> 1) Dropping fedata->socket_lock while fedata->irq is still active:
>    Releasing fedata->socket_lock around pvcalls_back_release_passive() /
>    pvcalls_back_release_active() allows the threaded IRQ handler
>    pvcalls_back_event() (pvcalls-back.c:896) -> pvcalls_back_work()
>    (pvcalls-back.c:868) to run concurrently and call pvcalls_back_bind()
>    (line 667), pvcalls_back_connect() -> pvcalls_new_active_socket()
>    (line 372), pvcalls_back_accept() (line 734), or pvcalls_back_poll()
>    (line 782).  New entries can be inserted into socketpass_mappings or
>    socket_mappings after backend_disconnect() finishes draining them and
>    before kfree(fedata) (line 1039), causing leaked sockets/workqueues
>    and use-after-free of fedata.
> 
> 2) Moving unbind_from_irqhandler(fedata->irq, dev) before teardown:
>    Simply unbinding fedata->irq before draining passive sockets is also
>    unsafe because __pvcalls_back_accept() (pvcalls-back.c:584-591) and
>    pvcalls_pass_sk_data_ready() (pvcalls-back.c:612-624) write to
>    fedata->ring and call notify_remote_via_irq(fedata->irq) before
>    mappass->sock is released and mappass->wq is destroyed.
> 
> 3. Possible fix directions
> --------------------------
> 1) Quiesce incoming frontend requests first (e.g. disable_irq(fedata->irq)
>    or mark fedata as disconnecting under socket_lock so pvcalls_back_event()
>    stops dispatching new commands), then tear down passive sockets
>    (releasing socket_lock around pvcalls_back_release_passive()) before
>    active sockets (releasing socket_lock around
>    pvcalls_back_release_active()), and finally call
>    unbind_from_irqhandler(fedata->irq, dev) before unmapping the ring and
>    freeing fedata.
> 2) Ensure pvcalls_back_accept() / pvcalls_back_poll() / pvcalls_back_listen()
>    also do not race with sockpass_mapping lookup-then-unlock against
>    pvcalls_back_release() while the event IRQ is active.
> 
> I have not reproduced this on hardware; it was found by code inspection
> against v7.4-rc4.  Maintainer guidance on the preferred teardown order
> would be appreciated.

Thanks, the deadlock is real. I suggest to do things in this order in
backend_disconnect():

1. disable_irq(fedata->irq) to stop new requests. The irq stays bound,
so notify_remote_via_irq() still works

2. Release passive sockets, dropping socket_lock around
pvcalls_back_release_passive() like pvcalls_back_release() does

3. Release active sockets

4. unbind_from_irqhandler(), unmap, free.

Would you send a patch?

All ring requests are handled one at a time in pvcalls_back_event(), so
I don't see the other races you mention.

