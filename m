Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA99606A31F
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 13:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJFsm8Qv
Received: from list by lists.xenproject.org with outflank-mailman.1549817.1722952 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh5fl-0003V3-SP; Fri, 25 Dec 2026 13:49:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549817.1722952; Fri, 25 Dec 2026 13:49:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh5fl-0003Uu-Oq; Fri, 25 Dec 2026 13:49:29 +0000
Received: by outflank-mailman (input) for mailman id 1549817;
 Fri, 25 Dec 2026 13:49:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xh5fl-0003Uo-9f
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 13:49:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh5fk-00Fwz2-Mw
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 14:49:28 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2e73a6-8faa-0a2a0a5109dd-0a2a4506989c-40
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 14:49:28 +0100
Received: from [209.85.218.48] (helo=mail-ej1-f48.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2e7468-3eaf-0a2a45060019-d155da30edb7-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 14:49:28 +0100
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so400385966b.1
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 05:49:28 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca64dsm521815866b.15.2026.12.25.05.49.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Dec 2026 05:49:27 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798206568; x=1798811368; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMYPOhm8n4pePovD4rjTYKfvxMU0B+I3FQZgnzvReLg=;
        b=jJFsm8QvZZYlLzmws5Fl2SBbB1hhkgSXE900VDUVKkYZdv9YlmycojNL/uED6jhUHW
         IudBcEZ4isXETJ9MC3+S0jbUOfRRowah50sG+7BK03gOrHJvUfPlhz+DXVdHKkeX6oqT
         HiElCAkiMjGCXhM+06STDoBSOc0vhQ1zacdBr3xBkfvz/6WII1zmcPtEIAK3yAMsW/ya
         2NorZzhYOx0DbvAuD00jtn+c/7Bb9JJ9dNfoziGFWkP/iYHHSe1aN50EM1yes0HS1mrE
         s2/ruz8uDSJj/qs1hcblrap8PzbKr+RKBOhcyjAhRS0mBn8l2cq7vpPKU//VjLYnaKES
         1r5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798206568; x=1798811368;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMYPOhm8n4pePovD4rjTYKfvxMU0B+I3FQZgnzvReLg=;
        b=ZObdhPYCTJjdWiARCMcUXsoKjE6+EyOJitrD2JgVSMZpaSMNEzduRxFoujDaw1AY8A
         /oNb0EKa3duUWSNrMPMKTPCaRE26iv1ycpHkT7LXis1Hunf4VaZpWTKelvzApE5iH8UO
         8YXb070+7/xGrsTCgmqiFDbd44FySGGw0DqR8npkYvBsgmN4Iw2Zkg+gsLweyRS8Vr4b
         w9GNZMGkKL6KF8dmoAaVHYhDGm5Fv3zjn43VedcA27X8siVUjjWuT9Tp+fBpCEsXNhrT
         V6edG7CTtwOKFTCEuPcb8xOU/bKIQVSQTw8RbG6bayT9zi3YR9NUnjufKG5Votj0/5ZO
         MxvQ==
X-Forwarded-Encrypted: i=1; AL+hErFnRzR5B9pfnL4sHCCDpuOcRn3ExlQM3tClTfQ3Qxri3q53rLuR5gp+C9bhsvyUYeZN0SDRUuqHgYA=@lists.xenproject.org
X-Gm-Message-State: AB4q+uG3NJYyK4VpGHv5beI2O/KpuQijUgte2V7qZfyWgZIUPyxHh4GS
	eU/bGmOVoIv+8yNTmiMzicPF3sqZKQN7cyFbla03Ia0PHP1BR69amDFiU70Vpg==
X-Gm-Gg: AZFdTZdfgkHoBt0cG1brir0hnwtuhTufe/BhkjonNNCdrOceG62iVJRKMaIXus57Z9H
	ibNGG7EXagwgTjfCbxiUowwdkCkp64iWGUFMpAvzHHWoxs0U8I2WpiNOPQpLMOaobjitm94pgqk
	so47Svy64NvevOBAQsXQNM28QAnGynuZ37M2V3FCNqqEd7pEABeKb/Kj0+Q2zLbPNK9hnrdyjb4
	Lg5gI4VrZrPHRBs+BQ7tfuULulp9HzVE+V3UwQ2oTQRdcbjil48G38fCMfySTs6mbv5qvFZcr7M
	pPidSe5Xp7YVED+iVUGrTvPBGayou1XRWkYbIQIW47pO3FmrcCGV8ukYLmdTtNFQS4Pu/GGj/ZS
	J85FI4eIm0u2qlueNRzEbwP4tMQiWDJnvFC3G0ZTXNZAItk2SMQ0IekODqX+9H4p/z48X7ubjox
	Tvahq4TW8KQoZBKi1BT4ks8SPRcoO7xgZvbDwsjQZBRNaNHlS1/t9wIqGQ17wiuByLWE/mg6Gew
	fm0W9UBM8sJ1jM35Rhh9DVnxjTULvGRan+KwT0vjFGCEt24QN3nT67yk9BbvSQ3msjA6PxzhS91
	t8T4ErkzD6l3Gqt4IIEHrDTOjhA286qMDDQBacZChDYcx/WMrG/eQFv/ay/orqMLB3ANBRhtLy4
	njKhDLTJEW+pDN07N6dy9n8U=
X-Received: by 2002:a17:907:940f:b0:c58:f229:4522 with SMTP id a640c23a62f3a-c59ea81d0e7mr744761166b.35.1798206567937;
        Fri, 25 Dec 2026 05:49:27 -0800 (PST)
Message-ID: <9a8a7268-6bc8-424b-b096-6afe296b27f3@gmail.com>
Date: Fri, 25 Dec 2026 14:49:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] xen/riscv: mask sub-word values in emulated
 xchg/cmpxchg
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>
References: <179818170345.483489.16704613739660927601@otcaix.iscas.ac.cn>
 <179818170345.483489.14463512214059737833@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <179818170345.483489.14463512214059737833@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1798206568-FCD47099-61D413BB/0/0
