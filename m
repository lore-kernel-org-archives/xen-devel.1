Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD26F606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KO8rJPvt
Received: from list by lists.xenproject.org with outflank-mailman.1509470.1702092 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYeqy-0000gC-3E; Wed, 02 Dec 2026 07:34:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509470.1702092; Wed, 02 Dec 2026 07:34:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYeqx-0000g5-Vs; Wed, 02 Dec 2026 07:34:11 +0000
Received: by outflank-mailman (input) for mailman id 1509470;
 Wed, 02 Dec 2026 07:34:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYeqw-0000fv-HP
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:34:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYeqv-0095bd-PW
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:34:09 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fc9e9-bab6-0a2a0a5309dd-0a2a4503afc4-24
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:34:09 +0100
Received: from [209.85.128.52] (helo=mail-wm1-f52.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fc9f1-fae8-0a2a45030019-d1558034a4bc-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:34:09 +0100
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb55cda775so76537645e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 23:34:09 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1203378315e9.10.2026.12.01.23.34.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 23:34:08 -0800 (PST)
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
        d=suse.com; s=google; t=1796196849; x=1796801649; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FGxvZlt77rTvPeDtJmdZQheELZGtLBdqgIoyKYpuAgI=;
        b=KO8rJPvtVnWCTOm2r7QvOEqApWAPttJdJvkRghkosoqVli3s7V0ikBZS+mBg63Svzq
         KZwObua1Tb6Kffvug6M4LMs0/2mW4bMgHGb9Y00DQK+2mtJAvTeYYFP03HS1ycpn+Pol
         MFuV04gsTyEfz9XOchWHFIhRYk9RMQx0ez15c7RDmGe04UKpClTp8eHYC/GNS1cJDXgY
         9NH9KeVOXfj3ZZcz5rnMjVC+2ihGMzhsKxMFhEEf8TVI7Qth5llLtjexlGZc4byxxCqq
         hs9SsjhoTx/hXR/IQzzUuOKFfvFDI5Z570Xa95Xe/9/NvU5kCjkUIqwhfVS3b1oRqQ1S
         qyYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196849; x=1796801649;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGxvZlt77rTvPeDtJmdZQheELZGtLBdqgIoyKYpuAgI=;
        b=dhG8vyy9yiH14FFg2mtwdtxIvsDgJ+7Vmg6CXA4DRv+dsX82oFv8EgVeu8Jmigb/Rk
         lm0fusu/EVu02ER7Pm6uaUChYE+D3P+lCQo7L9GUUOd0hsE2d1kdIhw55SLC0PZ9S+7N
         MnGDL8t9yCUZiiPOjUrS6+SktsPeJQih06mhiABA9SL1SXe2alNybL5V0sI14T3j/iZC
         uBQAC0nZunrbnLLnEtoZJ0g0Er8S9XmoVmQWoTcMNzrevQsZW1MJ3RgxpaMzcnneH7q5
         4BoBYfHYLzwNtPPvRhnraUCNgfY0+UCtR+J58o8MFz4uZunjuWo8q1Qef+S/5Cw7iVU9
         I7Eg==
X-Gm-Message-State: APuU4Z/4kvtwRxfu1AMCZ3aveOlxwxMoUMjZZCL0fRl26jjUZPzwgH3+
	TmpclcwxsZeNtEg3kM6LEQlUtT4S3bLQVHfBi5xFFrghWAau+hPdEMNdjg6EWPC/mw==
X-Gm-Gg: AZFdTZfEMV3dPKqUPBU+Vy7ogB4uKZ2YQNdBuU0nn+Xf4Fwxgio3C8e5yl6/RGxcYvP
	7+4nI9PtyKNIZOWDtc1AEQaiIsNO/tjhbaQJXGj5L0T4d1FbCsMptHMatRFrTB+JcNbe+rsyR++
	THEf1ZdOJ2pB6y8dNr+Di4GvWbKPNb/bCHr4zclzlS1QpAZeVOXK+kx9vbZFUH6R3EFzyOgnVa6
	iuaVr9lZeCClF3jk7JkmHgxmvE3znvyZcOLqrxwHGo571aIejOHeDNIIAYYMgieIF1RFpYFLXfU
	72nZReYXGsDqx11JSW6H5f40gj28x2u3hxA5vf43uOCOqUH+T/sFgaPNc1oigA3xISh88Y5ONr7
	tYF8LIDU4pGRe8wWCKamFRzi+AuTjwXY/4zVnUvaLuPXfSD/JzJuwoHVD7btmUBtITz3OkIBiST
	7rYgAQKrwoOuQpz6g7ZbUYG2TrwEkByKClRTMoz4LXynsa6ZIdlHQZt9eqy2qzwNgEvFxxes+EP
	YM/mepOlb3335GUor2dwUVfZzJZCs1TUR218lGD/fmbV7APYsKMVlQxvf6qflv32D0Ipa6geaKN
	Y9qfQQ3tqLXL/noesql2Yqgp0D3n/r2D5wPwgvbHMCvwWR8MK6aenG3/+ApNUlgpIqVV9BghmDe
	4oEfjWe87EUH1tiw=
X-Received: by 2002:a05:600c:6749:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bb8881099cmr740642285e9.12.1796196849094;
        Tue, 01 Dec 2026 23:34:09 -0800 (PST)
Message-ID: <13f2051a-f8df-44a6-8509-9f6568073950@suse.com>
Date: Wed, 2 Dec 2026 08:34:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/13] make better use of domain_vcpu()
To: Stephen Cheng <stephen.cheng@citrix.com>
Cc: xen-devel@lists.xenproject.org, Andrew Cooper
 <andrew.cooper3@citrix.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Tamas K Lengyel <tamas@tklengyel.com>
