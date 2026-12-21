Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698C3606A332
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=dqlm31MK
Received: from list by lists.xenproject.org with outflank-mailman.1543793.1719060 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfank-0006zI-GR; Mon, 21 Dec 2026 10:39:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543793.1719060; Mon, 21 Dec 2026 10:39:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfank-0006zB-C7; Mon, 21 Dec 2026 10:39:32 +0000
Received: by outflank-mailman (input) for mailman id 1543793;
 Mon, 21 Dec 2026 10:39:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfani-0006z5-Ka
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 10:39:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfanh-008UsM-Aa
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:39:29 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2901dd-2eae-0a2a0a5409dd-0a2a450284e0-28
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:39:29 +0100
Received: from [74.6.128.82] (helo=sonic312-20.consmr.mail.bf2.yahoo.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2901df-4900-0a2a45020019-4a068052a575-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:39:28 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic312.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 10:39:27 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 9d55cae57073e6e5e2198ea4bae36564; 
 Mon, 21 Dec 2026 10:39:21 +0000 (UTC)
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
 t=1797849567; bh=p9nPwoausANhMUl6fza06zdtPFNdBzjGDBGHJd0L9mc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=dqlm31MKnADi/kidxkb7azmE+lzVHCxG/6tVeuKP7MfMjvWgSWcGuj2cvz3SQYUYxfcr6gpdXAw
 ZFC3huqp+vsywy3YUn5eoySJiLI/M01T36ej8mLW2yAlHadiY9o5UURv2EIz6cMrBxO7xdaoBVEHf
 b+7+3s1uqGJPOv/K0f1vvWLy1rtkxSul3AKCmzxnla0kvSaZQzGUAC1JxWv5SWKXizjj3UZijcJkF
 vTkngOcnzoF0dsnm/x2KiytYhlhB/wkV2yWAO5N7JtSfXOY9aK1yVmLPW3Bp2Vc+VwY1cXV3o+bLA
 uBxMNgb2qtKicZCLAxxKA6sNOv6sEwAfd4+w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797849567; bh=Yu0AePGTEOphLMWVJz+cMan1RIGW7D+G7xkMUSW188l=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=orowTSFRLpAquz6n3OwsIo5JuYY
 k32m7016TbJQILc9VCHeNJ18tcgFuZ/X2oB2gpCnqqXrhEiTj2+r7C2wZwyjGqa/hbPBtlIlxMb02
 tLzMFUBC7c98/HhwAG8W0bUwajlORNe2LOXDBT2W44N2eMgJyG76BoaYfmKowdiARm8nfL9vMTCJn
 uxOLo2pX4gQjetoQXr63lRNBHgviipTRmNcfq0nz4D6YHXc6bePnwKoFqBrDIq3poAUHXELctCRon
 +uFUpmA1ilkQSOGAphNHpOAFGgzIW9LAb2YBtD5zn2OeSs+yCLVI933AqfC20o0NbdBVdpHS6VuUP
 +sWCcVw==
X-YMail-OSG: CANUS54VM1mOKuq8SxIbqgVVU4_VNkMqi04_5hir2DDpRjE83eJREHHIbbnIuq1
 2z428MrOdP3nOkZFi90U3u9iDjJCBuqFp6v3Rba.537KNUP6aiWFoa.BeK5bS8kFkfGEDZHQ7y7Q
 sA2mzN0YCNW9_7QCtTVOGT3nA2P7GD9UM.tN6Cpwlde130lakEDgdtwowDFVj7jC7vxEgfeXn_X.
 pNtn.K.U7dliGhWql2LfAY_t.YYwOyRcdr0wtY_DLedDW.dsphKrYDelGGCmDqXdKCWLD74LaO0K
 UdEC5SzfmsKFpv.yH2oZWziZwXJjTBSi6cYxULmMGtqSU.M6njKuumZnAJCFR22t8j_o1u7UUkk6
 lyBo6ue88a4Jyt.BAV08UbXMg1frRfcu7I1RMG8SoR89mlNAYThPQWg5xlRdQQ1tS.0uKkNAUCeb
 Z5pvOBKuL53AIpkOz6p4itPIkIUa5HO76Lv3sEG0ECGVv0r0PAp72zcEPGP0NCWz8zWRBPZANSId
 QHSKGttnPgceXM18XzCyca0Pire0a2X.9ltXoEA7Cwo4mvC7_KTquiJ6T02YJioj3wzqJlpoX8.Z
 5PhTxq9dzUtohpJCyYYKFu3QGqopgn9fq3tgFH6s.l2v5VFNcDLdHPqaaTaAbbyu0IDSMvBI3pys
 7cPMS.3ezIjjp1xYP3_Le2jlBReDA9hHHIPstdTZ0xaboiKfqbcEPc0SOxNtxNOmYP_8h43Qsr8v
 wOtj1fHLCHbWOOfOIrnLK8bTM0Z6XlXW8.Pu9YEJfndf12prKCJbCBIYFt1FHlABRGg7xmE9EQju
 zfYnddPE.xJJSg5I1iKMuEGvbGJOiVEGmYOD7YMnLxW.NlnaKJN4QPWtdAJvSlC8aktIR0Sdygkp
 SeyA2Jb2v029WstVem79GX_ETymywDCN5SU.5ARZc88yypfSGdo780TSqoocYWRkI6qJlnebEosJ
 7sXb3k.jYwz3315fHH4iqaFZNF6KFfz2sthdMyRina7ECVCEx3c.Hq87qcXSkCgfKYa0Tcsb09rI
 Q.mlhLngbSn_d9SvDaxrHLWZNaPNSQt0Uo.aaKlsozRkq.BYpfAzF878cI5Oi64lfm2DtiXiLbnR
 H4MsWM0QSwnSXsPvRwxrSjSfk8q_voPzkDY9exsdxZ3vGF15Y2x0WgPeANucCJnM4d58GsyRML4r
 CgAJLNqmZD3D09LvnBIQT6An1RTcv6.oN7VXC8lRLgP0.vTdvHSKloyjD0NosHwq4dlQfOyYhyJW
 iYtEYDc09W0Yt3llxCXq.7CM56chazYA6wnm3Tc6GAKwVhof9hbG.nhZi8m0V.e5Pl8pRHvAMR9u
 4jqj_.7VsVXJ5sZPExcCUCTWXB076PG3Uaim1oPRH62Ski9P8Gyvn8us5ADruMdOVag11h9hR4SJ
 do9qShfd_wL.Lxqv7DiYhnv5mud.EpwQI3ThT2hQsPhODtVkUrFMzSV7UpZLQM.ysWQwK6uJjtdY
 trv4dmSgj4A6c6lZ8e6pI8OBaBY21SpAi1lTG85ujhQV34S73FJ5ASDFx2twspuscjmg6v1M6v.7
 zfZPDfuTMTQLd_Sc.80CyPyJD6XuNCMsOkHE5ciYBh3d_4tykQqe013P0YegT._ZEoDqqybTo_bO
 uYpwi_UyQiiJcjBrEhIotKt7QTJqSpEEjgolhwy8YtlGLlhOo9GMhNis08R6kQ5lz1EZxrKAeQeS
 yKGpAJZlKEgvWx1.XNxpe5kNqxpHjpZTRBrwWMNtYL.sR4AnDd_CtrEfuPcgNADXUtm7mKNxRnrI
 0VCWnET64n5.UNe4tyhfYfsNydLKVIb9l7BXX0JeguLgvZKcyyog1IkdxThH_HxuI38BoaRaz0jn
 degtRqt9AUrXLhd.bkoKYXuSPKxynDMQKUw8POtWRgwNE3OKI4nUm85SYsiDVzZzPhjUjO7fBAVW
 Ql7NPfxEL0UjwGv20kbkVzFozAqmK7eB_0jok26Q5RlC_TQRDEX17.gQqrlr3kD7WVtb18XUV3Ca
 t12IPxNXU.AYnuGX.fy_8Nrq43FmrtiPtziXKnhMJNIdHrk3naI4ON1Y.rQw0h7JT71BGq5Rez7y
 P6VXcsFAvIpCDITpR8WctnSlQ_.TMOXviFUV2PkZ3NWVH6m4YzdmJSaQkRzh29LU8PwCTI4fK7DP
 nql8IYaQS62e0uZmGsZAnmDuMf1zfDFGNSuVNHMkpWrlS1KSCS0AUL.EFQ66LhifCjz19WtPMXNe
 Yx7XYHgTUWrl.y6tjUJE8mOcpECeRQhVIPcOTtGpPlbjq9_NHKhIVFC.Bp9UYr1QEn4c-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 2047fd76-2ebe-4495-b9cb-5bf8ae0fd270
Message-ID: <870f8f25-f2fa-4101-812a-f3d7c35a0fa1@aol.com>
Date: Mon, 21 Dec 2026 11:39:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 20/42] xen/riscv: add helpers for decoding a trapped
 load or store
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
 <6cf77156985468c82e060c0788be83da2e24714f.1794562488.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <6cf77156985468c82e060c0788be83da2e24714f.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-720697/1797849568-33D986C6-962CF91E/0/0
