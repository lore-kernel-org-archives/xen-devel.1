Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657F7606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bo5paL7z
Received: from list by lists.xenproject.org with outflank-mailman.1520841.1708397 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZ2c-0006Ia-Br; Thu, 10 Dec 2026 07:58:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520841.1708397; Thu, 10 Dec 2026 07:58:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZ2c-0006IT-8H; Thu, 10 Dec 2026 07:58:14 +0000
Received: by outflank-mailman (input) for mailman id 1520841;
 Thu, 10 Dec 2026 07:58:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbZ2a-0006IM-8Y
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 07:58:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbZ2Z-007dBX-ES
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:58:11 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5b92-2eae-0a2a0a5409dd-0a2a4506e162-6
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:58:11 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5b91-195a-0a2a45060019-d155802becbe-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:58:09 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc22955e6cso600745e9.0
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 23:58:09 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006a91sm10561502f8f.35.2026.12.09.23.58.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 23:58:08 -0800 (PST)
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
        d=suse.com; s=google; t=1796889489; x=1797494289; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNbxTYqW8ZL/ms6z7HZj39ux46kIV7Dq0Xxk+n6MMvU=;
        b=bo5paL7zkvq5+20KmLqxiR1tnWpxmIK7DNbuPp7VeXsqFa67eMGLKTP6ct3YtA474p
         iE943ysGSMidPlxGrfSc38HnFZbGZa33D8DJ0x+kf8bGijjod+R7Ln9TustrliLEsnGC
         u5JNW0PjV6aeLB2WRcO2wIgjG7B+Hl+zGi3ijaoplEEM0BYSX5WpYKySWxXU9srZKS0b
         AwMWxyi3sEjuSHAHNo6j5sShVttGFgb+yREEbmQczdR77FuYWToSaIRPk+qYEGEYpLi9
         eggJHmUmOGRSn9ht7MHOXXfTGtRlOOpSprvZymd/CNz0akuUNbSnwuzh2kO+QLdBq0sL
         L8Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889489; x=1797494289;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNbxTYqW8ZL/ms6z7HZj39ux46kIV7Dq0Xxk+n6MMvU=;
        b=Aljg3oh1RWIkId6cyJRHMV0i1DLjuQ3zbcODOpXnUNGVhbRsqBAKrzr+/Qh2gdY63m
         wbbJUO1OGFpDeN7x0zPDAkprGIGN76G9YIFHr3Uh1a9E28UoFfkbfmp4sKzXncJQupcH
         pxMuBHyoKnAGZYfjGYjOYN2/7mR1Lg95mvE3ctJjAoClTO8+7e4MDY+LcG4EMa1HBX0p
         /rbz93lXDeAdZe1/cr8qtAvZL9vL2EIP+mLqUrFvfBnq70vnSQuWJnNJVCPoCcmG6QcT
         rrHxwblkMWHfzNyDTLyZPyWit4QIe3GQ+WOgYameoK0sKlAJsSY3zcy0FTjMGsUSYAxx
         14Rg==
X-Forwarded-Encrypted: i=1; AL+hErHR3YXRaTHy4d637fpvNGFMwTK03JwVYl5Q1bkg8AZYj/RcAAze4CSJy8X2OURputLFI7F+Nl7HM8s=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEJRTohNa1quYEJhn/Fdhpmstwuhwvha/dkQRkGTYpGp63jLxvX
	xUlV8mwom5rQqaEdIbsDBVwjX1FLcTwRtmaB+eDlpYs0jm0hGBrCO/hNxtnuYIUSFw==
X-Gm-Gg: AZFdTZeIhAZ5l8h1h9cZSv6o1W//u6gLRhqQbthuN/Uk/5FHj0BZBccYH2+SRZkzSBQ
	/36Dxcuy2xQBT1imRR5Bxw+1ptw0ST7U9bxd81LoMyBIBLTyqGWZ/lIYbpSBMznIUFxJJBopxOH
	eNFXV6sNsCBa9nbcf8NxMCOLN62tTrFx/lKrC7DRhSF/6D3cYHjTOyhQOV8qs7aHa0qgA3uAbKJ
	NF6F8bqr4XMNDHnAJyl45oV1tnquX4uAOIJDCQPtLbAXBRXm4fJdb2c4dEAZ7UCo/peYnQE42nX
	A/4JQpqe/w00fYhmKHHkfug2fJF51GxtXC0QLPkyxmmxU/kfEsFTGivqCZEbTDt03NwZrrPVVqc
	VUizmsYuG/iLBksy8BvhLuhHVUTI0wX0MlTaOnz4C5qNYkmT9AR3xYWtrqLJLh0hbTPcGHknQUb
	+MIu8L6w5vD5a+7atFeJ5u337xDmmsS+PIuc/T2hRG78oSH3lQiBQl+bLxBCSDXkED0i2lqfEsn
	rzBBBhBBMOSk4kp9knx5He6DA5EOKddtsXaBHjE250owNUoSTieTnHB+ss/C58WuzB//ZvYsc6P
	CsOcG+JXqhZWKd6fFxwXuxuXxpOuGDNy3R7Gpx6NDywxMSRoLjz+um/auBqEyK5gM50SKSsdn2e
	Mp+HDznryK7+zAvn8
X-Received: by 2002:a05:6000:2385:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e18ad14a5bmr3830831f8f.35.1796889489136;
        Wed, 09 Dec 2026 23:58:09 -0800 (PST)
Message-ID: <5c1a98b8-8dce-4d47-92c7-671507f40a6a@suse.com>
Date: Thu, 10 Dec 2026 08:58:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] SUPPORT.md: fix default scheduler statement
To: Juergen Gross <jgross@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261210072831.2765295-1-jgross@suse.com>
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
In-Reply-To: <20261210072831.2765295-1-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1796889489-FCC0777B-4730E884/0/0
X-purgate-type: clean
X-purgate-size: 777
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10.12.2026 08:28, Juergen Gross wrote:
> Credit2 is the default scheduler per xen/common/sched/Kconfig, but in
> SUPPORT.md the credit scheduler is mentioned to be the default.
> 
> Fix SUPPORT.md.
> 
> Fixes: dafd936dddbd ("Make credit2 the default scheduler")
> Signed-off-by: Juergen Gross <jgross@suse.com>

This is strictly an improvement, so:
Acked-by: Jan Beulich <jbeulich@suse.com>

However: Unconditionally naming _any_ scheduler as the default one isn't
quite right, for (at least) two reasons: For one, as per the same Kconfig
the null scheduler is the default in shim-exclusive configurations. And
then this is only the configure-time default, when for people looking at
SUPPORT.md the runtime default may be quite a bit more important.

Jan

