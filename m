Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7739606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WFRCaenQ
Received: from list by lists.xenproject.org with outflank-mailman.1511831.1704200 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2Hb-0003C4-6I; Thu, 03 Dec 2026 08:35:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511831.1704200; Thu, 03 Dec 2026 08:35:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2Hb-0003Bx-2d; Thu, 03 Dec 2026 08:35:15 +0000
Received: by outflank-mailman (input) for mailman id 1511831;
 Thu, 03 Dec 2026 08:35:14 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ2Ha-0003Br-Ki
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:35:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ2Ha-0010F8-0Q
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:35:14 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1129bb-8faa-0a2a0a5109dd-0a2a450c9242-18
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:35:13 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1129c1-f479-0a2a450c0019-d1558030b0ba-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:35:13 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso98821505e9.2
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:35:13 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff50723sm85530335e9.0.2026.12.03.00.35.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 00:35:12 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796286913; x=1796891713; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xw0+OCEwjd1qp6UrhwHXOFzIKxt/HhXwbNTs+MjcCLE=;
        b=WFRCaenQhluj8vdl4D2VandUG3tnM27x+j5UlUdk5xpqCW+IjDUAFK/AXRR0wPVnCU
         BLnXE2iKAe5wigcBSwDS4mR/ZNc5YPXqntbsJ6BoHsNbLVIBHK6Wv1625ktZr28PEuHb
         smsUM7xa43QZg0hnvY9Wie6wWZBb7auX25TDP/Lhcs2q9Q2rJ0DPpX/k2NNe8FGmEcXM
         01Y/TsKMMX/RpKKdSmpEhsEBWR0MLt5q6UNaXZ+XD9Gmz9ylYzqucZQSQISN3V2ryj33
         IglYa1Lcw8XA2eLVwGyQTGQWcz7ZaMO/2iMGpsfSt9FIoIHrOGt2FkQBVBRMexp4umJf
         fRtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286913; x=1796891713;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xw0+OCEwjd1qp6UrhwHXOFzIKxt/HhXwbNTs+MjcCLE=;
        b=Bl4LSWn65OpCSg2yXakAbkkVXN1ZfhxKKHhRflus+ThGdJFaxL15pHG21a4fPlOwqZ
         IxZMjy4Yoovfb6eDnoNGqNtGRvJ3WSFRywFOBe2NvKx9DwiN/sTCq6sXkSwFvW9XYnhx
         X0x36bU1E/J6C/HgjUhkO0qYCXIQ//VQt2BGcbqSWUgCRpcV9hSW9/MRU6OtzcOeawBp
         BZdI39fBY+Z2B9npDlpLp3i33zj1oSlue9zwZyBc7BzlFjZIYger92wp6yLVcJbV5HFt
         kcBPWHj3X+OOnoNxIcllpF2ZJi6ifYUNRAj5xXjsMnNzZpv62UNnWlAiaENUuKMiQ6cL
         kx9g==
X-Forwarded-Encrypted: i=1; AL+hErF4/L7cQkdq+qBbs3w4QCK7GzQXOLw0cKnpUvizJ6UENh2NAxqh9+3HsKALPu6uaSR8At8g5wWLYYg=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8Au07+yhYt1YQ3M0jD3USBo0Ls5V2pLrHH2l5UmdMjSMKvPaxr
	RVOJ4fmqi8NCvo7K7atBWGfQPuRDHuK3nCDsICzceXUNmydvraGFDXUZ/K8uGUildQ==
