Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE138606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=p7LrFNbc
Received: from list by lists.xenproject.org with outflank-mailman.1546369.1721327 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJ1e-00073s-HL; Wed, 23 Dec 2026 09:52:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546369.1721327; Wed, 23 Dec 2026 09:52:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJ1e-00073k-Dd; Wed, 23 Dec 2026 09:52:50 +0000
Received: by outflank-mailman (input) for mailman id 1546369;
 Wed, 23 Dec 2026 09:52:48 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgJ1c-00073e-Lx
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:52:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgJ1b-005pxK-Tq
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:52:47 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b99ed-8faa-0a2a0a5109dd-0a2a4502ce4e-10
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:52:47 +0100
Received: from [74.6.134.125] (helo=sonic315-15.consmr.mail.bf2.yahoo.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b99ee-4900-0a2a45020019-4a06867d922f-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:52:47 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic315.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 09:52:46 +0000
Received: by hermes--production-ir2-7c4859dc89-zhdpz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 201838376181ef91201a1e24c9208d61; 
 Wed, 23 Dec 2026 09:52:42 +0000 (UTC)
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
 t=1798019566; bh=jLHZUfsJY/3JWWlraELKL7dCkjzJRo1sjlnJcyyp6hA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=p7LrFNbc+SErrvkXFCvK1Tmwf1EMshSm74FmAv/pSxTc1j7z3AEwggjzBEQdNylIphEh8rZ2/ql
 zi9bdCUHtOGWLfFVzBQVaGBTlN0G6tv/ZobeVTOlEkrTHDPYC4Z+C2a1CKuDdPdqOptiXIXRlahRl
 HPFM5TFUBAO2F87SNyzYvpBpfUTw9ayve/9BcDILpg+wy4wBpT8vDOB5r8Tek9CUE9xFnuwkiqhAU
 a/xcQWNpd6OibZc7SmSoq1mR43s4XclyCvfFtlTkPtwmt51NQpcG3t1XJEYoLFYGDLD/PUOln+tlt
 SnRgw37IVyvqY0SJ28nda7+LPp2O1Sq9gGyQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798019566; bh=pIK6wzTZItuLdBm7M3NK+W6eTXmlFhOHO+w23D2556y=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Yfse13lw2bpWEhPbxtaYZG3bZ4k
 iCH2FDspGuT/43wpPfD7BG0nbVDS6qdWoFsoaQBFUqc4aiGubyn3xMCArHwZAmeg7PVkKRRdoj0ui
 nA7T1SolS37QCkCbBerpsyK585Ng4pM0rjiM0Gt4XJV+cz0LJTT9FiRPWuRYB/8+q1/Y24K93P2zJ
 zHeYDRpuy8YsoYdUsEViDiDBToWxgqN8qDImB6mpxtGBYhfQqJd5pWQlm1Y86tTpydpJjUJl95MU4
 syJZAr8JJEkKn+dn53P9RkCH5zPvppGUmHZzl4qA0dQSICWthKM7Gy+HMfUiuRRw4PszM9EMug5pT
 eQem88w==
X-YMail-OSG: WMcJkxAVM1ncrLZEv2Be9pjSRI7IYjV.H1YktnE8KuXTyuPouVCv80nm9hPffNm
 lMGlPISUHRe14OWaE3B1fMD4tEBcH9go_7ks1KSaKCdh6ssYGnZ03TzbJtxNQsIZxc87AESndtkI
 dWZRhdorvtXwX_Enax3ou2.soVxlPhSr4KvBpKB21o7LsToSMDpV4Q6R_CXsVRt4BsRL7A7SGj0Z
 1GMZtYUpzSNKsAb_O9pIQ2VLA7LknuQJCBXsp3tEVlxRSMII9ER3BYEvWCxh_xRcd262eLXdl.yP
 U1XcnpdgPdZmnoTemkgUG7HfsI.hUGRXUNs3Pik1QjBGE9AXsSEFLg91WotHbE4391pE542J037.
 _8DuUENwQxUd3QSbdxNC12vuCCqQhNqUkjlOJRWnRhu_nezzB0jE1oaFaOK2Vvzo4BukbL.4cSbB
 bwpT1QJ.MpB79c.fkEUfXR6K5KVu.hWIrLQMGFHuFnBKKbtg3m7DiLYv3qAlLMXIs_43TSD6qnFt
 MhlJgdXunuB5KoT7aPATVREPdSn86BsiWaxEGWlCJZq5i3vL70qSJlAVhOCVDwAmRdyEOfq2bxWH
 YAtruKBH3MNCEcoTB92IedOZ2ADNhL0k7HUxkRydBRjFcyBgOw8Hp5OZtTnvgzcms1LE4YV.ON1H
 uFAFxQ1Ya_BUbjEKhByK5Rao00F2cbIuhYXmiSAe6n4YoJwhXvqZXW30So1f07nLz2CPS1CbxL2U
 m2dtMEY.JUg8Lz.YVMlxFaBeyVcZTib5BwuGVYgnWV8LM2VlBMuFqGHddLH.CSNTH5xCYGPOc8Ul
 V_A3lWhwkGMYb.xuBzztLLHqbMHoHc1okcnreuFgt9SxtF3Bio59J8QzzInfbZXfeJ_ilPd4yn2a
 XeZKfRIl1_j9GgTKC.0uncMk8EqwwM0Jjol2vwvmVabmS9qx0_vAjtyylr5UmwAH32h9zu0bbRNK
 6TUWS0qbfxX_vhI_9CZeFiro8TVCd7K2ib0lZYrbIz0.QOTf2Vq4XYlNpM_1x1BjOQogTtAIRbGU
 MrRVjvzT5dpjzuAaLcVVHguV3jTIwFjbl6RoESRFIPD2yLv4p0uyR.TfXzfBWz8i4a0Hb.OfwZ2h
 oSmQV_4b.J6Fc6k0G06eA8_kKp3G3HD0dNv9O4Syg2ZQtoEoXHT3GgOlrc7C52rxMF.FHtMHZJka
 NTroSmASIlKE1AIvBJhckDUTp74ahKzCAxjzBuPd93QZwDsear6ScFIiEVZQhW_0vmlMc386i8ME
 t.cnqIrIgWv4ytLl9dV3.RijRdIKNle_JLUdS6wJYuCEMRBg6flnZKXK6tgncxONtRcd5FaDW7GN
 Dz60iq2Js92qnIgVxMVm730uab4KpWuT1o9HiF4_avFPibX_3RQJaSsIq9lrK5THgtfW.R5sh7F9
 RByfBlAtPnzjafF6Zwq.u8H9o8QMDw1sbUy.8OfhU9Kdl1zTpR8tBInSSJkZA0JjIrZuuViNDsxE
 hmAjYHImL.cLyw6CTSUYfJeo9_L7e20guZcZXh3PSZ10kJF1G6GOExNc_3fV3Fe5CFWUi7zfFsaz
 5wtJVHOrzbVJdc8.tftv4bhfalTZnR.mX9FWwbHZOkUuZeCjAKIGPZX8DUdKsbECzeaW21aWTN_K
 r9hGa8Y34fp2do6FrdJK.4rzhKmjTJ.KmerLSoJiYUQGfd0Sdaf_I__xEYAisVs.ygNGSr0TTfCX
 EqU24JL9y4FHW0EGaOGgVSrP3eBL_agQTzbvlbNwfNDtoN1F8fvOvKP_0RC3Guzl2VOQpg4nh0sG
 SkxEwSSs9OXgOidKoPUweAvYAiy2f0v3wNvSszLe3TP6TZ951rdGknM2WnSvH9tgUadbFoRGhur0
 eZBzDM_ZHcvxjYrZ1zXZO8Chl36Z4dzElWJ3NZ07bwtNaZJnpo.uacyITKvqEMXJ3K7eU_aygvbt
 f3YS4uPAv1SO_F5axhvgZx6HK0Q1OE8LECna9LdAULGYH4hZOfyq6nIZ60dGhX1o5uLfvlYvnEkk
 w_r3YsvEAZ84R_Xto74WuzNCIda2BCULj.OblheGo6XxrIg.kU5ksN3ZjkaOgs0NzriWQnAQEPIa
 v_8ujpCh0iS_VJbFrFuBYTV2qnhOdgajfGidOd6U16RUzAs64_DdmXzcj4AIQrWCPHtPDDmSDpxR
 t75D8jaKn17hfcivKQ5Pksqyy4Oa3Js1L0eOblqzTe2kCzvb12pyCJswa_OSiV7VXVr9D9kI5qlp
 2HbxnnDuKJuya54A670SoCWj7XjRQWOd_5m6LExQIwOf5E3exzCut2P_y1YgHMrHq
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: d3b0d7ab-e589-4834-a76d-a2130ef042d4
Message-ID: <516c23f9-6094-41f3-93fa-ea7f33707ee5@aol.com>
Date: Wed, 23 Dec 2026 10:52:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 32/42] xen/riscv: remap interrupts to new IMSIC VS-file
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
 <cd42546d29e683f0aa0cab44f0ec5622f48075c0.1794562488.git.oleksii.kurochko@gmail.com>
 <83b0f5ab-8a74-46a0-96af-bac2232a93df@aol.com>
 <a6d450f6-0195-4f12-aee7-ad332a4a0511@gmail.com>
 <863053c1-3af3-43a6-b5c0-d503883d1646@aol.com>
 <3d2ff7f3-6462-41cf-af07-ada4155141fb@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <3d2ff7f3-6462-41cf-af07-ada4155141fb@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-720697/1798019567-F2B976C6-C780BAD2/0/0
