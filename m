Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B600606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3WuIE11
Received: from list by lists.xenproject.org with outflank-mailman.1545012.1720132 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfySu-00040L-48; Tue, 22 Dec 2026 11:55:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545012.1720132; Tue, 22 Dec 2026 11:55:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfySu-00040E-1S; Tue, 22 Dec 2026 11:55:36 +0000
Received: by outflank-mailman (input) for mailman id 1545012;
 Tue, 22 Dec 2026 11:55:34 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xfySs-000408-3Y
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 11:55:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfySr-007B9q-AI
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:55:33 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a6518-2eae-0a2a0a5409dd-0a2a4501a91e-16
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 12:55:33 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a6535-5bcc-0a2a45010019-d155802bf16f-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 12:55:33 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so6425595e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 03:55:33 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm283717105e9.14.2026.12.22.03.55.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 03:55:32 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797940533; x=1798545333; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJ5Lx3mnqe8Gd7qm3yEsWOYC2Ns/LhD9Bzq/ZM/qZl8=;
        b=C3WuIE11oLUbjOFGCROtLcrmwQHKtQ/dD4Gx/n7lv926JM4yPTmH6fE23JsjIyNUnJ
         auslLjXwvToSmqerxQQx7mG2dhSzhz+xlKZlSDDpVZCQO6nf3rNn+FhhhRzUGcrdXHHA
         jTzyFxG0tE+4Xa0B015SIbSnJ/QA+6cAKtHqDlJPz74QMgQGDTSgpt4CZNiHCXX0Pa4b
         eaq7lJtyLlC6uuJgXHcD5nFaYHIP1Qi8IqxxjjnOXPJSItyiot9StGjN/QlVzFqSE+/J
         syvhcTMGAiYIsIVSsi5xHNzyI5XcuK6B3V7wAkbvIzxU3K2KlBHwRQN2U+WkoYL/wH2h
         5rKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940533; x=1798545333;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJ5Lx3mnqe8Gd7qm3yEsWOYC2Ns/LhD9Bzq/ZM/qZl8=;
        b=WSdA6igE3+e+8Ixh76O9lWHYnpPHXt+QpP2ftxtJbpdkSyWSom97Ay6fAR1zK7rbvR
         ofgwumUfzsXu+DErO+juO7z5+RRspuURVFl5kRgMEca94gtdn0lcrKfQobv7Hk2DmVO1
         hPFl2SFHAJuv1o+lSrrKxM7F1B06qRUNG/w0vfZ4/MTMQtmnxx8a/hzFUVWDLp5YfYCd
         FepgozvKjXxHCxZHAlH4KQm/gFSP7cKVUbC545z/xyBDUNspMnz4ik6Sdx9qNiuPOwvY
         uhmp1SlccymPwNnoHELMwC6oYpSj1+tzzAL/09IqV7N1CMesZxEVPph9oTgKTxKKzQJp
         Ti+A==
X-Forwarded-Encrypted: i=1; AL+hErHbSTfTKqskAbKS90q9hrNQGnd27eR8fT+KIjaOH9u7+VCZ1GrOH01UCXelvCtCHm47bPSzYpEqOhk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHXABzkXzNGxfcpnbGydaFUtVxyycVDgjSBw3X4FFnkC8ucUTe0
	8b39HFoGh6e5ba6lRbZK6qHQfyBhrB9+ROakPxJlQ5ADeLiF7LB2z8vs
X-Gm-Gg: AZFdTZfnhmAaxKBsmcAcqqSxnPnNrLuRjdHzTnKt0PwAOvLs1Tqgqs9W2Fhs/A7qfRh
	2JkueH1lFTsHt2S9WBOoXm8fJ/zXAVyPEprSdhAUqLH5m4FFaR7nMzbleQgRqUOcHkSlH6C18ze
	zR2FWW7cIyz0PE2IZF12CFYzD5hgjOTEgK6rMy2gpc++ol0XzTw2pzF5q7Q7O53qAICgatlPQ83
	D3xii+VlPzE1+hguY6zFAyVS9j17nvmceDa4GQGbTiqydKL++gfOmct2Z25b9IdLU4i+gVNSxvU
	L997AH+rbAwx3HfXzfvQvTdLV5Ahr7iEyotDDF8lASGLmHyKJ2DD23vgCQmd5Sf69rjtXjBuxX5
	QDznXv6V+8eIczjd4xPws8NA1FPu+AdlzOCqgUnSkp3Jr1cYGl95RS6zC8zD01XrnY6k+2CwDOq
	Gb9evDMD4qDmaSUZ8Usu7Wv0DVIeMLDbPoT8mDLXXVIX4nDVdfELgXkxDoWYSwe5HjrnkIpBIOl
	GpxonD6mq8YloE5veH8T6fHufFoNHV3eV1IOH3SDOy+TtHwmx8Tkyoy86f4pGSH75mJ+wkGrXCg
	0AHkiPpPWPsurEuGnEJjZjKhTvkc6/KxGgq1GYwHW0ZRgSo0V2f88rwgMPPoUsF6w2V2OujI/b1
	gOXCL3DasqzPwAc4gx3iSebw=
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdcf8b92e8mr35150895e9.10.1797940532675;
        Tue, 22 Dec 2026 03:55:32 -0800 (PST)
