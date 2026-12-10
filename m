Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870C3606A32D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMUU/FcG
Received: from list by lists.xenproject.org with outflank-mailman.1521490.1709013 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbdWw-0007mp-A6; Thu, 10 Dec 2026 12:45:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521490.1709013; Thu, 10 Dec 2026 12:45:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbdWw-0007mi-7W; Thu, 10 Dec 2026 12:45:50 +0000
Received: by outflank-mailman (input) for mailman id 1521490;
 Thu, 10 Dec 2026 12:45:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbdWu-0007mc-Tw
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 12:45:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbdWu-001OfD-0Q
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 13:45:48 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1a9ef6-e002-0a2a0a5209dd-0a2a45069086-20
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 13:45:47 +0100
Received: from [209.85.208.172] (helo=mail-lj1-f172.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1a9efb-195a-0a2a45060019-d155d0acc93e-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 13:45:47 +0100
Received: by mail-lj1-f172.google.com with SMTP id
 38308e7fff4ca-3b035644debso21765761fa.3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 04:45:47 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c3b45e2a04sm1218681e87.57.2026.12.10.04.45.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 04:45:46 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796906747; x=1797511547; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ABg3WwHHmCxpmFOgVS6u7GiJqxp3JBKjrpyBLrhrNe0=;
        b=uMUU/FcGrKbMMzTdrRPmrH4cW9HCYn2dILSghPbLps9XQHk00NfI71e/F5sFGcspJJ
         ciltwh22ycLAYp3CWI7YsYToV8mLx63iOSVnkSVKx93DRWCFC5EmNcAjYcOtFL8Z+ViW
         DzResSvQRfEmKKXF3CjHbVBtyOD6Yb4Ipe/OT1DKg3chrAbPGcA13s0LA2RsG45yiiHJ
         soXpSh207xYSnCGnpmYt5J65IQ5Cku6ni8XsEuGK4/G8wr+srdXqfJaj3qh2UI0C20hX
         TUKDVES8JXJSYhL4mjTxqOsIWXUWdAE5kxPTKDsyMn8PjjjgOHQim4f71XJqniCLg7lC
         SWEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906747; x=1797511547;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABg3WwHHmCxpmFOgVS6u7GiJqxp3JBKjrpyBLrhrNe0=;
        b=KOrfAAVK64YeWeqPFSm1v+zbdWxu3dPLujdRlpUpEVjALV3ccZnuQ8hzsM3FB9zMFe
         XrttRZUW620oZBrHNMM+Xjwiy/JPI7UYXE/dljqERsiIAS4cQ9OycvS1Kw0YRqls4HJK
         q507kWH1rX/oNyILRpTTBE6iJ060Anv4bEFL61YJAGHvsscxwFckSsjv7nIrEGN3xw/O
         80EkfeHL6SnlwZ0f778c7KJjRcs6qYylfo2zFc8XEyxLCfDdeyBVvRTN2TUvJ61GS9J6
         yZH1nEaajoIhzevr4CA9WxEfncCOMMm6vjgIYFDQ76gRMv4TViHDYR/NeRIJscU926r5
         i/pA==
X-Forwarded-Encrypted: i=1; AL+hErG9L5KmS9SvpTxkzgQpd7X1fGxskTMygGa8DN4+sNvFGKnlTEzMQUe4LPFMz72X7yMfLZ7dbVMkg7g=@lists.xenproject.org
X-Gm-Message-State: AB4q+uG6IPuXopSdUtzAG8CIe6uax5eZokgisXIP3wKcEGSzTcStGtU6
	GW8CfjRrgGMOi5N3FzIVYYkebuUzom6Ua9vT2Zz41gUqlF+uug7Xq1FjIQoPhQ==
X-Gm-Gg: AZFdTZfEE3uHnXFMOK4Oze89IXI5rbPhY48lMc8HDQHHE9FyUjS/z2HD6f8C4Ch+erP
	YclJoESguMaH/GHhJwzPVtQhRIWteWG3Wf7fza/1zVCWRywXy2m3X998bcE0VqvIWmpYKxZ46kU
	KQp8lKyKvGf6xBrLB2KzFROMo3uDbJDBdst06K75syMorWNU+oUkBlQC1dJHIl7kowvv+hbWn12
	2VdlvJlAcfXNirLNa13bIxKyn7Z27lQPeqiQgFa7nHJDGmDgRT3UI5n2A+It/E/4PRohp/nLwYb
	XQ6gtpybbZe01mKxqU8V6lxPLqO/DDWTQI2CRmoAAmRl5No5u0zaD+P7hoMpYlLIeH7YFOlWUxV
	4LtHW+6A4LMdvo7/Xxi1DlodyhrUM0umbD2GmZL5FXOkB0Dt3zXtBqDNHI1/BMV3VgGw/TIBnDI
	AYwPTJo3quiRaJhTh8bZDEIyIAE+ZNj9OnEJ7PRVUzWhWEeNPHRAuOzmIF8R05h0RpQ1BSfZeWz
	qQQfmPoh17W6WPNrj8TfsS6Ika5+P8YsOSAkiwTDWGPhQSAFj96UPyoRfwGK7NxYmeyM7SJ6ZHx
	9mCQVvliltsQwAE2j6VMLkFQJ6jwzGtKt9It0INJD88amuKHJEC6Xt4cbFUUmG/Ztp1A5hWgS73
	OcV7ogjcQDh8N/vRcgSGmArY=
X-Received: by 2002:a05:6512:12c3:b0:5c1:4c0a:49e8 with SMTP id 2adb3069b0e04-5c3b4b79234mr1658854e87.45.1796906747112;
        Thu, 10 Dec 2026 04:45:47 -0800 (PST)
Message-ID: <eeb9597f-3faa-419f-97e8-39b3843ac832@gmail.com>
Date: Thu, 10 Dec 2026 13:45:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: don't expose Smaia to guests
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Carlo Caione <ccaione@baylibre.com>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <20261210-riscv-guest-no-smaia-v1-1-cd53648b12e9@baylibre.com>
 <a9d6523b-1854-45b5-a410-68740dd1b095@gmail.com>
 <e13029bc-6544-4f03-922d-788fa96c2ace@citrix.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <e13029bc-6544-4f03-922d-788fa96c2ace@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1796906747-F520877B-5068FAFA/10/73395122804
X-purgate-type: spam
X-purgate-size: 2020
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 1:34 PM, Andrew Cooper wrote:
> On 10/12/2026 12:17 pm, Oleksii Kurochko wrote:
>>
>>
>> On 12/10/26 11:02 AM, Carlo Caione wrote:
>>> Smaia is the machine-level part of AIA: all it adds over Ssaia are
>>> M-mode CSRs and interrupt files, none of which a guest, running in
>>> VS/VU-mode, can access. Yet it is listed in the "riscv,isa" handed to
>>> guests whenever the host implements it.
>>>
>>> Fixes: 282bbc3cabf9 ("xen/riscv: introduce guest riscv,isa string")
>>> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
>>
>>
>>> ---
>>>    xen/arch/riscv/cpufeature.c | 2 +-
>>>    1 file changed, 1 insertion(+), 1 deletion(-)
>>>
>>> diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
>>> index b1c614867c..7b8d048f62 100644
>>> --- a/xen/arch/riscv/cpufeature.c
>>> +++ b/xen/arch/riscv/cpufeature.c
>>> @@ -196,7 +196,7 @@ static const struct riscv_isa_ext_entry
>>> __initconstrel riscv_isa_ext[] = {
>>>        RISCV_ISA_EXT_ENTRY(zba,            ANY),
>>>        RISCV_ISA_EXT_ENTRY(zbb,            ANY),
>>>        RISCV_ISA_EXT_ENTRY(zbs,            ANY),
>>> -    RISCV_ISA_EXT_ENTRY(smaia,          ANY),
>>> +    RISCV_ISA_EXT_ENTRY(smaia,          NONE),
>>>        RISCV_ISA_EXT_ENTRY(smstateen,      ANY),
>>>        RISCV_ISA_EXT_ENTRY(ssaia,          ANY),
>>>        RISCV_ISA_EXT_ENTRY(sstc,           NONE),
>>>
>>> ---
>>
>> Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>>
>> Doesn't the same apply to Smstateen, though? Its S-level counterpart is
>> Ssstateen, and as hstateen0.SE0 isn't set by Xen, a guest acting on
>> "smstateen" and touching sstateen0 would take a virtual instruction
>> exception.
> 
> That looks to be the "[PATCH 0/2] xen/riscv: fix Smstateen handling for
> Xen and guests" series submitted at a similar time.
Oh, thanks, I will look at it then too.

~ Oleksii

