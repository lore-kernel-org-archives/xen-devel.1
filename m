Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2918B606A33B
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bBFCnBLp
Received: from list by lists.xenproject.org with outflank-mailman.1507438.1700434 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXwwL-0006Z5-G1; Mon, 30 Nov 2026 08:40:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507438.1700434; Mon, 30 Nov 2026 08:40:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXwwL-0006Yy-D3; Mon, 30 Nov 2026 08:40:49 +0000
Received: by outflank-mailman (input) for mailman id 1507438;
 Mon, 30 Nov 2026 08:40:47 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xXwwJ-0006Ys-RD
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 08:40:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXwwI-003PfU-VZ
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:40:46 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d3680-bab6-0a2a0a5309dd-0a2a450a968e-48
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:40:46 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d368e-f2d2-0a2a450a0019-d155dd2bd959-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:40:46 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so5858477f8f.3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 00:40:46 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm69195659f8f.59.2026.11.30.00.40.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:40:41 -0800 (PST)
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
        d=suse.com; s=google; t=1796028046; x=1796632846; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VtFyPryp1qYq8DhGwyzsmTf1XddRlu6e54Ss9WJo0kU=;
        b=bBFCnBLpieCrUndxjf26kerJyWQMlPtLG/CjdQ0ldh0/ABBpmlkhVeWvuhDy73FFOk
         Mzw56klw7MQOY5LhusDCI+n+r7Ge+Oe4Z63VpPWSDUVRQkaLjAGDmScsUa47yfC45xUa
         6gWHRj5T5082YnpSrRntUB6jkdXk0fFHcHgG0NMCVR5eI7gInuZ4h+gzkJGeJYOUWi/v
         hAcCBVsIhTvSpdy0cFymOTC9YRYKHyAtnUccsxy51LhgB8L3rvhuoSqM5BGmF3IXQHK6
         N4rP0zkqwF2gOy/KE1iPv1RaTuaThL+1aHrVxz3YHpvR6KP44RE49MFuOzwElSrTUcLc
         hA7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028046; x=1796632846;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VtFyPryp1qYq8DhGwyzsmTf1XddRlu6e54Ss9WJo0kU=;
        b=cTW+xn215KPnk75z/vN0xmtrK4BWamNk03S6fJMHWAuXeHU0wz2sO5zaQQIpdbgGnN
         dMZHCJxssReNQMpQET3ehu483NclJafOY5fxxml4SAKLxHtQboXF/D3Cxjzm+W9sy1FL
         1FathU4OTUpF8Ly9ONTds79Fh34vEt5E5e03/SV2oOI86KeWjrtK+tQcXEPijihpD2sG
         qGssRDKPsa05UIjsdA5sqrCgREe4r6bUwSATSJ+/O/n3pY5f9BgKdMzXkf4mnyjrSXv4
         PmtyOVQvHjneSa1+QDq3hYycO3hl83QcZZMhYNJ8yX86GHXF/FekM9WV5cd12Txr193Z
         zw3Q==
X-Gm-Message-State: APuU4Z93h7hTG4fYLou7E5rZ4DR7yzFhgp+3+tZ7vVZmzStICrdQ3HPV
	ideKuSmJVNzY0XzKjpSN+aXAmGN6R3sGaagiLOF5U9fqjlB4zI5h45ZOj/0BdrzRkQ==
X-Gm-Gg: AZFdTZcMyIXHrLswnt6sR+dv6hRpJrtRRXX+k+h9LfT51DRPZ/+ZecnYWSIfEeiMPOn
	MCYg/HG8E+MsWGUTUr640XLID9o2Ow+m6NmkKa8XHGVrEsK6jwUjVpulUjWwQJROtO81rRru5+I
	JoecDOXuyfML66nRfZ7qAX/mAOnKw1/UQLkRM2C/vNiu0OXxyjRyw3vKg4r2ERod8ruSwZH2REw
	ZbUF1bx21wbuX9zUd1erDAY4yMJCz11dDV7Qy12W+T+ca7f4eS0uQyEICNn/GMyCgw05Cmqmd9o
	ms0PZflk/EP8V+RieOpQRz6aFuq5CE74D6KepRoI1UjYWCpISJHa4kneWm1mkGh1S9P88APNGBC
	MSIXslJj6m5VBR/bZeNY+j8QEwsLgfbxKaQxZNbNie/xo8fVPELkYHVxXd9eFlZC4KofgjUsKo0
	eYfQb48TMDwc0bV7hf6wAar7fGnpXvPVZuCkd0RsaYYGDTSBHJLeIiGb67cbwrZSneuTrU59G91
	0TBsyPculp6xAkIJmyuxVnaz0d7QqFmzDr4giNaQJWsoY2GdJVsLZVjmYUy9pB4p+bF1A07Rs9o
	TieTIqnbyEZV7+3czavLrQauFUy8t2zFyeFLCwSXNhJsOLcxWPiJc8mAeXCnGdQ6XHObhKNQZ9K
	eNFjVszdilmxYSTVtAB8+JsSssQRGOiVbkAgWRho+
X-Received: by 2002:a5d:5c89:0:b0:4b8:6c3e:95e9 with SMTP id ffacd0b85a97d-4b86c3e97a1mr35849901f8f.28.1796028042153;
        Mon, 30 Nov 2026 00:40:42 -0800 (PST)
Message-ID: <25ebb992-8372-4ddb-85f5-4fc66125302b@suse.com>
Date: Mon, 30 Nov 2026 09:40:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 05/42] xen/riscv: build the target hart index via
 aplic_hart_index()
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org,
 Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <c190e50262ea2b4987bc66c1ed324ac6bb9c03ef.1794562488.git.oleksii.kurochko@gmail.com>
 <1795795227.8631fc262581453bbf619ec5b2062170.1a21dbc95100004767@vates.tech>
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
In-Reply-To: <1795795227.8631fc262581453bbf619ec5b2062170.1a21dbc95100004767@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1796028046-51AC4CFC-8425151D/0/0
X-purgate-type: clean
X-purgate-size: 1469
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27.11.2026 17:00, Baptiste Le Duc wrote:
>> [ ... 129 lines skipped ... ]
>> +static unsigned long aplic_hart_index(unsigned int cpu)
>> +{
>> +    const struct imsic_config *imsic = imsic_get_config();
>> +    const struct imsic_msi *msi = &imsic->msi[cpu];
>> +    /* Low Hart Index Shift */
>> +    unsigned int lhxs = imsic->guest_index_bits;
>> +    /* Low Hart Index Width */
>> +    unsigned int lhxw = imsic->hart_index_bits;
>> +    /* High Hart Index Width */
>> +    unsigned int hhxw = imsic->group_index_bits;
>> +    /* High Hart Index Shift */
>> +    unsigned int hhxs =
>> +        imsic->group_index_shift - APLIC_xMSICFGADDR_PPN_SHIFT * 2;
>> +    /*
>> +     * msi->base_addr is the base of the MMIO regset this CPU's interrupt
>> +     * files live in, and one regset can cover several harts; msi->offset
>> +     * selects this CPU's block inside it. The hart index bits are part of
> Very small nit: too keep being consistant with above wording and with
> the spec, it should be better to use "The Hart Index bits are...." to
> not confuse with "h" again...
> 
> I think it doesn't need an extra version. Jan, if you acked this patch,
> could you please do it while commiting?

Sure, I can make that adjustment; it's not quite clear to me though where
the possible confusion lies. Oleksii, thoughts?

> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

Acked-by: Jan Beulich <jbeulich@suse.com>

Jan

