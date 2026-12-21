Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03D1606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=UbkUp+PZ
Received: from list by lists.xenproject.org with outflank-mailman.1543778.1719040 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfaUD-0003TQ-Ps; Mon, 21 Dec 2026 10:19:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543778.1719040; Mon, 21 Dec 2026 10:19:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfaUD-0003TJ-NL; Mon, 21 Dec 2026 10:19:21 +0000
Received: by outflank-mailman (input) for mailman id 1543778;
 Mon, 21 Dec 2026 10:19:20 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfaUC-0003TD-8W
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 10:19:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfaUB-002TwK-Dk
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:19:19 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28fd14-e002-0a2a0a5209dd-0a2a45099cc0-48
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:19:18 +0100
Received: from [74.6.132.40] (helo=sonic306-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28fd26-be1a-0a2a45090019-4a0684288d49-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:19:18 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic306.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 10:19:17 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 1e6034251adb62e78764372fd82693da; 
 Mon, 21 Dec 2026 10:19:13 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797848357; bh=QchIWjftWFsiTHU2jKk/j7q3J/hoI1GEGMwvynCzTQE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=UbkUp+PZRIOogTdq80LxjrwO+Hnvm/9mn/UQDFCaAcfDJcfzqCPiIAiKkBIElSo3suLZRuV1sZG
 2YCIRSX5Jl6bliEKW5OUVV70jGaYXW0GP65VxQmxO5leUqK6dkFkCElQBR2nByNpXRdqHOp+3m9bn
 1znwTdXypVBe2JHvLmCGos36e1uUBZaVcXZoUVBk4g32+Bd21A++r0g8jXkVVmJXWK5MmDFbxhTg5
 eKVZG/QhJlGkNJhL/yl3y7M4lRyU92ictktpgXAnpnPa/A84AFgg6lToR+OZdcuPWLF/ui/6lT+mV
 1leOi3GUFua2hLhypD3rFzKrh0vnbkLxaKmw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797848357; bh=fpjziuxbWDrHBhgAAyqmxyJujvZiMRwQHlzcfZKOwHy=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=LRvhoHCsBA21KPUF/FXb+jUme4a
 +drd7uRgoR+4Clem18azI5Fw3+aerRgQ0/EYTGFqta/iFWyx6/VJaiy6Jy1qlQgbj02zC0uUtGXst
 DDyvyvKW6V7W9o6j0mUNTECtsdSXhIYF//b9rIdHV9steryGtFnCshWCf7C/Z0sKUXiCGcTb2A1DR
 aoeBF6k4pHAUMS+/DqFXKSaIX0eX82ZZ/P7zLugPlcqxBFpGMWOx3hFtGByjMKjNUn8bPdVWVXvkY
 QxD+PVgIs3VxJGLXasIbULC/XjgdJrPbeDzf2c2+YwKSd3PNjh3KU/iQ2XGtZXeWH9eaBoJGwaErd
 sMpz7HQ==
X-YMail-OSG: sQteEKQVM1lXS3XL4jDuNgIpj9ehDHyvv5qwOCpZkvq8RbutKYsvDvGK71Uwszj
 uDNwkLzy1xrZ.8Ey1XKBUtJSo2Px6peeR2FtE0SFGYk22KeYAIbFftsXqFAh5gr..uanJmpk7pF.
 Qek9hnFLoBfSUX.5bYsSmGPyz_L8kfT_gUc3QqIPyjeOD3q0LMRjXx4KtsiwAt4iD8pA430QNei6
 sMk.dNIx89fUU7NBapvWbz9vd4Fxodr_ihduHhj99IVOyJSDD0I.talEUlJXbpgX8k9Ga.ho3i7w
 uLWNhRAF7OanxC.9LEpVNGahsx9SUOwXBiGg8o4eOXgIBaXevxqOnMANPSaECGQaFKmdWfeEx0iQ
 eQhTpT8n_4y78e3spc29BtiRtq8pP19_PNn9vXs4BVCL3D95cmzwE05mp7k0g6UGJkjcy7XdsVo1
 mYr8y6xV95swgD9sOMI5BeSXruBux84AWK02eNqGwNEMzVIj.5CROVvzcNY1jidNsE4XNa6_gc4C
 2ssSVRnsXc0cQwnpxMK9H1UkgcZC5NPo8RJ2R4wrQZO3kp04l02JlskzxziPK3rV22Y94J25D75P
 ZIsdVQQOn.0A2KvhC2nxf1VgLKAxz1vWFxsOguqHB9dk7SyOSuSEchnpP05L3ok_uVvfem4NDYps
 zNlycdnjATY6pm8XTPZSwyFfAnPYq2sQ94HpZDuzTVmxGLAXsWF.gwvGPSyetGQ3jAHFB60sJmip
 stX1p8u.XHaK.xlO1D5bxtXlJAIEFp_fw7daSovYNHeFgSJpgwGQwl4FJ2x.lKcyfTe9fJ9jWBnI
 X.Wsj4OWlqlu.1tjHF3xjvRnLfNdNmIrBSj44ES0.ON2v2w2UgcWv1fXCeD2i97y7WNy866cOm3Y
 MokS9nxyg0fajhAlo6d288DIHZ1Iii.vuJ6gj7HPpJb5iQe6P7gFmJsQLzqxUGailSJRBQuNJoBY
 tpinV2So_RO9Z7GiF1JgKcE.Fp5tlaju7RAHddmHzInCig0xG543kcZQ1LeGKjwRxNgOE20G3o_F
 n5D2HgsQBV.fRZH88jNAenCld1tRhOuRTMk2K3e9_OM6Dptx82J2mE8e1PviQM_HxNega3pVu9ik
 AXzngbAtBmqZdEg6oG6xFwFE1qyGuK3NwGi1dYuj6dfnxqALnucJOmdzPi0JBJYcQuX0XMHEs4db
 Fjr_LfpJxaW8NjyPqpSU0r.C7WcG3noru1lrb0QOpaKMgjoNikHzbC5oE3pelyP4VWM4ZiTkWXEg
 7tnwvjd8GdgfOxH9ZjBhPzc8PFy_RoQed8v3uoIi9J2aR2Na6knzSKyoyD_RYV_hmzjbfFWmuiNF
 7.Z0Mdy4rwt63AQV5F9RlPDTgP3TgkrZMARLmve68OIVjrQteQJ3GtFMQsZ6WGf3tL6Sete0lTZz
 4Qc3A6BtGAbYxT747IABLUQYVIeEJf2QHfkRED2N.Mv0PH.ei0UNT9YMVnRHLdFk8fH2CyHgtuT.
 9u2JPbiu.69_ezvLWs5FzxvAX_0tiJ6Knwcz4mbpAogMkRaox_YUCequDyDA6Bj8cjMe8K.DQfNk
 7BcljN_RxCfMNaEwUNGe0NpkcRUIAgWrMSTMITfjXN1M2Q5pmiJEvJ7Hcr5OQHFes5ODRVQKTjFl
 yweCVGVEWjUUdwVrQPbc9UVzX5BC95buNk7Q.NIJjhHWNVTUfPU_7GZUOPEr0GZYDCE5lcz59IMc
 J40.rNLR2QAwfhxkE7d98qJWFrQVcme8Y9.vk0rS0kMKGZER9ECoe4siJ0VkBvyrjURDRwRcLyep
 aW1UgXMvgFsQWzYbB78pE6faA.JZFnprvbTCVFeC1riNIe.EaKrLXaGPDWlq0Ypr_PxQ2.RMwUe0
 UzgywMms1QkaXzF9qbq6BHOqCi9TPsvKeAi._6A1Nk47qoaZFK5hieEmkipvxnqcriSWxvK6.bfd
 0JDQGNC3UCVwR60gVssXx7Tyn8ZT7LfZXDWomQiIZ__CO527CtOoBXhb5zwdS6iHFQH2shibwXdn
 fwREy3pR6G5WwhrwVHGmW5kgvhwLDmUkZGa4H3t3PcrHIOw3qgk1bM8HuQgkOVSxpH9BZOis2Gnp
 mBcfoAPPmak6.a1h8MP7PastJxqWNSBW5a1zwL0nrjZJVYILf7G8vU_Kbb.ldP0d.tGOFGwLXT4Z
 sUNJLhsgwGOz.nT0_Qv1Sl3ir..otWqVdn9Prz8uP804lbtLYVsHd4M4WdAca9R.QwedM92PsvBA
 K_PDq1ue0pirLd0FZqCcZJeeph4iXdlsfUzykwPp2IY8u2yAWP_Fd1rYjfN9Gxp4-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 7061ad2d-7eea-4b71-9930-c083191d279b
Message-ID: <35e50354-3e2c-482e-9e46-4cc81b462e20@aol.com>
Date: Mon, 21 Dec 2026 11:19:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 19/42] xen/riscv: add guest memory read helper
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <3fceebfe7b50e267c57d8c2af9fe75e9e9ef3146.1794562488.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <3fceebfe7b50e267c57d8c2af9fe75e9e9ef3146.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-bad1c0/1797848358-FC411034-18FF97F8/0/0
X-purgate-type: clean
X-purgate-size: 3151
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> @@ -114,3 +115,70 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>      return copy_guest(buf, gpa, len, GPA_INFO(d),
>                        COPY_to_guest | COPY_gpa);
>  }
> +
> +unsigned long read_guest(unsigned long guest_addr, bool read_insn,
> +                         struct trap_info *trap)
> +{
> +    /*
> +     * Poison the result: if the very first access faults, the fixup skips
> +     * over the loads without writing it. Callers must check trap->scause.
> +     */
> +    unsigned long val = ~0UL, tmp;
> +
> +    /*
> +     * hlv/hlvx use hstatus.SPVP for the privilege of the access, and the
> +     * live vsatp/hgatp for the translation. Xen never installs a value of
> +     * its own in hstatus (it is only saved on trap entry and restored
> +     * before sret) and it doesn't reschedule before returning to the
> +     * guest, so all three still belong to the vCPU which trapped.
> +     */
> +    if ( read_insn )
> +    {
> +        asm volatile ( "\n"
> +            "1: hlvx.hu %[val], (%[addr])\n"
> +            ASM_EXTABLE_TRAP_INFO(1b, 3f, %[ti])
> +            /*
> +             * bits[1:0] != 0b11: 16-bit (compressed) instruction, nothing
> +             * more to read.
> +             */
> +            "   andi %[tmp], %[val], 3\n"
> +            "   addi %[tmp], %[tmp], -3\n"
> +            "   bnez %[tmp], 3f\n"
> +            "   addi %[addr], %[addr], 2\n"
> +            "\n"

Might this logic not better be left to the compiler, avoiding open-coding of
some macros you have (I think)?

> +            "2: hlvx.hu %[tmp], (%[addr])\n"
> +            ASM_EXTABLE_TRAP_INFO(2b, 3f, %[ti])
> +            "   slli %[tmp], %[tmp], 16\n"
> +            "   or %[val], %[val], %[tmp]\n"

Same for this part perhaps.

> +            "3:\n"
> +        : [val] "+&r" (val), [tmp] "=&r" (tmp), [addr] "+&r" (guest_addr),
> +          "+m" (*trap)
> +        : [ti] "r" (trap) );
> +
> +        /*
> +         * Although HLVX instructions' explicit memory accesses require execute
> +         * permissions, they still raise the same exceptions as other load
> +         * instructions, rather than raising fetch exceptions instead.
> +         */
> +        if ( trap->scause == CAUSE_LOAD_PAGE_FAULT )
> +            trap->scause = CAUSE_FETCH_PAGE_FAULT;
> +    }
> +    else
> +    {
> +        asm volatile ( "\n"
> +            "1: "
> +#if defined(CONFIG_RISCV_64)
> +            "hlv.d %[val], (%[addr])\n"
> +#elif defined(CONFIG_RISCV_32)
> +            "hlv.w %[val], (%[addr])\n"
> +#else
> +# error "unsupported RISC-V variant: no hlv for a machine word"
> +#endif
> +            "2:\n"
> +            ASM_EXTABLE_TRAP_INFO(1b, 2b, %[ti])
> +        : [val] "+&r" (val), "+m" (*trap)
> +        : [addr] "r" (guest_addr), [ti] "r" (trap) );
> +    }

How come you always read full (hypervisor) xlen quantities? For insn fetch
you don't need a size passed in, but can you really get away without size
for reads (and later also writes)?

Jan

