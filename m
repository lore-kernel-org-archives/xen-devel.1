Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F76606A31C
	for <xen-devel@archiver.kernel.org>; Sun, 29 Nov 2026 22:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7/833tV
Received: from list by lists.xenproject.org with outflank-mailman.1507217.1700270 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXmzq-00086Y-PD; Sun, 29 Nov 2026 22:03:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507217.1700270; Sun, 29 Nov 2026 22:03:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXmzq-00086Q-Lf; Sun, 29 Nov 2026 22:03:46 +0000
Received: by outflank-mailman (input) for mailman id 1507217;
 Sun, 29 Nov 2026 22:03:44 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xXmzo-00085E-Nq
 for xen-devel@lists.xenproject.org; Sun, 29 Nov 2026 22:03:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXmzn-003ODA-K8
 for xen-devel@lists.xenproject.org; Sun, 29 Nov 2026 23:03:43 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0ca136-e002-0a2a0a5209dd-0a2a450bddd0-10
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 23:03:43 +0100
Received: from [209.85.167.43] (helo=mail-lf1-f43.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0ca13f-b7e8-0a2a450b0019-d155a72bbc67-3
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 23:03:43 +0100
Received: by mail-lf1-f43.google.com with SMTP id
 2adb3069b0e04-5c335ff461aso1486760e87.0
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 14:03:43 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1795989823; cv=none;
        d=google.com; s=arc-20260327;
        b=JqPHDB3iGeCSnIHkfZdpDLijhKzgqhaJOS1PRJY0cHPQ9bzAcBD0xwMDG1Ljh1y9Um
         XR8EqXGmZLeYv9yqFY1zAjqF72FCaa8qlskSo7kwnyA8AmCn6x6+NuweulLWXMDKuoEC
         IyFV7f+VRTnQVjpFaRGYBjXj1fZxUTulKAa7a7icqmtyzPKZ5Mf728DRsic4/f/4xEfR
         d0YEyrHARNhIu3OSWyPRd6ENAgoni23XGLHM+w90Buv3uVkDoMP1j/hu+Q9TiYWODioL
         rmu311imW3GCaGj7WPNayAJg55sNvK7y88D0RKUPZ3+RF66JAqfms0421LY7dY5mrIIj
         Pb6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W/2NEBAANBnOCmb1dwHFkJoeqdN2y8kkmTdXZI0yMms=;
        fh=F3RNbjY7HGhv1K80flmiFZpRiz/hLFdWKtGPVcWuod8=;
        b=KcttJBhG1oOQE6RtMrQdNeashhJJ4Ijfsvvs0B5ATLjKaZDFEVAfNUvMsBoNleecYB
         p/rIgLecstk51pfwxOkNPT93VIFoxFgyud/13OfCXxxvkFSKjndf1BRgCY43Jsw8KXBl
         hADU1m/YDrDuwtdMuyfWVQp5dmFUQrUVDy8CA/1QoPEmnEYIW4Vnwn62nTuMnVcQwPLX
         Hgr7/0FD8E6cRoMrLHUmcdOpuz8xgZjtSukfsP44m+YE1ZUTrWAX09qTEtpmwjT3SXRR
         gJ+dEAjpeVP8Ofj5l2bk7OXsaYWr/RZw/SmVJz/pDXCw7FBie/8TnUOnxG89a8ajGVCB
         EBnw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795989823; x=1796594623; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W/2NEBAANBnOCmb1dwHFkJoeqdN2y8kkmTdXZI0yMms=;
        b=m7/833tVure8tzYlbdPcbylyUKo5Tbv+WY9qBwiZktP0bzCdCGlha5XJ+OSKzKS+WB
         M9G/0O0Vdiael44P4UWZukoV0FBQnrxoru0sSq2H9Lg+jXa7FWs0DFXb8EtQy8Cd9TDK
         ytBnGqfmvkdYTh+ztUKFfRUz6i/8CPQMfaMEnDHvXlylBBDwTW7isfjGDG5GwPUHpP5D
         1wPIKYtqL75mnBHbGi9Iw17skR1n4c8VY9sQjy3897gtrPjtlro20JbCXKQP79+IfQ0p
         w7GMxl4e7pWVRcMMZvJbdOvOeUxqGGMqKiCAfI/vyTdVfcQ15nygE5ugifKUk65SmWyd
         s1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989823; x=1796594623;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/2NEBAANBnOCmb1dwHFkJoeqdN2y8kkmTdXZI0yMms=;
        b=lLRLnVdplKXkrNmBONUVJP4JWD8tE03z/XuTJJSOg6NjEsQf4vPJAMkhT0A7z3VCu3
         7IMA3ExmHWIxICjsd4ZseYnvNhJrazXSBjhyIHji6Fxci/7colwYf56OczhIWMiQaV7p
         dDc+5aZgTmEp6oaTrrXrWYQxOZPPShdXBfv9/rDLGccNJquec+Z11bIP3ASX/cVVm1c7
         sUWXkqVDWbZTx0G/3PFujNWwoII6K3jKkKiOP53ZV9UFxWxmqHq/LXhwBUTH5ou6IK3g
         H5UXs+Do2+xumRN4Z19VhKc6X1k7EFUJvDaFP7NrT8RExtDdIUOBezpkaL7O7EsYvhrP
         /gwQ==
X-Gm-Message-State: APuU4Z+teK9E3F7j7Xu/gcUD36mL9jHfwxdC5h16ORHmUEhsJFnidBfA
	ndK7wqtX3Ht8jBn6NmgB2O3HEcBbGgMtHoMFOmgFZtkSFIAg677sIzqixy7XaftwZ1K/bMEQ1EA
	EOSHXU4ArCJeTAAtUiTFK8nsOrQWZdnU=
X-Gm-Gg: AZFdTZd5aYXzhJg1V28Ma4kNFzVinGGr2Yuv3W9ivjqLLjdvhWAUsG36XdB5K9CCZnJ
	oFF65pDQGiSOM/HHOHaYaKMSNrMboxS88GIPlQl0z7kZYnRoO4qHw4dDosfyAO68y6dC5aLvjTb
	g8Kmbo8BS8D36qz+L5D4t78pEvn/hF4bbF2kDYaidwcYzOH8bbBGq+5aTChiCmN3DsVK9TQpzyh
	yJBFBQLCYlDC/AFtmCHLOUKGjf3oS8zDARm6WC5Sq5ePAOTuiYzmO+xcY6hXxxoWuQUO9lDj6hk
	eAv0AvDMUE22HArhz1UcQqC3Jur60LotVSS4w/6tqIKdi7I/LgL9wAGretpI8ds55l8tZKp/3M9
	CjfMz+irvXMuXTfgpyUuGKmwxGwWZe1EOQgLVRgpqq/E+5f7BehXlfo4=
X-Received: by 2002:ac2:4f0e:0:b0:5c3:282d:4ee5 with SMTP id
 2adb3069b0e04-5c3282d4f2amr4979219e87.40.1795989822606; Sun, 29 Nov 2026
 14:03:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1788268510.git.bertrand.marquis@arm.com> <3b679d45c4a3fda4763112bc8570fa53129f3883.1788268510.git.bertrand.marquis@arm.com>
In-Reply-To: <3b679d45c4a3fda4763112bc8570fa53129f3883.1788268510.git.bertrand.marquis@arm.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 30 Nov 2026 00:03:31 +0200
X-Gm-Features: Aa3M54qS8j8gVsPwVKE744nIm_RczBB-Yr95MUx6Ex8WLqgPSmJCg3C3AH4Cs-Y
Message-ID: <CAGeoDV9dmz4+nBc_Vp+RQUHjD=J4p2Ey=6Bp96QeVzCzsRA7jQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/6] xen/arm: ffa: Track VM notification bindings locally
To: Bertrand Marquis <bertrand.marquis@arm.com>
Cc: xen-devel@lists.xenproject.org, 
	Volodymyr Babchuk <volodymyr_babchuk@epam.com>, Jens Wiklander <jenswi@kernel.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Michal Orzel <michal.orzel@amd.com>, Jens Wiklander <jens.wiklander@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1795989823-19AC09EA-39F9108E/0/0
