Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833A0606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIh5YR3o
Received: from list by lists.xenproject.org with outflank-mailman.1545087.1720214 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfzAr-0006pD-7M; Tue, 22 Dec 2026 12:41:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545087.1720214; Tue, 22 Dec 2026 12:41:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfzAr-0006p6-4H; Tue, 22 Dec 2026 12:41:01 +0000
Received: by outflank-mailman (input) for mailman id 1545087;
 Tue, 22 Dec 2026 12:41:00 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xfzAp-0006oy-Sz
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:41:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfzAp-002tsI-9R
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:40:59 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a6fcc-bab6-0a2a0a5309dd-0a2a4502d806-32
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:40:59 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a6fdb-4900-0a2a45020019-d155dd33cc82-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:40:59 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so541904f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 04:40:59 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1392ffdd5sm1112472f8f.51.2026.12.22.04.40.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 04:40:58 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797943259; x=1798548059; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ayqXhekmW6ZRBLWYrejZLKje6z5h21BUmxP3inEI8E0=;
        b=hIh5YR3oTmRLZ/QwHePAP7TPnMYmNj1d234cMzKwfnr+P3i3P9lUWRK/qujyIviG0g
         av8f7TFZAJFkedlXKeN40IiRF2DaLtan49lLQFQOCnaXGG6IW/2iF8a2Q8ycVP+t1SM0
         rXyV0x00Ip+kYegNW8qHiL8DO8FCLRNHHppAOPeX/KvDxSM0DWuwlCdr18Yen/Gs6tvx
         tvMGLrVBPD3Ylht+T6hR1jNA31Ms3/qPyzLE1xl6wzlS2j4ZuMz5ccU/9TbT2e2sKY3d
         52rNl96a2o+iE8fREbBJ664sBMW+MD69V1qqP9DQGgwqWNRmB3eibbFjkI5DNLPp3bdN
         HqnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943259; x=1798548059;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ayqXhekmW6ZRBLWYrejZLKje6z5h21BUmxP3inEI8E0=;
        b=X1O6+EuP2Cqsft4LyUh1aTAVRJM19hziluqfGcH+TCkNidAsYD1b5pnt0TCWWUH9Oc
         wbf/IgUlqn0mS3fpPaM2APKdTfmdFbztPvP3BwcSV/xPjML/lzlKTX+IxxaFrzYKrKb5
         ZsKpghHMii5rWqtcbMZ4pr1PhAb4OMtLKy8LPVNOKvbUPDHaT6Xd0NkA9lOyJYzgniDn
         WWYHRMFNvmKjbMiwdfKRYULzRf1x288s2uGnxkxU25qJqh5NDP6VAjQtxNwMyaH2TYuM
         9jw0z30B6UjMx/19ySyyy/DheQ59c/f2wDAmkLz5YIRGJHJIfl1CWUAdmbulSVKpaET2
         DZ3w==
X-Forwarded-Encrypted: i=1; AL+hErEnX+8K5Ks4HJ9eaAhUODP0NrRxct1FSsR1EtRaWixW1uFAZYMyeJyXxprWv+jbZhb3Xex8p737mrQ=@lists.xenproject.org
X-Gm-Message-State: AB4q+uE3wJdvHj/xUdmWjAVGbC6POGZ7UInuxPPXTNVozrqMhekD96Kk
	xGKbkCpfPXACUf7wu1zUcWfwSh0lC0cgZMeQ1JCpTkA+bseAM0b/Y+mM
X-Gm-Gg: AZFdTZenIoGWxonvZ8V0XcvW5xNQNUTEpfTZ+iqU0DXk4/b9Y8EES4xAzv9igT/L0Od
	cYNQChxuIoHlGQFCS9U4qDwes8lC1ZFTjWB6NkrEmJb1IVs7DkSIZZG9pGGI4aEoeFQ82/tIobQ
	ZKW6q3egeRFCBlprU7oBC/FoCw+IEdRyZ8WuvzdoqgFzzY2zX6dFlaog9WcUyVmJuhZi3HCySvi
	xrsu5atArwveRK4tLfVg/JHpbgWHjNGWKWHCVf77z+EqWrM9nc5KWFjiOx8WSUZqZeHPVsgvC9M
	T8NHIkLzwgXI7y5afV6TyJTdPW3Uo+PqHJR26bgjb5e141Yb0Lhc62p9rESwiWI6n/yJM4ixzSp
	Go2uBmH66QUltap+OmgEHPXarnf2a/CTMf4+wfEtr72JcG5Av8Y1qD2CcfEK0KV6hV0hrohfqAY
	95qctHNLyHyzia8szx9TlaBYvKbLEAjzgsI3iDi5rRz2MLBtbHbiviTgba6REoD7Kt71ZcZ48jT
	dQNkFQySDZ5++RXKnKNyg2KfHQ/Okz8BiHS8zFDdzmLfIX1R6CX7+wETN0i3EoER5akImiHaEdI
	N3uO7/3zu2OnhIAruj27Yizh079tWRcjmW0PdqdIGljQYsj7s65JnqvIWyVoX6Jx+tce97KNawp
	euzYKez/ZiFNJD8htc28nENc=
