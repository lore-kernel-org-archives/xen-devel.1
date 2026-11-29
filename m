Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C627E606A327
	for <xen-devel@archiver.kernel.org>; Sun, 29 Nov 2026 21:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2oOfTVU
Received: from list by lists.xenproject.org with outflank-mailman.1507205.1700261 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXmQf-0002Ye-6T; Sun, 29 Nov 2026 21:27:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507205.1700261; Sun, 29 Nov 2026 21:27:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXmQf-0002YV-1O; Sun, 29 Nov 2026 21:27:25 +0000
Received: by outflank-mailman (input) for mailman id 1507205;
 Sun, 29 Nov 2026 21:27:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xXmQd-0002YP-PD
 for xen-devel@lists.xenproject.org; Sun, 29 Nov 2026 21:27:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXmQd-007nCs-0i
 for xen-devel@lists.xenproject.org; Sun, 29 Nov 2026 22:27:23 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0c986f-8faa-0a2a0a5109dd-0a2a450be5c0-20
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 22:27:22 +0100
Received: from [209.85.167.50] (helo=mail-lf1-f50.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0c98ba-b7e8-0a2a450b0019-d155a732dd7a-3
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 22:27:22 +0100
Received: by mail-lf1-f50.google.com with SMTP id
 2adb3069b0e04-5c14f3dab0cso5610231e87.1
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 13:27:22 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1795987642; cv=none;
        d=google.com; s=arc-20260327;
        b=XesS/g9an8HpRmXHlqijsrt591bTDHeawD7lHGzMzw6DhQgmazkQMWWQZ+OhIyPk/x
         yKF8u5Oc4i2iUBVV0OfWv4RfBQyJy3S8FW4n/f9ZQl3IxN7eDzF5d0zIc9NtaA+ReKBJ
         DppA7Fsgw7dRFBn9AYb0Hw/r+qVJXUNwjgnBcG+ob/qh0hl6PnDw/EmUTsIkvdAKirL3
         MYvCvfsBZwlqbNxxUMYMbO2EjwZLHzTd7+A0En+DQVxNLwZoQGE5C6/rz/MSN9tLCXXy
         PnVyt0Wz4jyTZ1uMjy9mL81QsTILM9A8783bOHTMLCGSwJEh+xMwmBaJGtTa2iDpCcev
         nUsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bMisKQ1t/+P4UdjIgqf5oNmvyyD8DGLWftJ7+Cg5+6o=;
        fh=F3RNbjY7HGhv1K80flmiFZpRiz/hLFdWKtGPVcWuod8=;
        b=jW5l71dE2dZEjplEhsWMSTaQrNjWUl36WMS9vT7KaE/PYnjO/2WMCzevqFRK0hvSFS
         6gKCu6ERazvUj7qfV9EAS4b82YED0ri29/YI+xmL5bA0a2WlBKJyODhy3OXPBYIFZuaJ
         pwsq/YhcSUgdsvEVPmluFgsmUaaTbmj6t2Whd7prUbyIoSp+7aTE3SZb3IHZXQQ0PV2G
         j4SSNaT7GqRy1Xlnk6+XQSy4ciuNqwecFSBPmes3EPhYDIIdb7IKVZ0uc7r3YNcuVKCe
         iHt5v4Ud55rQZfp9Ff3ul69Wnf3Rbd9aKQkGZGVeaQ+TcroyBI3a5929T6yGkqUcSIjb
         RgWQ==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987642; x=1796592442; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bMisKQ1t/+P4UdjIgqf5oNmvyyD8DGLWftJ7+Cg5+6o=;
        b=l2oOfTVUJYwWWPwQ6Zp+YInGhxLuKMsjezlQkIA6hnBw+0ErrbGrSQkU872n9Ipo47
         6Yw247JYITZ98bpsU9g1JhSGETme0qp2GaWMORgC3GtuF7o/ht1kHbkw333w3KKs1Z0d
         xBNlFvxhDbachEzkSrcHIjQbswBPrHs4bcT6mg2cdsL5GxZT30SPq/6teyoIGfYSNdNY
         qszWt2noN4FuBJZ5dOqsA24+l28iTED8drAohQu06rw26+JRuTVLQOmmw9qMZPiSRBRg
         iC6D9lnxOdyOXn/XEgQx6lHN3Kddud4xFVq6NJaKH4Gc30vjMadf8GSH1zV550lOcqXw
         iZwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987642; x=1796592442;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bMisKQ1t/+P4UdjIgqf5oNmvyyD8DGLWftJ7+Cg5+6o=;
        b=U4/u8yl0nT9JsVdS2fM1VjbWTpEdpauEK3NRsFlJYuHpesGDkNtbsFVkoc8WqQ0++a
         +5QVvgk7klQU8BTzwW+G93TkMK7xeLTWLSPO50UW4RuKjy2DSO6DTq7R8MSzVCgXYLPz
         7V1jMylIT/ay1u15pAw5DGyi/LeMNh9vOrBH+b08XLupjw8SKWi4cDSsjHC0T0PaxsbC
         aKWuqAcPE72BECn1pb9CJm9ebbRUNkrPX+KLSXhEAEM/dvSSkE7sL6Ta1mCWDksnDJyh
         7qRS3Q/8djz1rNibvpMcpGiQDHRVwnxdujeopue5N+fY3CDgOv/V0RJe+vyJKyxcDa2B
         53hw==
X-Gm-Message-State: APuU4Z8NYnnm3o0b11Pku4Y9lqajRLoamG5yROefxTfs1+DVXOpM72Xe
	6WqivTG0pGDavVBe8+q30mqmV7CcwpmjO4UXCqtrxRBzM1y8g8dK/36iA1sSKB+W0ID1QXIF5vA
	XwI93bp+EsvDJuMQXNK0XY+D//eXRPBo=
X-Gm-Gg: AZFdTZcTHIRTh0a+ggcozKVd5hfFecw5wH9gJOjXY/bNBC/hkdbYnrAtN6XBdS0h9CU
	5JTbOxUWiKJeCbn0CfZSPuWqpEoz6gpIY6wpoIjYQbIWk9AOS/n6Zyl3uXeNNHdW0Idrz/lLE84
	mgUiSDewFCzliLo33HUiErgPo8oQI91tjN2YTf412/n9Fkkh4EfA0pOaFOXGkS4gWRicoroPTkk
	QsLIYroTrvXxCeh1AVoZPVm2TI1gQ1Kvh+061/gxr7HF0fM8Csvzjn7EmJe1iVLd4ftEIWpkA3m
	wbSkJKhB84GbfTygs5SjknBXrFHJPln9s4j5KRNpza9byArpDtgPZDCOO3QeP3Zjt5Jn5T4pls3
	dXqMZ1EpFJRV4Y87EoccUga1oJIGqSLkzQ5qmD+USa8253cel3paVbg0=
X-Received: by 2002:a05:6512:3e02:b0:5b6:1a7c:59dc with SMTP id
 2adb3069b0e04-5c1bc8c9cc9mr9402719e87.54.1795987642019; Sun, 29 Nov 2026
 13:27:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1788268510.git.bertrand.marquis@arm.com> <55fcc151f60b749e167e7cf4488bd315a22e5944.1788268510.git.bertrand.marquis@arm.com>
In-Reply-To: <55fcc151f60b749e167e7cf4488bd315a22e5944.1788268510.git.bertrand.marquis@arm.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Sun, 29 Nov 2026 23:27:09 +0200
X-Gm-Features: Aa3M54pM_rw8eyGPeq6ALNppxwx5xlIWvhiF2E3D0Tx0vxueNFNzh4HGBYZj4_Y
Message-ID: <CAGeoDV80TYNyby-80DmNXGOmti0F_juS9pODtuEkYEcpSdg0nw@mail.gmail.com>
Subject: Re: [PATCH v3 4/6] xen/arm: ffa: Preserve secure notification state
 when polling SPMC
To: Bertrand Marquis <bertrand.marquis@arm.com>
Cc: xen-devel@lists.xenproject.org, 
	Volodymyr Babchuk <volodymyr_babchuk@epam.com>, Jens Wiklander <jenswi@kernel.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Michal Orzel <michal.orzel@amd.com>, Jens Wiklander <jens.wiklander@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1795987642-1B0DD9EA-445B09FA/0/0
X-purgate-type: clean
X-purgate-size: 8370
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bertrand,

Thank you for the patch.

On Thu, Sep 3, 2026 at 5:44=E2=80=AFPM Bertrand Marquis
<bertrand.marquis@arm.com> wrote:
>
> Secure pending state is latched when the SPMC raises the schedule
> receiver interrupt, but Xen currently clears that latch too aggressively.
> Guest FFA_NOTIFICATION_INFO_GET consumes secure_pending even though it
> only reports pending state, and secure FFA_NOTIFICATION_GET only clears
> the latch when both SP and SPM bitmaps are requested together. This can
> drop a pending indication before the receiver retrieves secure
> notifications, or keep INFO_GET reporting stale secure pending state
> after a successful GET.
>
> Keep secure_pending as a latched indication until secure notifications
> are actually retrieved. Guest FFA_NOTIFICATION_INFO_GET now reports the
> latched state without clearing it, while a successful secure
> FFA_NOTIFICATION_GET clears the latch regardless of which secure bitmap
> flags were requested. Also protect secure_pending with notif_lock,
> serialize SPMC INFO_GET polling behind notif_info_lock, and preserve the
> caller-visible INFO_GET success width.
>
> Functional impact: guest INFO_GET preserves the secure pending
> indication until secure notifications are retrieved, and successful
> secure GET clears the guest-visible pending latch.
>
> Signed-off-by: Bertrand Marquis <bertrand.marquis@arm.com>
> Reviewed-by: Jens Wiklander <jens.wiklander@linaro.org>
> ---
> Changes since v2:
> - add Jens R-b
> Changes since v1:
> - drop the defensive fw_notif_enabled guard in notif_sri_action()
> ---
>  xen/arch/arm/tee/ffa_notif.c | 51 ++++++++++++++++++++++--------------
>  1 file changed, 32 insertions(+), 19 deletions(-)
>
> diff --git a/xen/arch/arm/tee/ffa_notif.c b/xen/arch/arm/tee/ffa_notif.c
> index 1260f98a77e9..e1cd852d1c53 100644
> --- a/xen/arch/arm/tee/ffa_notif.c
> +++ b/xen/arch/arm/tee/ffa_notif.c
> @@ -18,6 +18,7 @@
>
>  static bool __ro_after_init fw_notif_enabled;
>  static unsigned int __ro_after_init notif_sri_irq;
> +static DEFINE_SPINLOCK(notif_info_lock);
>
>  static bool inject_notif_pending(struct domain *d)
>  {
> @@ -111,6 +112,7 @@ void ffa_handle_notification_info_get(struct cpu_user=
_regs *regs)
>  {
>      struct domain *d =3D current->domain;
>      struct ffa_ctx *ctx =3D d->arch.tee;
> +    uint32_t fid =3D get_user_reg(regs, 0);
>      bool notif_pending;
>
>      if ( !IS_ENABLED(CONFIG_FFA_VM_TO_VM) && !fw_notif_enabled )
> @@ -119,7 +121,10 @@ void ffa_handle_notification_info_get(struct cpu_use=
r_regs *regs)
>          return;
>      }
>
> -    notif_pending =3D test_and_clear_bool(ctx->notif.secure_pending);
> +    spin_lock(&ctx->notif.notif_lock);
> +    notif_pending =3D ctx->notif.secure_pending;
> +    spin_unlock(&ctx->notif.notif_lock);
> +
>      if ( IS_ENABLED(CONFIG_FFA_VM_TO_VM) )
>      {
>          notif_pending |=3D test_and_clear_bool(ctx->notif.vm_pending);
> @@ -133,7 +138,9 @@ void ffa_handle_notification_info_get(struct cpu_user=
_regs *regs)
>      if ( notif_pending )
>      {
>          /* A pending global notification for the guest */
> -        ffa_set_regs(regs, FFA_SUCCESS_64, 0,
> +        ffa_set_regs(regs,
> +                     smccc_is_conv_64(fid) ? FFA_SUCCESS_64 : FFA_SUCCES=
S_32,
> +                     0,
>                       1U << FFA_NOTIF_INFO_GET_ID_COUNT_SHIFT, ffa_get_vm=
_id(d),
>                       0, 0, 0, 0);
>      }
> @@ -156,6 +163,8 @@ void ffa_handle_notification_get(struct cpu_user_regs=
 *regs)
>      uint32_t w5 =3D 0;
>      uint32_t w6 =3D 0;
>      uint32_t w7 =3D 0;
> +    uint32_t secure_flags =3D flags & ( FFA_NOTIF_FLAG_BITMAP_SP |
> +                                      FFA_NOTIF_FLAG_BITMAP_SPM );
>
>      if ( !IS_ENABLED(CONFIG_FFA_VM_TO_VM) && !fw_notif_enabled )
>      {
> @@ -175,27 +184,16 @@ void ffa_handle_notification_get(struct cpu_user_re=
gs *regs)
>          return;
>      }
>
> -    if ( fw_notif_enabled && (flags & ( FFA_NOTIF_FLAG_BITMAP_SP |
> -                                        FFA_NOTIF_FLAG_BITMAP_SPM )) )
> +    if ( fw_notif_enabled && secure_flags )
>      {
>          struct arm_smccc_1_2_regs arg =3D {
>              .a0 =3D FFA_NOTIFICATION_GET,
>              .a1 =3D recv,
> -            .a2 =3D flags & ( FFA_NOTIF_FLAG_BITMAP_SP |
> -                            FFA_NOTIF_FLAG_BITMAP_SPM ),
> +            .a2 =3D secure_flags,
>          };
>          struct arm_smccc_1_2_regs resp;
>          int32_t e;
>
> -        /*
> -         * Clear secure pending if both FFA_NOTIF_FLAG_BITMAP_SP and
> -         * FFA_NOTIF_FLAG_BITMAP_SPM are set since secure world can't ha=
ve
> -         * any more pending notifications.
> -         */
> -        if ( ( flags  & FFA_NOTIF_FLAG_BITMAP_SP ) &&
> -             ( flags & FFA_NOTIF_FLAG_BITMAP_SPM ) )
> -            ACCESS_ONCE(ctx->notif.secure_pending) =3D false;
> -
>          arm_smccc_1_2_smc(&arg, &resp);
>          e =3D ffa_get_ret_code(&resp);
>          if ( e )
> @@ -212,6 +210,10 @@ void ffa_handle_notification_get(struct cpu_user_reg=
s *regs)
>
>          if ( flags & FFA_NOTIF_FLAG_BITMAP_SPM )
>              w6 =3D resp.a6;
> +
> +        spin_lock(&ctx->notif.notif_lock);
> +        ctx->notif.secure_pending =3D false;

If the guest asks for only the SPM bitmap, could an SP bit still
be pending when we clear secure_pending here? Could the guest's
first INFO_GET for this notification then return NO_DATA even
though the SP bit is still pending?

Could the SRI tasklet on another CPU set secure_pending for a new
notification after the SMC returns but before this GET takes
notif_lock? Would this GET then clear the flag for the new
notification?

What do you think?

Best regards,
Mykola

> +        spin_unlock(&ctx->notif.notif_lock);
>      }
>
>      if ( IS_ENABLED(CONFIG_FFA_VM_TO_VM) )
> @@ -356,7 +358,10 @@ static void notif_vm_pend_intr(uint16_t vm_id)
>       * guarantees that the data structure isn't freed while we're access=
ing
>       * it.
>       */
> -    ACCESS_ONCE(ctx->notif.secure_pending) =3D true;
> +    spin_lock(&ctx->notif.notif_lock);
> +    ctx->notif.secure_pending =3D true;
> +    spin_unlock(&ctx->notif.notif_lock);
> +
>      inject_notif_pending(d);
>
>  out_unlock:
> @@ -375,11 +380,15 @@ static void notif_sri_action(void *unused)
>      unsigned int n;
>      int32_t res;
>
> -    do {
> +    spin_lock(&notif_info_lock);
> +
> +    do
> +    {
>          arm_smccc_1_2_smc(&arg, &resp);
>          res =3D ffa_get_ret_code(&resp);
>          if ( res )
>          {
> +            spin_unlock(&notif_info_lock);
>              if ( res !=3D FFA_RET_NO_DATA && printk_ratelimit() )
>                  printk(XENLOG_WARNING
>                         "ffa: notification info get failed: error %d\n", =
res);
> @@ -393,7 +402,7 @@ static void notif_sri_action(void *unused)
>          id_pos =3D 0;
>          for ( n =3D 0; n < list_count; n++ )
>          {
> -            unsigned int count =3D ((ids_count >> 2 * n) & 0x3) + 1;
> +            unsigned int count =3D ((ids_count >> (2 * n)) & 0x3) + 1;
>              uint16_t vm_id =3D get_id_from_resp(&resp, id_pos);
>
>              notif_vm_pend_intr(vm_id);
> @@ -401,7 +410,9 @@ static void notif_sri_action(void *unused)
>              id_pos +=3D count;
>          }
>
> -    } while (resp.a2 & FFA_NOTIF_INFO_GET_MORE_FLAG);
> +    } while ( resp.a2 & FFA_NOTIF_INFO_GET_MORE_FLAG );
> +
> +    spin_unlock(&notif_info_lock);
>  }
>
>  static DECLARE_TASKLET(notif_sri_tasklet, notif_sri_action, NULL);
> @@ -489,6 +500,7 @@ int ffa_notif_domain_init(struct domain *d)
>
>      spin_lock_init(&ctx->notif.notif_lock);
>      ctx->notif.notif_irq_raised =3D false;
> +    ctx->notif.secure_pending =3D false;
>      ctx->notif.hyp_pending =3D 0;
>
>      if ( fw_notif_enabled )
> @@ -507,6 +519,7 @@ void ffa_notif_domain_destroy(struct domain *d)
>
>      spin_lock(&ctx->notif.notif_lock);
>      ctx->notif.notif_irq_raised =3D false;
> +    ctx->notif.secure_pending =3D false;
>      ctx->notif.hyp_pending =3D 0;
>      spin_unlock(&ctx->notif.notif_lock);
>
> --
> 2.53.0
>
>

