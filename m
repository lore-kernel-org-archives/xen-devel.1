Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4A4606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IOKKvyvC
Received: from list by lists.xenproject.org with outflank-mailman.1518575.1707315 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xax9F-0005hJ-Ke; Tue, 08 Dec 2026 15:30:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518575.1707315; Tue, 08 Dec 2026 15:30:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xax9F-0005hC-Hy; Tue, 08 Dec 2026 15:30:33 +0000
Received: by outflank-mailman (input) for mailman id 1518575;
 Tue, 08 Dec 2026 15:30:32 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xax9E-0005h6-Bz
 for xen-devel@lists.xen.org; Tue, 08 Dec 2026 15:30:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xax9D-00EHtl-Km
 for xen-devel@lists.xen.org; Tue, 08 Dec 2026 16:30:31 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b182297-e002-0a2a0a5209dd-0a2a4508b5c6-2
 for <xen-devel@lists.xen.org>; Tue, 08 Dec 2026 16:30:31 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b182297-f659-0a2a45080019-d155802bf196-3
 for <xen-devel@lists.xen.org>; Tue, 08 Dec 2026 16:30:31 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so48068525e9.3
 for <xen-devel@lists.xen.org>; Tue, 08 Dec 2026 07:30:31 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07e5347esm33602185e9.3.2026.12.08.07.30.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 07:30:30 -0800 (PST)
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
        d=suse.com; s=google; t=1796743831; x=1797348631; darn=lists.xen.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6nnVEw9UUYAwF4f9j8iR0nx9SfiUAoMOAoodr8Ttfc=;
        b=IOKKvyvCCO+tuTCbkImB9uZVmvsg5jrJsMKz4cLaxIzugj8VJcn4Mb6DyA48dCVKem
         QUXnntmUbkSBU1+3gpN6U5iVxpTQ+pO/3cobN2+/fI8YbrXFMOjr0YNuBowenqhofqi4
         92adGIwJ+yFFknW2voY85fqjjNT+/Lq0/Wrhi/SUPTxnnATOxdokfodG2SCJRI3LX9XQ
         ibfhWKyzqunC1RcyoHikxKuJN8PmgQ5dYh1ZQiOVyIErVJmJYM/fFx3Sznx9uEFGP6c8
         TcYijtwBaORzzKDkoff/FD5YRodrvqhKhcOXQ0GuibF2ZOPoz8F1PmVV2NK9saxkMVqo
         kNvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743831; x=1797348631;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6nnVEw9UUYAwF4f9j8iR0nx9SfiUAoMOAoodr8Ttfc=;
        b=OKu9Y1/7HUiwBm1ZbUOPs64ZU/ZdxQzkKBhRjYJ0b3PU5+98DnfILYAjbQfyimIzKM
         eNAyK3C9BFpX9BmPg/NSUaouH/m3GEoDB21dIFC6OOEh9oK3MDI8tmFmvP1UxWSjRZpq
         kSIvuO4iYtbgePzVeiAwFIiSZlI83DHnKuY/Zry7FWvIlrZFKGdvX5I5UlTOnPXZYjMl
         YlbZdNyLItjpjZh1mnOhPegXyykyJuRh0vubVuCckcQ3zw3+oTzJMBdfgqaDRmWmC+4a
         8RzBExseAfF0UFggIDSBUJOToJ/OMFzMXufAqJTXFpjVLW9aeB9dhAJftvUAR72xU9gs
         AdVg==
X-Forwarded-Encrypted: i=1; AL+hErE05UObxMVq5HVn/VcpnwsgisK7mesCAZr9Q1wvEeG7pzl5Bqama8opcmyEQ2bVIp2fVsJ9UkXJ62Y=@lists.xen.org
X-Gm-Message-State: APuU4Z+kCIpyBahlN8fjJ4Wy5BjH+h9US7GhdFPifpL2GhltG4XjhE3j
	tgfs/YLJGES1yABKy5SbjODngmnPv9f+tsL8wxLU2uI6fTuw5R5Gx3uNuu1S6OGPBA==
