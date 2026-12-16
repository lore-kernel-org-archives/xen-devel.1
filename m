Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A22B606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE/szii3
Received: from list by lists.xenproject.org with outflank-mailman.1533554.1715452 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddS3-00050W-Cu; Wed, 16 Dec 2026 01:05:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533554.1715452; Wed, 16 Dec 2026 01:05:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddS3-00050P-8o; Wed, 16 Dec 2026 01:05:03 +0000
Received: by outflank-mailman (input) for mailman id 1533554;
 Wed, 16 Dec 2026 01:05:02 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xddS2-00050B-KZ
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:05:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xddS2-0083kr-1b
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 02:05:02 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21e3ae-e002-0a2a0a5209dd-0a2a45078446-20
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:05:02 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21e3bc-b4ea-0a2a45070019-ac6904fee06a-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:05:01 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 483B060F8B;
 Wed, 16 Dec 2026 01:05:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9319C1F00936;
 Wed, 16 Dec 2026 01:04:58 +0000 (UTC)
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
	s=k20260515; t=1797383100;
	bh=uNIfxrAAqdoZPAuvDooOuYIN5F7VD9Aak3VuX/ABmPY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=PE/szii3hAlFcWcFeTip0Un9uv/ivTb2InBPLk38GRej8UO4RLFQ1Fxepb6hxtXES
	 yt2jaB3Cgxd3SaDq+uULdb7BgaYwktdjcM+z8kuKXZG5Epq9+akHu/aOMitvN7P2kB
	 o+YtXDtQrebBkaBxiuTviYuJmj/5UVmEjvjaWvvw2dM4X6OA6G/pYCEGhAn9V/F5mt
	 XXImbS1yDhWvYwhMbLz9Lpv9nhaWlYoKLs0l4VhYm/u5epuYecBkJpbbWDMzTeu5Gi
	 7NGiY4R9XexfBU8vVchoAdJnsilmMk8gvnmEkk398/vCCnFR3XbRvAH16gItg4RLKP
	 osEMvlYSSyCZQ==
Date: Tue, 15 Dec 2026 17:04:57 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [RFC PATCH] xen/domctl: require a completed shutdown before
 resuming a domain
In-Reply-To: <20261120143631.145677-1-mykola_kvach@epam.com>
Message-ID: <437e14f9-6933-e1fa-5edb-cc2bf748632b@kernel.org>
References: <20261120143631.145677-1-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1797383102-A5CC7AE4-D65D3610/0/0
X-purgate-type: clean
X-purgate-size: 5030
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026, Mykola Kvach wrote:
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
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
> Follow-up to the v2 discussion of "xen/domain: make shutdown state explicit":
> https://lore.kernel.org/xen-devel/a0de8496-66cb-4e7f-854e-fcc0053bd666@suse.com/
> ---
>  xen/common/domain.c         | 22 +++++++++++++++++++---
>  xen/common/domctl.c         |  2 +-
>  xen/include/public/domctl.h |  1 +
>  xen/include/xen/sched.h     |  2 +-
>  4 files changed, 22 insertions(+), 5 deletions(-)
> 
> diff --git a/xen/common/domain.c b/xen/common/domain.c
> index f3a2634d5f985e094236f81c49acbf6f9ebc8d58..470406af22725b150a308923e63a60cf26822168 100644
> --- a/xen/common/domain.c
> +++ b/xen/common/domain.c
> @@ -1425,9 +1425,10 @@ int domain_shutdown(struct domain *d, u8 reason)
>      return 0;
>  }
>  
> -void domain_resume(struct domain *d)
> +static int domain_leave_shutdown_state(struct domain *d, bool resume)

Since your posting, ce24d6ae8cd5 added a third caller of
domain_resume(), in xen/arch/arm/suspend.c:system_suspend(), which
now drops the return value. Please check the result there (at least a
printk) and mention this caller in the commit message.



>  {
>      struct vcpu *v;
> +    int rc = 0;
>  
>      /*
>       * Some code paths assume that shutdown status does not get reset under
> @@ -1437,9 +1438,16 @@ void domain_resume(struct domain *d)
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
> @@ -1450,9 +1458,17 @@ void domain_resume(struct domain *d)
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
> @@ -1804,7 +1820,7 @@ int domain_soft_reset(struct domain *d, bool resuming)
>  
>      rc = arch_domain_soft_reset(d);
>      if ( !rc )
> -        domain_resume(d);
> +        rc = domain_leave_shutdown_state(d, false);
>      else
>          domain_crash(d);
>  
> diff --git a/xen/common/domctl.c b/xen/common/domctl.c
> index 83405a766a54cc45d34cd1f5797778d7e20c3528..2420ad17213ce05e2a78f99b9e386e944661e1cd 100644
> --- a/xen/common/domctl.c
> +++ b/xen/common/domctl.c
> @@ -672,7 +672,7 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl)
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
> index ce1fa636db368d0e5c65fac1b13f9f6d908216d9..fd19bd075eb3af6e0ed67b9e76f9f28d5cb3ec69 100644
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