X-Gm-Gg: AZFdTZctbVUI+ukvUys0RN2XVwfc8S3WG8G4G2141sZiMS0jFKwffgM+oKPal+KLGeC
	dyglyMfSykWHkIU1B3WRDwJIg0UNeH0YKoTMlqkf0iijv8T0yosatsUK5A1P8xdHaukyb8roFA2
	QOavRZJ3RLkSb+9EmbIAALUwoMEo20tlpw1zDwR6zOOF1CBXnoZcvwOIsjKNGU5wPjNKPtmMVsj
	JPcoCpkEUp5KQDYu4/k0JxNDg/HJLoMNWLP5D7S6ha0ZP3lfM+j7kttvRka/DLxTXDnhYDSNpJj
	2P1pTf1j1qgNYXeoYIfOfBrwX0zoHTSLtJGfvp2nujxqn+SRBRJmf7nAgqOohBXbioxZRiXbVdL
	9OKsYw1eUx0QlLRfI3Mhb10DRJCZZYnHLvlI+vxapZm5bOriJEJvdW/1adA1+IDl/N3Jvyj/927
	yZMWXMEqOLDeA28mxyHuTVMif81A12zCYvZ3bZXB30sBdas4XJ4icuuWtiZQqLD3d0p2sq5CDpB
	p9WxBsuKAf/8WUYY7pELyej5EhxEKtn9kLnrGm63Q28ZkuQ4vo9cr3bOBnHZ5OuFHYVm8MrUXSp
	89Z2qw3gQF0XaxyoVpZSOOcxI7G45CUGJm2S2MmUhVYPRrBxV4pkzNthsVivN3JCI6E5TcC/VII
	JV55sRjGOD9SoTHg=
X-Received: by 2002:a05:600c:828e:b0:4a1:e6a9:4086 with SMTP id 5b1f17b1804b1-4bb88785a99mr796005445e9.0.1796286913206;
        Thu, 03 Dec 2026 00:35:13 -0800 (PST)
Message-ID: <abbc464a-475f-4eca-b5e7-88284aff5c3d@suse.com>
Date: Thu, 3 Dec 2026 09:35:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/shim: Make PV_SHIM depend on CPU_ONLINE_OFFLINE
To: "Orzel, Michal" <michal.orzel@amd.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261203073632.84097-1-michal.orzel@amd.com>
 <0cd6f49c-3c26-4043-9596-006b4bc0a2c3@suse.com>
 <25f9f15d-a006-49a0-b35e-3fcbbdd208ed@amd.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@suse.com>
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
In-Reply-To: <25f9f15d-a006-49a0-b35e-3fcbbdd208ed@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796286913-010C9A5B-2EAF5350/0/0
X-purgate-type: clean
X-purgate-size: 1626
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.2026 09:28, Orzel, Michal wrote:
> On 03-Dec-26 09:09, Jan Beulich wrote:
>> On 03.12.2026 08:36, Michal Orzel wrote:
>>> PV shim calls cpu_up_helper() and cpu_down_helper() from
>>> pv_shim_cpu_{up,down}(). Since commit e8b34da6a098 ("Kconfig: Make cpu
>>> hotplug configurable"), these helpers are only built with
>>> CONFIG_CPU_ONLINE_OFFLINE. With this option disabled and PV_SHIM enabled
>>> the build fails at link time:
>>>
>>>   shim.c:866: undefined reference to `cpu_up_helper'
>>>   shim.c:899: undefined reference to `cpu_down_helper'
>>>
>>> Make PV_SHIM depend on CPU_ONLINE_OFFLINE.
>>>
>>> Fixes: e8b34da6a098 ("Kconfig: Make cpu hotplug configurable")
>>> Signed-off-by: Michal Orzel <michal.orzel@amd.com>
>>
>> I was tempted to give this an ack right away, but then I wondered:
>>
>>> --- a/xen/arch/x86/Kconfig
>>> +++ b/xen/arch/x86/Kconfig
>>> @@ -291,7 +291,7 @@ config PVH_GUEST
>>>  config PV_SHIM
>>>  	def_bool y
>>>  	prompt "PV Shim"
>>> -	depends on PV && XEN_GUEST
>>> +	depends on PV && XEN_GUEST && CPU_ONLINE_OFFLINE
>>
>> Might this not better be a select in this particular case?
> It's up to you. I can do either way because I don't have any preference here.

To a person configuring Xen (for purely-shim, or for with-shim) it may not
be obvious that this extra setting needs enabling manually. Hence why I
think "select" would be better here. (I'm inclined to say that the same may,
perhaps to a lesser degree, also be true for PV and XEN_GUEST.) Let's see if
other x86 maintainers have a different view (without waiting for too long).

Jan

