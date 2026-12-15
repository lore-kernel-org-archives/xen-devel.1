Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625C9606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRb7uNr8
Received: from list by lists.xenproject.org with outflank-mailman.1531526.1713980 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdODM-0002bo-Bq; Tue, 15 Dec 2026 08:48:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531526.1713980; Tue, 15 Dec 2026 08:48:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdODM-0002bh-96; Tue, 15 Dec 2026 08:48:52 +0000
Received: by outflank-mailman (input) for mailman id 1531526;
 Tue, 15 Dec 2026 08:48:51 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdODL-0002bW-55
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:48:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdODK-000ZAd-AK
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:48:50 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b20fee1-e002-0a2a0a5209dd-0a2a450892b2-26
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:48:50 +0100
Received: from [209.85.167.50] (helo=mail-lf1-f50.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b20fef1-f659-0a2a45080019-d155a732a4d0-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:48:50 +0100
Received: by mail-lf1-f50.google.com with SMTP id
 2adb3069b0e04-5c37939f91fso334087e87.0
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:48:50 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797324529; cv=none;
        d=google.com; s=arc-20260327;
        b=F4ZXeV3+jS4N1VGXFkf4r0Qui7mFZY2gjsJefv4D1sUZZ+rKm8oc+ypyIZdwLJXLV0
         1QMJ9+LEPS3FfX+AtHSp38NneeW0Gp33MgQOtjCuuYXdd9f4YBDWXs2y8U1UuMEI571M
         efhKhvl/cUsIJ92geGOSCuQIj+usM5Ge0C+FQh3xG5Ac5ZIX15hV/tYPadiArBmuljW2
         /feIk36kK4QyJaptCAnthNWAxQ4CKeOZGsChU80vgvGho0h7IYZf3YqsR6akeg5b0QEO
         Xd5S9/rhz1vuVI1pm9BhshCVSHaqnV7efdl3zeD/1JNWSkRH4BP2tmQaFZiHfkOI7rXK
         bOFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2XWHDzybY3UiGEAfBPN450OsGBgNtU0yS1kD62GiqrQ=;
        fh=llko6NtM4ORtvrNuaNN+ZzaOOp84GhQEr4gMoUSLu7E=;
        b=WfeDIDfhJnPAhb4GH+W12C/+GkGcc+Ch4+ygJSyF0XONihNJfPuZ72IrnAsSBvgSWd
         wxI7aNzm86Z32cv3s2xBeTTsZOlcDmkazCeXfUOyL/uIiZjto8LeBzh8SnaKWyjBxPtl
         GlcIujg2gEsDq77gkWbD4Ilt6ZhhCxJucWTfOYUbiqLjws3ewb/gkjpSId9Rosb/lKdl
         TsWwJYAvWn71F5lUpBGBUl8wBDdmfpHXSftoB5l/bfCspzjySjQ5uKSon7lWnQK3TEWP
         3T0ByDkZ12hJB/90KljOe5ML3Fa60RWRTyQxMlqx9o62w9m35pNw+MeRJDDcJKsT5dzm
         Xcng==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324529; x=1797929329; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2XWHDzybY3UiGEAfBPN450OsGBgNtU0yS1kD62GiqrQ=;
        b=jRb7uNr8fFnVAgt9SBv8vmPJpQqXwpa2+u0y9keWt8iK7j515S4yB920rteQAhjGKf
         87MbGsZYGaBN3/+ePT8/WFcNIt9l40vwUP9VstHaw4ugps9DU1imN/3EsKAWKIce0LA2
         VQ8MJIMaHnPfMulPueXgIjdoVjR01q8yQLigAaY9Zf8ZhfzBl2JReqvQFByfy+mVI+SQ
         Vsuhq/gX2DzTVLkLx+RFHgPzBslSKrplMVxtvMyhi/4Ya0kCK5eZvt3XViXZLsrl7WIH
         yd2b1yvHjgVxlJ9cRXX6+VizLiV0EltSvEqoXSi+QjuSzIkntERhK/8vUYoYo51amwnY
         raiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324529; x=1797929329;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2XWHDzybY3UiGEAfBPN450OsGBgNtU0yS1kD62GiqrQ=;
        b=GPIvcnOuxTgCnsSgFn+6skALwLeq+H9F62fhQdNxf2p8xJT2BGfyyA/Vab1WAAhkts
         YZk/P875EcN/tYf1qK2cO2nAtm0Nac3lenXW5Hl24L/acm/EEHBDDjAQcg9RakeVT5MY
         zr5zzBdrtPpgvdLD+WkuZu8QNqlRgJFO7vYr2QOb0kMj6OXqvHtWtv0QWL7SZgNLL/hF
         o3RCDh5SA8G5aH2Ak1c2XagWjBujoYb0AHVHvim9mShSa2t4KqW3JV2WxPpVt74PLRx5
         DAXWXrieX6vEGTQzKpu33MS3dgkwY146JNUITrC5wCB85fJSZydPiAAm3O0imNxEYPjA
         hQsQ==
X-Gm-Message-State: AB4q+uFMztDLssvje0lCQ0wE2u3QAiLYR+gSEbPQJ7t2OhEgNalhmqJo
	Fpubhf6TKIbtTTr0Mrh5fd18NvHEFR+qCsul3BpltlIZvaARLElXCjBZggrKUqdYaPgOy+EL8WU
	6ZGk+Xy70PaCTYObaHuoCGQqSgC7ARrsexaMf124=
X-Gm-Gg: AZFdTZeUt3NtPkcnfhSjgJ1PDf9m03k37pSOQConWnPJXyrlAXz3gpdN5XwOOXcl4cb
	wBnQmW9R1Ul30r3iIP0fgN7Rgzde+jukXou77dXOxg6ZGL5MBNKglmG4B9/anQGoEGNiM3HGfQE
	NrSUATg4HLNrwMF8Blkt64ZymU7OQzqGfY32z+Cwm9CwrG19sZHtt2rUCtLfS5bCW1ZGcJoOtrn
	xn1wiEl9AkMgSQ31dynrtnWXrceHHmrAU3lGJqeUgfhJUlS89tm4RgQulxT5OE0i3CI12iJGwej
	fs8Bl5SMGjZqJMqXAEtBpQMdT6vE8pQtbKW5kOuR7mlv8rIN/TrqcVlWZgRVOLu8OUoR1vLETPk
	3eZfyoIfRRWUgX9K0Rwe5kZcLkuY3lO4hhXvINPBB0KXJPurWfpib1H9g9yT97f0y7S+ENDsBhb
	o=
X-Received: by 2002:a05:6512:1248:b0:5c3:98ac:329f with SMTP id
 2adb3069b0e04-5c53e5b2d6cmr513083e87.0.1797324529244; Tue, 15 Dec 2026
 00:48:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120130933.102952-1-mykola_kvach@epam.com>
In-Reply-To: <20261120130933.102952-1-mykola_kvach@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 15 Dec 2026 10:48:36 +0200
X-Gm-Features: Aa3M54rzpwc0mKjl3bA93skOYs2g_KyaL4mlZvlbSciaF8veR7U8fVohSFwVlls
Message-ID: <CAGeoDV9ouK7GnQotZiVr8xaP5RuVQSiTQ9OfdJedDXNY_fB6aQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2] xen/arm: select GIC interrupt priorities at boot
To: Mykola Kvach <Mykola_Kvach@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>, 
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
	"ayan.kumar.halder | Guest" <ayan.kumar.halder@amd.com>, 
	Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c1860d/1797324530-CE54487B-B6F66677/0/0
