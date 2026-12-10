Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A50E606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cfktWMdg
Received: from list by lists.xenproject.org with outflank-mailman.1521200.1708723 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbru-0005Jd-Bo; Thu, 10 Dec 2026 10:59:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521200.1708723; Thu, 10 Dec 2026 10:59:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbru-0005JW-96; Thu, 10 Dec 2026 10:59:22 +0000
Received: by outflank-mailman (input) for mailman id 1521200;
 Thu, 10 Dec 2026 10:59:21 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbbrt-0005JO-Do
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:59:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbbrs-0034ce-NJ
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 11:59:20 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a85fb-bab6-0a2a0a5309dd-0a2a4502c2fa-28
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:59:20 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a8608-4900-0a2a45020019-d1558030b80d-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:59:20 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so17841375e9.2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 02:59:20 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a036d0asm58875865e9.15.2026.12.10.02.59.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 02:59:19 -0800 (PST)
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
        d=suse.com; s=google; t=1796900360; x=1797505160; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OjEPkk/cGRkgwxtj4QvaYdA0uqzA22AqUc2j9kZfQRE=;
        b=cfktWMdgRT3wj4YxHcN2TGdOcoKBDyca2PY4gggUfgeVoYpOnh1FvAsM7lm2620xxh
         5pb50iglmiKCUtARKmrcqcFdOjqZVN7WuQWVRCzVTXbJwy9j8bX3d//khp2PCvxh0IDg
         zgC+rLYDoy/gareFI48OCcU/p/aWbJUX9YoJvdyGHH+lp0qXDInEtU4ZdZKGjyY9aTCW
         7ViFOPlLvqsgqF5IpxpFBRS9iRTXsxTq+ST1iq2Ehex+BqRvB6+zbLLJAR22EkT9zZ4R
         O4ghq8OyNkbXWFqHh42NTukoeJXFvF/+STOF6WSuQhYq89mTwfjPDeKousjoruHAZaqL
         kcYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900360; x=1797505160;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OjEPkk/cGRkgwxtj4QvaYdA0uqzA22AqUc2j9kZfQRE=;
        b=XwiXB77Nnj3zCQHX6KE0OKE8hKL9fDtyoJQkFloWJKtPXodLb8oLXry6jwKY7EYdxN
         T6EwPvf1f8RVFkACDnNf6mHy5IkM/NNibJEy15q71FUWnByJC0N6cb0fsDpmMJOtMQI5
         l4lPrZgaxVZxXVnURF5WVO/boPSWHG3IBg0DfFRS/orn/W815WCs+kDOBOiW2Rak+OQK
         ECw2hKRjnhoau9Blx8mgt+rPKu8ALFjQeD2En8cNVSAycSuWCOtd4AUn19UvXpWKnq1j
         LjuFB2aUAoGOI2BuRfJT4aPECnN2BLDzRx5m7ZaEK7IdcMMvJS9jnrtuZJ6bHlosvnyk
         3b8A==
X-Forwarded-Encrypted: i=1; AL+hErFpRutFhQJM0CjbAbQhc5KRP7kmoYDqneSa8MpXDHTs345aHkMv8GxkLMSYda1EkSG/xWb96mwTFeQ=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8P2e5WJhehW+H15BajwHfAWhqXGNxaDaKdAErHnfgfiWGB57H2
	+cR2kZoSE2OrHqdI+N4c6p7yGqEClXabvDww0v0byPxcZDPOap2s1cTj8FeHAMbiTQ==
X-Gm-Gg: AZFdTZcyX0/AONGFGwEt55ptehDft71VUg7KJx2ufYy/CE2aTDF9kSJ4ATXf77L0Oz0
	Eackco32+c0ac+VR6IGz0omOKq2SY8zov24rlplru0KY31OrfnZQaRz6GRc6niuoXQM7SGvW9zM
	RpPLsG2rwAsB3QMAWF634grMM9Aei1qv+sqim22EvtDWl0O9RX59BF2LSC+g1/v8mpMAWkaKEe5
	LpUemAJURQHfgrXYkofkSZ77KmanHye2l7m5Hg1VYAhNVyOpLPk9Oojo1l7VI5nTd0FT6MWxAjn
	25I3Xk+lqNZ93MISSURbAycAmkgm8CmQRNrN28NOf2hD4zkc60BvOOv24+qkCRS59p8geHvNBfc
	OOjAUocO418ZlQYe3uTKIo7ZnRwnEHFa9UDBtEk9Odio/QDo5Y0mTc6850kfVgw10tsGdKwyxSx
	pjwSZB1xp0lpccOyKGCpYyFWZ208k5wB4lqTwWWIQtgyH6uTKePFBeK/vz1HQGOZWr/PubhqFai
	ovrJDeGvgjQy2yF+MAqjyA9Kr6a/r5JvocW0j+z2x4+H7lKvCbf4uen9s6+NrpFgfBGBsU/4dfL
	QqzM7Vz6ZjzqQoSVjNexSWyOKvLnlcwS9lCXLO5XGP/VWj6UUnPLFkgMvcI21gic7YddAa7FI9A
	VHopnQo880RWF/Kye
X-Received: by 2002:a05:600c:548b:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bc0ed3a0c7mr101673335e9.28.1796900360081;
        Thu, 10 Dec 2026 02:59:20 -0800 (PST)
Message-ID: <2ecbea0a-2447-4828-b4de-adc9279c2af9@suse.com>
Date: Thu, 10 Dec 2026 11:59:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] XSA-548 followups
To: Roger Pau Monne <roger.pau@amd.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Community Manager <community.manager@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261210104715.42416-1-roger.pau@amd.com>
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
In-Reply-To: <20261210104715.42416-1-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1796900360-32B976C6-B84CB659/0/0
X-purgate-type: clean
X-purgate-size: 241
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10.12.2026 11:47, Roger Pau Monne wrote:
> Roger Pau Monne (2):
>   xen/domain: refuse soft reset on dying domains
>   xen/mm: refuse to deal with special pages in guest_remove_page()

Reviewed-by: Jan Beulich <jbeulich@suse.com>


