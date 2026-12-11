Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E204606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=bEyuEygY
Received: from list by lists.xenproject.org with outflank-mailman.1523188.1710112 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqkn-0004pq-ST; Fri, 11 Dec 2026 02:53:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523188.1710112; Fri, 11 Dec 2026 02:53:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqkn-0004pj-NT; Fri, 11 Dec 2026 02:53:01 +0000
Received: by outflank-mailman (input) for mailman id 1523188;
 Fri, 11 Dec 2026 02:53:01 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xbqkn-0004pc-1c
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 02:53:01 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqkm-00000007XEa-37Nn;
 Fri, 11 Dec 2026 02:53:00 +0000
Received: from [158.140.56.121] (helo=[10.30.129.112])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqkm-0000000Bi5j-2XKE;
 Fri, 11 Dec 2026 02:53:00 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=xen.org;
	s=20200302mail; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=5DBYItHg9yr4sx7apX6eEdHoRV8sGGZCmP5Uhwzt3Ec=; b=bEyuEygYheSiqqpzc2y5+skQOI
	zQSv1aVtZtZfL2E9R0v7JfmNVxEE27Jf4YPjX26Uq5EqHazQfK+PH8mcipDl487xhDjayl3bB2Q9u
	uOTjKkqML/oHJit3Uwwj1kQ6Emuu33RZ+4u0EustesV0hZhokWCgPDa5/2saTteaa7ho=;
Message-ID: <255dfc0e-fd1b-48f0-9545-9af46a1cfa95@xen.org>
Date: Thu, 10 Dec 2026 18:52:59 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: vgic-v3: report sufficient INTID bits for
 extended SPIs
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261210184733.329038-1-mykola_kvach@epam.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261210184733.329038-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 10/12/2026 10:47, Mykola Kvach wrote:
> A virtual-layout domain with extended SPIs advertises the ESPI range
> in GICD_TYPER but still reports a 10-bit interrupt identifier.
> Extended SPIs require at least 13 bits (Arm IHI 0069H.b section 2.2).
> 
> Select the width according to whether the first extended SPI exists
> in the domain. Ordinary SPI domains continue to advertise 10 bits and
> domains using the host layout retain the hardware value.
> 
> Fixes: 93eecb2c4b88 ("xen/arm: vgic-v3: add emulation of GICv3.1 eSPI registers")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
>   xen/arch/arm/vgic-v3.c | 11 +++++------
>   1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/xen/arch/arm/vgic-v3.c b/xen/arch/arm/vgic-v3.c
> index 16e9d0cbad..eed6d43505 100644
> --- a/xen/arch/arm/vgic-v3.c
> +++ b/xen/arch/arm/vgic-v3.c
> @@ -1851,13 +1851,12 @@ static int vgic_v3_domain_init(struct domain *d)
>           d->arch.vgic.rdist_regions[0].first_cpu = 0;
>   
>           /*
> -         * TODO: only SPIs for now, adjust this when guests need LPIs.
> -         * Please note that this value just describes the bits required
> -         * in the stream interface, which is of no real concern for our
> -         * emulation. So we just go with "10" here to cover all eventual
> -         * SPIs (even if the guest implements less).
> +         * Normal SPIs need 10 INTID bits, extended SPIs need 13.
> +         * If domains using the virtual layout gain LPI support, advertise
> +         * at least 14 INTID bits here.

I am fine with the new wording. However, we will eventually want to 
expose an ITS to guest with PCI passthrough. So I would prefer if we 
keep "TODO" in front. This is easier to grep.

>            */
> -        d->arch.vgic.intid_bits = 10;
> +        d->arch.vgic.intid_bits =
> +            vgic_is_valid_line(d, ESPI_BASE_INTID) ? 13 : 10;

I think the check would be a bit more obvious if we directly check 
d->arch.vgic.nr_espis.


>       }
>   
>       ret = vgic_v3_its_init_domain(d);

Cheers,

-- 
Julien Grall


