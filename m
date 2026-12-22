Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071D0606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxtHoh/Z
Received: from list by lists.xenproject.org with outflank-mailman.1544688.1719865 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfozR-0000wd-JB; Tue, 22 Dec 2026 01:48:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544688.1719865; Tue, 22 Dec 2026 01:48:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfozR-0000wW-GT; Tue, 22 Dec 2026 01:48:33 +0000
Received: by outflank-mailman (input) for mailman id 1544688;
 Tue, 22 Dec 2026 01:48:31 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xfozP-0000wQ-Pu
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 01:48:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfozO-0017bQ-9V
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 02:48:30 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29d6db-2eae-0a2a0a5409dd-0a2a450cade8-4
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:48:30 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29d6ec-f479-0a2a450c0019-aceafc1facc8-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:48:29 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B19AF417A5;
 Tue, 22 Dec 2026 01:48:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4EC11F000DA;
 Tue, 22 Dec 2026 01:48:25 +0000 (UTC)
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
	s=k20260515; t=1797904107;
	bh=J2ZvVDAJZEdqBxjoljFv/SAe4tsSxHoZ93zEYzvxei0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=VxtHoh/ZrTGJw8RcxrXkZzUGBzZzc7GZIjf0UfOZhAqU5kBVMbjrnF2ereUJba5hj
	 6/bM1KI2vTFzQ2QNkq3M8StH3EOffNIHTW03NlMFlDnpEPRX6IK8+Qijb1BY+4rSgH
	 sgkZL6F8NQrCu/YreHvLdUzQHIKRR2nOvBUvqCzaOTWI2CIKljTRQI4o4opsBDsrKZ
	 ha9tBaAmLoc7Ep0sBnfYD2FCZ1LsYwu1RUTMyjGIXUuyobSBiYtUfqL+RsP8/J0dbi
	 10ZnLYUiAkLUml2QywStd413pdKAdcYXZRO8psWRWsocMUv927xD091r8j9gKga/GK
	 r013mNnG7GBZw==
Date: Mon, 21 Dec 2026 17:48:24 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jan@xenproject.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Subject: Re: [PATCH v2] xen/domctl: require a completed shutdown before
 resuming a domain
