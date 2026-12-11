Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827F6606A681
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Gtv0rBv8
Received: from list by lists.xenproject.org with outflank-mailman.1523397.1710183 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbv9H-0001gd-3C; Fri, 11 Dec 2026 07:34:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523397.1710183; Fri, 11 Dec 2026 07:34:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbv9G-0001gW-W8; Fri, 11 Dec 2026 07:34:34 +0000
Received: by outflank-mailman (input) for mailman id 1523397;
 Fri, 11 Dec 2026 07:34:33 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbv9F-0001gQ-9M
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 07:34:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbv9B-005Rsj-21
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 08:34:29 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1ba774-e002-0a2a0a5209dd-0a2a4501ec98-24
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:34:28 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1ba784-5bcc-0a2a45010019-d1558029bc76-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:34:28 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so4334285e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:34:28 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34290bd2esm3857077f8f.47.2026.12.10.23.34.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 23:34:28 -0800 (PST)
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
        d=suse.com; s=google; t=1796974468; x=1797579268; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjAohGY4rik2Hp+KL0s8EZfFE4c3bpeSeXKJjWppJmE=;
        b=Gtv0rBv8f1ZTYVGjmNR+Vy7fcDH/6o8lNLkbpuPeM88LlYJE7Z3gmsqJJmagNtgRZM
         8k/KZllFwo2CsSoTxpO7R7MM5XISYPmqGxqX6Z5CDI0rky6AhNuRUgB+Lu7E8YAQflvm
         xJCJhhia4grWFpnBZslPCc0LEnhaG0H7ABnxXM0gAXDGglNUXOOYwzE3CB3/iF3oQJ31
         zQl24dhrkESQAY0I8x4X7oAit+ReBrIoqJT3Ga6BRd72WQX5ac4/The4Rn7vMTfC4rga
         9LrYyhaGSmd5atw3RWxwcME4VZZuEmCxrnNUlFBxK3WBsqPYE0MNyQfDqb1XZEtSNhlD
         txYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974468; x=1797579268;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjAohGY4rik2Hp+KL0s8EZfFE4c3bpeSeXKJjWppJmE=;
        b=k5RVtkQi4pA39uJ/UJfhFkLOaupQMrn4Jcz4cPbFuTV4EyCdpUgecCVLq/ef7Uop8J
         l4dVAncUt+uvUm3yz/42onPNWcYXMeeqh8X/SfZhyOuZQiBgcwE0fqdMjXNh3C2DreoF
         nYNt1J5s8FaAv5YK0yr9nit7NOqyHooIw2btj8/udrPT2iWs1GRlRZbZjPmxm/jCtGT8
         0Wi0wyHeTKFmjA7X8pE3YxFtjZTdy+RCKsM7r4uvUMQsp8WO4Y2sAyswJnHdCiBhlN5S
         0gAoeBgSzQEZER1cpCRmudFp0ycxDspn7mgwhfwX2M3EGj+2KwZgJd6bhd5GvF7Ma7+W
         n3pA==
X-Forwarded-Encrypted: i=1; AL+hErEivPXBvBIQuu7Nxy3zx0kHyxlrqXLJNywh202sZm6CouXTq4yX7tcN0reKF/IY9Mj9s0kYAxxt1c4=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9XuYpXGkqqp2isFfjpXdQUdXrlKsoeo0yGSZTJJa82zR2qwBkK
	lB/4xteyBUlcvXsVwFdqDBu3N0o2wRZSCwClqt/CXh2FdJYxKjwwJE1BcK52EKS8WQ==
