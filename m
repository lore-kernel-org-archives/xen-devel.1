Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0435E606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoGT0sCR
Received: from list by lists.xenproject.org with outflank-mailman.1531194.1713771 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHeX-0005wa-9z; Tue, 15 Dec 2026 01:48:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531194.1713771; Tue, 15 Dec 2026 01:48:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHeX-0005wS-5b; Tue, 15 Dec 2026 01:48:29 +0000
Received: by outflank-mailman (input) for mailman id 1531194;
 Tue, 15 Dec 2026 01:48:27 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHeV-0005wE-SL
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:48:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHeV-00HAoI-83
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:48:27 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209c2c-bab6-0a2a0a5309dd-0a2a450a8f78-24
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:48:27 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209c69-f2d2-0a2a450a0019-aceafc1fc40e-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:48:26 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5A09943997;
 Tue, 15 Dec 2026 01:48:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7C31F00936;
 Tue, 15 Dec 2026 01:48:24 +0000 (UTC)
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
	s=k20260515; t=1797299305;
	bh=Z0QgXZxLL2GBRaJFwAcm4zuCcyWS0ftSb7Ee/uf/0sM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=AoGT0sCRXBjITJiBlsVHgXEShZCclDG/JxeDJ+AxC1ZBqwm45oxD6dQipEXti+ifd
	 Fe7WVpBlZR++leb67Fkeu2PbXEq9qqnF9DYnO/nRpzWAMvDOJKOZTH9ox1T48ZpIe7
	 wv3bXfCkJh0BywbFxZo83hX5bOeKO+LMJvT8UYEPo+4ThnXuPf5MZobxON5IrYC48I
	 BLN6GxZBwKlul3YnoEYPr8qLY6k+TazlkTIxn66XCl2BLImsV6pKmwl6z5QqeWAagF
	 3uuFBFEdz12v1nztOOces/NlXuY8JvVN+oIzs7lpHoZbOJ1pnotIs8LDF9Mywj9P95
	 p04VTkCE8fy0w==
Date: Mon, 14 Dec 2026 17:48:23 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 07/21] arm/device: address Misra C:2012 rule 13.1
In-Reply-To: <fa80c7bdb5e0e366f5b791f8f66b07de08556d0a.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <ed42b072-f73c-3754-fd59-d3b529f6fd1e@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <fa80c7bdb5e0e366f5b791f8f66b07de08556d0a.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-4011c0/1797299307-587CACFC-E01D504C/0/0
X-purgate-type: clean
X-purgate-size: 1795
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Dmytro Prokopchuk1 wrote:
> The initializer list of mr_data calls device_get_class(), which is
> covered by Misra C:2012 rule 13.1 ("Initializer lists shall not
> contain persistent side effects"). Use an intermediate variable to
> overcome this, following the existing own_device pattern in the same
> function.
> 
> No functional changes.
> 
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  xen/arch/arm/device.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/xen/arch/arm/device.c b/xen/arch/arm/device.c
> index ad50838b9f..4fbe25eb85 100644
> --- a/xen/arch/arm/device.c
> +++ b/xen/arch/arm/device.c
> @@ -254,6 +254,8 @@ int __overlay_init handle_device(struct domain *d, struct dt_device_node *dev,
>      int res;
>      paddr_t addr, size;
>      bool own_device = !dt_device_for_passthrough(dev);
> +    bool is_pci_hostbridge = has_vpci(d) &&
> +                             (device_get_class(dev) == DEVICE_PCI_HOSTBRIDGE);
>      /*
>       * We want to avoid mapping the MMIO in dom0 for the following cases:
>       *   - The device is owned by dom0 (i.e. it has been flagged for
> @@ -264,9 +266,7 @@ int __overlay_init handle_device(struct domain *d, struct dt_device_node *dev,
>      struct map_range_data mr_data = {
>          .d = d,
>          .p2mt = p2mt,
> -        .skip_mapping = !own_device ||
> -                        (has_vpci(d) &&
> -                        (device_get_class(dev) == DEVICE_PCI_HOSTBRIDGE)),
> +        .skip_mapping = !own_device || is_pci_hostbridge,
>          .iomem_ranges = iomem_ranges,
>          .irq_ranges = irq_ranges
>      };
> -- 
> 2.43.0
> 