Message-ID: <db3b934b-65a3-4ff8-896c-e5dcbadfc43d@gmail.com>
Date: Tue, 22 Dec 2026 12:55:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 20/42] xen/riscv: add helpers for decoding a trapped
 load or store
To: Jan Beulich <jbeulich@aol.com>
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
 <6cf77156985468c82e060c0788be83da2e24714f.1794562488.git.oleksii.kurochko@gmail.com>
 <870f8f25-f2fa-4101-812a-f3d7c35a0fa1@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <870f8f25-f2fa-4101-812a-f3d7c35a0fa1@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1797940533-BCCE35FD-F2D65072/0/0
X-purgate-type: clean
X-purgate-size: 7275
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/26 11:39 AM, Jan Beulich wrote:
> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>> --- a/xen/arch/riscv/emulate.c
>> +++ b/xen/arch/riscv/emulate.c
>> @@ -13,9 +13,40 @@
>>   #include <asm/csr.h>
>>   #include <asm/current.h>
>>   #include <asm/emulate.h>
>> +#include <asm/guest_access.h>
>> +#include <asm/processor.h>
>> +#include <asm/regs.h>
>>   #include <asm/riscv_encoding.h>
>>   #include <asm/traps.h>
>>   
>> +/*
>> + * Determine the trapped load or store instruction which caused a guest MMIO
>> + * trap.
>> + */
>> +struct decoded_insn {
>> +    /*
>> +     * The trapped instruction: as read from guest memory, or the 32-bit
>> +     * equivalent the hardware transformed it into (see insn_fetch_faulted()).
>> +     * None of the extensions exposed to guests has instructions wider than
>> +     * 32 bits, and insn_fetch_faulted() rejects anything longer.
>> +     */
>> +    uint32_t insn;
>> +    /*
>> +     * Length in bytes of the trapped instruction in guest memory: 2 or 4.
>> +     * This need not be the length of the encoding in insn, as a compressed
>> +     * instruction may have been transformed into its 32-bit equivalent.
>> +     */
>> +    uint8_t insn_len;
>> +    /* Width of the memory access, in bytes. */
>> +    uint8_t len;
>> +    /* Number of the register operand: rd for a load, rs2 for a store. */
>> +    uint8_t reg;
> 
> I think the use of fixed-width types is violating ./CODING_STYLE here. It can
> maybe be justified for "insn" (yet unsigned int would do there, afaict), but
> the 8-bit fields can surely be bitfields, just like ...
> 
>> +    /* The access is a store rather than a load. */
>> +    bool is_write:1;
>> +    /* The load zero-extends its result rather than sign-extending it. */
>> +    bool is_unsigned:1;
>> +};
> 
> ... the booleans are.

Indeed, none of them is a fixed width quantity. I'll use unsigned int
for insn, and unsigned int bitfields of 3, 4 and 5 bits for insn_len,
len and reg.

