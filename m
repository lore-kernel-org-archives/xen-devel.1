Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2904B606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 23:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9ZR1JR5
Received: from list by lists.xenproject.org with outflank-mailman.1518761.1707417 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb4oN-0002Z6-3F; Tue, 08 Dec 2026 23:41:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518761.1707417; Tue, 08 Dec 2026 23:41:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb4oN-0002Yz-0a; Tue, 08 Dec 2026 23:41:31 +0000
Received: by outflank-mailman (input) for mailman id 1518761;
 Tue, 08 Dec 2026 23:41:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xb4oL-0002Xf-Ap
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 23:41:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xb4oK-00DcjP-O5
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 00:41:28 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b18956b-e002-0a2a0a5209dd-0a2a450cd52c-44
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 00:41:28 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1895a7-f479-0a2a450c0019-aceafc1fd976-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 00:41:28 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C5EFA44FBD;
 Tue,  8 Dec 2026 23:41:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1AA1F0092B;
 Tue,  8 Dec 2026 23:41:25 +0000 (UTC)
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
	s=k20260515; t=1796773286;
	bh=xTPgQaIS+IfurTAUt2CrG+TAowmcBqElx7Hr086P6ZY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=L9ZR1JR5iLZV5WQ9/+OVzgaKJobzFtKsPBspLoZl7feRctUNYayozkanLwcCyvH+o
	 +HgJSBWQmiyI7xopDs1qoBmZ2n/QM7ce94JguOmaJOmEI5fozrjTlIadTeCUCEMGXv
	 iK0/EMUg9iNH+XnZfs6coNEX1UYijZ5kO/joRtmruFvqJh9frd6xIMXa5z0lbv8kPF
	 Wu4GWwmUEyl1zo/+nJ4AqAZmm5FFaEy2u7w0wPgs7Pw/HTElQSh+5wahCOMMiHpkHD
	 VsivN075zjIv708IOoy8mJ4xspZ5Fc2vTEReP/c80AEbxw49lW8ZM5f0yX8KSweWzZ
	 ybAPKMUao8CZA==
Date: Tue, 8 Dec 2026 15:41:24 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 2/2] xen/iommu-dt: move the DT IOMMU probing to common
 code
