Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21508606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=huXZ8HL8
Received: from list by lists.xenproject.org with outflank-mailman.1545058.1720187 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfylT-0001Go-R1; Tue, 22 Dec 2026 12:14:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545058.1720187; Tue, 22 Dec 2026 12:14:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfylT-0001Gh-NV; Tue, 22 Dec 2026 12:14:47 +0000
Received: by outflank-mailman (input) for mailman id 1545058;
 Tue, 22 Dec 2026 12:14:46 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfylS-0001GZ-2E
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:14:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfylR-00GFw6-F7
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:14:45 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a69a3-2eae-0a2a0a5409dd-0a2a4503c822-28
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:14:45 +0100
Received: from [74.6.133.123] (helo=sonic313-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a69b3-fae8-0a2a45030019-4a06857bb2c9-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:14:44 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic313.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 12:14:43 +0000
Received: by hermes--production-ir2-7c4859dc89-526xz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 4a88717cc1925ed5a36b45148ed32c81; 
 Tue, 22 Dec 2026 12:14:37 +0000 (UTC)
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
 t=1797941683; bh=x7D7jZRwCipD7o9m3Sy+uDiKKVvkPRExwyLSdrC7SCA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=huXZ8HL8g2GJG/4mr/VwHaa5t4uxaOoPsduWnIURWD8RIHdd0oTqTmGNroOg+54tAS03J7lCccp
 /q+afodR7sTZrRAYBc6jggSrAUstbrezjGj4lYY5IJE4SXmHjgu9x+gCsIw8TXcBUgiKpCdpUy0pL
 z+6bw/9Eqcee72h28WA79wuaomAq7ky3FhX60GiAPGlc1D0umGXgls2maDWt+KGT4kHQxLGmeab5r
 VoNentfJgAwzDPBsA+pH68VqOZAXz8IgNivgMVAi21/47XHUpxK8AR8c3Mj0pppLmt4ezzKcZFdCK
 7rFS2yU6SFvjIizjHv0ym6WCfLgWyto3E/Hw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797941683; bh=rJ8zkUY8l0S5WS9y9hifQQINYktWDu3MxDN3ruMoXm6=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=WrhKW5m/Mj9JMH0EvBGXxxNYqmB
 hJY72kWDhYvcoSIDRXDzBgfBATNWsPjRd/ioMT3DIG84k7TUxFmoyHuFtCThMF5fqeFKafqIdlz4C
 RruRuncEO6lFpnyEBzc3Q20OhyqTgG36djloQI2y1NJ9Po5CDp+wtuGXoWBMv/AwYuCACxGG3nxjl
 0KDm75njFWQnbJ/uyJVnC9Sto4t0cx4U1bZ/KDnGX4RkE6jDGdiGtOS8CARKBpBjkMK0NAYm0YSJ1
 /KQtf6twKAF5M3/10TTRIJlCHvBtwRZHWsD1NabcqHaoXauDFpn3mnB8ET51Jc2Algg8IKm8Byope
 /Ll9NGw==
X-YMail-OSG: 4zPdUPoVM1loYqjpJlZpqn8SLcEAYyJudp1C1F6sJms1G54QkxACPx0VvB56Ldu
 _1zVAnicqqFCMoy2vVgiYhQPYFEnY0dW25FVH1Bq77qzt2vK2C5bYvz2V7FDDTH_dYxJiEOZipDD
 Z6UkwN5Fre.xKo1BVor3hstxTyqIN6Bp3dTdD0AdyVHvhv9nJYOMy9_FRpmqHa7A.q5AjPf0q.xn
 tlX1ESai0geKABtx6pebVEHTBwNUJMoUr8n860VJnKsvLvAXSxoZ5Ecd2WG37ZiPzdP0nobkUCuF
 cZc8ZuIf3QcjEQDUqKaftOSQwHr3oBSDLS0clLhnwSGJKfLzWyvv59uCIOJO_frVUF0VkAS63R.F
 qO2wU5iUmPGfTlLpWHRaBSSPWDUiPUQXjLHrLLY15L.fDxMpaO6UKzIOAOmJW5nWisOc.GoLKPm1
 MdsgnZ0B2mp1Gzp4N1zi4PUcgOpqk2PfXOLEOOGW0ydDki1Za3uGODrYnkL8qUpB4HfymieNeDP9
 rLeDfH.P.KDTeq_r9f62Ojx.8OlLYud4qH1HzSGHwQDqxaiR.ydHp5pVXFxcW4.CdwUayt6KDbb1
 Dyrtvgz2ZbBtDknwllNUsbrLplj9iDDtF3SdKUNmIse7UDHpV4Pt3da5VR.BBbbSEJykv.OP7.57
 XH31tLDcjONKFYtxRcKpGCXfuSwjqHV77coG1NH1EQ2xbcLT_JRh_kXx6PI2UxHjHe44dpe9MTt2
 Yr_x7Z2V6mB2lUglt9E8Y_Lmb0Ybyw6Gy7iewScCv_55MWIo0O4MHCoAxnwBw6tSsS9anItKEN2G
 3ZV.54GWFwoxtX3DjM2HPtHSYl._KRytdl42_A4.5w3Jv1K189vCujLB9UtppHwL8Z35puFth7bs
 8yv54EESjGovu5nTlCjmGsgyRW8qB09qRULuXmE4M4pvXMyWn2SsqT_U8m0wSZhzmM2Y9faHGyuF
 _kqF_.PC_VTwlAcBqYzIDeeJcENceijaSx2opNjKc_sxiHFbknAjHDy6M9PiwerOFAhKKMkKKwca
 NU1mV3OjQT_0hD_tHsFRV6KUHDLW1kHIs0TSKrnjK1cktWgEZG5C9h1ldMFtE88I92.jQQTRsB43
 Fg5qaVcqmSDANuJjklfrIApHX2h47kmrlDxr5fvnXC.NPm_pjsGBiwjeTzsMX7P5x82qwh7xWwXk
 dZSMeSHqKnobzUDcYFvTUlSqh1.2sgXWFOFXvd8CnAdA714_1usULkOMeYKvDsR.sClR46K29LIH
 PjwFWIJV_TOGitwjIEnnfUPHmo8Nc7_ReGBz2Ikk1uzyTx8OQ1C4B8stuBN0lSS8KbfyUGAj8cvv
 iDPvTV3CsFK7Q0N.3upozfxauX7OQv_rPwYLGrpekRrWggnzanotR_t07jfc7cD4Ha5BJj6ElNNK
 MTzfD_0kjdRFqWYrGdeVfFOmq5wYY432tXwSWsrtMk0B2rcVHkhw8ipfgUl2ogcRC3EymPfNSIT9
 dQE1_40JUXPuSoRNNk.yv.R0jWUF8P78gmjJta6Jkn3myZXwkMHkLHemxhAc8b8hOjr_QRr4RCYv
 UbZIp4bngtV3K5v4Zbz6YereQCzLvcYVEWvmqv2rRs.Lepeeb4PUb8.lK7G473EooWlq6xylekzw
 K8dI1_fGC8Zn7np8s0F0d0dv4rWYe.bmayQASmUOGSvxRBhleIViXbUIlwIyKTi1AJN5hTtbdWlx
 5VTIb8LPDlKAZlscgTV.rTzJ8Cf1TjrTd2VPxQ_6liAnQDjbUGrWlGmhbRaaZbj7EZd.SsRvYydl
 ExMG32PFQxBVoJdalF3CNNPMkaiF41K9yPnpr0k1AAWoBW9IXcr4LYfYARTV8etDmGLSDDoNa28x
 vP6tLS7Krhz2wptpvqxHMgUxOJTcB9wOqKKAdvg0LkA_c6GkZDghHtFXRWH5RuAOKcyd3TBhcpHP
 7OHWcvUt2CYmBUEvL0FcaeB5ob.2HmtyQeIbDMogYUdlMDGi6L4r61KSJkjf8V6uj3BqtXmdwfye
 tv4_9AnDAhWZX1HcvSamJbME21eUJde92uDwkawP7sAmbiv8esnlqGe8QxTRD6GAtlUD0gY_Oh6f
 xopjC3HCqauyIXG6EP.OVWTQiDVg1YAnJwPbrzsarc4yh_2zgbYW2Te_WEY_NWYbZIftb3wXw9vK
 wnKqEXNDJyyGxcPTqaeaXSlrLtGm_UwOAl4TWlMG6sa2Qwsze5VV_GBpQBoZBMH5KxSwtbC1UbED
 KmdXV5e3fBPeKeXB0UVN4Pnx.AyxQQyiRCrAQD9cnjtlGHIwQANUzmEtO7y_hSQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 0ff7e0f2-0c21-408c-a26f-c511af4662cd
Message-ID: <3195996d-7513-436f-9387-faa668940f3a@aol.com>
Date: Tue, 22 Dec 2026 13:14:35 +0100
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
 <870f8f25-f2fa-4101-812a-f3d7c35a0fa1@aol.com>
 <db3b934b-65a3-4ff8-896c-e5dcbadfc43d@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <db3b934b-65a3-4ff8-896c-e5dcbadfc43d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-33051d/1797941684-6F6C64E9-C61B4E1C/0/0
X-purgate-type: clean
X-purgate-size: 2346
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.2026 12:55, Oleksii Kurochko wrote:
> On 12/21/26 11:39 AM, Jan Beulich wrote:
>> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>>> --- a/xen/arch/riscv/emulate.c
>>> +++ b/xen/arch/riscv/emulate.c
>>> @@ -13,9 +13,40 @@
>>>   #include <asm/csr.h>
>>>   #include <asm/current.h>
>>>   #include <asm/emulate.h>
>>> +#include <asm/guest_access.h>
>>> +#include <asm/processor.h>
>>> +#include <asm/regs.h>
>>>   #include <asm/riscv_encoding.h>
>>>   #include <asm/traps.h>
>>>   +/*
>>> + * Determine the trapped load or store instruction which caused a guest MMIO
>>> + * trap.
>>> + */
>>> +struct decoded_insn {
>>> +    /*
>>> +     * The trapped instruction: as read from guest memory, or the 32-bit
>>> +     * equivalent the hardware transformed it into (see insn_fetch_faulted()).
>>> +     * None of the extensions exposed to guests has instructions wider than
>>> +     * 32 bits, and insn_fetch_faulted() rejects anything longer.
>>> +     */
>>> +    uint32_t insn;
>>> +    /*
>>> +     * Length in bytes of the trapped instruction in guest memory: 2 or 4.
>>> +     * This need not be the length of the encoding in insn, as a compressed
>>> +     * instruction may have been transformed into its 32-bit equivalent.
>>> +     */
>>> +    uint8_t insn_len;
>>> +    /* Width of the memory access, in bytes. */
>>> +    uint8_t len;
>>> +    /* Number of the register operand: rd for a load, rs2 for a store. */
>>> +    uint8_t reg;
>>
>> I think the use of fixed-width types is violating ./CODING_STYLE here. It can
>> maybe be justified for "insn" (yet unsigned int would do there, afaict), but
>> the 8-bit fields can surely be bitfields, just like ...
>>
>>> +    /* The access is a store rather than a load. */
>>> +    bool is_write:1;
>>> +    /* The load zero-extends its result rather than sign-extending it. */
>>> +    bool is_unsigned:1;
>>> +};
>>
>> ... the booleans are.
> 
> Indeed, none of them is a fixed width quantity. I'll use unsigned int
> for insn, and unsigned int bitfields of 3, 4 and 5 bits for insn_len,
> len and reg.
May I recommend against using 3, 4, and 5 bits but rather sticking to 8?
The compiler can (at least in principle) generate better code then.

Jan

