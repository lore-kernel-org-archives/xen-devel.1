Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4CD606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=D2p78DLS
Received: from list by lists.xenproject.org with outflank-mailman.1510655.1703352 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlw1-0001uW-2W; Wed, 02 Dec 2026 15:07:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510655.1703352; Wed, 02 Dec 2026 15:07:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlw0-0001uP-VP; Wed, 02 Dec 2026 15:07:52 +0000
Received: by outflank-mailman (input) for mailman id 1510655;
 Wed, 02 Dec 2026 15:07:51 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYlvz-0001uJ-Cy
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:07:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYlvy-000XVe-5d
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 16:07:50 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b103444-2eae-0a2a0a5409dd-0a2a4505d96e-6
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 16:07:50 +0100
Received: from [209.85.128.51] (helo=mail-wm1-f51.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b103445-4cb1-0a2a45050019-d1558033b504-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 16:07:50 +0100
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso69923615e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 07:07:49 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cd29a369c1sm3742271f8f.57.2026.12.02.07.07.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 07:07:49 -0800 (PST)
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
        d=suse.com; s=google; t=1796224069; x=1796828869; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+dGttkJUP0Qs427UcO/VLtbxfiKkeBsY+hbYFK5+ETQ=;
        b=D2p78DLS+U9VPGmXRT9k8kP9+IX0Go05alOT55Sm/T17u4emNuz6zanT1rjhrgavm4
         7m+zWH3TQp35EASwNFQ43eFcJ4/+QtBwsRtp8vbxyHqANsq5ui/RtYz9PZgexE90BDla
         p2m5m7QtzlbsOlbBFK8XKYbq74dDVYy1c3BStjTIm2v3JAB2InylLOHUqs8bQWpRKxA9
         oVA+Ab8ZCcPc4wZebh/8bhfX4hDLfWYGAd4s69db1/5liXQm0vyOWb1t2bgneHuO16Ph
         g8CkYg1oAunJQhNbAGalIpxdiif41a20S1bzCFQYzC66vRepa87gOLY0lnBZSIgU1J/C
         nazg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224069; x=1796828869;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dGttkJUP0Qs427UcO/VLtbxfiKkeBsY+hbYFK5+ETQ=;
        b=s4WFQ1qd0x9obyPqozRHfDUEhm+4xHM9hKY80XcfTnjDke/q3/LXkNOsSyOhTuwsHP
         afQ2pPRiWyeVI9J1ub1+eIfYBemjfnvo44W0FlNAjy9XlhX4wsQYV8OusS4cvejjqfWm
         EOL5qFzkpXPXfRh/VqvV2KxedWK5uoB40r3M7YSamZUpaieKRk5wY5AKP4ueoWo5YITw
         5f/+GMXZLaa0+drhxJVdJ9Uc6QHvMq7NMMnj6D9yWkZiPtJn8PsAASDTOikaihf3QXMZ
         EeNSr1vYDIYYfwAOh8RM39g1bFxi1R/NuTT/vVeXMKqqg6TrAz2KyP1/Y89M0bd0XNU2
         /Hkw==
X-Forwarded-Encrypted: i=1; AL+hErGV86lfhXA286T79xiYsnY3s7TSVcQsCMVjsEu+4ZZwhFyXiCk80DjypVVyy/XY3MpIAUbVfQxm7Ms=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/UDMpsqQvwf9B6+evAIl4XIL/JUmNZRN2ac/XswpcpOn0Zzcg2
	azucuVEYSErN0OAUV2Vc1Ojpan9PIBqdxOqgwHJ+TRI8pZARpQIDCHFKm0v+MAnreQ==
X-Gm-Gg: AZFdTZfu2bpYuTM/NvIQoTG5v/thRo5BynnAeVecmr2QU4A1IKPp/BO37DZgs4rOTla
	mnTBUlAW8KV19CXGaRDUK3mDck9PsP/2fS8YBTdd6N2Db0aUfyfPrBxTpVahprV2m8x7RR6h2ke
	ip+dAzNe1hBjcLqKHz+O5UCNZqHc8V9+J9BiZFT7HFENjMpUL+dioIkm5cSSTXqukO340AJaiTD
	GIZ+qFsIGhDn3Et8pZK9/NWIyU6+C2oppofPdXR61jZhKjLWTG04VO+10fQ4lHAPx+O9tck6yCf
	mIsXqIeeVkXR4qHtTEX6ueK3AougvinziTughDFgBL1qix5DTyVoWG6VtrDnazVWKokZVnqPP/n
	Wk1RDyoG6QimCZmHAg9dSYeliaYr5wFvrcf6i9+X3e9I7dBdzrqt16dBHQKl1FYTZhzDOsbP8MA
	1zxwgXfTcxrkHM/BkAW5uQvsERbYUy0kTbB89n0tYS7uyVz3h0ErZwMMVnorH9q3/pdhDucEBCg
	cRFGE47z4sRSLu0H11/Doom5AGmoGHJ3ZJt8QWi2c4ccCKmbGrEaKEWONoFEzaYcSJ5MCqRTHeH
	rdFDKrVQPqw1XO92r7Ad7EumF/T6KUldtS8+jvM9+6qB3gGc3PwiWO4aiCzCH1p9Drey4SmKf16
	4/7xscnaMZu/k1o2I46dX8nr7idWuzsGZsSgP
X-Received: by 2002:a05:600c:3547:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bb88809795mr834430215e9.16.1796224069317;
        Wed, 02 Dec 2026 07:07:49 -0800 (PST)
Message-ID: <5c31d401-d2f2-487c-bdbf-d7784a1e903c@suse.com>
Date: Wed, 2 Dec 2026 16:07:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/cpu-policy: Remove cpu_policy.x86_vendor
To: ODIN Thomas <thomas.odin@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>,
 xen-devel@lists.xenproject.org
References: <1796204563.8631fc262581453bbf619ec5b2062170.1a236228a77000637a@vates.tech>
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
In-Reply-To: <1796204563.8631fc262581453bbf619ec5b2062170.1a236228a77000637a@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1796224070-F64B42A1-EBA3E4F1/0/0
X-purgate-type: clean
X-purgate-size: 1224
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 10:42, ODIN Thomas wrote:
> c520286a53 ("x86: Reject CPU policies with vendors other than the
> host's") made x86_cpu_policies_are_compatible() reject any guest CPU
> policy whose vendor doesn't match the host's, and that check runs
> before a policy is ever installed.  Every cpu_policy visible to a
> running domain, or to any other in-hypervisor consumer (the
> raw/host/pv_max/hvm_max policies, all derived from the host's own
> CPUID), therefore now necessarily has the same vendor as
> boot_cpu_data.x86_vendor.
> 
> The cached x86_vendor field is thus redundant, so we drop it, and
> x86_cpu_policy_recalc_synth() along with it, since that function's
> only job was to compute it.
> 
> The lib/x86 code shared with the toolstack and the emulator's
> standalone test suite has no boot_cpu_data to fall back on (and isn't
> covered by the same guarantee), so those few spots compute the vendor
> from basic.vendor_ebx/ecx/edx via x86_cpuid_lookup_vendor() instead of
> caching it.

I wonder whether this somewhat ugly aspect was taken into account when ...

> No functional change.
> 
> Suggested-by: Andrew Cooper <andrew.cooper3@citrix.com>

... Andrew suggested this.

Jan