In-Reply-To: <361bbee0bfb8622c5d8e7642eb0617e4a55f4cc1.1796743127.git.oleksii.kurochko@gmail.com>
Message-ID: <e0e7cfb8-3eb3-9f41-f4cb-819375ca3f92@kernel.org>
References: <cover.1796743127.git.oleksii.kurochko@gmail.com> <361bbee0bfb8622c5d8e7642eb0617e4a55f4cc1.1796743127.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1796773288-77ED2A5B-3CE50F9B/10/73395122804
X-purgate-type: spam
X-purgate-size: 7722
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026, Oleksii Kurochko wrote:
> iommu_hardware_setup(), which probes the IOMMUs described in the device
> tree, deferring the ones which ask for it, has nothing Arm specific:
> move it from drivers/passthrough/arm/iommu.c to
> drivers/passthrough/device_tree.c, along with the rest of the device
> tree based IOMMU support, so that other architectures using it don't
> need a copy of it.
> 
> x86, which doesn't select HAS_DEVICE_TREE_DISCOVERY, has its own
> iommu_hardware_setup(), so it isn't affected.
> 
> No functional change.
> 
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>


Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> ---
>  xen/drivers/passthrough/arm/iommu.c   | 79 ---------------------------
>  xen/drivers/passthrough/device_tree.c | 79 +++++++++++++++++++++++++++
>  2 files changed, 79 insertions(+), 79 deletions(-)
> 
> diff --git a/xen/drivers/passthrough/arm/iommu.c b/xen/drivers/passthrough/arm/iommu.c
> index 461e01703e7e..30c97afbcbb5 100644
> --- a/xen/drivers/passthrough/arm/iommu.c
> +++ b/xen/drivers/passthrough/arm/iommu.c
> @@ -16,19 +16,10 @@
>   */
>  
>  #include <xen/acpi.h>
> -#include <xen/device_tree.h>
>  #include <xen/iommu.h>
>  #include <xen/lib.h>
>  #include <xen/suspend.h>
>  
> -#include <asm/device.h>
> -
> -/*
> - * Deferred probe list is used to keep track of devices for which driver
> - * requested deferred probing (returned -EAGAIN).
> - */
> -static __initdata LIST_HEAD(deferred_probe_list);
> -
>  static const struct iommu_ops *iommu_ops;
>  
>  const struct iommu_ops *iommu_get_ops(void)
> @@ -54,76 +45,6 @@ void __init iommu_set_ops(const struct iommu_ops *ops)
>  #endif
>  }
>  
> -int __init iommu_hardware_setup(void)
> -{
> -    struct dt_device_node *np, *tmp;
> -    int rc;
> -    unsigned int num_iommus = 0;
> -
> -    dt_for_each_device_node(dt_host, np)
> -    {
> -        rc = device_init(np, DEVICE_IOMMU, NULL);
> -        if ( !rc )
> -            num_iommus++;
> -        else if ( rc == -EAGAIN )
> -        {
> -            /*
> -             * Nobody should use device's domain_list at such early stage,
> -             * so we can re-use it to link the device in the deferred list to
> -             * avoid introducing extra list_head field in struct dt_device_node.
> -             */
> -            ASSERT(list_empty(&np->domain_list));
> -
> -            /*
> -             * Driver requested deferred probing, so add this device to
> -             * the deferred list for further processing.
> -             */
> -            list_add(&np->domain_list, &deferred_probe_list);
> -        }
> -        /*
> -         * Ignore the following error codes:
> -         *   - EBADF: Indicate the current is not an IOMMU
> -         *   - ENODEV: The IOMMU is not present or cannot be used by
> -         *     Xen.
> -         */
> -        else if ( rc != -EBADF && rc != -ENODEV )
> -            return rc;
> -    }
> -
> -    /* Return immediately if there are no initialized devices. */
> -    if ( !num_iommus )
> -        return list_empty(&deferred_probe_list) ? -ENODEV : -EAGAIN;
> -
> -    rc = 0;
> -
> -    /*
> -     * Process devices in the deferred list if it is not empty.
> -     * Check that at least one device is initialized at each loop, otherwise
> -     * we may get an infinite loop. Also stop processing if we got an error
> -     * other than -EAGAIN.
> -     */
> -    while ( !list_empty(&deferred_probe_list) && num_iommus )
> -    {
> -        num_iommus = 0;
> -
> -        list_for_each_entry_safe ( np, tmp, &deferred_probe_list, domain_list )
> -        {
> -            rc = device_init(np, DEVICE_IOMMU, NULL);
> -            if ( !rc )
> -            {
> -                num_iommus++;
> -
> -                /* Remove initialized device from the deferred list. */
> -                list_del_init(&np->domain_list);
> -            }
> -            else if ( rc != -EAGAIN )
> -                return rc;
> -        }
> -    }
> -
> -    return rc;
> -}
> -
>  void __hwdom_init arch_iommu_check_autotranslated_hwdom(struct domain *d)
>  {
>      /* ARM doesn't require specific check for hwdom */
> diff --git a/xen/drivers/passthrough/device_tree.c b/xen/drivers/passthrough/device_tree.c
> index 9ddbdf61e1db..d739a0a648eb 100644
> --- a/xen/drivers/passthrough/device_tree.c
> +++ b/xen/drivers/passthrough/device_tree.c
> @@ -17,12 +17,15 @@
>  
>  #include <xen/device_tree.h>
>  #include <xen/guest_access.h>
> +#include <xen/init.h>
>  #include <xen/iommu.h>
>  #include <xen/iommu-fwspec.h>
>  #include <xen/lib.h>
>  #include <xen/sched.h>
>  #include <xsm/xsm.h>
>  
> +#include <asm/device.h>
> +
>  static spinlock_t dtdevs_lock = SPIN_LOCK_UNLOCKED;
>  
>  int iommu_assign_dt_device(struct domain *d, struct dt_device_node *dev)
> @@ -428,3 +431,79 @@ int iommu_do_dt_domctl(struct xen_domctl *domctl, struct domain *d,
>  
>      return ret;
>  }
> +
> +/*
> + * Deferred probe list is used to keep track of devices for which driver
> + * requested deferred probing (returned -EAGAIN).
> + */
> +static __initdata LIST_HEAD(deferred_probe_list);
> +
> +int __init iommu_hardware_setup(void)
> +{
> +    struct dt_device_node *np, *tmp;
> +    int rc;
> +    unsigned int num_iommus = 0;
> +
> +    dt_for_each_device_node(dt_host, np)
> +    {
> +        rc = device_init(np, DEVICE_IOMMU, NULL);
> +        if ( !rc )
> +            num_iommus++;
> +        else if ( rc == -EAGAIN )
> +        {
> +            /*
> +             * Nobody should use device's domain_list at such early stage,
> +             * so we can re-use it to link the device in the deferred list to
> +             * avoid introducing extra list_head field in struct dt_device_node.
> +             */
> +            ASSERT(list_empty(&np->domain_list));
> +
> +            /*
> +             * Driver requested deferred probing, so add this device to
> +             * the deferred list for further processing.
> +             */
> +            list_add(&np->domain_list, &deferred_probe_list);
> +        }
> +        /*
> +         * Ignore the following error codes:
> +         *   - EBADF: Indicate the current is not an IOMMU
> +         *   - ENODEV: The IOMMU is not present or cannot be used by
> +         *     Xen.
> +         */
> +        else if ( rc != -EBADF && rc != -ENODEV )
> +            return rc;
> +    }
> +
> +    /* Return immediately if there are no initialized devices. */
> +    if ( !num_iommus )
> +        return list_empty(&deferred_probe_list) ? -ENODEV : -EAGAIN;
> +
> +    rc = 0;
> +
> +    /*
> +     * Process devices in the deferred list if it is not empty.
> +     * Check that at least one device is initialized at each loop, otherwise
> +     * we may get an infinite loop. Also stop processing if we got an error
> +     * other than -EAGAIN.
> +     */
> +    while ( !list_empty(&deferred_probe_list) && num_iommus )
> +    {
> +        num_iommus = 0;
> +
> +        list_for_each_entry_safe ( np, tmp, &deferred_probe_list, domain_list )
> +        {
> +            rc = device_init(np, DEVICE_IOMMU, NULL);
> +            if ( !rc )
> +            {
> +                num_iommus++;
> +
> +                /* Remove initialized device from the deferred list. */
> +                list_del_init(&np->domain_list);
> +            }
> +            else if ( rc != -EAGAIN )
> +                return rc;
> +        }
> +    }
> +
> +    return rc;
> +}
> -- 
> 2.56.1
> 

