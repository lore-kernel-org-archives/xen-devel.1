Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621DC606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2QI8IxX
Received: from list by lists.xenproject.org with outflank-mailman.1517826.1706559 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalEj-0000qP-4D; Tue, 08 Dec 2026 02:47:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517826.1706559; Tue, 08 Dec 2026 02:47:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalEj-0000qI-1M; Tue, 08 Dec 2026 02:47:25 +0000
Received: by outflank-mailman (input) for mailman id 1517826;
 Tue, 08 Dec 2026 02:47:24 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xalEi-0000qC-8z
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 02:47:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xalEh-00C8Yo-IE
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:47:23 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b176fbb-bab6-0a2a0a5309dd-0a2a45028b8a-0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:47:23 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b176fb9-4900-0a2a45020019-aceafc1fa018-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:47:23 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3B7C643CBC;
 Tue,  8 Dec 2026 02:47:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4E321F00936;
 Tue,  8 Dec 2026 02:47:19 +0000 (UTC)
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
	s=k20260515; t=1796698041;
	bh=scJhGQ5Njmnum4DR5sF2Av54+E1hkd82AEate6S0BrM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=n2QI8IxXW1k66zroR2klbiFglsoXQh6nENV3HeHcTP8fffAYu+FGPysoTLcm/4blG
	 xiRfJjVWKiDPX6M8Vy96vZhnbhQ9Tv0Y/Tvpsnh/Q3xyu8z/gYlbEQbcUiex01QO7P
	 ki5GPX3v9y0IuU0x+cgAccdFqhkzODQVvFGu4FK3c4hBK7jjakPP8GVGeqgds1ej60
	 clYH3uqBMhGt5j6BIh1n+HGJnj1VUXrFEOFzhvilJyjJWzPh2COq6uR+wMGtwm8cMG
	 ZMJQ6KF9ol8qCIielQljwxRfmLrfvc7KWGtmYQ0jKp9eg7aqE/+rJMLNG6339O1oDs
	 WDytyya6TiZgg==
Date: Mon, 7 Dec 2026 18:47:18 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v15 04/15] xen/percpu: defer freeing per-CPU areas after
 resume failures
In-Reply-To: <20261207111141.115311-5-mykola_kvach@epam.com>
Message-ID: <b8d4fc96-513e-f0ad-2c4d-bac493b76d73@kernel.org>
References: <20261207111141.115311-1-mykola_kvach@epam.com> <20261207111141.115311-5-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1796698043-F07856C6-05740E26/0/0
X-purgate-type: clean
X-purgate-size: 1324
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026, Mykola Kvach wrote:
> CPU_UP_CANCELED normally completes cleanup for a failed cpu_up()
> attempt. During system resume, it unwinds that attempt and final
> cleanup is deferred until all CPUs have been tried. At that point,
> enable_nonboot_cpus() sends CPU_RESUME_FAILED for each CPU that
> failed to resume, while system_state is still SYS_STATE_resume.
> 
> On architectures which do not park offline CPUs, both notifications
> queue free_percpu_area(). The release metadata, including the rcu_head,
> is stored in that CPU's per-CPU area. The first callback may already
> have freed the area when the second notification arrives, or the same
> rcu_head may be queued twice. The CPU_RESUME_FAILED callbacks also need
> the area to clean up timers and CPU-pool state.
> 
> Skip the per-CPU release for CPU_UP_CANCELED during resume. Let
> CPU_RESUME_FAILED release the area after the other cleanup callbacks.
> 
> This prepares the common code for Arm system suspend. x86 parks offline
> CPUs, so the per-CPU notifier does not call free_percpu_area() for either
> CPU_UP_CANCELED or CPU_RESUME_FAILED.
> 
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> Reviewed-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>


