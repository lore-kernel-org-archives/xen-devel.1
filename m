Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8623D606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=J3yYMwcZ
Received: from list by lists.xenproject.org with outflank-mailman.1508716.1701588 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPz0-0002f2-6A; Tue, 01 Dec 2026 15:41:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508716.1701588; Tue, 01 Dec 2026 15:41:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPz0-0002ev-2c; Tue, 01 Dec 2026 15:41:30 +0000
Received: by outflank-mailman (input) for mailman id 1508716;
 Tue, 01 Dec 2026 15:41:28 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYPyy-0002em-Hs
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:41:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYPyx-008Rny-Qf
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:41:27 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0eea90-8faa-0a2a0a5109dd-0a2a45018a82-42
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:41:27 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0eeaa7-5bcc-0a2a45010019-d155dd30ed98-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:41:27 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so10074524f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 07:41:27 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:fefe:7cae:2734:b624:931a?
 (p200300cab72bfefe7cae2734b624931a.dip0.t-ipconnect.de.
 [2003:ca:b72b:fefe:7cae:2734:b624:931a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a680483sm72157151f8f.28.2026.12.01.07.41.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 07:41:26 -0800 (PST)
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
        d=suse.com; s=google; t=1796139687; x=1796744487; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ji5tREJ36P+lcFTGyAE7rxccB9zggajyfDHZ7lQBfKE=;
        b=J3yYMwcZ/toBj48sc8Z2FMEaaav6A9NuoEcCAWzmuPjuyGFNaEmewnOkM871SctC6u
         OrxrwwTT1W4NR7TfHqVdPyCAMPOPNKnSFFusKGJqHJOg9ClpXh06VuAdqyb+a+TQv7S/
         ZgHhQ3bIebDKdbKbkgYInor3CT72TxpyHX2fHmXeWzyqXak34CBpOe1ifv9hAGgP0kC5
         8/qqIC3+NUXrbp1F5xsonOI2FMoiyA6DKNpojwexevaEfatkGn+Xm29VkhL9Zy/aBtOQ
         GgTT7D3GFGf5AbNOaC4Insm/fDpC1PK0qNlKyrM+/Pd6CgxnoQVk9nIa7Yqivy3EbIt9
         letg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139687; x=1796744487;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ji5tREJ36P+lcFTGyAE7rxccB9zggajyfDHZ7lQBfKE=;
        b=kGHpxF3FNeauvOBiFLk+z7dpLLNKhYbRrh9rFFF1SUjH/6WSMrXQswZ22YMunI6Gyd
         merH3YpTFpRY7OV5n8ADo0dmaXodVlzGD+ZgqtADf/ho5czvCGtFt9PGmf9WNCC7mL2v
         LBq44KDq8NVbcQLTUvzdq9QwRqluVz1wHCmwzYgMBA3e50UfPgpyk6UkVUEaGjkt5RF4
         GlH7tFn0WQRWavFREIvD+kIslIOtIJm1rcMX5PvTgaSRJDWS087+qtY7XhnMc16OmtQR
         Lix/UhDc5UZu+ym1XQ0kKzFBl7Iqfj2ggs1tjFhCM3TljsVYIDzrImCrJ2yOesY7caiG
         BCtg==
X-Forwarded-Encrypted: i=1; AL+hErFTlg3OmEbIedqMcTLXysIGaKHyzJXm4Jl/NJUZXlg91RuvxfqxiGar/q8uK+6LKov2QlGYNhfZNY0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8wMJK4bjO6WX52zDi7Fh2oVo9+ui4SLb6vH8DqMrZ1ua6g18+A
	XMGWd87UP5292cLEJQ96I/C3TFswOD2SARCLpw5kXmuG26RuVemVo+FxCYxxn60qZA==
X-Gm-Gg: AZFdTZd/Z5pDGYZxvZU9Hv1N7fXBsuyRKYlbS2MPCLBBEDfVz76DSNO0rtoLJmbBxtl
	hE+mKFO5H0jZrymODb8PWZNKTucCgDl0bWZS6u8JxLjhJW656Ng0CjA64YMbvFsh0a5q+cX6ewK
	Du62+cNQXyYT38oO7KnfCbOhmEPFieNhIsmiRiJnnNohSnd3SHOhUsjE+5ZWbgKO3EtvkbWfGhJ
	lEwbobIJddlgqR46TfG1QsfpFsF+Q4D7KVB+Dvn6NeONSWI4nplUunpm6XY0EAsjmLxoPPsyGeX
	s+U9NRHM009hBZMF1FYiclganqme5jyQHT8AaA+xlXvzEwmeqBoazi7rP5M/qSIAMzpROfCpBam
	6f0LEeJmBPqwqjHNbLV5FkHEQllp0SW9eZFU1GvpKbLV2M3uCcov3E/gbujfok7mXiAOZwGfwjm
	LHYAoYBeok1uCxozFF9LVHaBEbzwn7QG0YMn5sQI1EZET9KGFjmfpijt+rr6k3Dg93VK88b3JXL
	/eLK16OJDksIzsWFv9lJDwmTufVdFvPp3cBC5fbJfZ5FfvPz6tSJk1CdpiJCVeWCWbnHOQUch7d
	6M3MwE4r6Kl1SCzujsa27VpAClUHLzQSfS1JBtU3Sdhcf/YwO5pxSa5+mmVNg3306/u0Y46K2G1
	KvYuBm5RZiy4BcHFsfnIZUaIrImKM2eBCZnR0WaCa8M62aNP0vP/T6PuePjiv
X-Received: by 2002:a05:6000:41d2:b0:48b:1296:52ec with SMTP id ffacd0b85a97d-4abb0c5d65amr69561074f8f.18.1796139687098;
        Tue, 01 Dec 2026 07:41:27 -0800 (PST)
Message-ID: <42c39b85-42ab-4fec-8210-028ac3adf3c3@suse.com>
Date: Tue, 1 Dec 2026 16:41:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] tools/symbols: skip names exceeding the runtime
 limit
To: Mykola Kvach <Mykola_Kvach@epam.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <cover.1794852738.git.mykola_kvach@epam.com>
 <af6fb26652a3b9f51e5be5bb09b26f5a9d1bbccb.1794852738.git.mykola_kvach@epam.com>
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
In-Reply-To: <af6fb26652a3b9f51e5be5bb09b26f5a9d1bbccb.1794852738.git.mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796139687-4F3425FD-05A7375C/0/0
X-purgate-type: clean
X-purgate-size: 1799
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16.11.2026 20:24, Mykola Kvach wrote:
> The runtime lookup buffers hold KSYM_NAME_LEN bytes (128), but the
> generator accepts longer names. SYSV input prefixes local symbols
> with their filename, so an absolute assembly source path can make a
> name too long even when the symbol itself is short.
> 
> On an Orange Pi 5 debug build this crashed Xen at boot: during the
> test_symbols() constructor, symbols_lookup_by_name() expanded the
> 145-byte name ending in mmu/head.S#identity_mapping_removed into a
> 128-byte buffer, overwriting the saved frame pointer and return address.
> 
> Report and skip names of KSYM_NAME_LEN bytes or more, as Linux does.
> Check the complete name in read_symbol(), after adding the filename
> prefix. Keep --xensyms maps complete: they are not loaded into Xen.
> 
> Fixes: d37d63d4b548 ("symbols: prefix static symbols with their source file names")
> Assisted-by: Codex:GPT-6.1
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Jan Beulich <jbeulich@suse.com>
with ...

> --- a/xen/tools/symbols.c
> +++ b/xen/tools/symbols.c
> @@ -178,6 +178,14 @@ static int read_symbol(FILE *in, struct sym_entry *s)
>  		*sym++ = '#';
>  	}
>  	strcpy(sym, str);
> +	/* Only the table loaded into Xen is limited, not --xensyms maps. */
> +	if (!map_only && s->len - 1 >= KSYM_NAME_LEN) {
> +		fprintf(stderr,
> +			"Ignoring symbol '%s': too long (%u bytes, maximum %u)\n",
> +			SYMBOL_NAME(s), s->len - 1, KSYM_NAME_LEN - 1);
> +		free(s->sym);
> +		goto skip_tail;
> +	}
>  	if (sort_by_name || map_only)
>  		s->orig_symbol = strdup(SYMBOL_NAME(s));
>  	s->type = stype; /* As s->sym[0] may end up mangled. */

... blank lines added before and after the code you add. Happy to do so
while committing.

Jan

