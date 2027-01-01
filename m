Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE976606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pKiETfO9
Received: from list by lists.xenproject.org with outflank-mailman.1554298.1725071 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjbdK-00036G-2V; Fri, 01 Jan 2027 12:21:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554298.1725071; Fri, 01 Jan 2027 12:21:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjbdJ-000369-V0; Fri, 01 Jan 2027 12:21:21 +0000
Received: by outflank-mailman (input) for mailman id 1554298;
 Fri, 01 Jan 2027 12:21:20 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <olekstysh@gmail.com>) id 1xjbdI-000363-5e
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 12:21:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjbdH-00E5D2-6c
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 13:21:19 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <olekstysh@gmail.com>)
 id 6b379a13-e002-0a2a0a5209dd-0a2a4509ac0e-38
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 13:21:19 +0100
Received: from [209.85.208.181] (helo=mail-lj1-f181.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <olekstysh@gmail.com>)
 id 6b379a3e-be1a-0a2a45090019-d155d0b5cc75-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 13:21:19 +0100
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-3c9992c6956so38407511fa.0
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 04:21:19 -0800 (PST)
Received: from [192.168.0.114] ([91.123.155.29])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5c405b880sm4885182e87.26.2027.01.01.04.21.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 01 Jan 2027 04:21:17 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806078; x=1799410878; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eUgGY1S5fYg1JwefrgmXYv2hqBhVF6jlibQuG4ubHOs=;
        b=pKiETfO9k88AxjLZTelzzuE01qLQkrZmCrtS3A2jvQ9auyxjIAmPbYh+ax3IiNWrmn
         VDxOAsll5vi4tFId/TQNX9YCiONDPSC9PSAurBb+w2/66CuSKJAcGOAzZQEb74081nbi
         pRexjjVvtlKJqjOJkRcvpeYimBtQIIRrqqK7hO2vcepY+7L4oU8xkPL/GO4SmcpEHLwt
         AvTl9ztI+c58Rh7lVCzW9nNSvuvpO98XxK3FrmSIwNHqrdTECnMEcWl67WtnYL9QmWJ1
         MD9cARxqrSXqNsBuZ9iAQR97g/vH+ljtU0WAhYR2b84UBOLR7oHPJT54EyjqwS4uAgPR
         /3RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806078; x=1799410878;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eUgGY1S5fYg1JwefrgmXYv2hqBhVF6jlibQuG4ubHOs=;
        b=rJwelhEdCTP9gR1802Fo9s+BGkxKohnGduq4DgPPwt7q8j49fQueSXubx1tdzteZVR
         LPvbtvUAdK73033+aeiL2If/F690TCNnUaaMXtWNgEQAHL61phtclO9V5Gyk/7vxoIB1
         N+DPisP7dwLRMYkOKTwVZz4sg5bLEGFYYDB9vevG8lKOe9soVIThOH9tbwX2yPB929uM
         mZpLqnP+Eq9Nss9nL2imGzcD003WJHlGlWx4L9T41bmbehkxfwHLtML8z7JtXODtKkhu
         NiCxZFQFfwptd4B3AtGDMBXB8uRsdCBlOlnfdHtbDOpl8z69Gn7mnC8JbTeIpyTUJHq4
         +1IA==
X-Forwarded-Encrypted: i=1; AL+hErFt5D0jsDkQWBupJJsewqGDE9nXPmJmgTll98X9DDJWQg8Phl5Gn6RJmON/hkCXICOzIO7C/6MHPkc=@lists.xenproject.org
X-Gm-Message-State: AB4q+uH9c1vsgFKmoVzbathsszHD/WxYfUYzUTpPtrOO/q87DYTu4yjH
	l9rkn7ylOTNQrjHZ+TPzuYmTTI1snuXmy5Zb3bWSaPNPWLfDLgs0AX4e