X-Gm-Gg: AZFdTZdDLs63U2a2y1fk+PCB7wo5rsUrQP9pr2vXXhqH4orGSd2QLQiiAT+YINcYUU1
	xVoGAKbzQPZ4WjDLltOTC3dFLcLfLCVFXOqJ2A7UJZyabOZvBGZo4kWM+mhmpNR25zZymooMbP1
	dRxC/2QlzE0NC3dy/CZXBMBdm69nub0jhLlcdPUtbo5jtp39bjQnZvs37Hn83D5hGceAHURedrD
	i7OyyYcSBYF1eArWAbFu8j6w2+oBfeZkG+9gRvx7GgGM6DzxSREVBkTEi/PUBLLO3S2zeyKNEvv
	49EBDSaKgN+KcOUFo7yTxmv3DyvAmBs/uhfGaCKapE4wOQ5o+wVZBm0F0XZO9keBMgrKasExQYl
	Bs0pkqkgjNVvw1+GjjRjqWylIdbA1yzD0fWuSUcGNzzYNxQl9Iy1zIelSbc0BgzZOUFlBN/qRTa
	sWRXYaCOoPfwC5EABqbEYK+kKP5rB6cV7eYH8vl2HQNJDuwZizepyY3hOn5W4ajiuI9M3ypUfg/
	5bfLgNZjhsuBNmOev5Tth6+350nNHv/5T3Eb+SmZACKaI538sWubwB0ShlEkccsrXgB0vsfd1BX
	K23Zp96yDkXoJy7XyZ5g7R3GeVYlFhcsyHW0Q2+XLO8TKvhT3PNGiQQLFUc79D8F4GtpNSsRb7Y
	xp3Q+aC4xcBMYUibY
X-Received: by 2002:a05:600c:b8d:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bbeb8b8b6bmr285119685e9.21.1796743830974;
        Tue, 08 Dec 2026 07:30:30 -0800 (PST)
Message-ID: <81ac94aa-dd40-4aef-82f1-b6777172f24a@suse.com>
Date: Tue, 8 Dec 2026 16:30:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: guest clock drift with viridian and hap=1
To: Teddy Astie <teddy.astie@vates.tech>,
 James Dingwall <james-xen@dingwall.me.uk>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 xen-devel@lists.xen.org
References: <axfa5Pag_BRrTiMq@dingwall.me.uk>
 <1796728459.8631fc262581453bbf619ec5b2062170.1a2555c8fc8000ad91@vates.tech>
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
In-Reply-To: <1796728459.8631fc262581453bbf619ec5b2062170.1a2555c8fc8000ad91@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1796743831-CCD7087B-D49C0E60/0/0
X-purgate-type: clean
X-purgate-size: 1149
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 12:14, Teddy Astie wrote:
> Le 08/12/2026 à 11:27, James Dingwall a écrit :
>> @@ -1063,6 +1064,14 @@ void domain_pause(struct domain *d);
>>   void domain_pause_nosync(struct domain *d);
>>   void domain_unpause(struct domain *d);
>>   
>> +/*
>> + * Synchronously stop vCPUs without architecture pause/unpause notifications.
>> + * For temporary internal quiescing only, not suspend or save/restore.
>> + * Each domain_pause_noarch() must be paired with domain_unpause_noarch().
>> + */
>> +void domain_pause_noarch(struct domain *d);
>> +void domain_unpause_noarch(struct domain *d);
>> +
>>   int domain_pause_by_systemcontroller(struct domain *d);
>>   int domain_pause_by_systemcontroller_nosync(struct domain *d);
>>   int domain_unpause_by_systemcontroller(struct domain *d);
> 
> I think that only works as we only have viridian logic in 
> arch_domain_pause(), but I'm not sure this is a acceptable solution in 
> case we add something else to that list.

Indeed, we may need a domain_{,un}pause_ext() taking a flags argument, where
the suppression of freeze/thaw would be one of the flags.

Jan

