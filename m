Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EBC606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=cAdhg/fB
Received: from list by lists.xenproject.org with outflank-mailman.1545154.1720259 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0QB-0002ty-ME; Tue, 22 Dec 2026 14:00:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545154.1720259; Tue, 22 Dec 2026 14:00:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0QB-0002tq-Iu; Tue, 22 Dec 2026 14:00:55 +0000
Received: by outflank-mailman (input) for mailman id 1545154;
 Tue, 22 Dec 2026 14:00:54 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg0QA-0002tk-Cv
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 14:00:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg0Q9-003A1Z-1x
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:00:53 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a828e-2eae-0a2a0a5409dd-0a2a450ba9d6-20
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:00:52 +0100
Received: from [74.6.134.123] (helo=sonic315-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a8293-b7e8-0a2a450b0019-4a06867bb523-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:00:52 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic315.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 14:00:51 +0000
Received: by hermes--production-ir2-7c4859dc89-jpc6b (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID da880b82460c9e900497076741b5d63c; 
 Tue, 22 Dec 2026 14:00:48 +0000 (UTC)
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
 t=1797948051; bh=uM2uYCsNBzQfloiMmb5w0iEv2BlEiyClJA5xZ1L+no0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=cAdhg/fB2IoS3llNg3QX5XHamuH0+jV5gh4xFqWI7ENZtX0L6WcypKsAmBityx0VjQcXKei7kT2
 vAHlgl69djj8IGm53aFy/BhLAVP6tOJgzc+O48ifQNG2D29Ijrg/sbqqN/KsH9wZl/3Lz7xdHKRnB
 JKfGivAF+tKiO9iUnyhGDYszZKLy68Pb0ED2+JPH7bn7dVNAwqSB75Gnh9+pIsGvEuAWUO76EJdLs
 fyQY++GkzESWXrzaYCZJkmeS5x5mLuPNmvaBduVTT+KvRiUWbDjmOmQ8/WvaGyh9svsYv6ftsAkih
 loBdDU7fNmsihLjliSJM9Tx6nUiDnBJTFNOg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797948051; bh=MAuonEtIRVeggH2Ft4Lt5WSagrGRR+Rjr4lpKu29c6L=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=m8Ukz9VqxoAca4XA2cjL/NjpbOo
 MfT0h/iIuBPVUUZCJgqEn0A2cgFQTMpKBD801JrKLx6t3TyP2WoCHEBM7jN8/h5H59EivtUTinsS/
 84vUCi3S+Wpiw4/EnBGmB/MERet/5pcxDqfYoAzXqPahHjlFa5gJbLkMD8eT47cqIisAlICL+QKFG
 3JXQEW67wSy5wwbce3wAMTU0G+nQ8QGNnG1hnXC7vTrF9+x0E32sGJG1qxA9LqzSUvjxTBjuqblac
 5+D7aRe5wHgm3N5GwyZWLPJgJ0+CyWnExEAVnfr50UyVwhnl1+VW+t+IgBc/+TCREU6qjz7SD8vWX
 Jmya+aw==
X-YMail-OSG: BAIS_YUVM1lfJqTVeYCF7QywKWA_1ne60Os9aryevpa78FmpKcE7b7uNb8lXz66
 73yNkFdrhNSeDbMIAVs33aQJ61fWaVZtZKFE9Rf_DRj_TNG5NsalT1oKRLCLSplM.l6bGgwx6RJy
 Dyb_9xsdb8JGJjWZ_0dcT8iJz5TR8LzLMoyaBbEsjCP9N0UcXQUN34bdmtrXlBSO2u5mWILQihMG
 nU9XTpFULchv2qLrSI7yWwMn1JoRKhtFgyrEwkcGICHqda4qaxFcha_8VHHG2AEdXP_OkvXBVPGL
 pYKJY3QGof9j8XsBFzB41sFaHmNkZ2ZIdrDwS5YTT17cNTYnQR1JOgN6gS4UWSJ6xAJRZ0u5mVCl
 CRHlSfSmTlASzK0lvI9IBxMjRTT2fhgUoRaVr_sb6iEk62K0C69E2VXmoEbSkoAy2kQYug8vuFog
 WultG4PXfwK4pq3XsQivIgjZ3.2YFQcWZfmckkXFCyvumJnlujANxB7kwjD5xnr8KJ4X7OhwfmFq
 OOM5Y82MbrIGMssDnqbvivJpp5Jba17L1XGfPUlcWag_dtkAcqQtHR3wegZELAocNO7zEkikx.Jq
 FPTRK13636RsaG.SRR76_Ze.bSmqw.ju0gLumP3mVpF7wRt9pdBtgurFxgrf50rOIpRyrJj2Q_w2
 7RfJAYqD92ZvXJY9TIZuGLtdu2DKISIrWgpyw25yBccJd1BaGG_BBqX_ZMwe7e7LUbZjzri9jo6b
 jSnrkmW9iCaVt87debxteIiPwaRwxzcWC0YwxkRRIpIhFaR1b_wApiAFJNdKI6a5wIO21_.qA3vo
 kAODy7cyX_zQJL5Fb0rsgihPgscUlI2ToKUlRGqEbBdihd0WBTt7FSWVfTo9rAuGkjpm51DyMU_H
 taq8l2JsK8JdZlZ6km_hcBBsS.gE7mRfzTtKn6BBWPc6m7KpjJfVYDHCW5.OD3U.rsCd_0NpklNd
 n6gqQ7JAFzJkBBzE7ABad.hwTs1Yxe2P6_nMpG3plOrrbJOWfamnZbiG1ZoMf9JrwpttZsaP_V2D
 1wPueEFG8krxU1vrUjhehxAsZFv3Z6gqEAfNOc4FPIOuDrSV5dk4NNsUGEqrDpLAdsyzdDFARvyC
 Xue8lbz8paEqnNzb7eZHFv9w5o6OIGYy.qrJspXCtX6TtgqrqOwUgjOkVloRTxY9s.MUNvImx4u9
 jM73olpMlW2YmDicn6UQekfO0VAeqYLDle6zr71XzHkwNHLEx5UmHrWBMiWA6Qi_PoN_lzLVAtki
 qWHCX1w_VHr4Loy.HJVKqy6Zg3Ky_9rzXRB1etEflNBg9khRDtIvZp5wYwlabfW5NegIbcloWVDy
 Byg75bWcG_mz_52QDOrjTt8pobjXMiGoNV4kVlg7rhidEBXIQMOQTJ5YiEaBj0GKINmqDHJGJZaG
 DW0P.Dl_BqELSwab5ZGxVIc4JVP_ttkE5e1aq8f3k_G2ORSa.wzp6D8kW03i9UfqF6vNWd9epBSP
 qQZx16G1CfW32XSX2wYte3vqK_dCpBRF2RneGksHSnyEcMPLXXa6b1kUmd.786IIcvlPQsY5cYoM
 LOWcwTfqsTL84wyqx2Beic9wGl2VTAYnk4xM8_MJ14qL8xu.gpHqwPPwTaY9P_nxzoQ.6sATYwFU
 1Clw2uJRPdaQzSXor2ZbAI0ZPJHcjA9_NHqNk0t.6Y7DUxbF41gD7v5YDArP3Xn0UAAn0ZnRHA6S
 y.5RnZ0iYhf34aUkBU1KuyLvsmr0LmVRJ5q9UqfLIMOL5VzpkaY19mK6cdM9oHbYouFasOsOsBRF
 4ECX5S3MQoDDTUZ4tM_fBlOCcuCTjfYSUfPsb656EUbDyjKCYk2mxVpWpn3f7sqfaTJW1hgFL2Mh
 7XN7SC6dKpK135IxGT73v3KcInZRfQBluXGZvcqxbF1bIsIrTtl_knJUmzX4vSJ2VIHJc16KvuRa
 5tcgn81mXMIc_r4xeta4eW3_RZzxqzYQgF3DioxOcZYzT7gZ1.qQ9m5FDO.WnlOXFFcW49_.IcD_
 E2hGeI16ouy6ve2s3_twNkkIzMVR2m_.qteHpTpB8qmgEFx.pgaS5Y6QXNI8fgALBbI.8pMDh7Ki
 mQjreRMWGUITxJDMbAqtX4Qzh5yfFeRKI6TFqijUY4Kq7a_PKEYJaxMNq0yLAk5fsSft1f5fbnF6
 B9qoNb6OBy_jsp4G8zle543n8T1sQVyLkB95L5j2hjnJK.jXliozRIMYeVOzbAp01J04QrRyvhqL
 SMnRnHBi1VOX7N3ZN9Su.Qrlk5OV4OG0ZBh6Ju1cgSq1EETJ_hfMStzrcnAndqCkF
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 786cc48e-46a4-47f7-b15b-82273d97253f
Message-ID: <51f93e58-b7ae-4d35-b234-a78768db58e3@aol.com>
Date: Tue, 22 Dec 2026 15:00:46 +0100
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
 <1ea11fd2-b7bf-4f6d-a353-16619ec4b4c8@aol.com>
 <bfdb4966-5e0d-4043-ba63-4438f1d6a9a6@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <bfdb4966-5e0d-4043-ba63-4438f1d6a9a6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-42698a/1797948052-A92CC9EA-C0BB2FEE/0/0
X-purgate-type: clean
X-purgate-size: 4001
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.2026 13:39, Oleksii Kurochko wrote:
> On 12/22/26 1:12 PM, Jan Beulich wrote:
>> On 22.12.2026 12:31, Oleksii Kurochko wrote:
>>> --- a/xen/arch/riscv/guestcopy.c
>>> +++ b/xen/arch/riscv/guestcopy.c
>>> @@ -116,6 +116,25 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>>>                         COPY_to_guest | COPY_gpa);
>>>   }
>>>
>>> +/*
>>> + * Read the 16-bit instruction parcel at @addr with hlvx.hu. On a fault,
>>> + * @trap is filled in and ~0 is returned.
>>> + */
>>> +static unsigned long read_guest_insn_parcel(unsigned long addr,
>>> +                                            struct trap_info *trap)
>>> +{
>>> +    unsigned long val = ~0UL;
>>> +
>>> +    asm volatile ( "\n"
>>> +        "1: hlvx.hu %[val], (%[addr])\n"
>>> +        "2:\n"
>>> +        ASM_EXTABLE_TRAP_INFO(1b, 2b, %[ti])
>>> +        : [val] "+&r" (val), "+m" (*trap)
>>> +        : [addr] "r" (addr), [ti] "r" (trap) );
>>> +
>>> +    return val;
>>> +}
>>> +
>>>   unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>>                            struct trap_info *trap)
>>>   {
>>> @@ -123,7 +142,7 @@ unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>>        * Poison the result: if the very first access faults, the fixup skips
>>>        * over the loads without writing it. Callers must check trap->scause.
>>>        */
>>> -    unsigned long val = ~0UL, tmp;
>>> +    unsigned long val = ~0UL;
>>>
>>>       /*
>>>        * hlv/hlvx use hstatus.SPVP for the privilege of the access, and the
>>> @@ -134,26 +153,10 @@ unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>>        */
>>>       if ( read_insn )
>>>       {
>>> -        asm volatile ( "\n"
>>> -            "1: hlvx.hu %[val], (%[addr])\n"
>>> -            ASM_EXTABLE_TRAP_INFO(1b, 3f, %[ti])
>>> -            /*
>>> -             * bits[1:0] != 0b11: 16-bit (compressed) instruction, nothing
>>> -             * more to read.
>>> -             */
>>> -            "   andi %[tmp], %[val], 3\n"
>>> -            "   addi %[tmp], %[tmp], -3\n"
>>> -            "   bnez %[tmp], 3f\n"
>>> -            "   addi %[addr], %[addr], 2\n"
>>> -            "\n"
>>> -            "2: hlvx.hu %[tmp], (%[addr])\n"
>>> -            ASM_EXTABLE_TRAP_INFO(2b, 3f, %[ti])
>>> -            "   slli %[tmp], %[tmp], 16\n"
>>> -            "   or %[val], %[val], %[tmp]\n"
>>> -            "3:\n"
>>> -        : [val] "+&r" (val), [tmp] "=&r" (tmp), [addr] "+&r" (guest_addr),
>>> -          "+m" (*trap)
>>> -        : [ti] "r" (trap) );
>>> +        val = read_guest_insn_parcel(guest_addr, trap);
>>> +
>>> +        if ( !trap->scause && !INSN_IS_16BIT(val) )
>>> +            val |= read_guest_insn_parcel(guest_addr + 2, trap) << 16;
>> Looks quite a bit nicer to me, thanks. Tangential question: Is the address
>> wrapping in the middle of an insn well-defined?
> 
> If I correctly understand your question then yes.

Good, as it makes things easier.

> The unprivileged spec makes the address space circular: "The memory address space is circular, so that the byte at address 2^XLEN-1 is adjacent to the byte at address zero. Accordingly, memory address computations done by the hardware ignore overflow and instead wrap around modulo 2^XLEN." So the guest's own fetch of a 32-bit instruction at 2^XLEN-2 takes its upper parcel from address 0, and guest_addr + 2, being unsigned, yields just that.
Only for XLEN == BITS_PER_LONG.

Jan