X-Gm-Gg: AZFdTZc4iclzG0jH/ZUmu4WUD/gDkYlWSiNHD3RQheH/G7tMmjm4NIrK7ZziUb5j8Ki
	jBXMohnyEhVWxDRMwXW/TUsQqGMHBNOEz1R4ihObRqlqQMM1dYlUNDIl2AkVMMHKgQmJ/s01bH0
	+Mp/Z8YAM/gsFiA6zN/Rc+yrrxyJxJOSYlrxiQfL0j42hzYkmsuIfXu/23COVleyfyRQVJ/6mRu
	pAkXi23T1U4qWGD1S1prUfonEUNPSwY0C/t6bYNlopjuo81Ehwg0raHzgooi19FsJbNBlEWCY52
	Cs7x/ieSIIoqHTKyX480rJ/X72YvUZeFuR9Rapb8TH4DN1f3wrJk6A3+1sz0r+dLF7EFZVyfqyr
	N/kWy5tOLhMBUEcXHdPU/Myv+sTAgW9QB1x65ZTSLJFD6P5M7MLnBat+te7rlDXrJpxosiudck7
	oZWF3oGCv14vLDDI+9tq/4JbHNDqKJOVg0ygOrhVFKoZt/0UbhCGkLIKya4j8CiVA0WljePxO54
	44/J/Qnjgx2tVRERdJ66sss17shnGTsWr9WnsvSg07N2h6LI00G/YD8kYd2JQd99PIaNGi/30u+
	Ppa6mi1uhsv5p/3fEjhMugpA32X3PXuBsRmkV9dGrhDAtC4taC5kny9tXLCwCrjdpaPgl0UA
X-Received: by 2002:a05:6512:1111:b0:5c3:9752:2800 with SMTP id 2adb3069b0e04-5c5a4012f48mr6592806e87.55.1798806078139;
        Fri, 01 Jan 2027 04:21:18 -0800 (PST)
Message-ID: <43dc8845-7d86-43f9-824a-e636649c1f96@gmail.com>
Date: Fri, 1 Jan 2027 14:21:16 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/arm: smccc: Zero unused arguments in
 arm_smccc_smc()
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261225074916.525511-1-mykola_kvach@epam.com>
Content-Language: ru
From: Oleksandr Tyshchenko <olekstysh@gmail.com>
In-Reply-To: <20261225074916.525511-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1798806079-BD0CD034-677C7876/0/0
X-purgate-type: clean
X-purgate-size: 5751
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



25.12.2026 09:49, Mykola Kvach пишет:

Hello Mykola

> With virtualization enabled, OP-TEE expects Xen's client ID (0)
> in a7. The UID and thread count calls in optee_probe() pass only
> the function ID. If a7 is non-zero, the probe fails and Xen panics
> with tee=optee.
> 
> Arm32 leaves missing arguments unset. On Arm64, the probe runs
> before alternatives are applied. It used the SMCCC 1.0 helper,
> which filled in zeros until commit 1b5ff89cc33d removed it.
> 
> Zero missing arguments in arm_smccc_smc(). Use 0UL to clear the
> full register on Arm64.
> 
> Fixes: 1b5ff89cc33d ("xen/arm: Rewrite arm_smccc_smc() for arm64")
> Suggested-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
> Changes in v2:
> - Zero missing arguments in arm_smccc_smc() as Andrew suggested.
> 
> v1: https://lore.kernel.org/xen-devel/20261223222412.1055675-1-mykola_kvach@epam.com/
> 
> On Arm FVP with tee=optee, Xen failed the UID check before the fix.
> With v2, Linux Dom0 opened and closed a session with device.pta.


The comments (not visible in the patch context) in optee_domain_init() 
and optee_relinquish_resources() say "a7 should be 0, so we can't skip 
last 6 parameters of arm_smccc_smc()". After this patch that is no 
longer true. I would update or drop them in this patch.
Also the explicit trailing zeros in those calls (and in the 
OPTEE_SMC_VM_DESTROYED probe call) now look as redundant but harmless.

Anyway:
Reviewed-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>


