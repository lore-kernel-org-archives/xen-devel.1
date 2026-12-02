Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FFC606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrp3nIlJ
Received: from list by lists.xenproject.org with outflank-mailman.1509882.1702491 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYi2S-0001Le-Eh; Wed, 02 Dec 2026 10:58:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509882.1702491; Wed, 02 Dec 2026 10:58:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYi2S-0001LX-C5; Wed, 02 Dec 2026 10:58:16 +0000
Received: by outflank-mailman (input) for mailman id 1509882;
 Wed, 02 Dec 2026 10:58:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xYi2R-0001LR-Al
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:58:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYi2Q-009qnR-Mu
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:58:14 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b0ff9c6-bab6-0a2a0a5309dd-0a2a450599a4-0
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:58:14 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b0ff9c6-4cb1-0a2a45050019-d155802ed98c-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:58:14 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so103470995e9.3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 02:58:14 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906817ccsm703808415e9.5.2026.12.02.02.58.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 02:58:13 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796209094; x=1796813894; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0o1dT3drO/ozcpwbQo6vPgx8+G1/uExdWF35tyja6U=;
        b=xrp3nIlJNJMkTaO8bGOlMHwG/fY6/JUb/wRJCMOVXYOGeqQhKCsHyMb3CXTDtdiFe7
         teRP/fRO77E/e4UZTObYT9VH1WwfKwAkeCCdQXVkaZiiAOOWNw/nUoBsmaxKTzhHC7v0
         lUf2s5hmj8cTQD+MAA2MP2ouLvAkGjMY9Nc+CcqeqT9wscU5yPt3JGiLy/Qlo8X23VeL
         af3BfpCH5z/k5ynbGLZBcR+s1OkrzZQEzekdek5Sfv3UQ4E+/zxZSY8lN7sel3Fgsbb6
         2hKsuyBrilAl1C+ssb1/4+Cq16r/32psWdR6cMphSTrU2s20ZvgD6KxFxapoy/wK5Com
         wgMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209094; x=1796813894;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0o1dT3drO/ozcpwbQo6vPgx8+G1/uExdWF35tyja6U=;
        b=mjEDtFum2wRSPnF3f0bzQab/B8R3AXC1tZj6i3UMGrLQVw1wK7+PSxfKLl74Aa6Hdb
         +oDgmwIRWIx5Do1Oq8QgIo3ajOMYVK0QzSmZUiCdB8dKWX1hEY5FW1JLlj6Ye4yhgZnp
         DqEcLDsZQsGykiJar00R+2Z49H46qOxYSFfNBhnS3/ew3YfDL9pYQE2cuugIILF+ZUvp
         iIoQetK8KVnVDRpfWgf+qHNc4Wqq9rRqBf5gaIiuysS05LowCpJmam/7SpijTJePypgv
         Y3rzJ6/HuIHpyYrxo5gURvEngPdJ+/X89C/gbFotM2nDzWXo0wBDjGk4ERh32JdC0jbI
         jNGA==
X-Gm-Message-State: APuU4Z93NJkw3iGgFMuJqFyFSDeW8f6aZHJpxwpE5PyTGRr62yX9QRF9
	oKlvzAtv6nZGLbRMUOMgJW1tQCnWCKOJSIrWi0tLQpLd8cxjF6R6XFXR
X-Gm-Gg: AZFdTZdKd9mu1uWv3LtZNqnwFZRxpByYCjbRAztUvQ5QbQVsIiiC6odyjRg2dmS0Zti
	taUXNvKCroWKbWvsQrqpy0B0yPJxB2W/tKN+shnZmxTOpZtmWc6JhbOFjJcm6xPUqDQXg5TFypL
	lGUONjURBFOFFgjLOSh+6R5THLm+HuKVLoVI0XWzTirN7y7n3OBpoSFrXGuVyWEcwxUN+zJJTUm
	X2uH+h8UVmAlTDpM438HTe+38h0bYnN3rBpNaBjm9mHRDdzPTSWE5X9Yz0vWVh2XacpRSm7jku0
	puLnpswoMTsSlntf4pW4dWMGU+/wEcGTjHlNfRpr5bDhhjo0GFuNigyII/2tafitGLAZ36jeqgs
	7HJwOLfdHyuCzMKT2oEZ4qNGxyqQypVTl4hMZO+uKaROmkW5L55FVn7mMd/TVTWaELZTD+70AGC
	fOHXG164xoIuw3ggmFbiNJ50PKu6BYpppG9EhG/JkWEcQx2COwE1a/lZDiNHF1Kwpzz/tHbhVs0
	BGyb7t5wNIjKXQJz5293hTcFb4kYqO8eX+JaNCc1Ez5yWAQcrl6fAXEqomUp7oDpAWYST3Lt1Iv
	mBYcQJXRVJJPi8/9cRi0Gk3S0K1barH4PD5VHSrz7CvT6CD03jcO1GqovHFx5jPtZpHa/GWpIWM
	j
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bb88944bf5mr780057905e9.35.1796209093906;
        Wed, 02 Dec 2026 02:58:13 -0800 (PST)
Message-ID: <803b3871-016a-4815-9f94-86868920c38f@gmail.com>
Date: Wed, 2 Dec 2026 11:58:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: simplify aplic_init_hw_interrupts()
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <20261202084022.42415-1-oleksii.kurochko@gmail.com>
 <1796206827.8631fc262581453bbf619ec5b2062170.1a236451837000637a@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1796206827.8631fc262581453bbf619ec5b2062170.1a236451837000637a@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1796209094-2551A2A1-CC4BAC4B/10/73395122804
X-purgate-type: spam
X-purgate-size: 1799
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 11:20 AM, Baptiste Le Duc wrote:
>> aplic_init_hw_interrupts() clears all enable bits via clrie[], then
>> writes 0 to sourcecfg[i] and APLIC_DEFAULT_PRIORITY to target[i] for
>> each source. However, writing 0 to sourcecfg[i] makes source i inactive
>> (D = 0, SM = Inactive) and, per the AIA spec, the pending and enable
>> bits and target[i] of an inactive source are read-only zero. Thus the
>> clrie[] loop is redundant and the target[i] write is ignored. Moreover,
>> domaincfg.DM is set right after, and in MSI delivery mode the low bits
>> of target[i] are EIID rather than IPRIO, so a default priority isn't
>> needed at all.
>>
>> Drop the clrie[] loop, the target[i] write and APLIC_DEFAULT_PRIORITY.
>> To still prevent a source left active by firmware from raising an
>> interrupt while the sources are being made inactive, clear domaincfg.IE
>> first, keeping DM so as not to switch the delivery mode.
>>
>> Also, as domaincfg.DM is WARL and Xen supports only MSI delivery mode,
>> check that DM reads back as 1 and panic otherwise, instead of relying
>> on the ASSERT()s in the IRQ paths.
>>
> Nit: don't we want to have a `Fix:` tag, it may be too much for this as it is
> not a bug, but at least I think we should reference the commit which
> introduced the write to target[i] no?

I don't think a Fixes: tag is appropriate here: the patch doesn't fix 
any bug, it only drops code which has no effect.

Amends: 028e41d1f3e2 ("xen/riscv: aplic_init() implementation") would be
closer, but it doesn't really fit either, as nothing was missing from 
that commit (except, arguably, the DM read-back check).

So I'd prefer not to add any tag.

> 
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> 

Thanks.

~ Oleksii


