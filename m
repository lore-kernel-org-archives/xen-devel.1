Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD215606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dRBvfT3E
Received: from list by lists.xenproject.org with outflank-mailman.1519287.1707696 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFeK-0006qN-O0; Wed, 09 Dec 2026 11:15:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519287.1707696; Wed, 09 Dec 2026 11:15:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFeK-0006qG-LG; Wed, 09 Dec 2026 11:15:52 +0000
Received: by outflank-mailman (input) for mailman id 1519287;
 Wed, 09 Dec 2026 11:15:51 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbFeJ-0006qA-D5
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:15:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbFeI-00GsFB-Pe
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 12:15:50 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b193863-2eae-0a2a0a5409dd-0a2a45058b10-8
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:15:50 +0100
Received: from [209.85.128.52] (helo=mail-wm1-f52.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b193866-4cb1-0a2a45050019-d1558034c53e-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:15:50 +0100
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so7120865e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 03:15:50 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11c83ca8sm28453855e9.1.2026.12.09.03.15.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 03:15:49 -0800 (PST)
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
        d=suse.com; s=google; t=1796814950; x=1797419750; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i71izBYJw5OjoojSHVssWDwCOylwX5Y0jTAE8fwGaS4=;
        b=dRBvfT3EUsvIBrnl26qEV1788Jn5jx2b4RZ29L2XxU0fnx9djuxC5RYYWpmbF0d/Yr
         23lsMzPXhvNBjjNzA7hLjtvcNVRoJnL+5Tz5gIL6sfKz4ieAO5ptZ1lC3ODjWqeODsUm
         zo1o3bxPPL7bcN4UcKJd9LjFjTVz/Vm5JGaaANOi5K+6r8O6orZNkjOfYADWPcVcQfM1
         NGG1FB3lBXtN3/6xfsMLLW0mmOIBiPFhEhU9JqAHGGjnLZDq8fNZ4ZiWB6xXQQxqI8FL
         iOBSrER4nQbIoM/gr5A0N1AldL0BkyLScOjfDB4Yzq1HVbLXBI7D3ueF17MXblEXcX+c
         doeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814950; x=1797419750;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i71izBYJw5OjoojSHVssWDwCOylwX5Y0jTAE8fwGaS4=;
        b=1fg1fJxaKX7T5DIDUUFon7ymbKS/h7IbnpuWi9cF0yUudDrX9NpEv6II5zavJwTVVV
         BPLNq1bMSq169ZPOkta4t23Nm4Rf+KQoTqGMw5xHc3i69oprMwDkKM46rTPzlEWQgZ6G
         qMfsa+x5VSp6HsyrjEjsF0MmZsIUTAeqr3+kVhy3YPShW15wEIIJ3FH3Co3GhnE+u9uI
         AivBdKAn2y1jkNQWIl2WfjohAIZYWWlHqN2cMkXOlMtbckvLSv0BkmJ8ikVV7QQCO/SL
         5DUGQS7FPdsrMniUqOJxANE8vA/FlA8KYfmMw2jBCdH3sZhK7StWMsW7l1AAkpNRfcxq
         bM8A==
X-Forwarded-Encrypted: i=1; AL+hErFAU3rfx4HAOZ/wTKJN2dqJEY++kaoty+khgDAOwZV0276KR2i1lzIM4VpbZ+2e4VSCOjsgtBSvWl0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z829bUE8/XYJ5P37zQ2RrLyoDOlTLkRY/X/SANUEKee4po6Hvm+
	y9NCBh6anHT6qbSsnuS1ulfR+0CUh9lJ1IOm8Z6uYKLc+gHgy3Xth4j0ExWSAITMUw==
X-Gm-Gg: AZFdTZeK1dfi9nUKY11E0+kx/h/3i7MzXC3e/hJFNlWqnA3rNZGhV/rVmXXnYBgXIBh
	LNKFfCKwpPgUC/83rG+dIlwlGRPy4JZjiPCDIgY2dro5cIwFJJ9Y/YaLz76vh1Ia/e+wz7P6fXp
	DujEJ2r3wlcCrkaQiB0Le6y/KsH5zBzqZJUqMXAkj7XTR6VsyPLnzMyvqdWqJL5S78gs0AKdUzl
	wQXPOF1gKOGqt8ho32IuvbLqEylPpaagWnC0WarQ7Rp6mVzqQv/9Ucw39g0OblANLmvlisLbG/1
	kmtJH6M1w/WbkHKrC3AYFjw+TZZ1955wgKoDVnX4v2WhJaJGUefuzFFTkxOQf+pJYGYj+euMokT
	e51DpipnpvY/4ABCoaOAqZFNeE2+/+QJsMxs443M8Ej2Gk8H4aLMkDm8ZZpDUHcnEqQBaGwG+QP
	Bm4KWtGiZWaXGgA7Z1WVqBB6EoLbic6HjWkFjAdTDVN51nW2h/RwH+soRoZ+nOmVqVyYptFSuuV
	LiExVrkjaL+DNAfsmRpXdqSexHrCesapshnnSbmevV94LOgVFURLDD/j5Wnj7cvn7FdtErSNGem
	3RqaOSK1AEzHdrQrjenmiU9UY/q242gQkSHOdjLuD6i8gqqQd1GmDoB8sABx70Zix9HQitDaKUS
	I3Gaa+FAQkx9swqFu
X-Received: by 2002:a05:600c:674f:b0:4a1:dda8:eb73 with SMTP id 5b1f17b1804b1-4bc0ed53296mr45546255e9.27.1796814950154;
        Wed, 09 Dec 2026 03:15:50 -0800 (PST)
Message-ID: <4e93d283-2024-4d9a-96a5-833939553e3c@suse.com>
Date: Wed, 9 Dec 2026 12:15:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/EFI: don't let the EDD disk counter wrap
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: "andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
 "roger@xenproject.org" <roger@xenproject.org>,
 "marmarek@invisiblethingslab.com" <marmarek@invisiblethingslab.com>,
 "dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>,
 "teddy.astie@vates.tech" <teddy.astie@vates.tech>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <MA0PR01MB92174E07C8BDF0A035AB3AF1FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <83b69959-45c5-4d1e-b234-d1503ecae152@suse.com>
 <MA0PR01MB9217C11A95B6ACBF29F9144AFD552@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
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
In-Reply-To: <MA0PR01MB9217C11A95B6ACBF29F9144AFD552@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1796814950-F7ABF2A1-24FFC028/0/0
X-purgate-type: clean
X-purgate-size: 725
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.2026 12:12, Anandu Padinhare wrote:
> On 08.12.2026 16:23, Jan Beulich wrote:
>> min_t() is only marginally better than an open-coded cast. An approach I
>> commonly use in such a situation is
>>
>>     boot_edd_info_nr = min(nr, EDD_INFO_MAX + 0U);
>>
>> Alternatively we could change EDD_INFO_MAX to
>>
>> #define EDD_INFO_MAX _AC(6, U)
>>
>> The former adjustment I'd be happy to make while committing; for the latter
>> I'd prefer a v3.
> 
> Thanks!  Please go ahead with the min() change while committing.  I
> built it with gcc and clang without warnings, and the generated code is
> the same as with min_t().

Okay, yet you realize that a maintainer ack is going to be needed first?

Jan