> ---
>   xen/arch/arm/include/asm/smccc.h | 47 ++++++++++++++++++++++----------
>   1 file changed, 33 insertions(+), 14 deletions(-)
> 
> diff --git a/xen/arch/arm/include/asm/smccc.h b/xen/arch/arm/include/asm/smccc.h
> index 91c9bc1186..f739c4368a 100644
> --- a/xen/arch/arm/include/asm/smccc.h
> +++ b/xen/arch/arm/include/asm/smccc.h
> @@ -95,15 +95,6 @@ struct arm_smccc_res {
>       unsigned long a3;
>   };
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
>   /*
>    * Macro arguments MUST be evaluated before being assigned to a register
>    * variable.
> @@ -150,7 +141,35 @@ struct arm_smccc_res {
>       __declare_arg_7(a0, a1, a2, a3, a4, a5, a6);        \
>       register auto           arg7 ASM_REG(7) = __a7
>   
> -#define ___declare_args(count, ...) __declare_arg_ ## count(__VA_ARGS__)
> +/*
> + * The number is the count of real arguments provided.  Zero all remaining
> + * arguments.
> + */
> +#define __declare_zero_8()
> +#define __declare_zero_7()                              \
> +    register auto           arg7 ASM_REG(7) = 0UL;
> +#define __declare_zero_6()                              \
> +    register auto           arg6 ASM_REG(6) = 0UL;      \
> +    __declare_zero_7()
> +#define __declare_zero_5()                              \
> +    register auto           arg5 ASM_REG(5) = 0UL;      \
> +    __declare_zero_6()
> +#define __declare_zero_4()                              \
> +    register auto           arg4 ASM_REG(4) = 0UL;      \
> +    __declare_zero_5()
> +#define __declare_zero_3()                              \
> +    register auto           arg3 ASM_REG(3) = 0UL;      \
> +    __declare_zero_4()
> +#define __declare_zero_2()                              \
> +    register auto           arg2 ASM_REG(2) = 0UL;      \
> +    __declare_zero_3()
> +#define __declare_zero_1()                              \
> +    register auto           arg1 ASM_REG(1) = 0UL;      \
> +    __declare_zero_2()
> +
> +#define ___declare_args(count, ...)                     \
> +    __declare_arg_ ## count(__VA_ARGS__);               \
> +    __declare_zero_ ## count()
>   #define __declare_args(count, ...)  ___declare_args(count, __VA_ARGS__)
>   
>   #ifdef CONFIG_ARM_32
> @@ -182,8 +201,8 @@ struct arm_smccc_res {
>           asm volatile (                                          \
>               "smc #0"                                            \
>               : "=r" (r0), "=r" (r1), "=r" (r2), "=r" (r3)        \
> -            : PASTE(__constraint_read_,                         \
> -                    count_args(__VA_ARGS__))                    \
> +            : "r" (arg0), "r" (arg1), "r" (arg2), "r" (arg3),   \
> +              "r" (arg4), "r" (arg5), "r" (arg6), "r" (arg7)    \
>               : "memory" );                                       \
>           (struct arm_smccc_res){ r0, r1, r2, r3 };               \
>       })
> @@ -245,8 +264,8 @@ static inline void arm_smccc_guest_smc(struct cpu_user_regs *regs)
>                 "=r" (c8),  "=r" (c9),  "=r" (c10), "=r" (c11),   \
>                 "=r" (c12), "=r" (c13), "=r" (c14), "=r" (c15),   \
>                 "=r" (c16), "=r" (c17)                            \
> -            : PASTE(__constraint_read_,                         \
> -                    count_args(__VA_ARGS__))                    \
> +            : "r" (arg0), "r" (arg1), "r" (arg2), "r" (arg3),   \
> +              "r" (arg4), "r" (arg5), "r" (arg6), "r" (arg7)    \
>               : "memory" );                                       \
>           (struct arm_smccc_res){ r0, r1, r2, r3 };               \
>       })