X-Gm-Gg: AZFdTZfy+hF0kJZ5thMRxtNKkn3HCXn5o60KuHgnncKVBeUabIaBw13yoB92nn54LP7
	Y0SEPfrB5j3cnt2yOLZx8YTjJ/ZDCZItHBt15xEUjUw9lO2krHWlgReLI4l7BO87RIi99a9NYWF
	z9I7x6L0W0d8iqy/n8Rb8pvslPJwfg9kIbdTFRKek2hkOfwBGRl55P86IsYdCKOo2+HJ4QG0BiN
	LmWhx9MyGi+3cJeWjOFq5R1uk77xozi3oGAsvETHmZ8CK6iAAkU0GqyWGUtzhaPN6CoCeIDF06d
	jpCIRsj+lSeDLZZUGqXUj0eckYWyfATKx+z2Y+DMHt78huUG9TdiCgk1QSx1gIUCXSiWv0AKqSp
	M9ahFXqMlMkJC9cvH3AiU3fSKSTDs5Oc7evfKMOD2X28beXTfTogLzQtA5mSQi4/jHFEpIYGk4u
	T6hI9gD+jtXLbug6E/0E3MuELcdf1+BnsEub9JfBwkFVWjzmg/QdEAEs+swwtV+6N/1AyBPfKhI
	DgkZlpvrP8D1wsEl0bVkdm5BzI3YY2IYrnvbzmWKd+grjTJ6WIki1SkA4m2xH3jxL4hP8OWo0QQ
	8Q04FWSi5QNJW8ZNacsJd7iprTq2xnMCAkWMKSPZr4u03qmvUrSOQpXSmyY/KQ1WxEYJLzyn7L3
	poFEwV5NSagUFNrlA
X-Received: by 2002:a05:600c:19ce:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bc27a1191bmr30048745e9.18.1796974468449;
        Thu, 10 Dec 2026 23:34:28 -0800 (PST)
Message-ID: <10330b9e-f261-4e44-9c27-d35dfeb805d8@suse.com>
Date: Fri, 11 Dec 2026 08:34:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86emul: MOVNTI in 16-bit mode (take 2)
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <d3aea449-1ed5-4709-a021-722b28028900@suse.com>
 <8e4f89e5-7f6b-4ed6-8b43-bd86e24a632f@citrix.com>
 <1ba78ca9-b32f-420d-8f2a-4fc847a37895@suse.com>
 <8e94e54d-d9c3-4aef-87cc-da4a1c0c96a1@citrix.com>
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
In-Reply-To: <8e94e54d-d9c3-4aef-87cc-da4a1c0c96a1@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1796974468-BE4D75FD-9B092F80/0/0
X-purgate-type: clean
X-purgate-size: 1725
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10.12.2026 23:16, Andrew Cooper wrote:
> On 10/12/2026 11:55 am, Jan Beulich wrote:
>> On 10.12.2026 12:28, Andrew Cooper wrote:
>>> On 10/12/2026 11:17 am, Jan Beulich wrote:
>>>> Commit 2cf865c367a1 ("x86emul: MOVNTI / MOVD in 16-bit mode") failed to
>>>> address the MOVNTI issue: Adjusting op_bytes has no (useful) effect (for
>>>> non-SIMD insns). It's dst.bytes which needs adjusting here.
>>>>
>>>> Fixes: 372da9b41e0f ("x86: add movnti emulation")
>>>> Fixes: 2cf865c367a1 ("x86emul: MOVNTI / MOVD in 16-bit mode")
>>>> Reported-by: Roger Pau Monné <roger.pau@amd.com>
>>>> OSS-Scanner-ID: ANT-2026-ZTAD0WWT
>>>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>>> Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>
>> Thanks.
>>
>>> But it does beg the question as to why we have two different ways of
>>> doing this.
>> To a degree historical reasons, but there's more to it. Non-SIMD memory
>> reads are done (as far as possible) ahead of the main switch(). SIMD
>> ones are done below it (again unless custom handling is necessary).
> 
> This alone is one of the fuzzing bugs reported.  We read the memory
> operand (inc faults) prior to deciding that we don't know the opcode.

Yes, I had seen that, iirc also in Teddy's fuzzing results. The emulator
was never written to deliver exceptions correctly in all cases where
multiple of them would possibly apply. The goal only ever was to not let
through anything that raises at least one exception, somewhere. To
change that, our static tables would need to contain more information.
Perhaps even beyond the already extended form I'm using for APX'es EVEX-
encoded insns (in case you had looked at those tables already).

Jan

