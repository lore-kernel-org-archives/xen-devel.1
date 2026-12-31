Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53781606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=jnIgbxUv
Received: from list by lists.xenproject.org with outflank-mailman.1553389.1724794 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBm1-0000WQ-CL; Thu, 31 Dec 2026 08:44:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553389.1724794; Thu, 31 Dec 2026 08:44:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBm1-0000WJ-9k; Thu, 31 Dec 2026 08:44:37 +0000
Received: by outflank-mailman (input) for mailman id 1553389;
 Thu, 31 Dec 2026 08:44:35 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjBlz-0000WC-7d
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:44:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjBlx-00EWYh-Rn
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 09:44:33 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3615d5-02d0-0a2a0a5309dd-0a2a4507e15c-10
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:44:33 +0100
Received: from [74.6.133.125] (helo=sonic313-15.consmr.mail.bf2.yahoo.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3615f0-b4ea-0a2a45070019-4a06857d8cef-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:44:33 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic313.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 08:44:32 +0000
Received: by hermes--production-ir2-7c4859dc89-4b5bc (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 92af3c776aedc831ddeaa42c402810df; 
 Thu, 31 Dec 2026 08:44:27 +0000 (UTC)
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
 t=1798706672; bh=ISxpLW8PbBiZgZ9K2hKHMZShTpHLy3UYXQ+9R10NgrA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=jnIgbxUvzkmHm1lhF2072IJn1QtG8rRWsa7IoeOVTK+drzhtEVC4wlEP99LpUNJ2HhleWYw1QmY
 wE0M6KvxklX7u6qtbm807yHgtc75cHOgg1zOoZalZI1XAWGJvGIjybr5pPyOse3POkvn6xWDb0h81
 e+HOOULHhwcTZMcwg3Shr4ccO3Nc+oSXna7V5DkAIeGyaygSCStmBtCXSDJQJdRJqVZZTPiG1FKLU
 sB/s/T+EXDnt5UjgQLF2EGjMzCMHim1YeUPzeeq14T4vBSZGenV/1+39grIsmCNSvWK70kF/2HXns
 IozDdGlf5GPB9HzqkSXuRxl/PB7FZVuKMncA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798706672; bh=jwUp+fbCXOgfXHhFzKVZ5K84CSpdDFaUEq8uCii9oH8=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=eHg713+stkEKsXBG1hGZ9oPkaUp
 IJx5cGXsj3no8Z2BYynvqlfvnx2yG5kiRDKeLh4b0uebnEQJhMBb3U6UTJmPdzwm4yJPZFvUKZP4j
 TSbh3q0HMdi3OR8MRMQARo4X5UwV4Mz2T9NElpawj3kdLS7Nw7rS0e0GS7lDx5ZM4pO7aehyd4IM9
 Cm8wvOJKbCLC5v8ZzJw/KX/GuWRtCyEG2btVmaTwOGpp/wbhWZB7uifL1PHV/bd2/XYGjB3+FtcNU
 GZcheux/vrr0HC5LgZCjGprwWb3c6W3j9dXanxx+jWpvJLpKL5zhMGyUQ/04LAOcd+r9nAuQJhXHJ
 qqNZIdA==
X-YMail-OSG: e9qqfbYVM1mzI_soVJMc8nwvLL7dV7CfJx34lvmShIxpBKfhwxEi6SHIBZMlQVg
 0sL55j8KypOekn9cI1mjFS6ioRMmT81MiIvjKGKF74mbsVHjWDANJXYjE6rpfnKyVCzKLjl76wFP
 Gn0H2e8nk_jOZWX3MRUhe7xECIFNvL2oYRo9KBkzHoEYfFkHOFQeUMoP2EKP0Dp3oeHPvpBDA1zr
 ngbG81SyIiepL9rYAiBWrpZPiTT_XImcgTxG5.4ZtLt2jlgiOahxS7CXx8MAXBZGZAtH_3tVr_wD
 .iwNHmnkKG8OfLeC9AcWQl0FjBp8ufgNoKYRj9cpMUCqYCRkBcZt9MlsQ0j7AvnVv.D1NNbXTITk
 J_Xh9hliV9MyDnx2Uv.z2eo4uAf93OdzLYtKIXKwVhodZpZNqf3FeD91t01Z_kisWMpc4C_6UyGY
 d9zjq33bhRyfnl0rwJQZBuh_uc7gur39ckpMeU1H6zPSZdD44tb2qeYqXoSqI8Ho8OZXP8hOwTjK
 XK9ajshG6luPY6SoTyOWyBq.0YNl1Pgtv2j.Izci5Z6Ne7ChFnnpyYi7wM3ttH7QBdL78E0WM36y
 pcwc3N3ZRkuHXtF4eQWgmpDt4TApPrPscGnb3lMYAz1A2CKDxeqmwoQtGTJsA89lLjbcxoFLEun1
 XE1zeBQigsqgk666DNJB4b_hiX.WxIo01ZW0.Ito5IRTmmGUBdB7XHBjHcx12fJaihnRHyuyo4Ws
 Osv1Ds30zGiG.k4RqYvX4U_PD67EKAlzd36K9gXhZow1OnI3yzVXCS8VCmu55VUzE.110zuim.Hy
 LWeKFvF3LAN5LNPMOFimn7ag4mhX3NyG1NjFc0rsuJ9DvPtc0q57YwVFg.SF5FrOFZbXa5QrORuB
 OM.J2V0npQfRDKVs9ViqQ_CB0WwBXp2co4O1RutPsPn85Krwp2cTPr2IAjovvGsX5nXKIuFXBQb_
 jsYyD7QDLop6yF6GnoJEgcz6XZ70GW3UUBlf4MwMFoxs8Wbuc859CQfxDpR30g8dLmVbIeaztKRb
 pFetaYtt1I6e0Tvs8cA6eY8Ms1WkeMiA4KJH7x7KhXbo_lhM6eZeftWBT_TQrb6lM7pAAqxzDFCU
 grelU7LPsQiMDyAIlTLEXIn.IOVZGqWvu0BjEtgmwF_fzzbJGERXGNxoqjXSDxPefdrXrtmDGBJG
 Ff2jy496bB3VhQ7kgIXLDB3REQrvNnHeGnHRQboamUL5jZavSb0LubxdlFtTkuuD8idrp_QPmGg0
 R1rqE_ReOKv6j9QrP1f1lb8aALVI2klbShXqBAzZhijHbQVbi.9YoMZdW55uciHpvVQRAdM3u4iF
 H5EUHLZBreuoBTV4rMpKxuzHO6SYwsr59c9NpqXD5VLN.geNVmPyzt0mblJB8xzKuyLdfXS.WsbV
 dABaFze6.iOpYy4LNVulBPoqe0Z5E6eKLV62Zd3aMXAxUU7vzbriQMJbWtaJFdcLWmxEtTyqgEAT
 dl9of39Cbd0yMJc3dKUrENr9bJmB4MCq7mPXgrRXtkd.wLkAv_vMmEdn3lRtLmAG4UMve9Xiue4C
 QCmUPIVOP0hqDD33H_Iy7TAKbfEUTV_GFnb6WThe82.6PKWg8uncyU.ahth6g9v0eWYm0xn2wjz5
 2waak.yD59btwViSkpvduf.5d72MJBYJNHC4NLGsDSq9WOUuco1H.l9BOcRtmojrwujZ8QV9Z0jI
 FO3ZntkksNgftb.EmD_Zk5P2k3QxC0fn_OfQc0SGFkqbeUhMLvQfB49.QV.baCq88xT1QDzNoz11
 MvwTyLMzhLsxQl8ULFIS5sKVminvvl3tbCmuORzPZjwlsICu3MJX1HkDHB97QqW.hgpGQGpCKlfz
 ZmQIioubZJ8o0TRjwjsKtwTeH5jPx7l66fCFrQxAxxXIN_4SmER.s9GBu_iyHkLE94zmsqVTiS.U
 PxLiRVgnUWy.km_2_EN7GjWgnGR0XW_6xy5rsLAh_6xRuH1Pgb52Q9i_87OoYf4Iq98N60xhfBjM
 MXsBZromDXX6PVDqCi0vZUSanAZc.T.JJQfSEL71NTAjly4GS0FDZBPz7yRQuozgIt6jktGN6Vcd
 FkCs6CUxlz14kBhRtLehzc8Xyj.hhAScJJs.FsZkj2DM1X62lyQC2.BPPnx0.tBL3pgL_VrtVBTY
 rHy.cNQ6QA9MeGY8Jddx5FPe29ve8UwNBCC1hwK8HxudqJdD7pEM9HYLfMMPN1Dd.78_euJUooiv
 hNCIz66zPxW0NSaIhr.nnPJDKHUfi.W4MhP0ddeW6qp7R97Ip5i6vxLiNmsawZA--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: d7872020-7b16-44d3-aeba-d13767c9e251
Message-ID: <caedab70-0169-4084-838b-ea5426ebffb8@aol.com>
Date: Thu, 31 Dec 2026 09:44:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 11/39] xen/riscv: extend exception tables with type and
 data fields
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <011ef2953423844965b8d83b36ce95c3370e3bff.1798106449.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <011ef2953423844965b8d83b36ce95c3370e3bff.1798106449.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ef75cf/1798706673-A76D2AE4-511D0DDA/0/0
X-purgate-type: clean
X-purgate-size: 5395
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24.12.2026 17:12, Oleksii Kurochko wrote:
> --- /dev/null
> +++ b/xen/arch/riscv/include/asm/gpr-num.h
> @@ -0,0 +1,50 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Based on Linux 6.16 arch/riscv/include/asm/gpr-num.h, with the
> + * register list turned into GPR_LIST() instead of being open-coded
> + * with .irp, so that it can also be used outside of assembly.
> + */
> +#ifndef RISCV_GPR_NUM_H
> +#define RISCV_GPR_NUM_H
> +
> +/*
> + * GPRs by ABI name, together with their register number (x0 .. x31).
> + *
> + * This is the single source of truth for the mapping; users expand it with
> + * their own per-register macro @x, and @sep as the separator to put between
> + * the entries. Among them, the layout of struct cpu_user_regs is checked
> + * against this list at build time (see regs_gpr_ptr()), so neither list can
> + * be changed without the other.
> + */
> +#define GPR_LIST(x, sep)                                            \
> +    x(0,  zero) sep x(1,  ra)  sep x(2,  sp)  sep x(3,  gp)  sep    \
> +    x(4,  tp)   sep x(5,  t0)  sep x(6,  t1)  sep x(7,  t2)  sep    \
> +    x(8,  s0)   sep x(9,  s1)  sep x(10, a0)  sep x(11, a1)  sep    \
> +    x(12, a2)   sep x(13, a3)  sep x(14, a4)  sep x(15, a5)  sep    \
> +    x(16, a6)   sep x(17, a7)  sep x(18, s2)  sep x(19, s3)  sep    \
> +    x(20, s4)   sep x(21, s5)  sep x(22, s6)  sep x(23, s7)  sep    \
> +    x(24, s8)   sep x(25, s9)  sep x(26, s10) sep x(27, s11) sep    \
> +    x(28, t3)   sep x(29, t4)  sep x(30, t5)  sep x(31, t6)
> +
> +/* Number of GPRs described by GPR_LIST(). */
> +#define NR_GPRS 32

Is the comment really appropriate for an identifier of this name? NR_GPRS
ought to describe the number of GPRs the architecture has. And GPR_LIST()
ought to match that, not the other way around. IOW I think you want to
alter (or drop) the comment and then add a BUILD_BUG_ON() (which then may
have a comment saying that GPR_LIST() has to cover all architectural GPRs).

> +#ifdef __ASSEMBLER__
> +
> +/*
> + * Generate the .L_gpr_num_<name> assembler symbols, used to turn a register
> + * name emitted by the compiler into a register number.
> + */
> +#define GPR_NUM_EQU(num, name)  .equ .L_gpr_num_##name, num
> +GPR_LIST(GPR_NUM_EQU, ;)
> +#undef GPR_NUM_EQU
> +
> +#else /* __ASSEMBLER__ */
> +
> +/* The same symbols, defined from within an asm() statement. */
> +#define GPR_NUM_EQU(num, name)  ".equ .L_gpr_num_" #name ", " #num
> +#define DEFINE_ASM_GPR_NUMS     "\n" GPR_LIST(GPR_NUM_EQU, "\n")

Why the leading "\n"?

> --- a/xen/arch/riscv/include/asm/processor.h
> +++ b/xen/arch/riscv/include/asm/processor.h
> @@ -12,7 +12,19 @@
>  
>  #ifndef __ASSEMBLER__
>  
> -/* On stack VCPU state */
> +/*
> + * On stack VCPU state.
> + *
> + * The x0..x31 fields must remain contiguous and in architectural
> + * register-number order: code which resolves a register number to its saved
> + * value indexes them as an array anchored at ->zero. Where that block sits
> + * within the structure is of no interest, but nothing may be inserted in
> + * between its fields. The layout is checked against GPR_LIST() at build
> + * time; see regs_gpr_ptr().
> + *
> + * ->zero additionally has to always read as 0, since it supplies the value
> + * of x0 when x0 is used as a source operand.
> + */

I think this comment (except for the very first line) wants to move ...

>  struct cpu_user_regs
>  {

... here, i.e. immediately adjacent to what is describes:

>      unsigned long zero;

This and what follows.

> --- a/xen/arch/riscv/include/asm/regs.h
> +++ b/xen/arch/riscv/include/asm/regs.h
> @@ -4,8 +4,11 @@
>  
>  #ifndef __ASSEMBLER__
>  
> +#include <xen/bug.h>
> +#include <xen/nospec.h>
>  #include <xen/types.h>
>  
> +#include <asm/gpr-num.h>
>  #include <asm/processor.h>
>  #include <asm/riscv_encoding.h>
>  
> @@ -16,6 +19,33 @@ static inline bool guest_mode(const struct cpu_user_regs *r)
>      return r->hstatus & HSTATUS_SPV;
>  }
>  
> +/*
> + * Resolve an architectural register number to where its value is saved in
> + * @regs. Relies on x0..x31 being laid out as an array anchored at ->zero; see
> + * the comment above struct cpu_user_regs.
> + */
> +static inline unsigned long *regs_gpr_ptr(struct cpu_user_regs *regs,
> +                                          unsigned int num)
> +{
> +#define CHECK_GPR_INDEX(num, name)                          \
> +    BUILD_BUG_ON(offsetof(struct cpu_user_regs, name) !=    \
> +                 offsetof(struct cpu_user_regs, zero) +     \
> +                 (num) * sizeof(unsigned long))
> +
> +    /* Enforce the layout documented in struct cpu_user_regs. */
> +    GPR_LIST(CHECK_GPR_INDEX, ;);
> +
> +#undef CHECK_GPR_INDEX
> +
> +    ASSERT(num < NR_GPRS);

I think the two distinct "num" here are confusing. Please rename one to
disambiguate.

> +    /*
> +     * Not a speculation concern, but a convenient way to keep the access in
> +     * bounds in release builds, where the assertion above is compiled out.
> +     */
> +    return &(&regs->zero)[array_index_nospec(num, NR_GPRS)];

Personally I think the two &-s read a little odd / confusingly. I'd
suggest

    return &regs->zero + array_index_nospec(num, NR_GPRS);

yet I won't insist.

Jan

