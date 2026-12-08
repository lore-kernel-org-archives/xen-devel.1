Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72C2606A32F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWWwZciG
Received: from list by lists.xenproject.org with outflank-mailman.1517840.1706578 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalIL-0002xD-QC; Tue, 08 Dec 2026 02:51:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517840.1706578; Tue, 08 Dec 2026 02:51:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xalIL-0002x5-Kb; Tue, 08 Dec 2026 02:51:09 +0000
Received: by outflank-mailman (input) for mailman id 1517840;
 Tue, 08 Dec 2026 02:51:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xalIK-0002wz-Lb
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 02:51:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xalIJ-0041Jt-VO
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:51:07 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b17704f-bab6-0a2a0a5309dd-0a2a450bce9e-46
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:51:07 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b17709a-b7e8-0a2a450b0019-ac6904fe9cb4-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:51:07 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6717B6246C;
 Tue,  8 Dec 2026 02:51:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490F61F00A04;
 Tue,  8 Dec 2026 02:51:04 +0000 (UTC)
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
	s=k20260515; t=1796698266;
	bh=/inSFrgHJ5TMX3Ouvut+yj40jfEAaBLPsgQDA2D2U2c=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=IWWwZciGKWQT8kP4uZK2SBxqy11BCvzXDgnpnu0/up30zDYU//gyCgUkaCYjbwYqy
	 nO3B5uEHFj/iZcZZhpu2LxJ9Z6NiRzYQV585kgVlX3uLnJsV3mLvsyRWeJ/f6pLtEX
	 Do7y3kFuaeReZNpWBjHwuyDmX4FAr+83dhodEeqDtbTCxkeOu8nV8iHR4eg3XTSr7I
	 KhcmSIHfKfYXO+Zqk2bt2UtlZPjHNdoNseXNPdxKAKf2CLyBXee/fZ6UO7u8qnTg2S
	 HHhCeOsdEeb433IJrmAt+qYqwc3x8xT5YmiNlhni78mmPtIOCHK74gCx8uhCm9yP2Z
	 tUbhr6anxuNJQ==
Date: Mon, 7 Dec 2026 18:51:03 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jbeulich@suse.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Mykyta Poturai <Mykyta_Poturai@epam.com>, 
    Rahul Singh <rahul.singh@arm.com>
Subject: Re: [PATCH v15 14/15] xen/arm: Add vPSCI SYSTEM_SUSPEND policy
In-Reply-To: <20261207111141.115311-15-mykola_kvach@epam.com>
Message-ID: <6e8af7b1-b97e-8e71-a214-3a9d4a279425@kernel.org>
References: <20261207111141.115311-1-mykola_kvach@epam.com> <20261207111141.115311-15-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1796698267-1AAD89EA-31DEF105/0/0
X-purgate-type: clean
X-purgate-size: 3286
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026, Mykola Kvach wrote:
> Introduce CONFIG_HAS_HWDOM_SYSTEM_SUSPEND as an architecture-selected
> capability for platforms where the hardware domain can be parked with
> SHUTDOWN_suspend without calling hwdom_shutdown().
> 
> Expose PSCI SYSTEM_SUSPEND as a vPSCI operation for all domains. For
> non-control domains, including the hardware domain when it is not acting
> as a control domain, the call is handled as a guest/domain suspend request
> and parks the domain in SHUTDOWN_suspend.
> 
> A non-control domain can suspend only while a control domain exists to
> resume it using XEN_DOMCTL_resumedomain. Return PSCI_DENIED otherwise,
> including in a dom0less setup with no control domain.
> 
> Control domains need additional sequencing because their SYSTEM_SUSPEND
> request is used to coordinate host-wide suspend. A non-last awake control
> domain may be parked in SHUTDOWN_suspend without requiring the host
> suspend path to be available. The last awake control domain is treated as
> the point where the request becomes a host-suspend request, and it may
> only proceed when all non-control domains are already in SHUTDOWN_suspend
> and the host suspend path is available.
> 
> Keep the control-domain sequencing and domain-readiness checks out of
> PSCI_FEATURES. They are per-attempt runtime conditions rather than stable
> PSCI function availability. Advertise SYSTEM_SUSPEND as implemented by
> vPSCI and report attempt-time policy failures as PSCI_DENIED.
> 
> Select HAS_HWDOM_SYSTEM_SUSPEND independently from CONFIG_SYSTEM_SUSPEND
> so that SHUTDOWN_suspend from the hardware domain can be treated as a
> domain suspend state rather than as a hardware-domain initiated host
> shutdown. This does not by itself imply that host-wide suspend is
> available.
> 
> Keep the !MPU condition to preserve the existing hardware-domain shutdown
> behaviour on MPU systems. This series does not add suspend support for
> Cortex-R, and suspend/resume has not been tested there. Hardware-domain
> suspend also applies to ARM32 MMU systems: Xen keeps running and a
> separate control domain can resume the hardware domain.
> 
> Add host_system_suspend_allowed() to combine the host PSCI SYSTEM_SUSPEND
> capability with runtime blockers reported by Xen-owned subsystems. Add
> runtime blockers for registered serial, IOMMU, GIC and SMMUv3 MSI IRQ
> paths lacking suspend/resume support. These blockers are runtime based,
> so they only apply to drivers or paths that Xen actually uses on the
> platform. For SMMUv3, the blocker applies only when Xen actually uses the
> MSI IRQ path, since resume does not restore the SMMU *_IRQ_CFGn MSI
> registers yet.
> 
> Block host suspend when Xen uses an R-Car Gen4 PCIe controller. The
> PCIe BDF-to-OSID registers are not saved and restored yet. This does
> not affect normal IPMMU use or guest-only suspend.
> 
> Add a struct domain forward declaration to xen/suspend.h so the generic
> header can expose arch_domain_resume() without requiring a full domain.h
> include.
> 
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> Reviewed-by: Bertrand Marquis <bertrand.marquis@arm.com> # ARM, ARM SMMUv3

Acked-by: Stefano Stabellini <sstabellini@kernel.org>