X-purgate-type: clean
X-purgate-size: 8696
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bertrand,

Thank you for the patch.

On Thu, Sep 3, 2026 at 5:44=E2=80=AFPM Bertrand Marquis
<bertrand.marquis@arm.com> wrote:
>
> VM-to-VM notifications need receiver-side bind state so Xen can validate
> which sender owns each notification bit. Non-secure BIND and UNBIND
> requests currently have no local state and cannot enforce that contract.
>
> Add per-bit VM notification binding state to struct ffa_ctx_notif and
> use it to handle non-secure BIND and UNBIND requests when
> CONFIG_FFA_VM_TO_VM is enabled. The update helper validates the whole
> request under notif_lock before mutating anything, denies bind or
> unbind when a bit is pending, rejects rebinding to a different sender,
> and keeps rebinding to the same sender idempotent.
>
> Promote vm_pending to a bitmap so the bind logic can reason per
> notification ID, use that bitmap directly when reporting pending state,
> and initialize and clear the new VM notification state during domain
> init and teardown.
>
> Functional impact: when CONFIG_FFA_VM_TO_VM is enabled, Xen tracks VM
> notification bindings locally and validates non-secure bind and unbind
> requests against that state.
>
> Signed-off-by: Bertrand Marquis <bertrand.marquis@arm.com>
> Reviewed-by: Jens Wiklander <jens.wiklander@linaro.org>
> ---
> Changes since v2:
> - add Jens R-b
> Changes since v1:
> - use memset() to clear vm_bind[] in init/destroy
> - replace the file-scope #error check with BUILD_BUG_ON()
> ---
>  xen/arch/arm/tee/ffa_notif.c   | 96 ++++++++++++++++++++++++++++++----
>  xen/arch/arm/tee/ffa_private.h | 11 ++--
>  2 files changed, 94 insertions(+), 13 deletions(-)
>
> diff --git a/xen/arch/arm/tee/ffa_notif.c b/xen/arch/arm/tee/ffa_notif.c
> index e1cd852d1c53..a841c8f8d747 100644
> --- a/xen/arch/arm/tee/ffa_notif.c
> +++ b/xen/arch/arm/tee/ffa_notif.c
> @@ -8,6 +8,7 @@
>  #include <xen/list.h>
>  #include <xen/notifier.h>
>  #include <xen/spinlock.h>
> +#include <xen/string.h>
>  #include <xen/tasklet.h>
>  #include <xen/types.h>
>
> @@ -58,6 +59,54 @@ static int32_t ffa_notif_validate_params(uint16_t dom_=
id, uint16_t caller_id,
>      return FFA_RET_OK;
>  }
>
> +static int32_t ffa_notif_update_vm_binding(struct ffa_ctx *ctx,
> +                                           uint16_t dest_id, uint64_t bi=
tmap,
> +                                           bool bind)
> +{
> +    unsigned int id;
> +    int32_t ret =3D FFA_RET_OK;
> +
> +    spin_lock(&ctx->notif.notif_lock);
> +
> +    for ( id =3D 0; id < FFA_NUM_VM_NOTIF; id++ )
> +    {
> +        if ( !(bitmap & BIT(id, ULL)) )
> +            continue;
> +
> +        if ( ctx->notif.vm_pending & BIT(id, ULL) )
> +        {
> +            ret =3D FFA_RET_DENIED;
> +            goto out_unlock;
> +        }
> +
> +        if ( bind )
> +        {
> +            if ( ctx->notif.vm_bind[id] !=3D 0 &&
> +                 ctx->notif.vm_bind[id] !=3D dest_id )
> +            {
> +                ret =3D FFA_RET_DENIED;
> +                goto out_unlock;
> +            }
> +        }
> +        else if ( ctx->notif.vm_bind[id] !=3D dest_id )
> +        {
> +            ret =3D FFA_RET_DENIED;
> +            goto out_unlock;
> +        }
> +    }
> +
> +    for ( id =3D 0; id < FFA_NUM_VM_NOTIF; id++ )
> +    {
> +        if ( bitmap & BIT(id, ULL) )
> +            ctx->notif.vm_bind[id] =3D bind ? dest_id : 0;

If VM B binds a bit to VM A while A is alive, what happens to
that binding in B when Xen destroys A? If Xen later gives the
same FF-A ID to a new VM, could that VM signal the bit without
B calling BIND again?

Could BIND look up the sender and save its Xen unique_id along
with its FF-A ID? Could SET in patch 6 then check that the caller
is the same VM that B gave permission to?

Best regards,
Mykola

> +    }
> +
> +out_unlock:
> +    spin_unlock(&ctx->notif.notif_lock);
> +
> +    return ret;
> +}
> +
>  int32_t ffa_handle_notification_bind(struct cpu_user_regs *regs)
>  {
>      struct domain *d =3D current->domain;
> @@ -78,11 +127,21 @@ int32_t ffa_handle_notification_bind(struct cpu_user=
_regs *regs)
>      if ( ret )
>          return ret;
>
> -    if ( FFA_ID_IS_SECURE(dest_id) && fw_notif_enabled )
> -        return ffa_simple_call(FFA_NOTIFICATION_BIND, src_dst, flags,
> -                               bitmap_lo, bitmap_hi);
> +    if ( FFA_ID_IS_SECURE(dest_id) )
> +    {
> +        if ( fw_notif_enabled )
> +            return ffa_simple_call(FFA_NOTIFICATION_BIND, src_dst, flags=
,
> +                                   bitmap_lo, bitmap_hi);
>
> -    return FFA_RET_NOT_SUPPORTED;
> +        return FFA_RET_NOT_SUPPORTED;
> +    }
> +
> +    if ( !IS_ENABLED(CONFIG_FFA_VM_TO_VM) )
> +        return FFA_RET_NOT_SUPPORTED;
> +
> +    return ffa_notif_update_vm_binding(ctx, dest_id,
> +                                       ((uint64_t)bitmap_hi << 32) | bit=
map_lo,
> +                                       true);
>  }
>
>  int32_t ffa_handle_notification_unbind(struct cpu_user_regs *regs)
> @@ -101,11 +160,21 @@ int32_t ffa_handle_notification_unbind(struct cpu_u=
ser_regs *regs)
>      if ( ret )
>          return ret;
>
> -    if ( FFA_ID_IS_SECURE(dest_id) && fw_notif_enabled )
> -        return ffa_simple_call(FFA_NOTIFICATION_UNBIND, src_dst, 0, bitm=
ap_lo,
> -                               bitmap_hi);
> +    if ( FFA_ID_IS_SECURE(dest_id) )
> +    {
> +        if ( fw_notif_enabled )
> +            return ffa_simple_call(FFA_NOTIFICATION_UNBIND, src_dst, 0,
> +                                   bitmap_lo, bitmap_hi);
>
> -    return FFA_RET_NOT_SUPPORTED;
> +        return FFA_RET_NOT_SUPPORTED;
> +    }
> +
> +    if ( !IS_ENABLED(CONFIG_FFA_VM_TO_VM) )
> +        return FFA_RET_NOT_SUPPORTED;
> +
> +    return ffa_notif_update_vm_binding(ctx, dest_id,
> +                                       ((uint64_t)bitmap_hi << 32) | bit=
map_lo,
> +                                       false);
>  }
>
>  void ffa_handle_notification_info_get(struct cpu_user_regs *regs)
> @@ -127,9 +196,10 @@ void ffa_handle_notification_info_get(struct cpu_use=
r_regs *regs)
>
>      if ( IS_ENABLED(CONFIG_FFA_VM_TO_VM) )
>      {
> -        notif_pending |=3D test_and_clear_bool(ctx->notif.vm_pending);
> -
>          spin_lock(&ctx->notif.notif_lock);
> +        if ( ctx->notif.vm_pending )
> +            notif_pending =3D true;
> +
>          if ( ctx->notif.hyp_pending )
>              notif_pending =3D true;
>          spin_unlock(&ctx->notif.notif_lock);
> @@ -498,9 +568,13 @@ int ffa_notif_domain_init(struct domain *d)
>      struct ffa_ctx *ctx =3D d->arch.tee;
>      int32_t res;
>
> +    BUILD_BUG_ON(FFA_NUM_VM_NOTIF > 64);
> +
>      spin_lock_init(&ctx->notif.notif_lock);
>      ctx->notif.notif_irq_raised =3D false;
>      ctx->notif.secure_pending =3D false;
> +    ctx->notif.vm_pending =3D 0;
> +    memset(ctx->notif.vm_bind, 0, sizeof(ctx->notif.vm_bind));
>      ctx->notif.hyp_pending =3D 0;
>
>      if ( fw_notif_enabled )
> @@ -520,6 +594,8 @@ void ffa_notif_domain_destroy(struct domain *d)
>      spin_lock(&ctx->notif.notif_lock);
>      ctx->notif.notif_irq_raised =3D false;
>      ctx->notif.secure_pending =3D false;
> +    ctx->notif.vm_pending =3D 0;
> +    memset(ctx->notif.vm_bind, 0, sizeof(ctx->notif.vm_bind));
>      ctx->notif.hyp_pending =3D 0;
>      spin_unlock(&ctx->notif.notif_lock);
>
> diff --git a/xen/arch/arm/tee/ffa_private.h b/xen/arch/arm/tee/ffa_privat=
e.h
> index 025dfe6fed7b..30c064e2dc30 100644
> --- a/xen/arch/arm/tee/ffa_private.h
> +++ b/xen/arch/arm/tee/ffa_private.h
> @@ -236,6 +236,7 @@
>  #define FFA_NOTIF_INFO_GET_ID_COUNT_MASK    0x1F
>
>  #define FFA_NOTIF_RX_BUFFER_FULL        BIT(0, U)
> +#define FFA_NUM_VM_NOTIF                64U
>
>  /* Feature IDs used with FFA_FEATURES */
>  #define FFA_FEATURE_NOTIF_PEND_INTR     0x1U
> @@ -334,10 +335,14 @@ struct ffa_ctx_notif {
>      bool secure_pending;
>
>      /*
> -     * True if domain is reported by FFA_NOTIFICATION_INFO_GET to have
> -     * pending notifications from VMs (including framework ones).
> +     * Bitmap of pending notifications from VMs (including framework one=
s).
> +     */
> +    uint64_t vm_pending;
> +
> +    /*
> +     * Source endpoint bound to each VM notification ID (0 means unbound=
).
>       */
> -    bool vm_pending;
> +    uint16_t vm_bind[FFA_NUM_VM_NOTIF];
>
>      /*
>       * Lock protecting the hypervisor-managed notification state.
> --
> 2.53.0
>
>