X-purgate-type: clean
X-purgate-size: 6417
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> --- a/xen/arch/riscv/emulate.c
> +++ b/xen/arch/riscv/emulate.c
> @@ -13,9 +13,40 @@
>  #include <asm/csr.h>
>  #include <asm/current.h>
>  #include <asm/emulate.h>
> +#include <asm/guest_access.h>
> +#include <asm/processor.h>
> +#include <asm/regs.h>
>  #include <asm/riscv_encoding.h>
>  #include <asm/traps.h>
>  
> +/*
> + * Determine the trapped load or store instruction which caused a guest MMIO
> + * trap.
> + */
> +struct decoded_insn {
> +    /*
> +     * The trapped instruction: as read from guest memory, or the 32-bit
> +     * equivalent the hardware transformed it into (see insn_fetch_faulted()).
> +     * None of the extensions exposed to guests has instructions wider than
> +     * 32 bits, and insn_fetch_faulted() rejects anything longer.
> +     */
> +    uint32_t insn;
> +    /*
> +     * Length in bytes of the trapped instruction in guest memory: 2 or 4.
> +     * This need not be the length of the encoding in insn, as a compressed
> +     * instruction may have been transformed into its 32-bit equivalent.
> +     */
> +    uint8_t insn_len;
> +    /* Width of the memory access, in bytes. */
> +    uint8_t len;
> +    /* Number of the register operand: rd for a load, rs2 for a store. */
> +    uint8_t reg;

I think the use of fixed-width types is violating ./CODING_STYLE here. It can
maybe be justified for "insn" (yet unsigned int would do there, afaict), but
the 8-bit fields can surely be bitfields, just like ...

> +    /* The access is a store rather than a load. */
> +    bool is_write:1;
> +    /* The load zero-extends its result rather than sign-extending it. */
> +    bool is_unsigned:1;
> +};

