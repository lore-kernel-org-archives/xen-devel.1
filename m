Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E4D606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Z8vAPRcs
Received: from list by lists.xenproject.org with outflank-mailman.1517991.1706830 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xapf3-0005In-Ly; Tue, 08 Dec 2026 07:30:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517991.1706830; Tue, 08 Dec 2026 07:30:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xapf3-0005If-GC; Tue, 08 Dec 2026 07:30:53 +0000
Received: by outflank-mailman (input) for mailman id 1517991;
 Tue, 08 Dec 2026 07:30:52 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xapf2-0005IZ-MW
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 07:30:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xapf1-00Co4B-Ot
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 08:30:51 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17b229-8faa-0a2a0a5109dd-0a2a4508ead2-22
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 08:30:51 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17b22b-f659-0a2a45080019-d1558035dd76-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 08:30:51 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so23835895e9.1
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 23:30:51 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06b4de3asm51985055e9.0.2026.12.07.23.30.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 23:30:50 -0800 (PST)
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
        d=suse.com; s=google; t=1796715051; x=1797319851; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6J2V11TqJMMxg4LysBz3cScmheRPgd7kdC4u8g1JIXw=;
        b=Z8vAPRcshytdq5L5bNc+bsLXG8EuYI+OQTwvuKv5+YsDpo87FQpqLiaqVzAEe4CTnE
         Q81VVO2OiUJb5U3P/XpF2iRfmFDLIPyIKUSXr3JO7n6HnZUCbgBZFl2aI5/8JyqWekT5
         6IGixFeCwjtPbm0cCkwI1NJIN8l2IEXlxr+jG4Q+CSwXXB0v5/PbZm8kQqmstP/H1jTO
         y1Iu/yyUBo4pVYVhyKw5dK28IMFbBx35maqvMc3lCDYeT7HUX9+x91nS52tDYVAcpUbh
         X4DBesLvdSZu4R86s4oaFc0Dvvwxom/aGOoXlt3tKbC6kuWNyWn1yJ1ORqwAQOnlx1tN
         o3qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715051; x=1797319851;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6J2V11TqJMMxg4LysBz3cScmheRPgd7kdC4u8g1JIXw=;
        b=nEWb3oq0mKaZ4MMQCbVgvx10g/4iyC1ReXkIlc9Wms9wDvMP569V8YEaedeldwFXs3
         h7W9bZK7RVDvBJK32SnvhphcbyEqNIyS/IvDDu75XgfON+OnDlVqf/PjROlErucdXOh4
         QSZD1gKzOeJpvn8IOLJBErR3a0o+K6D3GKTqKHTEiqcEhhFU2vHvL/CgeXIDag68ChCw
         tYtgavvmcoCTg4fcbok7EBxxbFKKUpsoaEkq/8unt33124fcXuzAHe0QPaHY2qxfmtcH
         cUGd2CWSjhWe2hrTgtgv90ZIWIEQ5S1kS1jAsD1XV+bhLdW+Q1dpiPzUH6sja2VDHZpl
         ksZA==
X-Forwarded-Encrypted: i=1; AL+hErFAbdboZZfZkbX8dIQE0zZFIsC5UrxhnzgStOTv+v0Ktr3NhBe/Kn0Uaeip7Ewk81+DZTP9L+/G1GE=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8UG14AQJJcrv2YepK/duYfz8JVRIPFOoO9jbUlVHd0FehsgM6L
	oVTAM1Vu2LUQzR87uW/9GTyeg1f9sanlLPnd8OUf8wIL8KwChNK8RCO8VIVtroJXkA==
X-Gm-Gg: AZFdTZeqBX3a98qSotmtK/gUmd5n52GZrl5b6QQQ2LBqQfcLLs8AYC/Vu5yiKzotFHb
	Athi4//9SKe7Ko9IwAm22GSIm7P5LNkgwyw4EE0fc2dT+gGpDRzINf2N+BbEmhVaEYgj+sUgsnD
	ki53dBpltG+d62ncOOpiNQnWxoE9MusAdVq99++yo9UzGWT8sMt6DSHAXZ4kytuff9n3GuqRib2
	tm/lhpXFvQN5lqqC6lcgVCuuwivqg68Eg+BU+vXgFgiJHxX1d07mRoSptpukSGo+lWogB6Vz0Vd
	eWH/mv9rqFV/RZdHDBR8JYNw4OX+hZcLgYGjrwrGBeJ3IhGYatqcy3kjl5AehPakkzr6PfNdkgL
	fNolppCGbuZGgUlWv1A1uCzcze3aDpirH/emTzdbLjvpRg0qy6uJRIsSToXLnWmwv3bM12Ssp8F
	HG17oouBdKaU4iZEx5cN5wEuI2X4kZRwA9jjnQBUO8dWuFgdTTK/IasqCK5GW1oOi6b/MIcADQX
	zJR7ueSHyM+TF8EHyMbuqfLJOIvBWNP19mnCx4QyxY5BKTqZkEM2JsvccscAPpGJGaBJo6QpAIz
	eUOZOJD8YnnKQ1ybi+gy/uw5Cpv8Llti4OfTMZTD0kJRqdsxfq44tgVM47f6E/KBzdY6tpuUr2l
	eRDL5vp1R5Jgcxb92
X-Received: by 2002:a05:600c:4f84:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bbeb879e9dmr264699135e9.10.1796715050936;
        Mon, 07 Dec 2026 23:30:50 -0800 (PST)
Message-ID: <7ef05ca5-bffe-4b78-9ef8-df626a3aa0bf@suse.com>
Date: Tue, 8 Dec 2026 08:30:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] CI: Replace 'iasl' with 'acpica' in Archlinux container
To: =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>
Cc: Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261208033132.1070052-1-marmarek@invisiblethingslab.com>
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
In-Reply-To: <20261208033132.1070052-1-marmarek@invisiblethingslab.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1796715051-D6F5F87B-B7F63E63/0/0
X-purgate-type: clean
X-purgate-size: 867
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 04:31, Marek Marczykowski-Górecki wrote:
> 'iasl' used to be a virtual name provided by the 'acpica' package, but
> that virtual name was just removed:
> https://gitlab.archlinux.org/archlinux/packaging/packages/acpica/-/commit/136c537a3c49584e86c3cf8934bc5ea4501b4d49
> 
> Pull in 'acpica' package directly.
> 
> Signed-off-by: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>

See Anthony's https://lists.xen.org/archives/html/xen-devel/2026-12/msg00461.html.

Jan

> --- a/automation/build/archlinux/current-x86_64.dockerfile
> +++ b/automation/build/archlinux/current-x86_64.dockerfile
> @@ -18,7 +18,7 @@ RUN <<EOF
>          # libxenguest dombuilder
>          lzo
>          # libacpi
> -        iasl
> +        acpica
>          # Python bindings
>          python-setuptools
>          # Golang bindings


