Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A2C606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EZMkLgDk
Received: from list by lists.xenproject.org with outflank-mailman.1519497.1707863 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbIEI-0001qV-4W; Wed, 09 Dec 2026 14:01:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519497.1707863; Wed, 09 Dec 2026 14:01:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbIEI-0001qO-1P; Wed, 09 Dec 2026 14:01:10 +0000
Received: by outflank-mailman (input) for mailman id 1519497;
 Wed, 09 Dec 2026 14:01:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbIEH-0001qI-7S
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:01:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbIEG-009LbS-1o
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 15:01:08 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b195f1d-bab6-0a2a0a5309dd-0a2a450ce81e-26
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 15:01:07 +0100
Received: from [209.85.128.50] (helo=mail-wm1-f50.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b195f21-f479-0a2a450c0019-d1558032ad42-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 15:01:05 +0100
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso9549855e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 06:01:05 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d3ee92sm41135475e9.1.2026.12.09.06.01.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 06:01:03 -0800 (PST)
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
        d=suse.com; s=google; t=1796824865; x=1797429665; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNBpQyIp3T1QsP7Nv6/1gCBjUej6xu+PYciZ4k39Wvs=;
        b=EZMkLgDkPYcMUn4CBOtukW1cVebSCK8awOkx6+zCuapvdV0OPLqhxn+NRunAcrpFRO
         bUcJqST3OqyLuZfNHIhbybMRALjyY/fmj+RQ3hVrfsYuMjVvs2nWcLhFtEDGrx7RHafS
         hafVGO8aflmEA49H1MO+6oTue2QbE1Tj7LFlMpVYk1IrPwOdqLK5NFf79f9Q7dTtv2ml
         Bvu9I+YE6Mp4+tokXOTZ65FtywJgbvaV9a3/b6/BGQ3H6Fb+FpN9iZtsKzXsv6WegpNP
         zoBnQMJqUKI29wId4AAFBS3zbIP6a+N3/6ArSZZrf1veTQ2jm4U9VmTKBaqOP3A8vk2B
         6X9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824865; x=1797429665;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rNBpQyIp3T1QsP7Nv6/1gCBjUej6xu+PYciZ4k39Wvs=;
        b=1mDCaFODbW9WjfhXmdCHQfETY5O9g16knsab8AHo7BUBebA5s0xqhcC3jDHnOYVpd8
         baCxvar5NsOkAklqJ+blbIMozQmM7h7LUxTD4O49zmPB/uuQ+PjWGDbX75kBsah/Caya
         CRpwxTuKP2y2OmFWaXMMihJyp9Q/3zjLwcFur28QS1dbwNhMlCuHyNPShX/oaWWVOwZ+
         CjCQjN3B5+WZTGtwy34q4yR+lu/bZsA0+MVHi+RDJZ3LvHa2uhwaIgD94Fjo9Rni1umD
         S4X8xN6YU5GOFVBNoM3wQPxTHjnmmICslNX5kKVct79GLfTw+P7fB2fUKs2z2R5vP8ZH
         y8dw==
X-Forwarded-Encrypted: i=1; AL+hErF8/msQ9FU2zmocjs+tDA8KEzbCjTasAi9bKDa6Hx7UxYD+WB9KeyTE52PFpJsaDYP3ipfOVp7eVPY=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+w1JF5JALCBDLY6+4AMFVFUtQeN/AhhVzPLsU/9NqUsEx3mJzh
	1YK8o7btbzrO60BqSyRS7gHU5SORacQOHpjmn3HuT4jNCiD/01asXcBac73SqT3M3w==
X-Gm-Gg: AZFdTZcfwDXpznOFuPlWLtG2OZU+8Dgu8cG32B03I/UYDmu0NVw/eCyrob/r30N/aaF
	BH/EjmW/zLzQgaEd4zsetzI8nMs8cAvcUkdlYNnf/+4XIyDbXaCxIlLSLqHUtqLLXvPS7Pv1YRo
	YBL3B65CDuwx3pkwMqe1l4MF0Gj66vQxN+PgaM9aleSK/Me6wQ+nj/Uho7yPEokUW4vZ7VTf0b5
	RRP1RVWPXKu/c+xQsamzrnZmF00To78Poj69eFU0KHwUQyaNmwXW1RHulmKobYl4EGH5u6I5rnF
	yUnS1Hfm99siVNmVSzx4fRzpTIN5yjQPBAm9oOT7vges/byvny4mFvLux2wh5XJUziroqwLULe1
	DsE+fo8CQEDJipyuVlxRZBp1LIYqO5SUAIkscrEedXeMP2xPpBgaFwWreARY5c6vMfclMPjVNjP
	k9HKcqZS1ocl4em5IIzzaVIwMJM9CC+xHYKu5SV5VMEs+BK4pTNUjuw59XcNx63o3GNUxsubG2w
	/xz26pvUnGBf4wq/2qCWz7+7OuKkvUur1hWWA3HWTeyGpetCv8K3ygzdc+0IivMD0GCbpwLNFfJ
	AWQ4w0HjLKDc2KqKNNLusTkPzoXwP1f97+E9Mbv70IzPOnmAsQO5tSkbKclUc0NxupDxqXu3gf9
	u/l4CdkzDnovmnkA=
X-Received: by 2002:a05:600c:c4a4:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bc0ed28519mr59781215e9.27.1796824863837;
        Wed, 09 Dec 2026 06:01:03 -0800 (PST)
Message-ID: <6358f2db-c4fe-4e51-870e-564cba770127@suse.com>
Date: Wed, 9 Dec 2026 15:01:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] xen/domain: make domain pause_count a plain
 unsigned int
To: Juergen Gross <jgross@suse.com>
Cc: Tamas K Lengyel <tamas@tklengyel.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261204071523.369318-1-jgross@suse.com>
 <20261204071523.369318-3-jgross@suse.com>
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
In-Reply-To: <20261204071523.369318-3-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796824865-02EDAA5B-35CCADB0/0/0
X-purgate-type: clean
X-purgate-size: 912
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 08:15, Juergen Gross wrote:
> Now that the domain's pause count is modified only under lock, there
> is no need to use atomic updates on it.
> 
> Make it a plain unsigned int.
> 
> Signed-off-by: Juergen Gross <jgross@suse.com>

I think a little more needs saying. The atomic accesses also provided e.g.
ordering guarantees. Taking ...

> @@ -1054,7 +1055,7 @@ static inline bool vcpu_runnable(const struct vcpu *v)
>  {
>      return !(v->pause_flags |
>               atomic_read(&v->pause_count) |
> -             atomic_read(&v->domain->pause_count));
> +             v->domain->pause_count);
>  }

... this example: If there wasn't the other atomic_read() here, the whole
function would become a possible subject to CSE or alike. Which may not be
what callers intend. I think the ACCESS_ONCE() need retaining; only the
atomic_t wrapping can (validly) be dropped.

Jan

