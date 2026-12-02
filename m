Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5849A606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DDsOC96A
Received: from list by lists.xenproject.org with outflank-mailman.1510661.1703362 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlx0-0002LR-Bw; Wed, 02 Dec 2026 15:08:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510661.1703362; Wed, 02 Dec 2026 15:08:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlx0-0002LJ-7d; Wed, 02 Dec 2026 15:08:54 +0000
Received: by outflank-mailman (input) for mailman id 1510661;
 Wed, 02 Dec 2026 15:08:52 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYlwy-0002LB-J7
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:08:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYlwx-00GWWT-7M
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 16:08:51 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b103477-e002-0a2a0a5209dd-0a2a4509a4a8-42
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 16:08:51 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b103482-be1a-0a2a45090019-d1558031e961-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 16:08:51 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so136308585e9.3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 07:08:50 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb85399d52sm1032083735e9.6.2026.12.02.07.08.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 07:08:50 -0800 (PST)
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
        d=suse.com; s=google; t=1796224130; x=1796828930; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eij8P6bdcMGQd8mqpwck/UMzZWmqCmu/pcF2X+WQpxk=;
        b=DDsOC96A535JcfCi9J1JwCgmhAqnHYH+EdZnOObfKYFVanVgKGRXAUuRvM2Wypt4dW
         /hOljXKiMPSQdeYurucE+OfkD5nnYQSBUTyfAxvZsanSR2s3RQOcfGfXPKhqR9duIM+r
         tWWB6kax30iN/FeMJvH5aRVB6tIOYKsfYPFKGQFV25LLz5YAoap36u1CBWJDz+BNMlrg
         jZkkzem23hqnuzib4zIeiKgKTXgEdhmja6R7dic85z88eAjJkmmZ0z1lORbn3/ardxj9
         wwxpSXqlWooiEOXMEZIBt2pV6CtXmgLkshaHgYN36o/p3ArxewX5agjYf6hCyntvMLBz
         jfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224130; x=1796828930;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eij8P6bdcMGQd8mqpwck/UMzZWmqCmu/pcF2X+WQpxk=;
        b=eGqBdqaLchvvzGMZZRc4Ey8G5oOtpJL3b2jCWVs44iGsO3y+M3n7AWQKoRsBaVBFWO
         H6t7x+9R0CbwU/VUzvX95EbrKPNMahA66FhqpP2Q2xmimLvGv4j1sJmzazg4fjmtZp/B
         0K74JWPhot3waiV59xTBK2VX08aN96VvlgJhL6RDxULgqubi3Qev+yFLUQEF416iKWTH
         BBMaxNnjUAfzTSFPGoWs8g09Xxd3EZqWKHhP8lg43tSTISmVcgLWqaHsv5/k/eW8E3oe
         yignOicfKsmRwOnd0zH8/SB++tAj4oRIj5eQr0dmJkHOHtxo/6GAyH2kSfLuX+CEGCx4
         FjmQ==
X-Forwarded-Encrypted: i=1; AL+hErGRRSiAvT7DxbghwvwwklDbSHNHNASbXZOTCi4IyZt2uVHZsn/Nel0pA7/HmmONeDbZaSguM9e1hiw=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+uPHnjcyibY2l9yFqpZ8ukRUny/UdorwdysSBj78Cl28aje7xs
	mmfNnjn9mvLmZgTEgE/M0NBvNJ6M/b0N9Mqi8OsolWOTp7cjBulRmr39YBjk7hjp9A==
X-Gm-Gg: AZFdTZcIcb1O9y5lDILRJXqAWKsqJerZ57VAbBhhQ5TIL+hN9SJqt9YY4x5FwbcvYC4
	9TUrczxAyPwlOAqkLvQDceFsA6cW0azA56uSO5783Bai2NZdM6xBGwpqWiiZszpl7LWjy0Iji9G
	BxqkzNjfwqSHjR1U/vBcIO/DofWaqN7GhPjhSgp9Z13PCGNZP6JELwC0fJ84115FUUXqPQHvy9F
	LvbexYVuzKeQWxXt1Jm4i8o1duwYWRNohGRBICe8qaDRh3z9tcadpQaCMKFz+SIX0BExFn0Aa3L
	2QjSuzVJOAhlDzXeIloHydgV0h9D+9RoFGLki4B5p1mh3Vbf9eZCJ3TTD6VhfmyJNGV2Uhve82J
	QqeDdmPUyvGVdj7hvsTreelpzJnVYHfgXhsWIcgF1Y5IH9qovE7yt5HWp5WcdwOeXwG/1VFjYt6
	eyi2EyWVt0dOB2j2vl/nvouB7qM3J+GvkkagtIvEb6wiN88rNxG2grpyg8XWagYxg3vBSAkzT5d
	xkxYIVuluNt1QtxvIrW0svItUtgL2A1JNypIgmOsRm4StzPPP4dpSGCAzh4IZADyKqX67kuQvZz
	bTliayn0Xj1v2DPYbkhHbtxLw8tA9jDTFP2K0MPuzub3pSm4w7Aet4RKpkYiFyJPD3DBu2tmW0V
	fwOK+7VINSctskcXF
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr515117075e9.25.1796224130515;
        Wed, 02 Dec 2026 07:08:50 -0800 (PST)
Message-ID: <c70f5b2e-47e9-4962-8200-8fafc41ff8dd@suse.com>
Date: Wed, 2 Dec 2026 16:08:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 01/65] x86/mm: mask _PAGE_AVAIL0 out of
 populate_perdomain_mapping()'s flags
To: George Dunlap <gwd@xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
 <20261201-asi-hvm-v8-1-ccdab7ae3032@xenproject.org>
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
In-Reply-To: <20261201-asi-hvm-v8-1-ccdab7ae3032@xenproject.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796224131-FD469034-499A23A0/0/0
X-purgate-type: clean
X-purgate-size: 1009
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 12:17, George Dunlap wrote:
> In the per-domain area, _PAGE_AVAIL0 in an L1 entry marks a page owned
> by the area itself: destroy_perdomain_mapping() frees the page of any
> present entry carrying it.  populate_perdomain_mapping() maps pages
> owned by its caller, with the page-table flags the caller passes.  If
> those flags included _PAGE_AVAIL0, tearing the mapping down would free
> the caller's page, and the caller would then free it a second time.
> 
> Nothing prevents a caller from passing it.  Assert that the bit is
> clear, and mask it out, so that release builds install an ordinary
> mapping of the caller's page: dropping a bit that does not belong there
> is preferable to crashing.
> 
> Fixes: 9f9e2532c20d ("x86/mm: introduce populate_perdomain_mapping()")
> Suggested-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Assisted-by: Claude Code:claude-opus-5-5
> Signed-off-by: George Dunlap <gwd@xenproject.org>

Acked-by: Jan Beulich <jbeulich@suse.com>