References: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com>
 <20261202063237.177336-1-stephen.cheng@citrix.com>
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
In-Reply-To: <20261202063237.177336-1-stephen.cheng@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1796196849-6DCD34E9-6423661D/0/0
X-purgate-type: clean
X-purgate-size: 1626
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 07:32, Stephen Cheng wrote:
> On 26/11/2026 12:48, Jan Beulich wrote:
>> I.e. reduce the number of instances where we access d->vcpu[] directly.
>> The series doesn't cover all cases, just a fair part. I think there are
>> no inter-dependencies between the individual patches.
>>
>> [...]
>> 04: domctl: use domain_vcpu() in XEN_DOMCTL_{g,s}etvcpucontext handling
>> 05: vm-event: use domain_vcpu() in domctl handling
>> 06: numa: use domain_vcpu() in domain_to_node()
>> 07: x86/time: use domain_vcpu() in tsc_set_info()
>> 08: x86/paging: use domain_vcpu() in paging_domctl()
>> 09: x86/dm: use domain_vcpu()
>> 10: x86/HVM/MTRR: use domain_vcpu()
>> 11: x86/HVM: introduce hvm_load_vcpu_instance()
>> 12: x86/vPMU: use domain_vcpu()
>> 13: x86/domctl: use domain_vcpu() to handle various sub-ops
> 
> One small thing: 11 does not apply without 10, since its mtrr.c hunk
> is on top of 10's change to hvm_load_mtrr_msr(). Maybe 10 could leave
> that function alone, as 11 rewrites it anyway.

Right, I did notice the double change to the function, but I wasn't
bothered enough to do something about it. If anything, patches 10 and
11 should be swapped, such that the description of what is now 10
wouldn't be inaccurate (as to leaving one case unaddressed). I'm not
sure though whether that would be worthwhile the effort.

> I checked 04-10, 12 and 13 against the old code. In each of them the
> new domain_vcpu() check covers the cases the old open-coded check did.
> 
> For patches 04-10, 12 and 13:
> Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>

Thanks.

Jan

