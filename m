Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77C7606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSYjWakW
Received: from list by lists.xenproject.org with outflank-mailman.1517849.1706586 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalNp-0003ZS-DJ; Tue, 08 Dec 2026 02:56:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517849.1706586; Tue, 08 Dec 2026 02:56:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalNp-0003ZL-9o; Tue, 08 Dec 2026 02:56:49 +0000
Received: by outflank-mailman (input) for mailman id 1517849;
 Tue, 08 Dec 2026 02:56:47 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xalNn-0003ZE-J2
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 02:56:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xalNm-00F9zo-L0
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:56:46 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b17718b-e002-0a2a0a5209dd-0a2a4507a85a-18
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:56:46 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1771ed-b4ea-0a2a45070019-ac6904fedcdc-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:56:46 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C4F29612A9;
 Tue,  8 Dec 2026 02:56:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BCF71F0092B;
 Tue,  8 Dec 2026 02:56:42 +0000 (UTC)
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
	s=k20260515; t=1796698604;
	bh=cknzgq/mEKc5haCSUDcAChzAFUmUx48uJeu9tTQGj30=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=nSYjWakW0roaIzJkVK0K8Oqi4qO0Yja8yhgd0PuCaVf1eB+VEZdNi7uaElP/dALYd
	 l8Z+NMozYEghk11auyv42pPIu6VohTi2+pRD+ndOVDSmXqPccOky5nR8aKQ04DUXyr
	 yMygeSwxJOBXlebhtck/1CXtAN41tLIyZcY2WRwRGLCk4I3IcpaFEzxP7YBErlLqxD
	 /Fxgg+8VORISwZhScqkUhO0wQwisIfnupvWOnhs794Y9KBdhuRVaB+5RNGel57YFV0
	 /e6T3Em7x9KmFFhWmO4pJ68JUYdrwOirhaB9Ro6l/UfLzJ1qTFsDMBhfRem/rrLOmx
	 k1W6aFZNpDcGA==
Date: Mon, 7 Dec 2026 18:56:41 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jbeulich@suse.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Jens Wiklander <jenswi@kernel.org>, Rahul Singh <rahul.singh@arm.com>, 
    Mykyta Poturai <Mykyta_Poturai@epam.com>
Subject: Re: [PATCH v15 00/15] Add initial Xen Suspend-to-RAM support on
 ARM64
In-Reply-To: <87zeugfvbn.fsf@epam.com>
Message-ID: <70524f6e-9623-3d1f-f71d-df793a226258@kernel.org>
References: <20261207111141.115311-1-mykola_kvach@epam.com> <87zeugfvbn.fsf@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1796698606-372DCAE4-A7C8532B/0/0
X-purgate-type: clean
X-purgate-size: 3262
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026, Volodymyr Babchuk wrote:
> Hi Mykola,
> 
> Mykola Kvach <Mykola_Kvach@epam.com> writes:
> 
> > This is part 2 of the ARM Xen system suspend/resume patch series, based
> > on earlier work by Mirela Simonovic and Mykyta Poturai.
> >
> > Part 1, covering guest suspend functionality, is already in mainline.
> >
> > NOTE: Host-wide suspend/resume support is guarded by CONFIG_SYSTEM_SUSPEND,
> > which can currently only be selected when UNSUPPORTED is set, and thus the
> > host suspend backend is neither enabled by default nor built in supported
> > configurations. The separate HAS_HWDOM_SYSTEM_SUSPEND policy bit only changes
> > how ARM treats SHUTDOWN_suspend from the hardware domain; it does not enable
> > the host-wide suspend backend by itself.
> >
> > This version is ported to Xen master and includes extensive improvements
> > based on reviewer feedback. The patch series restructures code to improve
> > robustness and maintainability, and implements initial ARM64 host-wide
> > Suspend-to-RAM support driven by control-domain PSCI SYSTEM_SUSPEND
> > requests. vPSCI also exposes SYSTEM_SUSPEND as a domain suspend operation
> > for all domains; attempt-time host-suspend policy failures are reported as
> > PSCI_DENIED rather than hidden through PSCI_FEATURES. A non-control domain
> > needs a control domain to resume it; otherwise its request is denied.
> >
> > Key updates in this series:
> >  - Introduced architecture-specific suspend/resume infrastructure
> >  - Integrated GICv2/GICv3 suspend and resume, including memory-backed context
> >    save/restore with error handling
> >  - Added time and IRQ suspend/resume hooks, ensuring correct timer/interrupt
> >    state across suspend cycles
> >  - Implemented proper PSCI SYSTEM_SUSPEND invocation and version checks
> >  - Added vPSCI SYSTEM_SUSPEND policy for domain suspend and host-wide
> >    control-domain sequencing
> >  - Improved state management and recovery in error cases during suspend/resume
> >  - Added support for IPMMU-VMSA/SMMUv3 context save/restore
> >  - Added support for GICv3 eSPI registers context save/restore
> >  - Added support for ITS registers context save/restore
> > ---
> >
> > Previous versions were tested on H3ULCB (R-Car Gen3) and Orange Pi 5
> > (Rockchip RK3588S). The early UART fix was tested on Orange Pi 5 with
> > cache coloring enabled. The Orange Pi 5 test branch includes additional
> > platform and UART fixes outside this series.
> > ---
> >
> > TODOs:
> >  - Enable "xl suspend" support on ARM
> >  - Add suspend/resume CI test for ARM (QEMU if feasible)
> >  - Add PCI suspend/resume and save/restore R-Car Gen4 PCIe OSID state
> > ---
> >
> > Detailed changelogs can be found in each patch.
> >
> > Changes in v15:
> > - Rebase onto current master, adapting patch 14 to pci-host-rcar.c.
> >   No functional changes.
> > - Clarify the commit message in patch 4 describing CPU_UP_CANCELED and
> >   CPU_RESUME_FAILED during system resume.
> > - Add received Reviewed-by tags.
> 
> Taking into account that you got R-b tags for all your patches, is there
> anything that needs to be reviewed? Or are you just waiting for
> committers here?

Pushed


