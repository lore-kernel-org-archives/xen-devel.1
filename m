Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07465606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LVWpiMqW
Received: from list by lists.xenproject.org with outflank-mailman.1521372.1708986 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbcjp-0008AS-N5; Thu, 10 Dec 2026 11:55:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521372.1708986; Thu, 10 Dec 2026 11:55:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbcjp-0008AL-JP; Thu, 10 Dec 2026 11:55:05 +0000
Received: by outflank-mailman (input) for mailman id 1521372;
 Thu, 10 Dec 2026 11:55:04 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbcjo-0008AF-3O
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 11:55:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbcjn-0031cR-0y
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 12:55:03 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a9315-e002-0a2a0a5209dd-0a2a4508c156-10
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 12:55:02 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a9316-f659-0a2a45080019-d155802ed8e3-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 12:55:02 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so15390605e9.2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 03:55:02 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d5569sm46236505e9.13.2026.12.10.03.55.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 03:55:01 -0800 (PST)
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
        d=suse.com; s=google; t=1796903702; x=1797508502; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDdb2goVNOfbeFNrsEhxpCZKbHed8caEUQGUOsHdRt8=;
        b=LVWpiMqWWf0ue4OsY0/Vc79k48TK7DjK2cCG7T+kdo1MwFNTtCHen8tZI9UV6zkKew
         6MQaujAC+5oT+QSiAYYrFLWlGq38dhmVVazwKXCIbG2yhgi/uvAe53aHqBEndrBrfbhl
         pSxCcKn06KfY0rSkkQ6K6AswvyH5sBvjdifUqTkdzv9wtfCqs7OjVrP4KqI58tYUy2xa
         8uJIdDOFCEV3LyRz3bHNLuhPmcYmzB8bYtDZlm69UhoFjHuH+6o03RFC4KLJvlkxfexd
         V1llzr+6H7SYdfHJYjZzjee7t1C8zV+vm776trJr4/rsgJqIYVEaIGCxxqcfMlQFh7UD
         +tYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903702; x=1797508502;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kDdb2goVNOfbeFNrsEhxpCZKbHed8caEUQGUOsHdRt8=;
        b=0707SKIzmhpFFIN7VJ7eDh+Ia/COs3imMJkXMMc/3ksa4c1UbNtkJ6Jv3uHdMvj4Ph
         hJvKBYahCfe9kcjb2MfNpX9HxNAMW0yV1iiVOKuk1jhFzNxRkpRSrfEPWd0XSGsUjIPZ
         u1AmiaW+5gsx5FHRmAOAmWvX8IMnjYC+iEUEtlJoQiRwk30CJRWtkOnXPiueoJJRAFUS
         Mr17S70dseHYRKXqgLi1jfsMutm8A7pBkBbsaRlYAbjxclZQQbwL9ZqPZJpBHRZ5U4Cj
         WM6NsrjPRwskK+f9ns46w/la2I5YzWxF9EIUcglC2zDRdNLs2xOsJ3lTOc8GTYN0PRnb
         F2TQ==
X-Forwarded-Encrypted: i=1; AL+hErFJn4HEhcV2TB83UIe3eKMMrPd6Ayorlj6K6wL3CGISW1A//CAKFddjR4K0cXCnVnMjYMvOBWJsOGk=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9hMqKlPKJksesu4+K9aLLiLZZ+4QhLkW4w2ULAhovUEF+Ylnfs
	DMtMfwmHryVAh/0hDlq3h89/3IMSnmG/bBgb6vvtaG+l8qdb8DodXPJ5BvUkF0cNm5hGqjzn6Gm
	DyIEcEA==
X-Gm-Gg: AZFdTZdg/USYCFXs7NjUtasCXxODOT3+yJpixuiSw138FUwqOMH/xeb3g3oiTIYr07L
	OcWfqgJpJoV1uMzGcc1kmYyTD+TQWuOOVF0C433f7opwSGdHC/62SxQPvPCFgtpALsX00fZlIyF
	9WeqxbfibpP/k2SLPWkqIZV/H7ThU7cOU/y3BwtPzb3yb8cHaLvBwnMZ+kZgs6PzYdWXlzTuG8N
	nE7F+btTL7Z3lQBcUg8G755AUTq0L7FFnIIaZ+tHlwWsrixNZDf/qmVtAnU0aH1TykFUxnGX6S3
	fZOnZJXVwhIoJ47z2rXEjWWkyP/onM/UPruaXW1ypp/Ys9c77MCSAyIzaJqwxDOaVAQM9hKknA2
	d1D9f12XjSOPzfOqWAoQpqT7BwNdw7aRQMDzwe2vudXpZPgjOk95cMJfYuhaFjQM7vPRlszo7Mf
	2SO4nPOBmOnuWCEvuFZz8zo7sW7zvBeKDXblMCL+ZkTxUr7XUzYh8IvhFTsAMOSgkvEPg4PztxB
	rknfvJcT7veJlgGLSFp004dJMPkkqOVAo2DC/VEgApiSqPWLcfcAzw56/FenIv8SzfeMpnj+aog
	glOfWGG6ZJoLQ89V8EfMi5C63gka8slJPUSnLNhNSAwODUxRH2z4XUDVwzLgu9WMLnMDjxcCv1W
	2tkFaaB3nfwLyzb66cqq69gEEjXRiLbKLBnQlEA==
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc2434d488mr6993045e9.5.1796903702135;
        Thu, 10 Dec 2026 03:55:02 -0800 (PST)
Message-ID: <1ba78ca9-b32f-420d-8f2a-4fc847a37895@suse.com>
Date: Thu, 10 Dec 2026 12:55:00 +0100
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
In-Reply-To: <8e4f89e5-7f6b-4ed6-8b43-bd86e24a632f@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1796903702-D5F4787B-BD997E80/0/0
X-purgate-type: clean
X-purgate-size: 1344
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10.12.2026 12:28, Andrew Cooper wrote:
> On 10/12/2026 11:17 am, Jan Beulich wrote:
>> Commit 2cf865c367a1 ("x86emul: MOVNTI / MOVD in 16-bit mode") failed to
>> address the MOVNTI issue: Adjusting op_bytes has no (useful) effect (for
>> non-SIMD insns). It's dst.bytes which needs adjusting here.
>>
>> Fixes: 372da9b41e0f ("x86: add movnti emulation")
>> Fixes: 2cf865c367a1 ("x86emul: MOVNTI / MOVD in 16-bit mode")
>> Reported-by: Roger Pau Monné <roger.pau@amd.com>
>> OSS-Scanner-ID: ANT-2026-ZTAD0WWT
>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> 
> Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

Thanks.

> But it does beg the question as to why we have two different ways of
> doing this.

To a degree historical reasons, but there's more to it. Non-SIMD memory
reads are done (as far as possible) ahead of the main switch(). SIMD
ones are done below it (again unless custom handling is necessary). I'm
not going to deny the possibility of making this more uniform, yet that
would be major re-work. And at least I am going to do major re-work
only when I don't have other big pieces of emulator work pending. Re-
ordering AMX past AVX10 and APX was already bad enough; time used for
that can be spent more usefully. (Potentially AI may be able to help
with such re-ordering, though.)

Jan