X-purgate-type: clean
X-purgate-size: 8251
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Gentle ping.

Could the Arm maintainers please share their thoughts on the proposed
approach and the open questions in the commit message?

Best regards,
Mykola

On Fri, Nov 20, 2026 at 3:10=E2=80=AFPM Mykola Kvach <Mykola_Kvach@epam.com=
> wrote:
>
> Add boot parameters for ordinary IRQs, dynamic SGIs and Xen IPIs so
> platforms can give an FF-A notification SGI higher priority than device
> IRQs. Keep the defaults of 0xa0 for IRQs and dynamic SGIs and 0x90 for
> IPIs.
>
> An IRQ handler can wait for an IPI in on_selected_cpus(), so internal
> IPIs must be able to preempt ordinary IRQs. Warn when a dynamic SGI is
> registered at IPI priority or higher.
>
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
> Changes in v2:
> - Keep dynamic SGIs at 0xa0 by default. v1 used 0x90.
> - Add boot parameters for all three classes, as Bertrand suggested.
> - Warn once for a dynamic SGI at IPI priority or higher.
>
> Original patch and review:
> https://lore.kernel.org/xen-devel/f7475c0083bf4995f2ec4afa3aaf44b9676fd1a=
b.1756867760.git.mykola_kvach@epam.com/
>
> Would these three priority classes cover the real-time use case, or does
> an individual interrupt need its own priority?
>
> Level 0 programs 0xf0. With four effective priority bits, this can mask
> the whole class, including timer PPIs for gic-pri-irq=3D0. Should Xen
> expose level 0 on these systems?
>
> If EL3 selects a common binary point, different IRQ and IPI levels can
> share a preemption group. Should Xen check the effective groups?
> ---
>  docs/misc/xen-command-line.pandoc | 16 +++++++++++++
>  xen/arch/arm/gic.c                | 38 +++++++++++++++++++++++++++++++
>  xen/arch/arm/include/asm/gic.h    | 23 +++++++++++++------
>  xen/arch/arm/irq.c                | 14 +++++++++++-
>  4 files changed, 83 insertions(+), 8 deletions(-)
>
> diff --git a/docs/misc/xen-command-line.pandoc b/docs/misc/xen-command-li=
ne.pandoc
> index a6f08463d177686cddd718437b29013273bf0468..0d2fb5ef6379a3d5d6f7814c7=
c3b72863e2c4803 100644
> --- a/docs/misc/xen-command-line.pandoc
> +++ b/docs/misc/xen-command-line.pandoc
> @@ -1283,6 +1283,22 @@ available on Intel Panther Lake and Diamond Rapids=
 CPUs, and AMD Zen6 CPUs.
