Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEB4606A327
	for <xen-devel@archiver.kernel.org>; Sun, 29 Nov 2026 23:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXDBJBEm
Received: from list by lists.xenproject.org with outflank-mailman.1507234.1700278 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXnrr-00008J-RY; Sun, 29 Nov 2026 22:59:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507234.1700278; Sun, 29 Nov 2026 22:59:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXnrr-000089-Nj; Sun, 29 Nov 2026 22:59:35 +0000
Received: by outflank-mailman (input) for mailman id 1507234;
 Sun, 29 Nov 2026 22:59:34 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xXnrq-00007y-Cm
 for xen-devel@lists.xenproject.org; Sun, 29 Nov 2026 22:59:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXnrp-000HLf-EG
 for xen-devel@lists.xenproject.org; Sun, 29 Nov 2026 23:59:33 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0cadfb-8faa-0a2a0a5109dd-0a2a450cbd4c-10
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 23:59:33 +0100
Received: from [209.85.208.169] (helo=mail-lj1-f169.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0cae54-f479-0a2a450c0019-d155d0a9ddcc-3
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 23:59:33 +0100
Received: by mail-lj1-f169.google.com with SMTP id
 38308e7fff4ca-3ae0d0b9db2so91464821fa.1
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 14:59:33 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1795993172; cv=none;
        d=google.com; s=arc-20260327;
        b=LJt1aE8bAt/oyE/io4/MhOX/1wDU/rlD8dJ4HaQ+xwH8xwhM25QPLBnmoEyAotHQ+X
         9CVptoIqHzy6WzK8Y/3Puyr6K/7IrKfUuQRGEBX3LAI8PQZIBAw3hdDJDcfUC7sbJiTS
         mzP99zxmqPJ5xWHi4Quu92Yc9c194GwqmMucKhMXEtGtBAfaI7kG8ydI8soZK4LBuCAz
         XVYTue6fKm/Ruv6gxCppBSUYKCYULvwd390fo40UW6lhZJNPb0gFb15NabuA4N25Db7C
         V+Cjy/WSYUAgccJJKugd2u473H3MijzaoF80WMZZFOMDCq1IiO+4zjx0xkm3lTFKtntN
         CgQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k9f+zfvB38cvvbpp7O3uyyghv9iAlCf86/u+is6R1L4=;
        fh=omaqYG5pKa6b4spceXecAnnlgAvzQNSf3Jnz88eeOmY=;
        b=oZWQaCTDHGVhmz2K1Gp0WHd2U7j13qgb1Qg9yyMJHzyOx9JbwgwaFRGDs3W1oIMX1e
         4VJXWgg4RBhoY1lQl17v6D42Inm2EStWnwF1coascOxChOYR4E6gD8t1dJRTZiF4OX4i
         eoOk4U5fIu7GAZWvccp9JJbCfhPJ0T/bNny6vTxLsIyBB8ZFkANzRvfETKoDtOa+Vy00
         wYiLlcl7pnp0JTjynkhbuwU4nGLRGSB6XZ9bWoS9bFN842PnOrBFC5xT8Z0JePqVocQ5
         G+fyLJRyY5bGgHdnmOUb7JxB5Bo436kTchJ5geHaaj8Vp3tJsJ3ZRe9P6JrfG2rsH5Ay
         JbMw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993172; x=1796597972; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k9f+zfvB38cvvbpp7O3uyyghv9iAlCf86/u+is6R1L4=;
        b=xXDBJBEmJMyCvxr+0tTb7YBxn0V7aCUn/EoalX+miRNExLq7b2bwz//PjCF/COwtjK
         JLQkAypMeLGRwheTtahdvRvFHFM4ChpoBjC65EOY+QjlsWIxGkYN7SLS1k9FwfYclMwO
         f6HYIzn0z0vexj9rhvTm1Q5wxCK786Q/KNALlwL07bERwoEg+dToJ+JPm31XZA+dQ6XI
         6FSfUeXcVLWRPGQJYXAShzkHGGP5Vhm1duB+wvb6oxAd3+AEs7z3eHBeKfA+rr/+NEcF
         U6sM2Z3ygv3XitHYBKPNEh82xN/zLg35s20av7YxYpfQmQeCR8YrrLacZueZ9WY6n2P8
         haDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993172; x=1796597972;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9f+zfvB38cvvbpp7O3uyyghv9iAlCf86/u+is6R1L4=;
        b=PdkYJl/oed5pIpXNIR/TeBWxx7lGboG8TyMPVqcD+VJ9NDcammQnQIYtfZwGHt5Rpo
         SXwqPRsHAcD3V2hGliEpZ9dVpkHLA1xu7faJX67A0wj2cKy3qjJo7PAI5LVaNeqCK8Sl
         AUdHq5+NuJhOE8TcAxyY+MISzMCo+gAJB/l1tyqHiZqQfwDbkjaUZYoeLGdFjYOfjyZA
         nTs3qOVTdIASehyv9vt7XQTUVF7jbHd3ztBdxKXXECb7/5xI5c8EB4HQfOgq/95rckvH
         mmM+/Q0qaCGZlGGjghCXBKPLmr05XjW8egIfOZI35fOx2YKkK166QxMAP0x1NWDUpZju
         K5qA==
X-Gm-Message-State: APuU4Z+ogDaVXAF1uYa4SGRJTSJrj+VXDJFgBDlJYRFjzP6qsosbKfze
	vUYwuF8bdye4TMfzMvM0FsjlJnzU5Sqfy7P6qx+5u9+TBIHUbTAI69fXwu4r3KpG2Px/2L5JBij
	up7KOPHBiq6lG+54LgK0hxSiPvAoSbtg=
X-Gm-Gg: AZFdTZeGUf0TzivErfbcAS/kCl/gJUK6dCPLgytVffEbGq3ltaZZAmdG3uZR1ksDLI9
	ONHkaFbZt4yzzcm/YOwny2HhpFUT9KUHFB3E+1i1+0QUC26xGaU571fPKpWitQiku4J/zhwve5D
	vcZ78vHEgNthJ1Xwalpr8DZ9d6s6L7yuyUTCVc4SK7Ft961bK5UoCPVU4ZgEM5fr9dFJCnCY+cK
	09WP1lyNZbVKTMuj00XYEmASBQFxxgoCme+uCJgzcoZM/wf/LFReNuLA4B2Moo95cLSl3uRMt+X
	GGoEy6D684IzYgsKTFJ1bVfGIMWD14NAQekwW61iX9URZMOl6O0gremOh3L8zfVSw6fmoVHnGN2
	P7zuJgxUIHRSXQwrlw5UsMm4y/7XtUjZIcg==
X-Received: by 2002:a05:651c:a1a2:b0:3ae:25c8:dc78 with SMTP id
 38308e7fff4ca-3ae7fa65f76mr96750381fa.22.1795993172302; Sun, 29 Nov 2026
 14:59:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1788268510.git.bertrand.marquis@arm.com> <24033eeb87446cda8c91f27a453317417328fd5f.1788268510.git.bertrand.marquis@arm.com>
In-Reply-To: <24033eeb87446cda8c91f27a453317417328fd5f.1788268510.git.bertrand.marquis@arm.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 30 Nov 2026 00:59:21 +0200
X-Gm-Features: Aa3M54q2hUvGl4A0_faiaNqXORcWYG0DiBO_eGH1HODasG_T734p0yH-r2N5WNI
Message-ID: <CAGeoDV--uaiaj0hWWwstS8J6fEPFy7sG_kbYTKZL=ULQOC9v3w@mail.gmail.com>
Subject: Re: [PATCH v3 6/6] xen/arm: ffa: Deliver VM-to-VM notifications locally
To: Bertrand Marquis <bertrand.marquis@arm.com>
Cc: xen-devel@lists.xenproject.org, 
	Volodymyr Babchuk <volodymyr_babchuk@epam.com>, Jens Wiklander <jenswi@kernel.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Michal Orzel <michal.orzel@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d25034/1795993173-5093EA5B-A83B2A9A/0/0
X-purgate-type: clean
X-purgate-size: 10833
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bertrand,

On Thu, Sep 3, 2026 at 5:44=E2=80=AFPM Bertrand Marquis
<bertrand.marquis@arm.com> wrote:
>
> VM notification binding and pending tracking exist for non-secure
> endpoints, but FFA_NOTIFICATION_SET still only forwards secure
> destinations to the SPMC. Non-secure VMs therefore cannot receive
> notifications from other VMs. Local NPI delivery also needs explicit
> re-arm tracking so repeated raises are not lost while the interrupt is
> already pending.
>
> Add a local VM notification delivery path for non-secure destinations.
> notification_set_vm() resolves the destination endpoint, verifies that
> every requested bit is bound to the sender, sets the receiver's
> vm_pending bitmap under notif_lock, and raises an NPI only when local
> pending state is not already armed.
>
> Track whether a local NPI is already armed with notif_irq_raised,
> clear that state once both VM and hypervisor pending bitmaps are
> drained, and keep notif_lock held across the VM notification injection
> attempt. If no destination vCPU is online, leave the pending bits set
> and keep notif_irq_raised clear so delivery can be retried later.
> Also expose firmware notification availability so FFA_FEATURES only
> advertises notification support when it is actually provided by the
> firmware or by CONFIG_FFA_VM_TO_VM.
>
> Functional impact: when CONFIG_FFA_VM_TO_VM is enabled, non-secure
> FFA_NOTIFICATION_SET delivers VM-to-VM notifications locally and keeps
> NPI delivery reliable across repeated raises.

Should we add an entry to CHANGELOG.md saying that Xen on Arm
now supports global FF-A notifications between VMs?

>
> Signed-off-by: Bertrand Marquis <bertrand.marquis@arm.com>
> ---
> Changes since v2:
> - remove redundant irq raised cleanup (Jens)
>
> Changes since v1:
> - serialize notification_set_vm() state updates with the NPI attempt
> - keep pending VM notifications set when local injection fails
> ---
>  xen/arch/arm/tee/ffa.c         | 24 ++++++++--
>  xen/arch/arm/tee/ffa_notif.c   | 84 ++++++++++++++++++++++++++++++++--
>  xen/arch/arm/tee/ffa_private.h | 17 ++++---
>  3 files changed, 107 insertions(+), 18 deletions(-)
>
> diff --git a/xen/arch/arm/tee/ffa.c b/xen/arch/arm/tee/ffa.c
> index 1fe33f26454a..7fe021049cba 100644
> --- a/xen/arch/arm/tee/ffa.c
> +++ b/xen/arch/arm/tee/ffa.c
> @@ -39,8 +39,13 @@
>   * o FFA_MSG_SEND_DIRECT_REQ:
>   *   - only supported from a VM to an SP
>   * o FFA_NOTIFICATION_*:
> + *   - only supported when firmware notifications are enabled or VM-to-V=
M
> + *     support is built in
>   *   - only supports global notifications, that is, per vCPU notificatio=
ns
> - *     are not supported
> + *     are not supported and secure per-vCPU notification information is
> + *     not forwarded
> + *   - the source endpoint ID reported for a notification may no longer
> + *     exist by the time the receiver consumes it
>   *   - doesn't support signalling the secondary scheduler of pending
>   *     notification for secure partitions
>   *   - doesn't support notifications for Xen itself
> @@ -245,6 +250,8 @@ static void handle_features(struct cpu_user_regs *reg=
s)
>      uint32_t a1 =3D get_user_reg(regs, 1);
>      struct domain *d =3D current->domain;
>      struct ffa_ctx *ctx =3D d->arch.tee;
> +    bool notif_supported =3D IS_ENABLED(CONFIG_FFA_VM_TO_VM) ||
> +                           ffa_notif_fw_enabled();
>
>      /*
>       * FFA_FEATURES defines w2 as input properties only for specific
> @@ -343,10 +350,16 @@ static void handle_features(struct cpu_user_regs *r=
egs)
>
>          break;
>      case FFA_FEATURE_NOTIF_PEND_INTR:
> -        ffa_set_regs_success(regs, GUEST_FFA_NOTIF_PEND_INTR_ID, 0);
> +        if ( notif_supported )
> +            ffa_set_regs_success(regs, GUEST_FFA_NOTIF_PEND_INTR_ID, 0);
> +        else
> +            ffa_set_regs_error(regs, FFA_RET_NOT_SUPPORTED);
>          break;
>      case FFA_FEATURE_SCHEDULE_RECV_INTR:
> -        ffa_set_regs_success(regs, GUEST_FFA_SCHEDULE_RECV_INTR_ID, 0);
> +        if ( notif_supported )
> +            ffa_set_regs_success(regs, GUEST_FFA_SCHEDULE_RECV_INTR_ID, =
0);
> +        else
> +            ffa_set_regs_error(regs, FFA_RET_NOT_SUPPORTED);
>          break;
>      case FFA_PARTITION_INFO_GET_REGS:
>          if ( ACCESS_ONCE(ctx->guest_vers) >=3D FFA_VERSION_1_2 )
> @@ -361,7 +374,10 @@ static void handle_features(struct cpu_user_regs *re=
gs)
>      case FFA_NOTIFICATION_SET:
>      case FFA_NOTIFICATION_INFO_GET_32:
>      case FFA_NOTIFICATION_INFO_GET_64:
> -        ffa_set_regs_success(regs, 0, 0);
> +        if ( notif_supported )
> +            ffa_set_regs_success(regs, 0, 0);
> +        else
> +            ffa_set_regs_error(regs, FFA_RET_NOT_SUPPORTED);
>          break;
>      default:
>          ffa_set_regs_error(regs, FFA_RET_NOT_SUPPORTED);
> diff --git a/xen/arch/arm/tee/ffa_notif.c b/xen/arch/arm/tee/ffa_notif.c
> index a841c8f8d747..4ca2f75605bb 100644
> --- a/xen/arch/arm/tee/ffa_notif.c
> +++ b/xen/arch/arm/tee/ffa_notif.c
> @@ -21,6 +21,11 @@ static bool __ro_after_init fw_notif_enabled;
>  static unsigned int __ro_after_init notif_sri_irq;
>  static DEFINE_SPINLOCK(notif_info_lock);
>
> +bool ffa_notif_fw_enabled(void)
> +{
> +    return fw_notif_enabled;
> +}
> +
>  static bool inject_notif_pending(struct domain *d)
>  {
>      struct vcpu *v;
> @@ -107,6 +112,55 @@ out_unlock:
>      return ret;
>  }
>
> +/*
> + * Deliver a VM-to-VM notification. ctx->notif.notif_lock protects
> + * vm_bind/vm_pending so callers must not hold it already.
> + */
> +static int32_t notification_set_vm(uint16_t dst_id, uint16_t src_id,
> +                                   uint32_t flags, uint64_t bitmap)
> +{
> +    struct domain *dst_d;
> +    struct ffa_ctx *dst_ctx;
> +    unsigned int id;
> +    int32_t ret;
> +
> +    if ( flags )
> +        return FFA_RET_INVALID_PARAMETERS;
> +
> +    ret =3D ffa_endpoint_domain_lookup(dst_id, &dst_d, &dst_ctx);
> +    if ( ret )
> +        return ret;
> +
> +    ret =3D FFA_RET_OK;
> +
> +    spin_lock(&dst_ctx->notif.notif_lock);
> +
> +    for ( id =3D 0; id < FFA_NUM_VM_NOTIF; id++ )
> +    {
> +        if ( !(bitmap & BIT(id, ULL)) )
> +            continue;
> +
> +        if ( dst_ctx->notif.vm_bind[id] !=3D src_id )
> +        {
> +            ret =3D FFA_RET_DENIED;
> +            goto out_unlock;
> +        }
> +    }
> +
> +    dst_ctx->notif.vm_pending |=3D bitmap;
> +    if ( !dst_ctx->notif.notif_irq_raised &&
> +         (dst_ctx->notif.vm_pending || dst_ctx->notif.hyp_pending) &&
> +         inject_notif_pending(dst_d) )
> +        dst_ctx->notif.notif_irq_raised =3D true;
> +
> +out_unlock:

nit: could you indent out_unlock: by one space here and in patch 5?

Acked-by: Mykola Kvach <mykola_kvach@epam.com>

Best regards,
Mykola

> +    spin_unlock(&dst_ctx->notif.notif_lock);
> +
> +    rcu_unlock_domain(dst_d);
> +
> +    return ret;
> +}
> +
>  int32_t ffa_handle_notification_bind(struct cpu_user_regs *regs)
>  {
>      struct domain *d =3D current->domain;
> @@ -288,16 +342,28 @@ void ffa_handle_notification_get(struct cpu_user_re=
gs *regs)
>
>      if ( IS_ENABLED(CONFIG_FFA_VM_TO_VM) )
>      {
> +        bool pending;
> +
>          spin_lock(&ctx->notif.notif_lock);
>
>          if ( (flags & FFA_NOTIF_FLAG_BITMAP_HYP) && ctx->notif.hyp_pendi=
ng )
>          {
>              w7 =3D ctx->notif.hyp_pending;
>              ctx->notif.hyp_pending =3D 0;
> -            if ( !ctx->notif.vm_pending )
> -                ctx->notif.notif_irq_raised =3D false;
>          }
>
> +        if ( (flags & FFA_NOTIF_FLAG_BITMAP_VM) && ctx->notif.vm_pending=
 )
> +        {
> +            w4 =3D (uint32_t)(ctx->notif.vm_pending & GENMASK(31, 0));
> +            w5 =3D (uint32_t)((ctx->notif.vm_pending >> 32) & GENMASK(31=
, 0));
> +            ctx->notif.vm_pending =3D 0;
> +        }
> +
> +        pending =3D (ctx->notif.hyp_pending !=3D 0) ||
> +                  (ctx->notif.vm_pending !=3D 0);
> +        if ( !pending )
> +            ctx->notif.notif_irq_raised =3D false;
> +
>          spin_unlock(&ctx->notif.notif_lock);
>      }
>
> @@ -323,9 +389,17 @@ int32_t ffa_handle_notification_set(struct cpu_user_=
regs *regs)
>      if ( flags )
>          return FFA_RET_INVALID_PARAMETERS;
>
> -    if ( FFA_ID_IS_SECURE(dest_id) && fw_notif_enabled )
> -        return ffa_simple_call(FFA_NOTIFICATION_SET, src_dst, flags, bit=
map_lo,
> -                               bitmap_hi);
> +    if ( FFA_ID_IS_SECURE(dest_id) )
> +    {
> +        if ( fw_notif_enabled )
> +            return ffa_simple_call(FFA_NOTIFICATION_SET, src_dst, flags,
> +                                   bitmap_lo, bitmap_hi);
> +    }
> +    else if ( IS_ENABLED(CONFIG_FFA_VM_TO_VM) )
> +    {
> +        return notification_set_vm(dest_id, caller_id, flags,
> +                                   ((uint64_t)bitmap_hi << 32) | bitmap_=
lo);
> +    }
>
>      return FFA_RET_NOT_SUPPORTED;
>  }
> diff --git a/xen/arch/arm/tee/ffa_private.h b/xen/arch/arm/tee/ffa_privat=
e.h
> index 30c064e2dc30..7096207b0528 100644
> --- a/xen/arch/arm/tee/ffa_private.h
> +++ b/xen/arch/arm/tee/ffa_private.h
> @@ -340,20 +340,18 @@ struct ffa_ctx_notif {
>      uint64_t vm_pending;
>
>      /*
> -     * Source endpoint bound to each VM notification ID (0 means unbound=
).
> +     * Tracks whether an NPI has been raised for local pending notificat=
ions.
> +     * Protected by notif_lock.
>       */
> -    uint16_t vm_bind[FFA_NUM_VM_NOTIF];
> +    bool notif_irq_raised;
>
>      /*
> -     * Lock protecting the hypervisor-managed notification state.
> +     * Source endpoint bound to each VM notification ID (0 means unbound=
).
>       */
> -    spinlock_t notif_lock;
> +    uint16_t vm_bind[FFA_NUM_VM_NOTIF];
>
> -    /*
> -     * Tracks whether a local notification pending interrupt was raised.
> -     * Protected by notif_lock.
> -     */
> -    bool notif_irq_raised;
> +    /* Lock protecting local notification state. */
> +    spinlock_t notif_lock;
>
>      /*
>       * Bitmap of pending hypervisor notifications (for HYP bitmap querie=
s).
> @@ -495,6 +493,7 @@ void ffa_notif_init(void);
>  void ffa_notif_init_interrupt(void);
>  int ffa_notif_domain_init(struct domain *d);
>  void ffa_notif_domain_destroy(struct domain *d);
> +bool ffa_notif_fw_enabled(void);
>
>  int32_t ffa_handle_notification_bind(struct cpu_user_regs *regs);
>  int32_t ffa_handle_notification_unbind(struct cpu_user_regs *regs);
> --
> 2.53.0
>
>