X-Received: by 2002:a05:6000:4504:b0:4ee:5149:852f with SMTP id ffacd0b85a97d-4f005e129e3mr2592082f8f.9.1797943258462;
        Tue, 22 Dec 2026 04:40:58 -0800 (PST)
Message-ID: <ef7e3a9e-7226-4aa9-8921-4ef8ae1ff79f@gmail.com>
Date: Tue, 22 Dec 2026 13:40:57 +0100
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
 <db3b934b-65a3-4ff8-896c-e5dcbadfc43d@gmail.com>
 <3195996d-7513-436f-9387-faa668940f3a@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <3195996d-7513-436f-9387-faa668940f3a@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797943259-F1F896C6-80830DE9/0/0
X-purgate-type: clean
X-purgate-size: 2505
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 1:14 PM, Jan Beulich wrote:
> On 22.12.2026 12:55, Oleksii Kurochko wrote:
>> On 12/21/26 11:39 AM, Jan Beulich wrote:
>>> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>>>> --- a/xen/arch/riscv/emulate.c
>>>> +++ b/xen/arch/riscv/emulate.c
>>>> @@ -13,9 +13,40 @@
>>>>    #include <asm/csr.h>
>>>>    #include <asm/current.h>
>>>>    #include <asm/emulate.h>
>>>> +#include <asm/guest_access.h>
>>>> +#include <asm/processor.h>
>>>> +#include <asm/regs.h>
>>>>    #include <asm/riscv_encoding.h>
>>>>    #include <asm/traps.h>
>>>>    +/*
>>>> + * Determine the trapped load or store instruction which caused a guest MMIO
>>>> + * trap.
>>>> + */
>>>> +struct decoded_insn {
>>>> +    /*
>>>> +     * The trapped instruction: as read from guest memory, or the 32-bit
>>>> +     * equivalent the hardware transformed it into (see insn_fetch_faulted()).
>>>> +     * None of the extensions exposed to guests has instructions wider than
>>>> +     * 32 bits, and insn_fetch_faulted() rejects anything longer.
>>>> +     */
>>>> +    uint32_t insn;
>>>> +    /*
>>>> +     * Length in bytes of the trapped instruction in guest memory: 2 or 4.
>>>> +     * This need not be the length of the encoding in insn, as a compressed
>>>> +     * instruction may have been transformed into its 32-bit equivalent.
>>>> +     */
>>>> +    uint8_t insn_len;
>>>> +    /* Width of the memory access, in bytes. */
>>>> +    uint8_t len;
>>>> +    /* Number of the register operand: rd for a load, rs2 for a store. */
>>>> +    uint8_t reg;
>>>
>>> I think the use of fixed-width types is violating ./CODING_STYLE here. It can
>>> maybe be justified for "insn" (yet unsigned int would do there, afaict), but
>>> the 8-bit fields can surely be bitfields, just like ...
>>>
>>>> +    /* The access is a store rather than a load. */
>>>> +    bool is_write:1;
>>>> +    /* The load zero-extends its result rather than sign-extending it. */
>>>> +    bool is_unsigned:1;
>>>> +};
>>>
>>> ... the booleans are.
>>
>> Indeed, none of them is a fixed width quantity. I'll use unsigned int
>> for insn, and unsigned int bitfields of 3, 4 and 5 bits for insn_len,
>> len and reg.
> May I recommend against using 3, 4, and 5 bits but rather sticking to 8?
> The compiler can (at least in principle) generate better code then.

Sure, I will apply. Thanks for suggestion.

~ Oleksii