>  FRED is fully supported on AMD hardware.  On Intel hardware it is still =
tech
>  preview, and in particular not security supported.
>
> +### gic-pri-irq, gic-pri-sgi, gic-pri-ipi (arm)
> +> `=3D <integer>`
> +
> +> Default: `gic-pri-irq=3D5 gic-pri-sgi=3D5 gic-pri-ipi=3D6`
> +
> +Set the physical GIC priority for ordinary IRQs, dynamically requested S=
GIs
> +and Xen's internal IPIs, respectively. Ordinary IRQs include Xen's timer
> +PPIs, physical SPIs routed to guests and physical LPIs. Choose levels
> +that let internal IPIs preempt ordinary IRQs.
> +
> +Levels 0 (lowest) through 7 (highest) program GIC priorities from `0xf0`
> +to `0x80`, in steps of `0x10`. The GIC delivers an interrupt only
> +if its priority is higher than the effective priority mask. Depending on
> +the implemented priority bits, the mask can block level 0. This can stop
> +Xen's timer interrupts when `gic-pri-irq=3D0`.
> +
>  ### gic-test (arm)
>  > `=3D <boolean>`
>
> diff --git a/xen/arch/arm/gic.c b/xen/arch/arm/gic.c
> index c4bda435bd61f696ff3170ed1d9e5ec3b4a0f5de..99dc5eb8254d13452a4aca717=
cf787e0c078bfa4 100644
> --- a/xen/arch/arm/gic.c
> +++ b/xen/arch/arm/gic.c
> @@ -14,6 +14,7 @@
>  #include <xen/irq.h>
>  #include <xen/sched.h>
>  #include <xen/errno.h>
> +#include <xen/param.h>
>  #include <xen/softirq.h>
>  #include <xen/list.h>
>  #include <xen/device_tree.h>
> @@ -35,6 +36,43 @@ DEFINE_PER_CPU(uint64_t, lr_mask);
>
>  const struct gic_hw_operations *gic_hw_ops;
>
> +#define GIC_PRI_LEVEL(level) (GIC_PRI_LOWEST - ((level) * 0x10U))
> +
> +unsigned int __ro_after_init gic_pri_irq =3D GIC_PRI_LEVEL(5U);
> +unsigned int __ro_after_init gic_pri_sgi =3D GIC_PRI_LEVEL(5U);
> +unsigned int __ro_after_init gic_pri_ipi =3D GIC_PRI_LEVEL(6U);
> +
> +static int __init parse_gic_pri(const char *s, unsigned int *priority)
> +{
> +    const char *end;
> +    unsigned long level =3D simple_strtoul(s, &end, 0);
> +
> +    if ( end =3D=3D s || *end || level > 7 )
> +        return -EINVAL;
> +
> +    *priority =3D GIC_PRI_LEVEL((unsigned int)level);
> +
> +    return 0;
> +}
> +
> +static int __init cf_check parse_gic_pri_irq(const char *s)
> +{
> +    return parse_gic_pri(s, &gic_pri_irq);
> +}
> +custom_param("gic-pri-irq", parse_gic_pri_irq);
> +
> +static int __init cf_check parse_gic_pri_sgi(const char *s)
> +{
> +    return parse_gic_pri(s, &gic_pri_sgi);
> +}
> +custom_param("gic-pri-sgi", parse_gic_pri_sgi);
> +
> +static int __init cf_check parse_gic_pri_ipi(const char *s)
> +{
> +    return parse_gic_pri(s, &gic_pri_ipi);
> +}
> +custom_param("gic-pri-ipi", parse_gic_pri_ipi);
> +
>  static void __init __maybe_unused build_assertions(void)
>  {
>      /* Check our enum gic_sgi only covers SGIs */
> diff --git a/xen/arch/arm/include/asm/gic.h b/xen/arch/arm/include/asm/gi=
c.h
> index 7ceae49774bf29e1dedc6c223c30a16265b53275..0883d5c66133cd198f6281dc6=
bb4968698f642ff 100644
> --- a/xen/arch/arm/include/asm/gic.h
> +++ b/xen/arch/arm/include/asm/gic.h
> @@ -153,7 +153,8 @@
>   * GICC_BPR to 0 but we must expect that it might be 3. This means we
>   * can rely on preemption between the following ranges:
>   * 0xf0..0xff
> - * 0xe0..0xdf
> + * 0xe0..0xef
> + * 0xd0..0xdf
>   * 0xc0..0xcf
>   * 0xb0..0xbf
>   * 0xa0..0xaf
> @@ -165,13 +166,7 @@
>   * A GIC must support a minimum of 16 priority levels.
>   */
>  #define GIC_PRI_LOWEST     0xf0U
> -#define GIC_PRI_IRQ        0xa0U
> -#define GIC_PRI_IPI        0x90U /* IPIs must preempt normal interrupts =
*/
>  #define GIC_PRI_HIGHEST    0x80U /* Higher priorities belong to Secure-W=
orld */
> -#define GIC_PRI_IRQ_ALL    ((GIC_PRI_IRQ << 24) | (GIC_PRI_IRQ << 16) |\
> -                            (GIC_PRI_IRQ << 8) | GIC_PRI_IRQ)
> -#define GIC_PRI_IPI_ALL    ((GIC_PRI_IPI << 24) | (GIC_PRI_IPI << 16) |\
> -                            (GIC_PRI_IPI << 8) | GIC_PRI_IPI)
>
>  #define GIC_PRI_TO_GUEST(pri) ((pri) >> 3) /* GICH_LR and GICH_VMCR only=
 support