In-Reply-To: <20261220224315.388719-1-mykola_kvach@epam.com>
Message-ID: <4ddb2b5e-404b-c39e-b889-2d7f7441c38a@kernel.org>
References: <20261220224315.388719-1-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797904110-52530A5B-FAC1CC38/0/0
X-purgate-type: clean
X-purgate-size: 5831
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026, Mykola Kvach wrote:
> XEN_DOMCTL_resumedomain can clear a reason set with SCHEDOP_shutdown_code
> before shutdown starts. It can also undo a shutdown while a vCPU is
> still deferring it.
> 
> Check for completed shutdown under shutdown_lock before changing the
> domain state. Return -EINVAL if shutdown has not started or is still in
> progress. A repeated resume therefore also returns -EINVAL.
> 
> Soft reset already checks the vCPUs before resetting domain resources.
> After a successful reset, clear the old shutdown state and release the
> shutdown pauses without calling arch_domain_resume(). This also works
> with on_reboot="soft-reset", where the shutdown reason is reboot.
> 
> Commit ce24d6ae8cd5 ("xen/arm: Add host system suspend backend") added
> a domain_resume() call in system_suspend(). Check its return value with
> BUG_ON(), since failing to resume the last awake control domain leaves
> no control domain to resume the others.
> 
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> Changes in v2:
> - Check the return value in system_suspend() with BUG_ON() and explain
>   the last-control-domain requirement (Stefano).
> - Rebase the RFC onto current staging.
> 
> RFC: https://lore.kernel.org/xen-devel/20261120143631.145677-1-mykola_kvach@epam.com/
> 
>  xen/arch/arm/suspend.c      |  2 +-
>  xen/common/domain.c         | 22 +++++++++++++++++++---
>  xen/common/domctl.c         |  2 +-
>  xen/include/public/domctl.h |  1 +
>  xen/include/xen/sched.h     |  2 +-
>  5 files changed, 23 insertions(+), 6 deletions(-)
> 
> diff --git a/xen/arch/arm/suspend.c b/xen/arch/arm/suspend.c
> index 815e41242a3308a3f2dcdf666930de8fab0a397d..8001cf16d98bf8cb409ce50d56f09963b4e709e3 100644
> --- a/xen/arch/arm/suspend.c
> +++ b/xen/arch/arm/suspend.c
> @@ -181,7 +181,7 @@ static void system_suspend(void *data)
>      else
>          printk(XENLOG_INFO "Xen resumed\n");
>  
> -    domain_resume(d);
> +    BUG_ON(domain_resume(d));
>  }
>  
>  static DECLARE_TASKLET(system_suspend_tasklet, system_suspend, NULL);
> diff --git a/xen/common/domain.c b/xen/common/domain.c
> index 5e08889ecc6a07b613125a869ce2dac2852329a5..62c05f26624f95243a4a52fa62533470881971d9 100644
> --- a/xen/common/domain.c
> +++ b/xen/common/domain.c
> @@ -1431,9 +1431,10 @@ int domain_shutdown(struct domain *d, u8 reason)
>      return 0;
>  }
>  
> -void domain_resume(struct domain *d)
> +static int domain_leave_shutdown_state(struct domain *d, bool resume)
>  {
>      struct vcpu *v;
> +    int rc = 0;
>  
>      /*
>       * Some code paths assume that shutdown status does not get reset under
> @@ -1443,9 +1444,16 @@ void domain_resume(struct domain *d)
>  
>      spin_lock(&d->shutdown_lock);
>  
> +    if ( resume && !domain_shutdown_completed(d) )
> +    {
> +        rc = -EINVAL;
> +        goto out_unlock;
> +    }
> +
>      d->shutdown_state = DOMSHUTDOWN_none;
>  
> -    arch_domain_resume(d);
> +    if ( resume )
> +        arch_domain_resume(d);
>  
>      d->shutdown_code = SHUTDOWN_CODE_INVALID;
>  
> @@ -1456,9 +1464,17 @@ void domain_resume(struct domain *d)
>          v->paused_for_shutdown = 0;
>      }
>  
> + out_unlock:
>      spin_unlock(&d->shutdown_lock);
>  
>      domain_unpause(d);
> +
> +    return rc;
> +}
> +
> +int domain_resume(struct domain *d)
> +{
> +    return domain_leave_shutdown_state(d, true);
>  }
>  
>  int vcpu_start_shutdown_deferral(struct vcpu *v)
> @@ -1813,7 +1829,7 @@ int domain_soft_reset(struct domain *d, bool resuming)
>  
>      rc = arch_domain_soft_reset(d);
>      if ( !rc )
> -        domain_resume(d);
> +        rc = domain_leave_shutdown_state(d, false);
>      else
>          domain_crash(d);
>  
> diff --git a/xen/common/domctl.c b/xen/common/domctl.c
> index 746d269f97b1931ecbf51f4608eaf4be84401f4c..be1051e0108f49e2fd7772ac5adf6946444c7e7e 100644
> --- a/xen/common/domctl.c
> +++ b/xen/common/domctl.c
> @@ -673,7 +673,7 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl)
>          if ( d == current->domain ) /* no domain_pause() */
>              ret = -EINVAL;
>          else
> -            domain_resume(d);
> +            ret = domain_resume(d);
>          break;
>  
>      case XEN_DOMCTL_createdomain:
> diff --git a/xen/include/public/domctl.h b/xen/include/public/domctl.h
> index 4ca8a2d7ca65e21c3c1020d9428d6f180f7fe783..974c9327e74d2288e582708e2eb6b62d9cc3cbac 100644
> --- a/xen/include/public/domctl.h
> +++ b/xen/include/public/domctl.h
> @@ -1311,6 +1311,7 @@ struct xen_domctl {
>  #define XEN_DOMCTL_settimeoffset                 24
>  #define XEN_DOMCTL_getvcpuaffinity               25
>  #define XEN_DOMCTL_real_mode_area                26 /* Obsolete PPC only */
> +/* Return -EINVAL unless the domain has completed shutdown. */
>  #define XEN_DOMCTL_resumedomain                  27
>  #define XEN_DOMCTL_sendtrigger                   28
>  #define XEN_DOMCTL_subscribe                     29
> diff --git a/xen/include/xen/sched.h b/xen/include/xen/sched.h
> index 29ecc97c11d9ae35855bb6cae97b0acb98a94639..9ac93580a98755e63b8a05b169d1bb6b2610e5a5 100644
> --- a/xen/include/xen/sched.h
> +++ b/xen/include/xen/sched.h
> @@ -849,7 +849,7 @@ static inline void put_pg_owner(struct domain *pg_owner)
>  void domain_destroy(struct domain *d);
>  int domain_kill(struct domain *d);
>  int domain_shutdown(struct domain *d, u8 reason);
> -void domain_resume(struct domain *d);
> +int domain_resume(struct domain *d);
>  
>  int domain_soft_reset(struct domain *d, bool resuming);
>  
> 
> base-commit: 4d908c5ec815a81eb4c98108ec3eb5492fa62671
> -- 
> 2.53.0
> 

