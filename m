Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B54606A32D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DvEjBcmk
Received: from list by lists.xenproject.org with outflank-mailman.1529968.1712749 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4vx-0001T2-4m; Mon, 14 Dec 2026 12:13:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529968.1712749; Mon, 14 Dec 2026 12:13:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4vx-0001Sv-1g; Mon, 14 Dec 2026 12:13:37 +0000
Received: by outflank-mailman (input) for mailman id 1529968;
 Mon, 14 Dec 2026 12:13:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xd4vv-0001Se-Rd
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:13:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd4vv-00DJ5o-0h
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:13:35 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fdd5b-8faa-0a2a0a5109dd-0a2a4504981a-42
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:13:34 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fdd6e-b57f-0a2a45040019-d155dd29c926-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:13:34 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so1898375f8f.3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:13:34 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd819962f1sm72112975e9.4.2026.12.14.04.13.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 04:13:33 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:Content-Language:References:Cc:To:From:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797250414; x=1797855214; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bo/OmsNVmeFWMWZgkWqgkfcG0zeOyEmeEfK/1umF9Ho=;
        b=DvEjBcmknwavvo07ejD5GKO+26Ar7oTHx9veqDDzF6fXZQmmecAFg0WMYu5xF830cC
         h5BSQ+QDN2UYQYbj5EVqHHtTw7V6C4yTFXyyy6XOa7BZd3e0/5DGwuBhku+1epnFZV3Z
         ETJSviCnJBOz0D1o98BLQSn/M1aLQW6pMN0bZGPPoqpZheq8FlUpx8R4PBrtLZFyj5br
         im7li+wDoIOsxkatmAvWaXsUvuMZeif9mgymCT89BXTWF7cYzCqwyQYzYO0EdrdtCzCS
         AvtcEHew42tUPlERVzLph7NiyPbOirgA7x9C29ofYjfZrYvLCHyufoMruNTvtpJGvHxn
         fR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250414; x=1797855214;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bo/OmsNVmeFWMWZgkWqgkfcG0zeOyEmeEfK/1umF9Ho=;
        b=vgI4v7Ei4raPTreGaPsOObq0DIsKauDYZQcJV5q8fxTClMAmMBkdU1R9beoTzs7Vce
         Ek6aDfNvaYvD6Kij99ZodmvbES057+RuL31uUX6TcA+vsCANcAJT/dWuJ/Xh+PbjTNEa
         lR9YzcUoUsocnySlJ9MWB2cXVdvUvZV7P19jzAZUF9dPBSlHxJZNZhjSHI4e0Y8Llrkq
         pIL3AYBO4RIAFLBtHTjAZh3sr8UNghUPjpLmvzdVnTN2UMa4VJFf+uqTiWprUrOkhrWZ
         XhhfKIqWjr1wKcR2OWuL6pEdI5CgzBubTgTQnEH+1s/K/WvRb1W8nt3LF6l7uqyNyoyV
         0TqA==
X-Gm-Message-State: APuU4Z+TBQldFsGZf8Nh+5RhUd55FqTS/d9ls7hBdPub163R8eMtQrGr
	6T97Od+OB/uAt7JDLR9ccCk52oCCQbV4qKl8U+FO3IaiwOJT6Tr7TE6piAfQnmuzjOLbMSSenIH
	TNmk78Q==
X-Gm-Gg: AZFdTZe5Y4/hlYrNdBKQBYtjCwd4CIgxX7bcK3NM4hIP3NLbY0ZGbQBpSbAGS3Xbz2n
	cMjZo+TdA5wJl9UN3OvX2Ev/VfV3TPeJ5wCHfykUWpiYviNnjz4qIoHRaiF0y/Xjoe6s5P2KMg9
	Zu1Y2ROiTgKbEF8iPAT5pYQBzac6GR0vISRYbE/wCxAzw8NUR261fRG6114kik68UjMMOjyNWCs
	tpyibkIvqxlDkRK/1J1T1GA0GdGkVihkTbcvTPpOWqKlKNgrxi/LOW8IxhyP8q/XoSk1A9Rhd4j
	Mbo+R/LECqTzNqGqLOpKIiFmJQnMSXojajOhnP2I4I9gb5FGKFqxWonCRWUSh7ENrit4L2ZmeN2
	9AMjn6IxbtL4MX4mjVfpixZtWuo0Plthyvv1kigkeS707Cx4AE09aAV1ZijGIpyIOK6GGxgAA33
	3MziGAx+uSvU0Wx+daWgm8ujAUVEiiw3YSQYRyss4Apaz4pTenligxBaBoAut74iy31rGHtjII+
	b3n36qmqDtOSxS9rlf2ki4W0HyPZuurOsUdaoNbHxKOIz30fR+TpNZiCTmpfRAEVSX4KkVHdSNX
	dThCfiR42+JtfRwHa2MsCbL0IzNCIHOE391ZisVEFxhA20t1ZVdlWu7bPia5bHozZv2WvltiZfU
	hSOCJyB5e/CJo7efzEQ==
X-Received: by 2002:a05:600c:548e:b0:4bc:28aa:96bf with SMTP id 5b1f17b1804b1-4bc34d43fdfmr128994355e9.23.1797250414149;
        Mon, 14 Dec 2026 04:13:34 -0800 (PST)
Message-ID: <bb9fc998-2b56-4c0b-877b-1a5d40c990f3@suse.com>
Date: Mon, 14 Dec 2026 13:13:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86emul: VPACK{S,U}SDW permit broadcast
From: Jan Beulich <jbeulich@suse.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
References: <cff52504-fecb-4e72-b6bd-44b83c720a24@suse.com>
Content-Language: en-US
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
In-Reply-To: <cff52504-fecb-4e72-b6bd-44b83c720a24@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797250414-C0AD8B50-92669111/0/0
X-purgate-type: clean
X-purgate-size: 379
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14.12.2026 13:03, Jan Beulich wrote:
> Unlike VPACK{S,U}SWB, which don't.
> 
> Fixes: 7520e6fc2f06 ("x86emul: support AVX512BW pack insns")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

I'm sorry, I sent this too early: The report also points out that the
feature checking is wrong for these. v2 coming.

Jan