X-purgate-type: clean
X-purgate-size: 2840
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 10:25, Oleksii Kurochko wrote:
> On 12/23/26 10:17 AM, Jan Beulich wrote:
>> On 23.12.2026 09:54, Oleksii Kurochko wrote:
>>> On 12/22/26 4:13 PM, Jan Beulich wrote:
>>>> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>>>>> @@ -1101,9 +1188,17 @@ static bool imsic_vsfile_needs_move(const struct vcpu *v)
>>>>>    void imsic_migrate_vcpu(struct vcpu *v)
>>>>>    {
>>>>>        ASSERT(v == current);
>>>>> +    ASSERT(!local_irq_is_enabled());
>>>>>          if ( !imsic_vsfile_needs_move(v) )
>>>>>            return;
>>>>>    -    BUG_ON("unimplemented");
>>>>> +    /*
>>>>> +     * The move maps the new file into the guest's G-stage, which takes the
>>>>> +     * p2m lock, and sends IPIs to the pCPU owning the old file: both need
>>>>> +     * IRQs enabled.
>>>>> +     */
>>>>> +    local_irq_enable();
>>>>> +    imsic_vsfile_move(v);
>>>>> +    local_irq_disable();
>>>>>    }
>>>>
>>>> The comment explains why IRQs need enabling, but neither it nor the description
>>>> (afaict) make clear why that's safe to do: The caller may expect interrupts to
>>>> be continuously disabled.
>>>
>>> I will extend the comment to:
>>>
>>>       /*
>>>        * The move maps the new file into the guest's G-stage, which takes the
>>>        * p2m lock, and sends IPIs to the pCPU owning the old file: both need
>>> -     * IRQs enabled.
>>> +     * IRQs enabled. That is safe, as they are disabled here only because
>>> +     * traps from the guest are taken so.
>>
>> Raises the question then why IRQs need to be disabled upon entry to / exit
>> from this function. Where possible (and safe) we ought to aim at having
>> IRQs enabled, to keep IRQ latency down.
> 
> IRQs are disabled on entry only because traps are taken with them
> disabled on RISC-V, and do_trap() doesn't enable them again at the
> moment. On exit they have to be disabled again anyway: from there on to sret nothing may be injected into the vCPU after vcpu_flush_interrupts() has written hvip, and hstatus, sepc and sstatus are written for the sret, which a trap in between would overwrite.
> 
> Handling traps from the guest with IRQs enabled where that is safe is
> a change to the trap path of its own, not related to this patch, so
> I'll add it to my TODO list. imsic_migrate_vcpu() would then be called
> before IRQs are disabled for the way back to the guest, and the
> local_irq_enable()/local_irq_disable() pair here could go.
Right, and it may help if such (seemingly stray / questionable)
local_irq_{en,dis}able() could be avoided to be introduced in the first
place. If nothing else, they set a bad precedent. Hence I'd like to
encourage you to pull ahead that TODO item you're mentioning.

Jan

