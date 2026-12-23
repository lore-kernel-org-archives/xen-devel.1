Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F06B606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 23:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r18bO1hI
Received: from list by lists.xenproject.org with outflank-mailman.1547161.1722135 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgVsU-0003TQ-V3; Wed, 23 Dec 2026 23:36:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547161.1722135; Wed, 23 Dec 2026 23:36:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgVsU-0003TJ-SC; Wed, 23 Dec 2026 23:36:14 +0000
Received: by outflank-mailman (input) for mailman id 1547161;
 Wed, 23 Dec 2026 23:36:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xgVsS-0003TD-Qy
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 23:36:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgVsR-00A1Jz-Pv
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 00:36:11 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2c5a9c-8faa-0a2a0a5109dd-0a2a450cdeb4-20
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 00:36:11 +0100
Received: from [209.85.208.182] (helo=mail-lj1-f182.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2c5aeb-f479-0a2a450c0019-d155d0b6adc5-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 00:36:11 +0100
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3c3c5694da5so11019481fa.1
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 15:36:11 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1798068971; cv=none;
        d=google.com; s=arc-20260327;
        b=aPV6xvHw0Kgd0SAuRAm5edqIJi7VYmIP5gPciQ25m+ntdV8vKII+fH4WwaE7Q4Xg7P
         V8MyfcE9oQCTJF/yA9fws1CTar5V2YUUXmQkvXvcop34BQdb8lSfttDs6m9GYuVl+FKp
         RidTfhXkI+05A1EmrpQOwG24mKKLol+rzoy1m9UXySUsGXylQxCQ6v7x9JMLsDZ3Syve
         H0zk9wma+AdgBk5+h9OWoyju21G30+tbMo8eOLD0xT3wPQ9Pbs/jDbwok5jY/fn9Aoc/
         Z5OVKEZZ5Bl2upz9e+wtLjeUJW9BWT/JBNkDcrcTq2okfYc1ZjS878Gdiwzwpn5ogb3M
         GNDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mQdOsD47w1Da5V+87374/c1uFyUvRyWAK3EF3vOtri8=;
        fh=kdi7uZUligzUrVTRfaofnfgTKpBbDyP89cdu20wG7M8=;
        b=LxAJ44XTWtnUutycNAU0pYE4vaqM4rN+jgh57RH05xKcPUJTAw6W19ryVpOMvznir/
         cHWKyo4Ku4C+9COHey+edPb+GgIPVqvoDHfOORxpn2tiqudQRY27ywjS1o7oe16P4W+x
         LzOxDRC1KnuHzfqnVkWczE8kqlmBJgzgQ4cdsUeE/WFyBk9nFOjU5S1CqOevVArLld0h
         KLjFukwsJ8l6ZBL5KQijLtJGlsYE+Ago4MXou0MlAeU6Umebt8oe6FJwEzmZQflYaKZk
         QgDngQL4ZrKUATNMWsHzdiGsGmAvicRqs1EE+CyeN9tjCNZI6FhyWjihN/wUeqimMH9j
         Eqgw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798068971; x=1798673771; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQdOsD47w1Da5V+87374/c1uFyUvRyWAK3EF3vOtri8=;
        b=r18bO1hIgXBk4afKGG0RGhjqvbSqrrGlj0yHJQJVNQLsfV523N0eVIWVVnnNzp3nHu
         pkUdGe53WQK+gBrvOEsnckETzU+4izL4CR6nKQ84LRchr9smhsEnEcMc9MBNByoW4Zui
         YeJDBbmPmN+1cVTDDgzTkt2JIE5jjSjGtxc006I/AT7pFG32zhQqhP86pROATZmw7Tw+
         MA5CTT+jnlIpUMAUhIArUY9iNxzcCG8niFRyc9VJ0I8mxWu8LzcGw7bjkQL7retC6wH1
         SNXP7rkDa7R08Oauoo/4v2MdzXrKHfWSsCsDvVKFi4zpk3IlE95WRaPPQ1wH9UKesTd4
         OOUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068971; x=1798673771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQdOsD47w1Da5V+87374/c1uFyUvRyWAK3EF3vOtri8=;
        b=jjb7hpvU35+1GEY1yCp6/CvOj9tfHdlSIzoaBCVRhantr8fTiDj2b8L4+LTyJv9Ib4
         kp9yu2fjb3FCeoOYDii3H3UMm+BT6THsuycEbwvHfciMkjN1BCZraIwWtU1defwrtshL
         9n6bJtWUVr+TVaTV5s4PFdqL0HBrRby+xBsze8jGFoKzgmtJSQm2i74lE2GYwFnMV4I9
         h5ErQ1/3736Wj9SEaqLxCdKQxig1kxUZ0Wr15z5wdSKLtFonkl9wSG1jNy21sqaRPSHl
         0WjaDpeWuezgPNyLFYPyCXGruSONWNxVyp6qlZ3GSiZpRUqtLuQVC9T3+QmPh2zuQcpi
         UZNw==
X-Forwarded-Encrypted: i=1; AL+hErExT3DSEg/XWGTDQFvWz37XuNbD0hBC2EzS3vt0SORkfK9d//Onyee24ElU7s3iiOln3jw0L/4FMnk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGguq8XvKAgVjKL1GNSdSxEOGnJ2aWp5BGvl4U40cb1XJ3ZIH7a
	h1EjzCyT730nrdMoNo+OTmV97svm8Vm9H0U64htxeMiT8UlSYh2A3UAdfSZmjA8OpuaRb1t01FJ
	ACJA5TAwGNcBOGPtdcswXGqsZPNwZlpI=
X-Gm-Gg: AZFdTZeiOw2gQ8AjYuBHZMvZWc/9VMXMTyzURu4FZRT1dKTIv8MY7dPUstmYCpg+iyw
	B6HarKtTHmYTVmA23b6cAnnrFC69RmxGKN5FSnI6o4mus/Am/Uib5VenCu+xIzNp2Alchnw+UNL
	/h25MrySRm9Ij50FXbJTs3qjAMpEXBQ53HZzZF2ywl66FTI8ym1chFjsbZu3RdqjK+GRl6RY3zd
	kkxFQDv1gfQbpHd56scykDwtroJW4p7HDIkE1yPDPceNyWmrZLtbKMiZfYQxfAHEjJgIk6033mm
	Nxhge2TYQlUkw5vuCHQJnSD+faZf9SrrgMJzg0+cFLAV9fY5vMB7LxdMMTExUP/CRFjm5WUj3/U
	Bn44CTqHe29ziPIdMp/O9RUqiju+7spqzt3jMbs7zckNtT11rjGBlYwxcMJsXTkkbxmb9qwYEmd
	m4Fv0NvBn8O+zCsOKmnBo=
X-Received: by 2002:a05:6512:3c91:b0:5c5:cfe1:37ed with SMTP id
 2adb3069b0e04-5c5cfe13de2mr105330e87.7.1798068970657; Wed, 23 Dec 2026
 15:36:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223222412.1055675-1-mykola_kvach@epam.com> <73580ed1-6c1f-4676-95bc-7fdb757716b9@citrix.com>
In-Reply-To: <73580ed1-6c1f-4676-95bc-7fdb757716b9@citrix.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Thu, 24 Dec 2026 01:35:59 +0200
X-Gm-Features: Aa3M54okJU5FfZMzoSewZiwNoT1md8HcvxTboZNdmvMNLsv6oJXsZKFcE1j5EdM
Message-ID: <CAGeoDV8YqEzQ+hyBafEKamR3MJ+K2_PwPkfG673+JpUFwNUwXA@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: optee: pass Xen's client ID when probing OP-TEE
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Stefano Stabellini <sstabellini@kernel.org>, 
	Julien Grall <julien@xen.org>, "michal.orzel | Guest" <michal.orzel@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d25034/1798068971-774D7A5B-BF13C979/0/0
X-purgate-type: clean
X-purgate-size: 7459
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Thnak you for the review.

On Thu, Dec 24, 2026 at 1:07=E2=80=AFAM Andrew Cooper <andrew.cooper3@citri=
x.com> wrote:
>
> On 23/12/2026 10:24 pm, Mykola Kvach wrote:
> > With virtualization enabled, OP-TEE checks the client ID in a7 even
> > for UID and thread count calls. Xen's ID is 0. If a7 is non-zero
> > before any guest is created, OP-TEE rejects the call. Xen then
> > fails to detect OP-TEE and panics if tee=3Doptee is set.
> >
> > On Arm32, arm_smccc_smc() sets only the arguments given by the
> > caller. On Arm64, optee_probe() runs before alternatives are applied.
> > At this point, the old arm_smccc_smc() used the SMCCC 1.0 helper,
> > which filled missing arguments with zeros. Commit 1b5ff89cc33d
> > ("xen/arm: Rewrite arm_smccc_smc() for arm64") removed that helper
> > and exposed the bug on Arm64 too.
>
> Oh, that was unintentional.
>
> >
> > Pass 0 in a7 for both calls, as we already do for
> > OPTEE_SMC_VM_DESTROYED.
> >
> > Fixes: 2e35cdf9b2ca ("xen/arm: optee: add OP-TEE mediator skeleton")
> > Fixes: c688a8afb264 ("xen/arm: optee: add std call handling")
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > ---
> > Tested on Arm FVP with TF-A (opteed), OP-TEE with virtualization
> > enabled and tee=3Doptee. The same test passed on Xen 4.22 and on the
> > parent of 1b5ff89cc33d. It failed at the UID check on 1b5ff89cc33d
> > and on xen/master (6dbe0f67f1cb).
> >
> > With this patch Arm64 builds booted. Dom0 read the UID, exchanged
> > capabilities and opened and closed a session with device.pta. Arm32
> > builds passed with and without debug.
> > ---
> >  xen/arch/arm/tee/optee.c | 10 +++++++---
> >  1 file changed, 7 insertions(+), 3 deletions(-)
> >
> > diff --git a/xen/arch/arm/tee/optee.c b/xen/arch/arm/tee/optee.c
> > index 6e29074e8b..7ffc2e04f3 100644
> > --- a/xen/arch/arm/tee/optee.c
> > +++ b/xen/arch/arm/tee/optee.c
> > @@ -178,8 +178,12 @@ static bool optee_probe(void)
> >      if ( !node )
> >          return false;
> >
> > -    /* Check UID */
> > -    resp =3D arm_smccc_smc(ARM_SMCCC_CALL_UID_FID(TRUSTED_OS_END));
> > +    /*
> > +     * Check UID.
> > +     * OP-TEE expects Xen's client ID (0) in a7 for all probe calls.
> > +     */
> > +    resp =3D arm_smccc_smc(ARM_SMCCC_CALL_UID_FID(TRUSTED_OS_END),
> > +                         0, 0, 0, 0, 0, 0, 0);
> >
> >      if ( (uint32_t)resp.a0 !=3D OPTEE_MSG_UID_0 ||
> >           (uint32_t)resp.a1 !=3D OPTEE_MSG_UID_1 ||
> > @@ -188,7 +192,7 @@ static bool optee_probe(void)
> >          return false;
> >
> >      /* Read number of threads */
> > -    resp =3D arm_smccc_smc(OPTEE_SMC_GET_THREAD_COUNT);
> > +    resp =3D arm_smccc_smc(OPTEE_SMC_GET_THREAD_COUNT, 0, 0, 0, 0, 0, =
0, 0);
> >      if ( resp.a0 =3D=3D OPTEE_SMC_RETURN_OK )
> >      {
> >          max_optee_threads =3D resp.a1;
>
> I found the need to pass gratuitous zeroes be an anti-pattern when I was
> fixing up the underlying asm, but left it alone at the time because I
> was already fixing a regression.
>
> But, as it's come up again, surely this is better:
>
> diff --git a/xen/arch/arm/include/asm/smccc.h b/xen/arch/arm/include/asm/=
smccc.h
> index 91c9bc1186e5..5d46a93dc0af 100644
> --- a/xen/arch/arm/include/asm/smccc.h
> +++ b/xen/arch/arm/include/asm/smccc.h
> @@ -95,15 +95,6 @@ struct arm_smccc_res {
>      unsigned long a3;
>  };
>
> -#define __constraint_read_1 "r" (arg0)
> -#define __constraint_read_2 __constraint_read_1, "r" (arg1)
> -#define __constraint_read_3 __constraint_read_2, "r" (arg2)
> -#define __constraint_read_4 __constraint_read_3, "r" (arg3)
> -#define __constraint_read_5 __constraint_read_4, "r" (arg4)
> -#define __constraint_read_6 __constraint_read_5, "r" (arg5)
> -#define __constraint_read_7 __constraint_read_6, "r" (arg6)
> -#define __constraint_read_8 __constraint_read_7, "r" (arg7)
> -
>  /*
>   * Macro arguments MUST be evaluated before being assigned to a register
>   * variable.
> @@ -150,8 +141,35 @@ struct arm_smccc_res {
>      __declare_arg_7(a0, a1, a2, a3, a4, a5, a6);        \
>      register auto           arg7 ASM_REG(7) =3D __a7
>
> +/*
> + * The number is the count of real arguments provided.  Zero all remaini=
ng
> + * arguments.
> + */
> +#define __declare_zero_8()
> +#define __declare_zero_7()                              \
> +    register auto           arg7 ASM_REG(7) =3D 0;
> +#define __declare_zero_6()                              \
> +    register auto           arg6 ASM_REG(6) =3D 0;        \
> +    __declare_zero_7()
> +#define __declare_zero_5()                              \
> +    register auto           arg5 ASM_REG(5) =3D 0;        \
> +    __declare_zero_6()
> +#define __declare_zero_4()                              \
> +    register auto           arg4 ASM_REG(4) =3D 0;        \
> +    __declare_zero_5()
> +#define __declare_zero_3()                              \
> +    register auto           arg3 ASM_REG(3) =3D 0;        \
> +    __declare_zero_4()
> +#define __declare_zero_2()                              \
> +    register auto           arg2 ASM_REG(2) =3D 0;        \
> +    __declare_zero_3()
> +#define __declare_zero_1()                              \
> +    register auto           arg1 ASM_REG(1) =3D 0;        \
> +    __declare_zero_2()
> +
>  #define ___declare_args(count, ...) __declare_arg_ ## count(__VA_ARGS__)
> -#define __declare_args(count, ...)  ___declare_args(count, __VA_ARGS__)
> +#define ___declare_zero(count, ...) __declare_zero_ ## count()
> +#define __declare_args(count, ...)  ___declare_args(count, __VA_ARGS__);=
 ___declare_zero(count)
>
>  #ifdef CONFIG_ARM_32
>
> @@ -182,8 +200,8 @@ struct arm_smccc_res {
>          asm volatile (                                          \
>              "smc #0"                                            \
>              : "=3Dr" (r0), "=3Dr" (r1), "=3Dr" (r2), "=3Dr" (r3)        =
\
> -            : PASTE(__constraint_read_,                         \
> -                    count_args(__VA_ARGS__))                    \
> +            : "r" (arg0), "r" (arg1), "r" (arg2), "r" (arg3),   \
> +              "r" (arg4), "r" (arg5), "r" (arg6), "r" (arg7)    \
>              : "memory" );                                       \
>          (struct arm_smccc_res){ r0, r1, r2, r3 };               \
>      })
> @@ -245,8 +263,8 @@ static inline void arm_smccc_guest_smc(struct cpu_use=
r_regs *regs)
>                "=3Dr" (c8),  "=3Dr" (c9),  "=3Dr" (c10), "=3Dr" (c11),   =
\
>                "=3Dr" (c12), "=3Dr" (c13), "=3Dr" (c14), "=3Dr" (c15),   =
\
>                "=3Dr" (c16), "=3Dr" (c17)                            \
> -            : PASTE(__constraint_read_,                         \
> -                    count_args(__VA_ARGS__))                    \
> +            : "r" (arg0), "r" (arg1), "r" (arg2), "r" (arg3),   \
> +              "r" (arg4), "r" (arg5), "r" (arg6), "r" (arg7)    \
>              : "memory" );                                       \
>          (struct arm_smccc_res){ r0, r1, r2, r3 };               \
>      })
>
>
>
> and always zero any inputs which are not explicitly given?  It certainly
> feels like it would be less fragile.

Agreed, that is much cleaner. I will try your approach on Arm FVP
with OP-TEE and send v2.

Best regards,
Mykola