... the booleans are.

> @@ -39,6 +70,65 @@ struct guest_fault {
>      paddr_t gpa;
>  };
>  
> +static void advance_pc(struct cpu_user_regs *regs, unsigned int step)
> +{
> +    regs->sepc += step;
> +}
> +
> +/*
> + * The effective XLEN of the guest at the point of the trap: hstatus.VSXL for a
> + * trap taken from VS-mode, vsstatus.UXL for one taken from VU-mode.
> + *
> + * VSXL is consulted whichever mode the trap came from: if VSXL says 32,
> + * vsstatus has no UXL field, so VU-mode is 32-bit as well and there is
> + * nothing to configure.
> + *
> + * It is needed to decode a trapped instruction: the encodings which exist only
> + * for XLEN=64 must not be recognized for a 32-bit guest. Besides those simply
> + * being reserved there, the compressed ones are ambiguous: C.LD and C.FLW
> + * share the encoding 0x6000 (mask 0xe003), and likewise C.SD/C.FSW,
> + * C.LDSP/C.FLWSP and C.SDSP/C.FSWSP.
> + *
> + * IS_ENABLED() can't be used here as HSTATUS_VSXL is defined for
> + * __riscv_xlen == 64 only, the field not existing on RV32 in the first place.
> + */
> +static unsigned int guest_xlen(const struct cpu_user_regs *regs)
> +{
> +#ifdef CONFIG_RISCV_32
> +    return 32;
> +#else
> +    unsigned int xl = MASK_EXTR(regs->hstatus, HSTATUS_VSXL);
> +
> +    if ( (xl > XLEN_FIELD_32) && !(regs->sstatus & SSTATUS_SPP) )
> +        xl = MASK_EXTR(csr_read(CSR_VSSTATUS), SSTATUS64_UXL);
> +
> +    switch ( xl )
> +    {
> +    case XLEN_FIELD_32:
> +        return 32;
> +
> +    case XLEN_FIELD_64:
> +        return 64;
> +
> +    default:
> +        /*
> +         * The field holds nothing else in practice: XLEN_FIELD_128 would mean
> +         * RV128, which no implementation provides, and the only value left is
> +         * reserved. ASSERT_UNREACHABLE() being debug-only, a width still has
> +         * to be answered in release builds.
> +         *
> +         * Answer 32, that being the safe way to be wrong: the decoder then
> +         * fails to recognize the RV64-only encodings and emulation gives up.

That's because of you only support a limited set of extensions now. What about
Zilsd, which (iirc) is RV32-only? IOW ...

> +         * Answering 64 for what may well be a 32-bit guest would instead have
> +         * it take C.FLW for C.LD and C.FSW for C.SD (see above), i.e. quietly
> +         * emulate an access of the wrong width against the wrong register.
> +         */
> +        ASSERT_UNREACHABLE();
> +        return 32;

... I think you want to return 0 here, requiring callers to check.

> @@ -86,8 +176,253 @@ static int resolve_faulting_gpa(struct guest_fault *gf)
>      return 0;
>  }
>  
> +/*
> + * Where the value of a decoded instruction's register operand is held.
> + *
> + * The register is held at its full width, whatever the guest's XLEN is (see
> + * guest_xlen()). Where XLEN is narrower, the bits above it are not guaranteed
> + * to be zero, nor even a sign extension: hardware only ignores them in source
> + * operands, so they may have been left there by more privileged code running
> + * at a wider XLEN. Hence callers must not rely on those bits when reading a
> + * value, and must sign-extend what they write from bit XLEN-1, as hardware
> + * does for the result of an operation.
> + */
> +static unsigned long *guest_gpr(struct cpu_user_regs *regs,
> +                                const struct decoded_insn *di)
> +{
> +    /*
> +     * decode_ldst_insn() is what fills @di in, and it rejects an access
> +     * wider than a guest register.
> +     */
> +    ASSERT(di->len <= (guest_xlen(regs) / BITS_PER_BYTE));
> +
> +    return regs_gpr_ptr(regs, di->reg);
> +}
> +
> +/*
> + * Obtain the instruction which caused a guest MMIO trap, filling in
> + * @di->insn and @di->insn_len. It either comes transformed in htinst, or has
> + * to be fetched from guest memory.
> + *
> + * Returns true if the fetch faulted in turn; the resulting trap has then
> + * already been redirected to the guest and there is nothing further for the
> + * caller to do. Where it returns false, @di has been filled in and emulation
> + * is to continue.
> + */
> +static bool insn_fetch_faulted(const struct guest_fault *gf,
> +                               struct decoded_insn *di)
> +{

I think name and polarity of return value are potentially confusing to the
reader. A function of this name (to me) is predicate-like, i.e. doesn't
itself fetch. If the function was named insn_fetch() and returned false upon
having encountered a fault, things would feel more natural to me.

Jan

