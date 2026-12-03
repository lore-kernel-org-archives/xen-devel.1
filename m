Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFF0606A33E
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eXsNYch7
Received: from list by lists.xenproject.org with outflank-mailman.1511679.1704073 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1TR-0004Mr-Qz; Thu, 03 Dec 2026 07:43:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511679.1704073; Thu, 03 Dec 2026 07:43:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1TR-0004Mk-Ns; Thu, 03 Dec 2026 07:43:25 +0000
Received: by outflank-mailman (input) for mailman id 1511679;
 Thu, 03 Dec 2026 07:43:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ1TP-0004LT-Ry
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 07:43:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1TP-0032Tg-8L
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:43:23 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b111d97-8faa-0a2a0a5109dd-0a2a4501d9aa-6
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:43:22 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b111d9a-5bcc-0a2a45010019-d155dd30f142-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:43:22 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so9873536f8f.3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 23:43:22 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe005543esm57221065e9.5.2026.12.02.23.43.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 23:43:21 -0800 (PST)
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
        d=suse.com; s=google; t=1796283802; x=1796888602; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eD8N9vhUFNVbJj32OTbwAh84y/5s8okL2wQKu03EhXQ=;
        b=eXsNYch7Q/GSv6iPlXY4jPvpoe9LNn9DL8W4tbnc3H/PC3253pHWviIHYZkXBTZkr5
         gyFT/QWX2BttUWm2Dvf8f+ZoN/vZni9Xm5WNkPNSj+W3o11O59w/aCzOFPoovOpfNxeZ
         WlzCIELFkI0EgNe5jjN3k2i01fiDLvlNJNEZ977jZdTz/zbyesxKxbxKaFSVtDc72ubm
         7goaOK0Dv4M6wDi7U9NljCF7+9E6ooUY9H+dL0imGyLJE93Ld2Butkvzw96usbcPN6w+
         +sQabL0hjrCSuWjzzc9kpXjuxOxeuAt7tW/j8n3RAzb13ISG5tOVb9GsDaeXz4+1ghLd
         8gFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283802; x=1796888602;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eD8N9vhUFNVbJj32OTbwAh84y/5s8okL2wQKu03EhXQ=;
        b=dgxQhzhxfxn7ttA9VaVGA2z/VKgWcByVd/AryWC4YS0i+gTYKm66nEM9uQ7znwkCX5
         Y76avF0cohLz+GxrcKygn1608epOWnb0a7z+cU7UVOsmmd48jG9yjdD0WHlRFH4Bd+t3
         OHzlJF8tvoEfa0L9l3vrSHmhkCTDwyUbtdO+JMNcK6p6F3WvVNPcXCIRLoyzAa813BMa
         sO3uFD8M+Br93fcsZM56oIy1Bl2Ud4f2n98d/z95f3iEz1+jrWrK5nyr/rQ/MAM3RW0w
         2eklRP8CLjady04UyYGhLteSEzNGimT7peEoYaee4AatY3M3CaiAGSH5q6s1Tfhff9Uo
         Qcfw==
X-Forwarded-Encrypted: i=1; AL+hErHg7OoJP5wlwWhIBx6FoINv4y8g3u8ffpQ5vpqWr3TxBzMJVV6WoTxFjIEZ6xqDoZpogcgC2VuW1+0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9bHAxbp0/Et9wCkSvumAKe9gs3khw6vFoJ0ZZBh9ujk63FVUTv
	OgSN4VFu8muM/xkWS2iX2sS2YJSre9k54/D28ky3oJpvKNC25SxZtZ/IO/LRYTh2oA==
