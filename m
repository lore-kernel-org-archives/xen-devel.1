Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90234606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1tjpWvZ
Received: from list by lists.xenproject.org with outflank-mailman.1552648.1724143 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiuhB-00037I-RV; Wed, 30 Dec 2026 14:30:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552648.1724143; Wed, 30 Dec 2026 14:30:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiuhB-00037A-Ll; Wed, 30 Dec 2026 14:30:29 +0000
Received: by outflank-mailman (input) for mailman id 1552648;
 Wed, 30 Dec 2026 14:30:29 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiuhB-000374-CL
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:30:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiuhA-00CmQG-PY
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:30:28 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b351579-e002-0a2a0a5209dd-0a2a450ae9d4-22
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:30:28 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b351584-f2d2-0a2a450a0019-d155dd33e1e6-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:30:28 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f151f8c807so4223510f8f.3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 06:30:28 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm50793100f8f.41.2026.12.30.06.30.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 06:30:27 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798641028; x=1799245828; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPHJ4vAQGuesDLXaAL8WplxW6JvObH19vNtMqXep/hg=;
        b=R1tjpWvZcpAz19MyZ10ZorWSDA/jdiLt944hvmLOBaFdKallelAEbun3e35I1InZgL
         sAdDYAc4TfVqUcPbBIqaLqGr92sKgQMO911j7o934dNldiTCRLxj+BViDbbeoViIMjBI
         pCvDgIhzyrT1QqoKeTnPp3t8nrrSDvwEoO1UwRrURccichsmaKBf2oDn1a4sbsoMQ272
         uGupuZSu0XGObMcq9EzsLMQwmZ2o/OsT927wueMrWVojZ9OAkNEhptPH/Cyx7GMNP/Pi
         qzocPRNzHaiJ7EiEGm4UPWm8CmGGauihMlUrXb+KbzWGV2lDYYennwG9C01a+fNfgMLb
         Va3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641028; x=1799245828;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fPHJ4vAQGuesDLXaAL8WplxW6JvObH19vNtMqXep/hg=;
        b=N6pgqm+TlDSkk74WwvYs1Nm05c5jcq9EgMcng/tXoqnmlf+Z6ooWVnSqs4JorgZZyX
         fynBdfTk+DBfe0r4FNQ2CHol5gkyDgeptzokY//nlq27ffM29fRF52ikuYLbNc3nDVU8
         4cLUXKc6rGfj1plmdVNZrfRPjlph/g8J0uztIiSGuyRpmSge2tOFPYCgeO36WIZJAPqO
         qDS/88TXZBqhpBHRUdiIFgeWYN+r1YCnDht3Dr62PvaczHjlja/IL+6yNK1LELYJp1cR
         W5K8B0whWl3XGBXWBarSTasYRkpBHsqk7zaJc1Q2nOCXFMGYwC0ZrrOk9AoeuYu0gfJu
         XWOQ==
X-Gm-Message-State: AB4q+uHUaUHAtAxJrnKM1ihJMqwH7QDHhQfdpELXAOFOwKNSQr8qmsHp
	Lx/IHUZwFzAwlimySu9uerJIGc/1CjQuBgWExiiFXDC5pbV+wMjjADjE
X-Gm-Gg: AZFdTZe2Cpwz3B6etB7e72fBBzK2XvANDqUBqGODqIRJ9oEcXdS+WxRQYAe6Myjxr5a
	o2HQK9h3aWIIjHfEWUy3ytTejOzYKSB6XfqY17YssoD8KqJcZUJ9xx07nHniSdpGdV2hx8Tq5av
	dbumq3+cTT6RNpMz7bQH6JR0dHthUe0jCfPAoOYdN4oG1I2PhS4m+JV3Srx13hKEND4vsHm3Sam
	779dk4KqsY0SyHrh55yDHDTnZ463xufjoUEENW7Yx5567DQm+9kYNkQqhyGRRSD45yteLrhX9Ak
	HtlvLndMQRotRYz1gKFiQ28r4lMb84l5IQ2dbG41HTZbrw6dOPDAWz/KxcT2gGklE0N6v7MPpyl
	nX8fKPaanVErKJcNzzY/mF2xWHX9706q/lGfrbXiSQhgR8eEl2Un8O92t7ZioQwAkAsP5B2pExC
	e0T+IOchLtQhEP1OEEj6zlM0hkmqGJNykbBDZ8e3Xf8IJmmGbegmGXzGBD/efwcui71iiG5yYyh
	P8sRENscb/Ea0nDSea8bC3UvEh3MoCN5uGJDj53Ctc0m6ULlXtD9gEc5G0sq4Ku02ju5PBTxPB8
	jLu2iorjlQGLHV2tnqw+mPzbvZtjgUH8v1vrMCBePzloMDfewjA4jvTqZbeC+gHeKTYDC4/oLIX
	Oymkchw0vIV115/gNFA6ghCeRT2hG8wHGTZ5gRvCn3Cgy
X-Received: by 2002:a05:6000:420c:b0:4ef:a59f:69b with SMTP id ffacd0b85a97d-4f00e0e0c51mr39840464f8f.45.1798641027978;
        Wed, 30 Dec 2026 06:30:27 -0800 (PST)
Message-ID: <ebe812b8-0288-4829-a646-7143e205226c@gmail.com>
Date: Wed, 30 Dec 2026 15:30:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] xen/riscv: fix IMSIC identity counts taken from
 the DT
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1798539673.git.oleksii.kurochko@gmail.com>
 <1798633127.8631fc262581453bbf619ec5b2062170.1a2c6e37ecb0008dff@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798633127.8631fc262581453bbf619ec5b2062170.1a2c6e37ecb0008dff@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1798641028-51CC3CFC-28324F86/0/0
X-purgate-type: clean
X-purgate-size: 721
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/26 1:18 PM, Baptiste Le Duc wrote:
> Hi Oleksii,
> 
> Thanks for the series!
> 
> I'm okay with the fixes, but patch 2 rewrites the check that patch 1 has
> just introduced. I think it would read better the other way around:

And with such order it is introduced part which is just immediately 
removed in the next the patch 2. So more or less the same.

Should I take it as you Nack the original approach and you want only ...

> 
> - Patch 1 introduces imsic_nr_ids_valid(), including the 64 * n - 1 check, and
>    uses it for riscv,num-ids.
> - Patch 2 fixes the number reported to guests, and directly uses
>    imsic_nr_ids_valid() for riscv,num-guest-ids.

... order?

~ Oleksii

