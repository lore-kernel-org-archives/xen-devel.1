Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E18606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=dGjWCqbo
Received: from list by lists.xenproject.org with outflank-mailman.1545053.1720178 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfyjr-0000lC-Hw; Tue, 22 Dec 2026 12:13:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545053.1720178; Tue, 22 Dec 2026 12:13:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfyjr-0000l5-Ec; Tue, 22 Dec 2026 12:13:07 +0000
Received: by outflank-mailman (input) for mailman id 1545053;
 Tue, 22 Dec 2026 12:13:05 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfyjp-0000kz-Qx
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:13:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfyjp-007ErY-7t
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:13:05 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a6942-8faa-0a2a0a5109dd-0a2a45069296-42
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:13:05 +0100
Received: from [74.6.131.41] (helo=sonic303-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a6950-195a-0a2a45060019-4a0683299819-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:13:05 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 12:13:03 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID c72f393344e8c2edb2a7bb0847b8c2cf; 
 Tue, 22 Dec 2026 12:12:59 +0000 (UTC)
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
 t=1797941583; bh=zjkHQXXF+a2xTP/dPBQcX3gV4gSoXlD/LdQlrfmMTyo=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=dGjWCqboB02Z+MeaP5+6FOwTnd1KAUsIfyK3NzPKJ4GVz5+pjP+uet5Tx8uVKU69eZhOUx1ohXD
 4A3QXytIHBUk03Azq+yvrkJgs1Ik66WP7WC+17F8BU+7XHSrglbibjOMex3n7xAsXn5TjTHIZb2Ac
 1mncM5Hh402tBlA56lc3+DeCLO5qTpwFo4QkVM7ZVdN/4UMR0Bd/gg40JW1ZGRUYKRl0gYVBk4xtT
 apqRGFcJAnZ8gA0dl6N9Ci5lWeLQAKdlXQ4LGqpHb2X5PCeqZ8cWo6zRsJmXWvoCmsft2m7P42QSt
 6BMjJgRZyOwfYRL/xZ34D380Gmd06oaSi7xw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797941583; bh=Pbv9YuVfpMlm+UvCcsj9bqfK3klFOAmzyUXRPovcxJF=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=tP1SXoib2CpMOYfQGMCwhrz0xUA
 3fVAVs5OxpefE7fnreJZ52jsP5hj1AZB/tKMA/xpUMqgFSwMWjSCbmNSIEb2fw437tq1mmPBQqQMZ
 CPfLIs8KpMJtrX25e4MU94T9foFs494UHJIVa31l6R7WMfxBXLtsgK0PFZhrEzrMpV9emw0jIrJvs
 JkERIw3NdJGRBjvGN9lKOuNMY/ZSnrTK5/yFRog+QCPb/nQDCqmACCYRGK2JRJWEOwL0D89b19NE0
 a6WGupQ+5l6dARihvW69ejVgvp8A3iiSPnKq2zsKtyl3arBlxickM+KCBt0wU/xTikKQe5PLy8+ym
 tF8G+pQ==
X-YMail-OSG: C4R.RYIVM1lZNKkPxgmvMIlPcbm6B5fURaiCjRkc3L1NYwoOfCmmymCcMRNGy8L
 .r8l86gOxeJfjJjJkmMXzbypIHqQAGBBMQ2.zydfp4ce.Py2ldhCXqAu5Jc47RfNhzFisN4s7WlI
 jvXT2VO0yPde9pvQ1rZYm3F4H5YINCjDLh8ww0gJsOGJHuqQGiU5H5BvHErTFiQ6R.3ShpGXOe3W
 i.wdffTKxOjbwzyMkmU4Tdsw_D.m7VtriikpHnSbNA3YNMoEeUiLV57otu_SGWAXUiOIUG7PvVQH
 Ds_Ptqn1VN1lofEyQyZch6LUuKt6Lx0eeVEfUX48ov6bVYgmAA6SLTN2ktgjryo81EB5qftu.iif
 G5yJmFdm0B8Uzs7MaChASpXqsaU2CJLCM.LpnXnp6Rrd.6rUwQfUYseqxLJgeSw.whH5fDAUu780
 0hIN2v_MAgcw.g2r6RMQnlCs1ytlBmoKSJtz_TaWoYehB_usMOBOihwC4VQ0KJbYT1TV6u4zsUWD
 dphbX84j7cz9BWJ0HmyRFLzz09Fet1aMUv5nJUK4gQERwgJhysWWEzIXHWftUqaxbuPKvIsJfjdd
 4m555o5pJmE98vm0GeGqa8Nl9_CaKgkV3NgoKwkJz9Qh5svXPGhdUV1rTMFkD8K9.dAYS9eSHvbW
 zVRATv3y9MfuqXWe4Usq3VfWZHADGztgpSF7NdOevKBot1bXUpIHGev6iJAyWj10tXD5_PEVJGKH
 AcifzD0fjFT5N1yHvoscLCvBwE9uXCT3uJGnPOMPi7F6r8D3Fd7Ke7M3xiKy_yssHWDPhi1or1aE
 1mhSsKKH.Os6zjH1TAEhQeaQhRm0NdDNl8MZBQwQ59rBrgJmZjXKWhv.KTpuTonoUa0yH7NRf_rC
 Lc5fkL2TXbG5jadSstdioHsmEeibI0ikFh9rRHO9f5rQQkMVAKUPPK_B4_De1Xr.wRj3KOT4u0Qa
 X093wNTuckyT5mF__RFSY7caLG0W13Ml1gYNL3lONvnTJ7QRrnoKsn58D1t_VXqJKyYZltih7oFo
 aYspr4Zxd.rDq2ptHiwS1y5exCqOpfE1x.LBm2_b0O9UC8kNx_iOMb_wbJNhSLAGHLQbDZ7NAIJM
 Ht5tpKP6DziZyDmRiKWez19D69gtUm6QijrzKkbrWxNUP_74zivljlYtZzuy3d_NsqVYY5cXn5pk
 SovkCWNoiaW9sXk1uKUYNGnQ7HEIYxxZYBfKfEQO4j2PfoKeyWvaQC5eMzdBNhJrmqGOB8LbRBdl
 t9KwjTxSY6ZHS7EtG8lbg7yeyi5JiGs5RW6cN67nn1v_ZleGDujHzkZjodaonP4oYWY7hDE.iiWQ
 fBZnDaomfwgoLIfEJ1PGGrQDp9IitYAfV7W1vM1N28Lf6D50Or2nddcjHy2eA2zmyB8i4a1dxyKP
 HnxM3yA_k9YNAtYss5K8kHT_6s8Lhj4mZcp6o28YeoltVfquAzUwr0pLjZHSYw.ff18X8LFBzBKW
 ATg7KCujSB.y6nTlgnU7WDZcJJpfOorJGr3PHJgaNFxJNNDamBEl.yRbQIbyOq7PsjXRk5PGNluU
 hiblFhWu8NNlh0zxA4rd5l4WhAYtUhC.W6HzZIoqA6VNUM4I4e5vMp78ckzRgT.q5RuNzgqR5umN
 gzEfjRgJ0eWizpwMFsrOc8l_e7cPqu95fX9.yQ0F2sIL74CSfNlZUiDqJOTz7EZRyn0N8faAKaps
 GVX4nEeZ11I8ElK4KSAIigbbwKMZfg0HP4hL_lbKsV67a127t70XRhghX_tYIeLqLir1ef_8fit4
 5m5o1usXe4bwFkVpPS1gh3W91r5j4ZqJc7n7MnLDlyNc2wyTZlcx27XVJMOZ7ZsfnlO9WR85i37L
 NCEfjwd4il3JcrjN07mHBL47fP_VMhSsV8FJmoPGwJ1uQb169zktuAImK4EsNUQpeQW_NEhC5KMI
 Lw2NpbAK0cdjdG15kysrb0fL6lT3iCVog3ZgejtNCxs7X6uYzHdLliuhn8Seae3dhu3J8P7KQBNE
 GOCxhcgoOlbkFsqyeBoUEBiWP.BY5zMNsfejPrYt0RBkoLUYsVYT9ddBKnOz8f0mDPWcGjgkJTOW
 _o1ipIlLUIsuAcqbU24arqmgb4G79H3VCfuam8RBAGmc8eBA7WwAVMqhzSwRoteNssZM4MJSggN1
 c50VXRuWWMhIaIiPy4RYNKtNgVgPynUa4O6TId724D_UTV3BLKXroWMU7GN.rmfpwZRL9VYzUMne
 yZ2ccAhfRX2YBmY1gxoUHtGJIGoOAOKpxruIp6UPTPqQMcnxQSBqZvQ789ypf_Q--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 46a28a6d-42e4-4e2f-bd2b-5a08c334264b
Message-ID: <1ea11fd2-b7bf-4f6d-a353-16619ec4b4c8@aol.com>
Date: Tue, 22 Dec 2026 13:12:57 +0100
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
 <35e50354-3e2c-482e-9e46-4cc81b462e20@aol.com>
 <6a0fca8b-652a-4756-aae1-a8835eef5a6e@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <6a0fca8b-652a-4756-aae1-a8835eef5a6e@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-16d1c6/1797941585-F627077B-83C11A68/0/0
X-purgate-type: clean
X-purgate-size: 5772
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.2026 12:31, Oleksii Kurochko wrote:
> On 12/21/26 11:19 AM, Jan Beulich wrote:
>> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>>> @@ -114,3 +115,70 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>>>       return copy_guest(buf, gpa, len, GPA_INFO(d),
>>>                         COPY_to_guest | COPY_gpa);
>>>   }
>>> +
>>> +unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>> +                         struct trap_info *trap)
>>> +{
>>> +    /*
>>> +     * Poison the result: if the very first access faults, the fixup skips
>>> +     * over the loads without writing it. Callers must check trap->scause.
>>> +     */
>>> +    unsigned long val = ~0UL, tmp;
>>> +
>>> +    /*
>>> +     * hlv/hlvx use hstatus.SPVP for the privilege of the access, and the
>>> +     * live vsatp/hgatp for the translation. Xen never installs a value of
>>> +     * its own in hstatus (it is only saved on trap entry and restored
>>> +     * before sret) and it doesn't reschedule before returning to the
>>> +     * guest, so all three still belong to the vCPU which trapped.
>>> +     */
>>> +    if ( read_insn )
>>> +    {
>>> +        asm volatile ( "\n"
>>> +            "1: hlvx.hu %[val], (%[addr])\n"
>>> +            ASM_EXTABLE_TRAP_INFO(1b, 3f, %[ti])
>>> +            /*
>>> +             * bits[1:0] != 0b11: 16-bit (compressed) instruction, nothing
>>> +             * more to read.
>>> +             */
>>> +            "   andi %[tmp], %[val], 3\n"
>>> +            "   addi %[tmp], %[tmp], -3\n"
>>> +            "   bnez %[tmp], 3f\n"
>>> +            "   addi %[addr], %[addr], 2\n"
>>> +            "\n"
>>
>> Might this logic not better be left to the compiler, avoiding open-coding of
>> some macros you have (I think)?
>>
>>> +            "2: hlvx.hu %[tmp], (%[addr])\n"
>>> +            ASM_EXTABLE_TRAP_INFO(2b, 3f, %[ti])
>>> +            "   slli %[tmp], %[tmp], 16\n"
>>> +            "   or %[val], %[val], %[tmp]\n"
>>
>> Same for this part perhaps.
> 
> Indeed, only the loads themselves need to be in asm(), for their
> exception table entries. I'll split out read_guest_insn_parcel(),
> doing a single hlvx.hu, and check for a compressed encoding with
> INSN_IS_16BIT() and combine the two parcels in C. Something like:
> 
> --- a/xen/arch/riscv/guestcopy.c
> +++ b/xen/arch/riscv/guestcopy.c
> @@ -116,6 +116,25 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>                        COPY_to_guest | COPY_gpa);
>  }
> 
> +/*
> + * Read the 16-bit instruction parcel at @addr with hlvx.hu. On a fault,
> + * @trap is filled in and ~0 is returned.
> + */
> +static unsigned long read_guest_insn_parcel(unsigned long addr,
> +                                            struct trap_info *trap)
> +{
> +    unsigned long val = ~0UL;
> +
> +    asm volatile ( "\n"
> +        "1: hlvx.hu %[val], (%[addr])\n"
> +        "2:\n"
> +        ASM_EXTABLE_TRAP_INFO(1b, 2b, %[ti])
> +        : [val] "+&r" (val), "+m" (*trap)
> +        : [addr] "r" (addr), [ti] "r" (trap) );
> +
> +    return val;
> +}
> +
>  unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>                           struct trap_info *trap)
>  {
> @@ -123,7 +142,7 @@ unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>       * Poison the result: if the very first access faults, the fixup skips
>       * over the loads without writing it. Callers must check trap->scause.
>       */
> -    unsigned long val = ~0UL, tmp;
> +    unsigned long val = ~0UL;
> 
>      /*
>       * hlv/hlvx use hstatus.SPVP for the privilege of the access, and the
> @@ -134,26 +153,10 @@ unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>       */
>      if ( read_insn )
>      {
> -        asm volatile ( "\n"
> -            "1: hlvx.hu %[val], (%[addr])\n"
> -            ASM_EXTABLE_TRAP_INFO(1b, 3f, %[ti])
> -            /*
> -             * bits[1:0] != 0b11: 16-bit (compressed) instruction, nothing
> -             * more to read.
> -             */
> -            "   andi %[tmp], %[val], 3\n"
> -            "   addi %[tmp], %[tmp], -3\n"
> -            "   bnez %[tmp], 3f\n"
> -            "   addi %[addr], %[addr], 2\n"
> -            "\n"
> -            "2: hlvx.hu %[tmp], (%[addr])\n"
> -            ASM_EXTABLE_TRAP_INFO(2b, 3f, %[ti])
> -            "   slli %[tmp], %[tmp], 16\n"
> -            "   or %[val], %[val], %[tmp]\n"
> -            "3:\n"
> -        : [val] "+&r" (val), [tmp] "=&r" (tmp), [addr] "+&r" (guest_addr),
> -          "+m" (*trap)
> -        : [ti] "r" (trap) );
> +        val = read_guest_insn_parcel(guest_addr, trap);
> +
> +        if ( !trap->scause && !INSN_IS_16BIT(val) )
> +            val |= read_guest_insn_parcel(guest_addr + 2, trap) << 16;
Looks quite a bit nicer to me, thanks. Tangential question: Is the address
wrapping in the middle of an insn well-defined?

Jan

