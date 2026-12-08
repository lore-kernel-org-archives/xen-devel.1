Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7678606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gz45KMRc
Received: from list by lists.xenproject.org with outflank-mailman.1518369.1707141 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauqG-00038N-KP; Tue, 08 Dec 2026 13:02:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518369.1707141; Tue, 08 Dec 2026 13:02:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauqG-00038F-H5; Tue, 08 Dec 2026 13:02:48 +0000
Received: by outflank-mailman (input) for mailman id 1518369;
 Tue, 08 Dec 2026 13:02:47 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xauqE-000389-UD
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 13:02:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xauqE-00DnUS-Ar
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:02:46 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17fff0-bab6-0a2a0a5309dd-0a2a4505b696-18
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:02:46 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17fff6-4cb1-0a2a45050019-d155802ad964-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:02:46 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so29568935e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 05:02:46 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c01020sm66498215e9.15.2026.12.08.05.02.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 05:02:45 -0800 (PST)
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
        d=suse.com; s=google; t=1796734966; x=1797339766; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=znex6zvUcKPn2X4wOs9kp5tWyofJL+8bsIlPyWGsvX0=;
        b=gz45KMRcdCGsF5YBbAxDKH+5jKKGgB2U23tEsxAzWNX9BWwBtqmrBDnIn0+/v23GLt
         ApXnLkGPkkoNy27TLzjpf55Ti/mWAyt9+GVva8Un81kcJItPSUzaACLVuLqbuOUuKPmB
         VQhJQuKxM1WeQRcyZT8YsNWoGM2PKm67cQ6URKyz2EHpcFEIyC2JiC3Pj7IHXqnWf68A
         Ca33Ykbs4MQKnBPg3aN4o3p+eICLDN76sKlMFVhRKN0bey2ill9iyr5rT0e+lgfLiZiw
         X3mDUgZ0Y8QnWaDFyMDoaPS1CFrg15gxtjwVndfsi3SwXtkNAH6Yyd/fnY/ZIsRW5Mjv
         vKuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734966; x=1797339766;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=znex6zvUcKPn2X4wOs9kp5tWyofJL+8bsIlPyWGsvX0=;
        b=yePLlG8l2C8JclNBjffwFPweSuvW7FKx7h3YJm24K76NHthurw187JX6Yv4LzJyVHW
         Uzzv4kUnlnGeBdYu+45cuuFDJT137cVWoWhe9uRnZryL6fEvd//pXrfj6V0vNLQ8OPhG
         k0otSZJDPNDXX3Sspj1DHmRhEbIy+BwVWZfua45kLeUBeMQshTCvDfbvtPMTb+klU8LO
         xV7+Y0PGX/PEJSpf/XdaonjNvNfNCL4H/liPcv99aHkAgUNz21qd/e799L8w2znXvEnw
         67ZSKFSSvRWqjSUt38tLTNX6KXWwRfkKhJGDA3GIMHSYYTThBka9AsvAJlJDdSJydYVR
         rVmA==
X-Forwarded-Encrypted: i=1; AL+hErETcvacF8cqD8bHzPExT8F3AkM65l0YsgZH/heXunzv30gw0tN14V8UrmYXrslBHi4EzUNrguwUzMs=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/cHWsXfyjUdwYz8dxyXePXmJdWJYwIv8IM6SMydHGrtOsvLtEi
	YmOSs5wo1tzbyoSJz7gYBnHZrg5SimxZFits6Yn2AT+DCl6I4JD4MpgIvT7bqX2FJQ==
X-Gm-Gg: AZFdTZc+D5j7wvvIjyu95Sna//MA3XQcAvSi5iW+I7WLQ3MEjMvpcbSM4Hv7rIvJfqg
	lRRhWCNjSCiLhCDqxIyviuXuXNAPhWOM0Vqbo12LsUwRM7YfCcAqQF83RMPQm7ndGjaP6mENGsp
	fCSaJoHPaHuhMoDpKdFEDlEchVVpbq5eNOZQjpcPakVflmrNDLFpP4rcyH4WR5tgULbK+lroeUK
	FQio2KUezBkBkYJuder3/xMWLUFw5XZRWGV934SJCgoLw3Kq0QAMQNPMoP/caT05GqVsfvZ6oAJ
	VAJSwrdjc5NsEcdZjyaxICLpCdncAWWfNg9I0HFvdJhS0phqQ3IWKdaBlNk8o8yMZOn+GO2wxH9
	A2a/tyO9iYfLoTZQnBvBf3/ANTvr3v+IOUU8wixAkrFthX0RMZEI5D9OYWu+ohHpgF8jHH2kIoT
	ARFEKD8uBFvgrH4CD2COh4GRTYc6URY3wRMzKMGweDn1o6CFNdzlnQN6cBF/wBHmtxYDJiyDKYU
	GnwXZu41BQrRE98FX+Mq1uj9Erwp+yn0u275iRo+uJEsRhXX6clHsACtaoqZXi4vsJKyTo5IVbM
	jo/+u5j5fqgdzXAfwdG8xC8epJVcjR97fax/esdK5u9lDpm1T+UNnZaeAdS/ypa8aiBja4nCBQn
	UO8TvITHRaQiiCDk=
X-Received: by 2002:a05:600c:4f0b:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bbeb90f5demr293298255e9.31.1796734965527;
        Tue, 08 Dec 2026 05:02:45 -0800 (PST)
Message-ID: <8ed27e72-8076-41ca-9c90-31710232a67a@suse.com>
Date: Tue, 8 Dec 2026 14:02:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/shutdown: Move out of FRED mode for triple-fault
 reboot
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261208104958.1250888-1-andrew.cooper3@citrix.com>
 <99f33c8c-7da5-4192-8825-c46d023a7a44@suse.com>
 <4b50fd66-f1d3-4574-b3b4-05a22c13c369@citrix.com>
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
In-Reply-To: <4b50fd66-f1d3-4574-b3b4-05a22c13c369@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1796734966-F5CA82A1-25876287/0/0
X-purgate-type: clean
X-purgate-size: 1420
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 13:50, Andrew Cooper wrote:
> On 08/12/2026 12:43 pm, Jan Beulich wrote:
>> On 08.12.2026 11:49, Andrew Cooper wrote:
>>> This is ineffective when FRED is active.  In fact, FRED removes almost all
>>> source of faults other than bad pagetables.
>> Hmm, indeed, but ...
>>
>>> @@ -603,6 +604,8 @@ void machine_restart(unsigned int delay_millisecs)
>>>              *((unsigned short *)__va(0x472)) = reboot_mode;
>>>              break;
>>>          case BOOT_TRIPLE:
>>> +            if ( opt_fred )
>>> +                wrmsrns(MSR_FRED_CONFIG, 0);
>>>              asm volatile ("lidt %0; int3" : : "m" (no_idt));
>>>              reboot_type = BOOT_KBD;
>>>              break;
>> ... can you rely on opt_fred (alone) here? We may get here before its final
>> value was established; it may in particular still be -1.
> 
> That's quite unlikely.  But we could turn it into wrmsr_safe() to cover
> that?
> 
> There's nothing we can use that's perfectly correct here.  Writing
> MSR_FRED_CONFIG is non-atomic with writing opt_fred, and we could take a
> fatal pagefault inbetween.

What's not correct with using "cpu_has_fred && opt_fred > 0"? Before
cpu_has_fred obtains its final value, we won't have enabled FRED, hence
there's no need to clear the MSR. And once it was set to 1, writing the
MSR should be safe even if we have "cpuid=no-fred" on the command line.

Jan

