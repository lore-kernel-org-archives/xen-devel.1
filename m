Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76595606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dm9WXstj
Received: from list by lists.xenproject.org with outflank-mailman.1508872.1701713 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRAP-00037O-PS; Tue, 01 Dec 2026 16:57:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508872.1701713; Tue, 01 Dec 2026 16:57:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRAP-00037H-M9; Tue, 01 Dec 2026 16:57:21 +0000
Received: by outflank-mailman (input) for mailman id 1508872;
 Tue, 01 Dec 2026 16:57:20 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYRAO-00037B-TJ
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:57:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRAN-00Eyu9-Ot
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:57:19 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0efc5e-8faa-0a2a0a5109dd-0a2a4507c57c-34
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:57:19 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0efc6f-b4ea-0a2a45070019-d155dd32ecd0-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:57:19 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so10177686f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:57:19 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:fefe:7cae:2734:b624:931a?
 (p200300cab72bfefe7cae2734b624931a.dip0.t-ipconnect.de.
 [2003:ca:b72b:fefe:7cae:2734:b624:931a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf685asm74244242f8f.20.2026.12.01.08.57.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 08:57:18 -0800 (PST)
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
        d=suse.com; s=google; t=1796144239; x=1796749039; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dgPeTC7X9xHY8/dA9BxDmJiFWmXfipo29MiUirlfMVc=;
        b=dm9WXstjrcJ5AWTvJxQpdYPsDXJqCgnJKSKUGCsKX+UpmIaVEeHqjQAxAsxASuxmyk
         KIuHkLCbNbWnn0hXLTJGUxNBO4I8KLQqVzTz1xIl82krH2zhdTkxOxV/kDu7ZIx43kOS
         Gu3uPersKKmWun8rzH/ln6rgOKJHuhzXp3ggGm//8BeuEj/pTZ470rTaL0XsBTbWvfS2
         xXEpWNmczB/PbZzKiYxnkWjjqxioyqYrWJVPgCKN/F2+rmU6AqqOCQ4t6KeZtWfCcBGV
         oq3gy2RGFiNmOTM2XVY2HrlzHyfjDXaOtRxh8KNcmxz1ZTZmeWL4xbnxWzxvsnRtBxF1
         mLSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144239; x=1796749039;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dgPeTC7X9xHY8/dA9BxDmJiFWmXfipo29MiUirlfMVc=;
        b=TXvzDyJRm4p0GVY1ZeisnUs+2hetWgSgrOID4lMdw4C+fFw3pxhPNOReLq7Z5DG/X8
         J87rkEuzjiAJyiqx2sqhZ9LNLU1XsnL0bTsQtMsL/ZcLy8uxMTxE60K+8rCHrhi6Z3S6
         HE/3UfagyUREFQtAb5erjujjkEZ+UJFsfluXTeNiNbxfjB6oGQ3KQzWhqI+t0lMfpKAS
         UCysvyqUrNmnbppbkh4vmSWUPHgO/zABzQmZ+uLjBgDQ6PLQrA1h9YYCBxPEyALU2LwF
         +b0kowQ+DZj8IHWx2cjMIGwVdJDVxzbPHSoKFA+sn6lmWpaJZnQwrQAHTcVUSIDIpX5H
         y7bA==
X-Forwarded-Encrypted: i=1; AL+hErGodMQvwtT3y2KOvSC2lR9+GX2F3YfCG6l0SKCwqYGE2fIZLT6qJW8R6VBsxzzssTPQ/FfcalXofeQ=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+079SITChTmS3XfQ15ZVUGJAczkD8R+GV8RXAFgQ6oIdaSBfS0
	YSISAuBvskb11qxMYi3uc07FBTnbiq9CqoWzZqtE4EcGB6LpSJQFS9wGVYNePRV1AQ==
X-Gm-Gg: AZFdTZcFjsYjKsbjmRJxCFXtiz6MqASzr0fY0I0qMfNaopHe3Tn+OwenTfRE/l0v1Gx
	03JGoRzBciU+SdcpyKLQlj1NchiSweKTIxPYPKkVTFtXu1gr18kMACNfcaU92xdguaK9kw799aq
	ZWnYjw8AqTgIRvEOOwr4s9lUr9ZYJtcbBSwgwWtKS8IvOaIErdFI8lu/fp2n/odxIjX3wT7j6sD
	GF6axAUhfRNJITaRojHu6ntkq09cvuuBbB7lcXbsNHGwXopeo/j5avvsv94wZ85SS/OXpW+BN/U
	swfDXHiKGfuoGwe2C3qjW18bFrRp3fsIHnErGJDMruNn7lV9jVsrTdgO/QXaoVQxrADVh7JVdgQ
	liGB5PzLeMrDe3U1HR38KAZxl99B46X8oE9dKlgaS+zlfxsIApRlClVKYolrbo2Cs/hp8xY/Xsx
	xU9tOOFuDja14Scxt1vrgnEjpmZbtFbpFskMsNlFGSVvLaF5iqnK1sXziIjRjVd8RuU45J4xcNv
	ZZifc8xOcBnTdLyCnl2a3WNswfzA5XfProCPVqBTmdL1NNl53YuqpwaLyLRW8E4AIxaL6FPvNtg
	znCbGmeGdhS4YLc8XyrenLVGTNmIKTksoQEZlkLBjEyxV5pzxVe2jH9y3Icf5bAhKy8cRwaDbn4
	mtw151M+P5F24wyMyW2FFwuAK1BMlH1HqHTCSeYE+gYBJNB7EHz9a+QuHXsLG
X-Received: by 2002:a5d:64c5:0:b0:48f:db47:6ebf with SMTP id ffacd0b85a97d-4abb2ecf85amr69194205f8f.38.1796144239120;
        Tue, 01 Dec 2026 08:57:19 -0800 (PST)
Message-ID: <771960f3-3483-4d1f-92b5-347206764060@suse.com>
Date: Tue, 1 Dec 2026 17:57:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/cpu-policy: Hide XSAVES from guests by default
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Chunjie Zhu <chunjie.zhu@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261201154139.953722-1-andrew.cooper3@citrix.com>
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
In-Reply-To: <20261201154139.953722-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796144239-364DBAE4-96FF206E/0/0
X-purgate-type: clean
X-purgate-size: 881
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 16:41, Andrew Cooper wrote:
> There is a lot of work still required for Xen to support supervisor xstates,
> and Xen does not permit any bits to be set in MSR_XSS.  This makes XSAVES
> equivalent to XSAVEC.
> 
> In principle this is safe (and is how AMD Zen1/2 CPUs manifest in practice),
> but Hyper-V objects to seeing XSAVES without the "enable XSAVES/XRSTORS"
> secondary execution control on Intel systems.  The objection is legitimate,
> and arises because nested virtualisation has seen no real work in more than a
> decade.
> 
> We cannot viably fix the nested virt aspect before having regular support in
> place, so hide XSAVES in the short term until support is in a better state.
> 
> Reported-by: Chunjie Zhu <chunjie.zhu@citrix.com>
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
Acked-by: Jan Beulich <jbeulich@suse.com>