>                                                5 bits for guest irq prior=
ity */
> @@ -180,6 +175,20 @@
>  #define GICH_LR_ACTIVE          2
>
>  #ifndef __ASSEMBLER__
> +
> +extern unsigned int gic_pri_irq;
> +extern unsigned int gic_pri_sgi;
> +extern unsigned int gic_pri_ipi;
> +
> +#define GIC_PRI_IRQ        gic_pri_irq
> +#define GIC_PRI_SGI        gic_pri_sgi
> +#define GIC_PRI_IPI        gic_pri_ipi
> +
> +#define GIC_PRI_IRQ_ALL    ((GIC_PRI_IRQ << 24) | (GIC_PRI_IRQ << 16) |\
> +                            (GIC_PRI_IRQ << 8) | GIC_PRI_IRQ)
> +#define GIC_PRI_IPI_ALL    ((GIC_PRI_IPI << 24) | (GIC_PRI_IPI << 16) |\
> +                            (GIC_PRI_IPI << 8) | GIC_PRI_IPI)
> +
>  #include <xen/device_tree.h>
>  #include <xen/irq.h>
>
> diff --git a/xen/arch/arm/irq.c b/xen/arch/arm/irq.c
> index 8d3517e761621c4930c9440ebd060762b8369e4e..29f21224ffdde620307e4f58f=
d7dd247d975ba82 100644
> --- a/xen/arch/arm/irq.c
> +++ b/xen/arch/arm/irq.c
> @@ -453,7 +453,19 @@ int setup_irq(unsigned int irq, unsigned int irqflag=
s, struct irqaction *new)
>      /* First time the IRQ is setup */
>      if ( disabled )
>      {
> -        gic_route_irq_to_xen(desc, GIC_PRI_IRQ);
> +        unsigned int prio =3D GIC_PRI_IRQ;
> +
> +        if ( desc->irq >=3D GIC_SGI_STATIC_MAX && desc->irq < NR_GIC_SGI=
 )
> +        {
> +            prio =3D GIC_PRI_SGI;
> +
> +            if ( prio <=3D GIC_PRI_IPI )
> +                printk_once(XENLOG_WARNING
> +                            "SGI %u priority %#x at or above IPI %#x\n",
> +                            desc->irq, prio, GIC_PRI_IPI);
> +        }
> +
> +        gic_route_irq_to_xen(desc, prio);
>          /* It's fine to use smp_processor_id() because:
>           * For SGI and PPI: irq_desc is banked
>           * For SPI: we don't care for now which CPU will receive the

