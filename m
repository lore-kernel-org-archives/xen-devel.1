Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989E4606A333
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUku3K6V
Received: from list by lists.xenproject.org with outflank-mailman.1511247.1703685 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYuJb-0005Yo-PM; Thu, 03 Dec 2026 00:04:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511247.1703685; Thu, 03 Dec 2026 00:04:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYuJb-0005Yh-Ku; Thu, 03 Dec 2026 00:04:47 +0000
Received: by outflank-mailman (input) for mailman id 1511247;
 Thu, 03 Dec 2026 00:04:46 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYuJa-0005Y5-5r
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 00:04:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYuJZ-00CwRb-2q
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 01:04:45 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10b1f8-8faa-0a2a0a5109dd-0a2a4505d21a-32
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:04:45 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10b21b-4cb1-0a2a45050019-aceafc1fcfb2-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:04:44 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AC382456F3;
 Thu,  3 Dec 2026 00:04:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4829B1F00893;
 Thu,  3 Dec 2026 00:04:40 +0000 (UTC)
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
	s=k20260515; t=1796256282;
	bh=a8ecPQuXfrOlYwAF/fBy9B6fJkKpBXfcDv4IG9Ict4Y=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=BUku3K6VskwP8OJ76o/H0r2Dgi1J5ksCi4LPJlM9vj27K8bmMtPQLjFoa0t7HQS7a
	 Qo1ujOa60Sxr2TYZJavbVB/8/L2DKeBrgh0sstz1atxXSmyn0mSph5hTGoJfXDmvpo
	 NNNKRGRIEcTf7xGP4KLvYl8lXj3zwf7PXDZrG6gsmBCmCQfAh8jbEDWC4h/HXykZif
	 dZtKayiEwA6RyObxNE88CEbSCPNfPTDjvttrW0etDWL++yjENHACsj025b58NmkT+c
	 YXkA8Jpgf6idOvJO8vGVmFY47B4in3TN8t3InVlAY7RLPfRlTVo4zGqS9V4Tr6bXrF
	 05SqvT1iQO58g==
Date: Wed, 2 Dec 2026 16:04:39 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Teddy Astie <teddy.astie@vates.tech>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    "Daniel P. Smith" <dpsmith@apertussolutions.com>
Subject: Re: [PATCH v12 0/6] Implement CPU hotplug on Arm
In-Reply-To: <cover.1795775931.git.mykyta_poturai@epam.com>
Message-ID: <b3d25ede-a829-32e5-66c7-7059d636e6b0@kernel.org>
References: <cover.1795775931.git.mykyta_poturai@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1796256285-728B62A1-9E2BBBB7/0/0
X-purgate-type: clean
X-purgate-size: 2751
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pushed

On Fri, 27 Nov 2026, Mykyta Poturai wrote:
> This series implements support for CPU hotplug/unplug on Arm. To achieve
> this, several things need to be done:
> 
> 1. XEN_SYSCTL_CPU_HOTPLUG_* calls implemented on Arm64.
> 2. Enabled building of xen-hptool.
> 3. Migration of irqs from dying CPUs implemented.
> 
> Tested on QEMU and R-Car Gen5 HW.
> 
> v11->v12:
> * rebase
> * move irq rebalance notifier from CPU_DEAD to CPU_DYING
> 
> v10->v11:
> * rebase
> * see individual patches
> 
> v9->v10:
> * rebase
> * see individual patches
> 
> v8->v9:
> * rebase
> * see individual patches
> 
> v7->v8:
> * see individual patches
> 
> v6->v7:
> * new patch "Kconfig: Make cpu hotplug configurable
> 
> v5->v6:
> * see individual patches
> 
> v4->v5:
> * drop merged patches
> * combine "smp: Move cpu_up/down helpers to common code" with 
>   "arm/sysctl: Implement cpu hotplug ops"
> * see individual patches
> 
> v3->v4:
> * add irq migration patches
> * see individual patches
> 
> v2->v3:
> * add docs
> 
> v1->v2:
> * see individual patches
> 
> Mykyta Poturai (6):
>   arm/irq: Keep track of irq affinities
>   arm/irq: Migrate IRQs during CPU up/down operations
>   Kconfig: Make cpu hotplug configurable
>   arm/sysctl: Implement cpu hotplug ops
>   tools: Allow building xen-hptool without CONFIG_MIGRATE
>   docs: Document CPU hotplug
> 
>  docs/misc/cpu-hotplug.txt         | 102 +++++++++++
>  tools/misc/Makefile               |   9 +-
>  tools/misc/xen-hptool-x86.c       | 278 ++++++++++++++++++++++++++++
>  tools/misc/xen-hptool.c           | 293 ++----------------------------
>  tools/misc/xen-hptool.h           |  15 ++
>  xen/arch/arm/Kconfig              |   1 +
>  xen/arch/arm/gic-vgic.c           |   2 +
>  xen/arch/arm/irq.c                |  79 +++++++-
>  xen/arch/arm/smp.c                |  11 ++
>  xen/arch/arm/vgic.c               |  14 +-
>  xen/arch/arm/vgic/vgic-mmio-v2.c  |  11 +-
>  xen/arch/arm/vgic/vgic.c          |  21 ++-
>  xen/arch/x86/Kconfig              |   1 +
>  xen/arch/x86/include/asm/smp.h    |   3 -
>  xen/arch/x86/platform_hypercall.c |  12 ++
>  xen/arch/x86/smp.c                |  35 +---
>  xen/arch/x86/sysctl.c             |  23 ++-
>  xen/common/Kconfig                |  11 ++
>  xen/common/smp.c                  |  35 ++++
>  xen/common/sysctl.c               |  32 ++++
>  xen/include/xen/smp.h             |   6 +
>  xen/xsm/flask/hooks.c             |   2 +-
>  22 files changed, 656 insertions(+), 340 deletions(-)
>  create mode 100644 docs/misc/cpu-hotplug.txt
>  create mode 100644 tools/misc/xen-hptool-x86.c
>  create mode 100644 tools/misc/xen-hptool.h
> 
> -- 
> 2.56.1
> 