X-Gm-Gg: AZFdTZcBRigxTYQ9Y+PnPXaAW3T0meiBbK6iiVu/vjkYyhyRIFqTzzpL6o1odcDkVaN
	c/LuQzbD1h+nK3swmI8zMnaKpBg9TuNR4mhS7kQtPwrOWGu2Ml2B0uuf5R0dJ6aotXqBqKghgw1
	387NRyEjwoBdvvMvF8ZxIwU5orRwJ8f/l+4DoR7hWtHZJiVP6JtZ+xqmPTHx4dXU5zAyD+i4wJl
	BHo7pKRQB3ck2XYEyTOFXfWMXox4TLiVrvhHb6MwfcSIl/QMUS/rAYNtqJpFoyGSijZbWc1KT7T
	uS4XOTlubu6+qnLT2fVb/ZEolAKCh9loXsoQLuGcPae0v5XblxZRtXVB57WYBLJaHPV9Ts1YyZB
	htxUs0lwFqOT8Un1RhF/BwRWM8JE4KH5cw0UPpTQoihsCG8AgL4KG7VQeh8k5Jn6Q+s6pKfEFYn
	lpkmEjpg3Sb5PUdIfkyLppXs3ftxP7pc1l7dXSjNoVo/hhJMONfCiOatxbJ7kvXR+YI1OXNoZrk
	f+mUMc2IPdMzsit8d7tFpV5/fZ84sxvKPMXygVFn92EPN05JXOPA4WvXN1848Ri1JEwd1F1k/b3
	ukl3ysimlpawRO9sGpMXa7/eUNWkyI7vx4bulr1GwokCsPKBOKuNOm+OQNAYyXPLVva9rJVlXAp
	xMGDgOzi4Jn89XCc=
X-Received: by 2002:a05:600c:3555:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bb8881da76mr841339685e9.34.1796283802266;
        Wed, 02 Dec 2026 23:43:22 -0800 (PST)
Message-ID: <2e749ae2-6044-498f-944c-9f40760d26f1@suse.com>
Date: Thu, 3 Dec 2026 08:43:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/14] XSM: pass just SBDF to xsm_{,un}map_domain_irq()
To: "Daniel P. Smith" <dpsmith@apertussolutions.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <f72a1f61-b258-4f7d-b61a-6ba04cb11207@suse.com>
 <0fd69dde-2e96-4710-ad1b-374cd9806b24@apertussolutions.com>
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
In-Reply-To: <0fd69dde-2e96-4710-ad1b-374cd9806b24@apertussolutions.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796283802-4C36A5FD-6929527D/0/0
X-purgate-type: clean
X-purgate-size: 1490
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 20:46, Daniel P. Smith wrote:
> On 8/17/26 4:54 AM, Jan Beulich wrote:
>> That's what Flask needs, and by unifying the hooks flask_map_domain_msi()
>> can then also serve both flask_{,un}map_domain_irq().
>>
>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>> Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>
>> ---
>> How come Arm doesn't use xsm_unmap_domain_irq()?
>>
>> --- a/xen/arch/x86/irq.c
>> +++ b/xen/arch/x86/irq.c
>> @@ -2214,7 +2214,7 @@ int map_domain_pirq(
>>           return 0;
>>       }
>>   
>> -    ret = xsm_map_domain_irq(XSM_HOOK, d, irq, msi);
>> +    ret = xsm_map_domain_irq(XSM_HOOK, d, irq, msi ? &msi->sbdf : NULL);
>>       if ( ret )
>>       {
>>           dprintk(XENLOG_G_ERR, "dom%d: could not permit access to irq %d mapping to pirq %d\n",
>> @@ -2442,7 +2442,7 @@ int unmap_domain_pirq(struct domain *d,
>>        */
>>       if ( !d->is_dying )
>>           ret = xsm_unmap_domain_irq(XSM_HOOK, d, irq,
>> -                                   msi_desc ? msi_desc->dev : NULL);
>> +                                   msi_desc ? &msi_desc->dev->sbdf : NULL);
> 
> I know I acked this, and confirmed that action this morning, but I was 
> thinking about it further would it hurt to make this:
> 
> 
> msi_desc && msi_desc->dev ? &msi_desc->dev->sbdf : NULL);

"hurt" as in what exactly? Yes, we could extend it, but doing so would
effectively add dead code (in [at least] Misra's terms).

Jan

