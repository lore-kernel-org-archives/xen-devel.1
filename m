Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A282606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SUGwHzTK
Received: from list by lists.xenproject.org with outflank-mailman.1508707.1701577 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPs8-0000yU-GB; Tue, 01 Dec 2026 15:34:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508707.1701577; Tue, 01 Dec 2026 15:34:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPs8-0000yN-Da; Tue, 01 Dec 2026 15:34:24 +0000
Received: by outflank-mailman (input) for mailman id 1508707;
 Tue, 01 Dec 2026 15:34:23 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYPs7-0000yH-KC
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:34:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYPs6-009j9O-WB
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:34:23 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0ee8fa-bab6-0a2a0a5309dd-0a2a45079a7e-22
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:34:22 +0100
Received: from [209.85.221.44] (helo=mail-wr1-f44.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0ee8fe-b4ea-0a2a45070019-d155dd2cdcc1-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:34:22 +0100
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso10553286f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 07:34:22 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:fefe:7cae:2734:b624:931a?
 (p200300cab72bfefe7cae2734b624931a.dip0.t-ipconnect.de.
 [2003:ca:b72b:fefe:7cae:2734:b624:931a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b1ebsm71262116f8f.33.2026.12.01.07.34.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 07:34:21 -0800 (PST)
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
        d=suse.com; s=google; t=1796139262; x=1796744062; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bfZ7XLYpXKSYdbq/ckMTntQ4VF7Hj/OCCtia+kBL3k=;
        b=SUGwHzTKXHI+P5+Ga+446SvaTpfub8rr8HYU/YvI3XMtXOKvZCLR7xnppvkEkNQDK8
         zb5NFvFYZXuqPQPJsRaG52g+Wcmy/EQw+MEiRrcDSDJNIr+gsCUhOd7AIps8Dypqp/Kc
         /Oss165fjEP+rrZxIbf4XnmMgtfDRgKPOtbPAeMHT9AHynccXKuLGW21xq7aINDLtzqq
         ueCqk4Sdcz5kLJMZDC6nclAG+E0bgKJMxL2OQZAUs+NIzeRAGSbs8ouc1wo3EkTZce3k
         V92tnldaz8gyAg91LHTeB6c+y07o5KcEslNZ+T/vwSOFiOrdSezi0x4Fm/ickmYKrUPD
         Z11A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139262; x=1796744062;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bfZ7XLYpXKSYdbq/ckMTntQ4VF7Hj/OCCtia+kBL3k=;
        b=FzvkoNDpaB/Ts5kEZUx3G48MWuz4bqVU+uP9ytBzmLFepFxd5L6ENTjre4C+4Ha/GD
         ZvSqDtPo/tpnVP+ZCRe/eot8Ysdc7gHZv0eCKZzURXwAn0yDVp9Uf/0p/rRPem560wfi
         evA2fI4XpvRjndMhc8RWdbe/QAPiRu/+oYYuH12FWmwUtCg7SWVDHfOj9VYExNb1oill
         qCJHWE0yvCvXphdAlUoAeZ9PMMVL6eC96bB+zUeIogShTUqiEmT/QRTaaFaFCWjuAGcT
         maLDsNVPK+NkrEnmi3Yn/dPUSLNXaiyETueMtgG+AWi1ISQMPFtWjeEbpyzkQ6RVxInd
         OzUA==
X-Forwarded-Encrypted: i=1; AL+hErFKSCIDj/Ux2GyhV5O9OZbPvUbyCONy+QJaiIhsRRGAGoy6IivMANP0Il+UsIHQODRwVJ21sc3R0aM=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8O36aDhK+S89B479plAIWI5iQPK3x0btxu1b20VA3X5ORyZRRh
	KR8lcVoLpU5TqR08sset1+EgD64RwOnfJ7H5tzSMcaydfpne8GWzkbEHlaqOIslmug==
X-Gm-Gg: AZFdTZd/VO+S8lW8Xke5GeC5JEn/d2NgN86Pj2XBh+Hdio3x8SF1q2PpA9r/y/LJwPZ
	a7AZYqrf7v029iyYBrVwWjerwqdT1ROHJgyJJxv1udL4tUM9beG/ZUvRw2VfWZenTBuK+qyefyY
	n5joHata0wiKZs8dHrKm1AkJCBVncR8mJcKmd0rrzVbmnoJg4Xigv4CWv4UdLJbe08MKF2TQD/R
	DUnJfqJ6i/KuLEju18UvHptQ5cklswEP6gH03I48H8evUNHhcTWYBLDGgMQT9t2djmMfiwB+NSB
	FxJJdKw86coVr3CRXiE1TejYlsM0OWqiAwDsyomi+UHktmmcEKxuo5o9mfdGg+k5kztouJnTGfF
	xWSbR1Nj9CHZ13OtCS0fftDUwR+ccPiZag0dOi9O7P9F5jF3LI0lxT1g87r/cwMh0AuITtv7ikG
	YkKA1wfpQjk5DhZ8MZb8U2HAYmvh0PC8EWtJmTg2v37T1+DM3Xivr1+A9D+7y5j5W4sJsBtakHj
	BHLqK/ICNsOtB/vUpv9Bi7kEA2J7QeCGV7g3CANMfHt0T18znYHgQWOwuMf9apNAgiW7Zs8g2tW
	X+J8LP/fzk4cLWsy2f3z5mRptavN/8D65zraBQBsPZCj8g68Idghc6GrYXFi+K4HFc98adzKyXT
	QEc5ZFh/OIsoWmSqz0Yrdy77Jai0N5ijLHCD/y5euCLeniv4V9TCvovaFYDurJQ==
X-Received: by 2002:a05:6000:18a6:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4abab5ea3a8mr77082771f8f.4.1796139262240;
        Tue, 01 Dec 2026 07:34:22 -0800 (PST)
Message-ID: <fde8de74-9fe6-4d9f-b984-c9689fc39682@suse.com>
Date: Tue, 1 Dec 2026 16:34:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] symbols: make KSYM_NAME_LEN include the trailing
 NUL
To: Mykola Kvach <Mykola_Kvach@epam.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <cover.1794852738.git.mykola_kvach@epam.com>
 <3faab8b0e9c7d66ce8222fce65a3ab4c7c65a242.1794852738.git.mykola_kvach@epam.com>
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
In-Reply-To: <3faab8b0e9c7d66ce8222fce65a3ab4c7c65a242.1794852738.git.mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796139262-A5EC6AE4-863B58F0/0/0
X-purgate-type: clean
X-purgate-size: 1035
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16.11.2026 20:24, Mykola Kvach wrote:
> write_src() expands compression tokens into a 128-byte buffer. A token
> can contain the type byte and a valid 127-byte symbol name, leaving no
> space for the NUL written by expand_symbol().
> 
> Make KSYM_NAME_LEN include the terminating NUL, following Linux commit
> 9281acea6a36 ("kallsyms: make KSYM_NAME_LEN include space for trailing
> '\0'"). Set it to 128 and adjust the runtime users to keep their buffers
> at 128 bytes.
> 
> write_src() keeps an extra byte for the type, so its buffer grows to
> the required 129 bytes without changing the buffer declaration.
> 
> livepatch.c passes KSYM_NAME_LEN to strlcpy(), which now preserves up to
> 127 characters instead of 126.
> 
> With --all-symbols and 64 identical 127-byte names of type T, ASan reports
> a stack-buffer-overflow. The fixed tool passes this case under ASan/UBSan.
> 
> Assisted-by: Codex:GPT-6.1
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
Acked-by: Jan Beulich <jbeulich@suse.com>


