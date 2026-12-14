Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3D3606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUtnGLg2
Received: from list by lists.xenproject.org with outflank-mailman.1531026.1713599 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFmm-0000Mu-Hu; Mon, 14 Dec 2026 23:48:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531026.1713599; Mon, 14 Dec 2026 23:48:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFmm-0000Mn-F6; Mon, 14 Dec 2026 23:48:52 +0000
Received: by outflank-mailman (input) for mailman id 1531026;
 Mon, 14 Dec 2026 23:48:51 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdFmk-0000MK-V8
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:48:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdFmk-008WOZ-Bn
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:48:50 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b208038-e002-0a2a0a5209dd-0a2a450586ce-20
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:48:50 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b208060-4cb1-0a2a45050019-aceafc1fe26c-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:48:49 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 061284081B;
 Mon, 14 Dec 2026 23:48:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCCD91F01564;
 Mon, 14 Dec 2026 23:48:45 +0000 (UTC)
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
	s=k20260515; t=1797292127;
	bh=QgrcHN9QxHXt7GEvg5jOPGvdlmazsOJr1J93zkdX8rI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NUtnGLg2Z7jYgDMwIrbL3ksvX/Y+1N6eTipK2YLWDCOcHZ9JSkg5uJnNn+7sGn+F5
	 yhnrg6zPr1dP2+AfjHwQMpsKbey6YUGeA7K9yXeLiF6EBwmx4zPr84I8MZN8k10MC3
	 fviKWnLbRHV7BQl9UH6ltjBjb5yHF3Fv/reJcbVhnvFRiZBN9jc5nHbAB7YV4ja5/y
	 V3SZNTJ1NnYu5hwbt3nB2yIBWNwps8Eakknd/lh0tAmP72T7ZRkPq33Q6LVKpFOOae
	 bgQluqeQd+JRiYYPJkMzfDA6Kkh5kxauZjBCTM+hxgdS4lXQBCCr80L/IZFwuP4tUu
	 M2k+lJULxsa2g==
Date: Mon, 14 Dec 2026 15:48:44 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    "andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v4 2/2] xen/riscv: use the SBI SRST extension to reboot
 in machine_restart()
In-Reply-To: <MA0PR01MB9217BDA41313B1B67539609EFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Message-ID: <6d91c663-09c6-d0e7-7ad3-262faae884e1@kernel.org>
References: <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM> <MA0PR01MB9217BDA41313B1B67539609EFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797292130-73CB82A1-0A550C35/0/0
X-purgate-type: clean
X-purgate-size: 1470
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Anandu Padinhare wrote:
> machine_restart() just calls machine_halt(), which uses the legacy SBI
> v0.1 SHUTDOWN call, so every reboot request, including the one after a
> panic ("Reboot in five seconds..."), powers the system off instead of
> rebooting it. Commit 6471badeeec9 ("RISCV/shutdown: Implement
> machine_{halt,restart}()") left SRST support for later.
> 
> Probe for the SBI System Reset (SRST) extension in sbi_init() and add
> sbi_system_reset(). Use it in machine_restart() to request a cold
> reboot. If SRST isn't available or the call returns, fall back to
> machine_halt() as before. A failed reset request is logged.
> 
> Now that udelay() exists, also honour delay_millisecs before resetting
> or falling back.
> 
> As Arm and x86 do, call console_start_sync() first, so that pending
> console output is flushed before the reset. panic() already does this,
> but other callers, such as the 'R' debug key, don't.
> 
> A panic after sbi_init() but before preinit_xen_time() gets no delay,
> so it now reboots straight away, and one that happens on every boot
> becomes a reboot loop. With "noreboot", Xen powers off at the panic,
> as before.
> 
> Assisted-by: Claude
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Acked-by: Jan Beulich <jbeulich@suse.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


