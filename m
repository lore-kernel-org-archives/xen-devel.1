Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04509606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW5w+tjw
Received: from list by lists.xenproject.org with outflank-mailman.1511211.1703637 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYu2j-0008Te-GL; Wed, 02 Dec 2026 23:47:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511211.1703637; Wed, 02 Dec 2026 23:47:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYu2j-0008TX-C9; Wed, 02 Dec 2026 23:47:21 +0000
Received: by outflank-mailman (input) for mailman id 1511211;
 Wed, 02 Dec 2026 23:47:20 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYu2i-0008TR-SY
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 23:47:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYu2h-00CunY-RA
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 00:47:19 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10adf9-bab6-0a2a0a5309dd-0a2a4506c142-22
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:47:19 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10ae06-195a-0a2a45060019-ac6904fe9a56-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:47:19 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E6E466245F;
 Wed,  2 Dec 2026 23:47:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A79E1F0092F;
 Wed,  2 Dec 2026 23:47:15 +0000 (UTC)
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
	s=k20260515; t=1796255237;
	bh=WM402Bf0T6R1uqV4fsBrWVo7TG0eKLP1daNEBhH3dac=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=MW5w+tjwAVgrpjQTG95R6G3relshiI08BDvqWDRQfU4lLq+AVf+7qXw/c0BD1ZACo
	 h+0dXamrZl6P1f6WnYSkmHmui8dMrti8Kyro9pnxVGZ46szciYQZqSNfr4xmVIF5R0
	 +n1OetDe8vNnwOemKbEgeWx3NZlcmM899i10FcPt8gzumdt/1uGUOgLLk/rBT4MeqB
	 LvDdGBcsCQf5z+Nv7rOfuLrhT0/TSAQI0yDR88lFUgzoRxiqlruq95YLaFu4zCNJv/
	 bPmvFWdZbN9P7PTZurVP5cYdkAEMFr5B39gZQIsgvzbyRHOGM2eQhTaJX3HhAHl21/
	 UgMr5v0zBdY5Q==
Date: Wed, 2 Dec 2026 15:47:14 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jbeulich@suse.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Community Manager <community.manager@xenproject.org>
Subject: Re: [PATCH v2 0/3] Add R-Car Gen5 PCI host support
In-Reply-To: <20261130-rcar-gen5-pci-host-v2-0-f012dfbee7ec@epam.com>
Message-ID: <dd2cbddb-2009-a019-9b44-365044b371c3@kernel.org>
References: <20261130-rcar-gen5-pci-host-v2-0-f012dfbee7ec@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1796255239-F6C7777B-0DE38A37/0/0
X-purgate-type: clean
X-purgate-size: 1362
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

acked and pushed

On Mon, 30 Nov 2026, Mykyta Poturai wrote:
> Add R-Car Gen5 PCI host support to the existing Gen4 driver. Gen5 uses
> the same DesignWare integration and register layout, so one driver
> covers both.
> 
> Drop the generation number from the driver file and static symbols. Keep
> the rcar4_ prefix on the exported OSID helpers, as the BDF-to-OSID
> registers only exist on Gen4.
> 
> Add the "renesas,rcar-gen5-pcie6" compatible and skip the "app" register
> range on Gen5, as the hardware does not have it.
> 
> v1->v2:
> * new patch to check dw_pcie_host_probe() return value
> * add CHANGELOG entry
> * add pci-host-rcar.h to MAINTAINERS
> * address nits and collect tags
> 
> ---
> Mykyta Poturai (3):
>       pci/rcar: Check dw_pcie_host_probe() return value
>       pci/rcar: Rename PCI host rcar4 to rcar
>       pci/rcar: Add support for Gen5 PCI host
> 
>  CHANGELOG.md                                       |  2 +
>  MAINTAINERS                                        |  3 +-
>  xen/arch/arm/pci/Makefile                          |  2 +-
>  .../arm/pci/{pci-host-rcar4.c => pci-host-rcar.c}  | 53 ++++++++++++++--------
>  .../arm/pci/{pci-host-rcar4.h => pci-host-rcar.h}  |  6 +--
>  xen/drivers/passthrough/arm/ipmmu-vmsa.c           |  2 +-
>  6 files changed, 43 insertions(+), 25 deletions(-)


