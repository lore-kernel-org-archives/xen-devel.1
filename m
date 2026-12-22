Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B11606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=GhUN8/V0
Received: from list by lists.xenproject.org with outflank-mailman.1545266.1720386 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1n5-0003yA-St; Tue, 22 Dec 2026 15:28:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545266.1720386; Tue, 22 Dec 2026 15:28:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1n5-0003y2-NT; Tue, 22 Dec 2026 15:28:39 +0000
Received: by outflank-mailman (input) for mailman id 1545266;
 Tue, 22 Dec 2026 15:28:38 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg1n4-0003xw-Gk
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:28:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg1n3-00DJVl-TN
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 16:28:37 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a971e-e002-0a2a0a5209dd-0a2a4506e42c-14
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:28:37 +0100
Received: from [74.6.133.41] (helo=sonic305-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a9724-195a-0a2a45060019-4a0685298ac3-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:28:36 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic305.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 15:28:35 +0000
Received: by hermes--production-ir2-7c4859dc89-w8xzb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 78ec6de6a74fbade68dbade6bdb72618; 
 Tue, 22 Dec 2026 15:28:31 +0000 (UTC)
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
 t=1797953315; bh=aIDQVeIBdi3sImMN0GJYyoNaQD5TAjJlCsndNVSqbCk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=GhUN8/V0iqTpQcw0XpROMBfYgYhdtW3DQxjoKvDksynC5xpVdp8RRoUjnXFIP6qrAy+AMttfyoe
 fDtpktGxrWr2zobvT63VjqWWYwfZUZ/U6wgj2CAmDuuSY1qD6oqtKh8Vk8vSLKe7gS0JLlRhu+suY
 wzU4hzE4nM4P4hZmYrFNfCXYQhycB1QIP9qDfK2ArdHJkOFHUrjLVOzYK+soGCmLXhNhg6+H1qvur
 K95LxHR0oECg6zjZrRF9VGt3CgFGgW61MhATfukmk7YvJoimhKH2KEWlcceQMEKf3q8F7rGe4asHv
 QG0R7vMAiEJJcynp/fWN3N3egb1FumQyfiGA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797953315; bh=spRnUmaWm6WMuXEwvzDWA4tdYSvjng1+yH/N/BdP3Xe=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=ZeNoWOQpzMm+j2cQ34beA6c7mAh
 gm1YSEHT9ZfT7EUtEzOu0hQCyavF+rds3vUYQiqYGTQiWCj0WCVhKyGiI6bqhVds3N9NnFnCdGbdP
 6klh/UtuL4EmAi+l8dh0E1QhUvIC2sfmtnuCP6cqC9r65bbo9wg/NM11Ju+vHHBd0mgBPbTsfST7N
 Y0jXZ0TjhXL1lyP9R9P5rOVeLqyUfWyKrZ7kQnBCBNZid7dOKIMqmlKduKgFXd8aYdvb3UvqSHfnC
 rVxZf3wGD6mjynH+p/QLognw1Y0KlgIBzbI+iJMO1S5TfWztoFR20i3RZVdb5EtZDJyr0H8xISwJ8
 JUvAiEA==
X-YMail-OSG: hbu57CwVM1noPm5IrQU3JyeCfxqBo7pqbj2yxTBaP85ZguNCB3IzdlXOdGAUCSY
 2Nut29REa2YE4LZA9kNKmubj9FtpgmAY1_nFll36t5Gj0npbDLK0fjHGVfoFsc03RLvUWsKOHvS2
 JgZQWXEBfrS.2zty823aA7ManD5TdlLhdFROtGGmI5h_cjZT0HIZFhPfDx6NNTJPxXAW72glpTIV
 05vqHznnW7Qw1wrn5Vxe9bFQ.pVeh19z8XHKlTz2FqslcdXeIw0o4Clv8XGGkuWgtq4tsrTwgxdP
 I3Ll0ONh8QsWhchJ6dl40.e0ztOmzpocJM.2BCyxLHHjox_OG7OZnOFe7iHAQ1l1pN5lhMs31Zw1
 CwV2wCXLybsHREF_gOabPRdu90P.YKTin9RN5QYxPh.oZrU3vZn68x_d_H19qmzbtLP0DG0MzUbw
 TCsJjhkM0hQ9RY9w_qc0uvBKpslIV0SNKq6h206DL56slNyt1h1ZkTNiRad0VxOAH_o9k9zWr.6e
 Swwug91x9FfZFT5vlCZEgMS8hcDPeh_HiNGQICf2CAGKWuwT1qSsA5l_2u0qKPo66ePOR3GhwYpU
 kIiCGfQlwsjbEH1cg9EA9KVU.IoMunW6oEGBM4za31Qkafuk7L8qTRsUP.8woZonGAP0j2Ib4PSu
 QC.lYFbF012B0AAJ0_DY2U0L0nzR65FMKg0gLyW0npBBCWjgV2iYfCx4F3F.lpda23iCP4QeE03k
 LUW8xf6Zdk01UvB3I5aOOL4D70wzbYZqZw6.COR.p2HWMl_aj0KucbT6FNgzDndXSh2u8XGNAOkt
 w9mRMIhVKRv92NGlF9BHQaOIoZriup.NjqzpKqe9M5oZo_vOrxRB3JJ52EF010N5tESXTLrQO7oJ
 ejSr_aFTn0Xv3rawdbS4g9AdxCPPNpP_bq_VEzrhyvbtTPy3bWOmvoGguszYXbZVCLCxvDZAGBfx
 iDe1OFINed3lUMAdtr51XDMJW3ACCwORefftzndypJqf5Wj40MxExYbXSyFzfTBKF.tknOwGJQ91
 77rWNy7C11JwlDGAXFiBrdzqnMcteuiMdsZVQVt276ePqvyJMb6_gmOUyfeOjyuOsOrkSbuPrIu0
 1FpRTPPks28rHWTRR0C7EGJjJzSmpKShM3BbHaE9VaW_L_vk5BkdwqivxuSihNqZLCZ.rAzjjI_7
 DPJcUSrs3cAO0.I848UHCRkRtzo5iifoh2zUlbRl.Ef8V.U3DsC0.3yHH1k49S.umeOzk2kDl_CI
 93ZgP6muYhqyXcz92mnZb6f19kOcXvjzBb1QKggMmy2KNvrZKF_aFJTZrEXIAYGc44oua2uz_4ha
 Dk_2voNzGrX7x.zodU_i3_OQqWm4tZYK0EAv_9aX6m1toVADZN0JQLhNQoxmRoyyoLwSnoQzj8IB
 dQ5CV1AvBq6gEpRYs0_SIUGlrM_uPv6xk8CLmxBix1LACnSS3xXAJ8HNPXThdK82ibiFIjmXjrRr
 FNoVJxQgGvQjIDpObfoKlhY36fkXooAVrbSIC6UTWtkBHCyzvXev6uNei5fJ6q.LLh_2sO2fdNO4
 fH8m_PS3jFbBzayoaCd.s4qk3_lDOR4sqYXKSCKg0MtVF1KK1Yd62gxAISgPxj.mhznPou9lhMKb
 z29iaIW96m2pxtTE.kyfmgkExPJnEqsjDGzGOR2GF6FXFk1Og.kCAx0OBG6PFcNmx4VfaFDNjpPP
 Q3ROe3wMMyNr4thR65u6Z5m2rJdPSb_GtM974ogvSVRH9uQ.MVDstJPHHDGHfa8pVHHUXdhkooLa
 cWlzbyT62LcrX4N2tgzjmwOL0aj2Ib0oYybqdNmPQOC1Qtx7f2ad0ehh2FKym2Xf6L7cr7PO1.LT
 1yrdotgWhTZ4dWP01zw067XGmAQ7SVtFjjcJmQChbhmAev.O3TFjiDN8Jlssi0DhwgCN5HU9WmRB
 vQQmE.mAkdddFYRaSkdZmz63gfIYDGOYFN4WEwCD2GIDi8QXMc7pVdmMCAulEe.dp28okWacztSk
 5gcBZpKkjPMevC504BTyadH8d8t8ZNDuM51zpSprJLh7EcEru5pJ.y1BLLhVWSLY6pWfK9zdzrBR
 oC9SfsLtutAAbw5Z26T6abl0wfRpDTLGmLXOGvNTYhoQ2WUSqSRghDJUoLhRPOOPDeOawTG_zotV
 m_PELrQpnOo590lZjsyTC14L7kNKve5esudJO9TfZuaROtljQc8sHwB8UFulve0K3AjquBgBFJ9Y
 Ha5ySQZSK8sHyXtygpy3nu1nmiqlFq1xTTJyZ1o7nZEJyEJu8v8t8EeBPT4AFG_vFNgM-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 42a84f9f-e54b-4d0b-9a09-9cedd2027964
Message-ID: <255072ba-5e68-467a-aee9-5c89fb611de4@aol.com>
Date: Tue, 22 Dec 2026 16:28:29 +0100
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
 <51f93e58-b7ae-4d35-b234-a78768db58e3@aol.com>
 <11c88f6b-4a5a-417f-9520-00e230b8fde1@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <11c88f6b-4a5a-417f-9520-00e230b8fde1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-16d1c6/1797953317-F7ACA77B-61A08614/0/0
X-purgate-type: clean
X-purgate-size: 4710
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.2026 16:23, Oleksii Kurochko wrote:
> 
> 
> On 12/22/26 3:00 PM, Jan Beulich wrote:
>> On 22.12.2026 13:39, Oleksii Kurochko wrote:
>>> On 12/22/26 1:12 PM, Jan Beulich wrote:
>>>> On 22.12.2026 12:31, Oleksii Kurochko wrote:
>>>>> --- a/xen/arch/riscv/guestcopy.c
>>>>> +++ b/xen/arch/riscv/guestcopy.c
>>>>> @@ -116,6 +116,25 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>>>>>                          COPY_to_guest | COPY_gpa);
>>>>>    }
>>>>>
>>>>> +/*
>>>>> + * Read the 16-bit instruction parcel at @addr with hlvx.hu. On a fault,
>>>>> + * @trap is filled in and ~0 is returned.
>>>>> + */
>>>>> +static unsigned long read_guest_insn_parcel(unsigned long addr,
>>>>> +                                            struct trap_info *trap)
>>>>> +{
>>>>> +    unsigned long val = ~0UL;
>>>>> +
>>>>> +    asm volatile ( "\n"
>>>>> +        "1: hlvx.hu %[val], (%[addr])\n"
>>>>> +        "2:\n"
>>>>> +        ASM_EXTABLE_TRAP_INFO(1b, 2b, %[ti])
>>>>> +        : [val] "+&r" (val), "+m" (*trap)
>>>>> +        : [addr] "r" (addr), [ti] "r" (trap) );
>>>>> +
>>>>> +    return val;
>>>>> +}
>>>>> +
>>>>>    unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>>>>                             struct trap_info *trap)
>>>>>    {
>>>>> @@ -123,7 +142,7 @@ unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>>>>         * Poison the result: if the very first access faults, the fixup skips
>>>>>         * over the loads without writing it. Callers must check trap->scause.
>>>>>         */
>>>>> -    unsigned long val = ~0UL, tmp;
>>>>> +    unsigned long val = ~0UL;
>>>>>
>>>>>        /*
>>>>>         * hlv/hlvx use hstatus.SPVP for the privilege of the access, and the
>>>>> @@ -134,26 +153,10 @@ unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>>>>         */
>>>>>        if ( read_insn )
>>>>>        {
>>>>> -        asm volatile ( "\n"
>>>>> -            "1: hlvx.hu %[val], (%[addr])\n"
>>>>> -            ASM_EXTABLE_TRAP_INFO(1b, 3f, %[ti])
>>>>> -            /*
>>>>> -             * bits[1:0] != 0b11: 16-bit (compressed) instruction, nothing
>>>>> -             * more to read.
>>>>> -             */
>>>>> -            "   andi %[tmp], %[val], 3\n"
>>>>> -            "   addi %[tmp], %[tmp], -3\n"
>>>>> -            "   bnez %[tmp], 3f\n"
>>>>> -            "   addi %[addr], %[addr], 2\n"
>>>>> -            "\n"
>>>>> -            "2: hlvx.hu %[tmp], (%[addr])\n"
>>>>> -            ASM_EXTABLE_TRAP_INFO(2b, 3f, %[ti])
>>>>> -            "   slli %[tmp], %[tmp], 16\n"
>>>>> -            "   or %[val], %[val], %[tmp]\n"
>>>>> -            "3:\n"
>>>>> -        : [val] "+&r" (val), [tmp] "=&r" (tmp), [addr] "+&r" (guest_addr),
>>>>> -          "+m" (*trap)
>>>>> -        : [ti] "r" (trap) );
>>>>> +        val = read_guest_insn_parcel(guest_addr, trap);
>>>>> +
>>>>> +        if ( !trap->scause && !INSN_IS_16BIT(val) )
>>>>> +            val |= read_guest_insn_parcel(guest_addr + 2, trap) << 16;
>>>> Looks quite a bit nicer to me, thanks. Tangential question: Is the address
>>>> wrapping in the middle of an insn well-defined?
>>>
>>> If I correctly understand your question then yes.
>>
>> Good, as it makes things easier.
>>
>>> The unprivileged spec makes the address space circular: "The memory address space is circular, so that the byte at address 2^XLEN-1 is adjacent to the byte at address zero. Accordingly, memory address computations done by the hardware ignore overflow and instead wrap around modulo 2^XLEN." So the guest's own fetch of a 32-bit instruction at 2^XLEN-2 takes its upper parcel from address 0, and guest_addr + 2, being unsigned, yields just that.
>> Only for XLEN == BITS_PER_LONG.
> 
> So we have to calculate a mask from the guest's XLEN:
>   unsigned long mask = GENMASK(xlen - 1, 0);
> and then apply it to both addresses, i.e. guest_addr & mask and (guest_addr + 2) & mask.
Whether it needs applying to plain guest_addr I don't know. If the value
comes from hardware, and if hardware can only suply valid values, masking
may not be necessary there. Masking will be necessary after arithmetic,
yes.

Jan