> 
>> @@ -39,6 +70,65 @@ struct guest_fault {
>>       paddr_t gpa;
>>   };
>>   
>> +static void advance_pc(struct cpu_user_regs *regs, unsigned int step)
>> +{
>> +    regs->sepc += step;
>> +}
>> +
>> +/*
>> + * The effective XLEN of the guest at the point of the trap: hstatus.VSXL for a
>> + * trap taken from VS-mode, vsstatus.UXL for one taken from VU-mode.
>> + *
>> + * VSXL is consulted whichever mode the trap came from: if VSXL says 32,
>> + * vsstatus has no UXL field, so VU-mode is 32-bit as well and there is
>> + * nothing to configure.
>> + *
>> + * It is needed to decode a trapped instruction: the encodings which exist only
>> + * for XLEN=64 must not be recognized for a 32-bit guest. Besides those simply
>> + * being reserved there, the compressed ones are ambiguous: C.LD and C.FLW
>> + * share the encoding 0x6000 (mask 0xe003), and likewise C.SD/C.FSW,
>> + * C.LDSP/C.FLWSP and C.SDSP/C.FSWSP.
>> + *
>> + * IS_ENABLED() can't be used here as HSTATUS_VSXL is defined for
>> + * __riscv_xlen == 64 only, the field not existing on RV32 in the first place.
>> + */
>> +static unsigned int guest_xlen(const struct cpu_user_regs *regs)
>> +{
>> +#ifdef CONFIG_RISCV_32
>> +    return 32;
>> +#else
>> +    unsigned int xl = MASK_EXTR(regs->hstatus, HSTATUS_VSXL);
>> +
>> +    if ( (xl > XLEN_FIELD_32) && !(regs->sstatus & SSTATUS_SPP) )
>> +        xl = MASK_EXTR(csr_read(CSR_VSSTATUS), SSTATUS64_UXL);
>> +
>> +    switch ( xl )
>> +    {
>> +    case XLEN_FIELD_32:
>> +        return 32;
>> +
>> +    case XLEN_FIELD_64:
>> +        return 64;
>> +
>> +    default:
>> +        /*
>> +         * The field holds nothing else in practice: XLEN_FIELD_128 would mean
>> +         * RV128, which no implementation provides, and the only value left is
>> +         * reserved. ASSERT_UNREACHABLE() being debug-only, a width still has
>> +         * to be answered in release builds.
>> +         *
>> +         * Answer 32, that being the safe way to be wrong: the decoder then
>> +         * fails to recognize the RV64-only encodings and emulation gives up.
> 
> That's because of you only support a limited set of extensions now. What about
> Zilsd, which (iirc) is RV32-only? IOW ...
> 
>> +         * Answering 64 for what may well be a 32-bit guest would instead have
>> +         * it take C.FLW for C.LD and C.FSW for C.SD (see above), i.e. quietly
>> +         * emulate an access of the wrong width against the wrong register.
>> +         */
>> +        ASSERT_UNREACHABLE();
>> +        return 32;
> 
> ... I think you want to return 0 here, requiring callers to check.
> 

Agree, 32 is the safe answer only for the encodings handled now, which
Zilsd/Zclsd would change. I'll return 0 for an XLEN which can't be
determined, and have decode_ldst_insn() refuse to decode anything then.

>> @@ -86,8 +176,253 @@ static int resolve_faulting_gpa(struct guest_fault *gf)
>>       return 0;
>>   }
>>   
>> +/*
>> + * Where the value of a decoded instruction's register operand is held.
>> + *
>> + * The register is held at its full width, whatever the guest's XLEN is (see
>> + * guest_xlen()). Where XLEN is narrower, the bits above it are not guaranteed
>> + * to be zero, nor even a sign extension: hardware only ignores them in source
>> + * operands, so they may have been left there by more privileged code running
>> + * at a wider XLEN. Hence callers must not rely on those bits when reading a
>> + * value, and must sign-extend what they write from bit XLEN-1, as hardware
>> + * does for the result of an operation.
>> + */
>> +static unsigned long *guest_gpr(struct cpu_user_regs *regs,
>> +                                const struct decoded_insn *di)
>> +{
>> +    /*
>> +     * decode_ldst_insn() is what fills @di in, and it rejects an access
>> +     * wider than a guest register.
>> +     */
>> +    ASSERT(di->len <= (guest_xlen(regs) / BITS_PER_BYTE));
>> +
>> +    return regs_gpr_ptr(regs, di->reg);
>> +}
>> +
>> +/*
>> + * Obtain the instruction which caused a guest MMIO trap, filling in
>> + * @di->insn and @di->insn_len. It either comes transformed in htinst, or has
>> + * to be fetched from guest memory.
>> + *
>> + * Returns true if the fetch faulted in turn; the resulting trap has then
>> + * already been redirected to the guest and there is nothing further for the
>> + * caller to do. Where it returns false, @di has been filled in and emulation
>> + * is to continue.
>> + */
>> +static bool insn_fetch_faulted(const struct guest_fault *gf,
>> +                               struct decoded_insn *di)
>> +{
> 
> I think name and polarity of return value are potentially confusing to the
> reader. A function of this name (to me) is predicate-like, i.e. doesn't
> itself fetch. If the function was named insn_fetch() and returned false upon
> having encountered a fault, things would feel more natural to me.
> 
Fair enough. I'll rename it to insn_fetch() and have it return false
when it has redirected a trap to the guest, i.e. when the fetch faulted
or what was fetched isn't a valid instruction for the guest.

Thanks for the comments!

~ Oleksii