X-purgate-type: clean
X-purgate-size: 2068
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/25/26 7:55 AM, Yang Wang wrote:
> In xchg() and cmpxchg(), signed 8-bit and 16-bit values are converted to
> unsigned long before __xchg() and __cmpxchg() are called, sign-extending
> negative inputs (e.g. (int8_t)-1) across the upper bits.
> 
> emulate_xchg_1_2() and emulate_cmpxchg_1_2() shift `new` and `old` left
> by `new_val_bit` without masking them with `mask`:
> 
> - In emulate_xchg_1_2() and emulate_cmpxchg_1_2(), unmasked upper 1-bits
>    in `new_` corrupt adjacent bytes in the containing 32-bit word via
>    `or %[scratch], %[scratch], %z[new_]`.
> - In emulate_cmpxchg_1_2(), `old_val` is masked with `mask` while `old_`
>    retains the upper sign-extension bits, so `bne %[old_val], %z[old_], 1f`
>    is taken and nothing is stored. Because emulate_cmpxchg_1_2() still
>    returns `old_val` (which equals `old` after casting back to the type
>    of `*ptr`), the caller observes an apparent success while memory is
>    left unchanged.
> 
> Mask `new_` and `old_` with `mask` and use `unsigned long` for the
> shifted/masked temporaries (`new_`, `old_`, `old`, `old_val`, `scratch`)
> so that both operands of `bne` remain zero-extended on RV64 (avoiding
> 32-bit `sllw` sign-extension when bit 31 is set, such as uint8_t >= 0x80
> at offset 3 or uint16_t >= 0x8000 at offset 2).

Nit: the current code doesn't use sllw there, so the parenthesis reads
as if it described an existing bug. Maybe something like:

   Mask `new_` and `old_` with `mask`, and use unsigned long for them
   and for the other locals of the two macros (`old`, `old_val`,
   `scratch`): bne compares full 64-bit registers and `old_val` is
   zero-extended by `mask`, whereas a 32-bit `old_` may be held
   sign-extended on RV64 (e.g. when computed with sllw), which would
   make the comparison fail whenever bit 31 is set, i.e. for a uint8_t
   >= 0x80 at offset 3 or a uint16_t >= 0x8000 at offset 2.

> 
> Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

