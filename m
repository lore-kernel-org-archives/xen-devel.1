Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFA9606A337
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gh991eAR
Received: from list by lists.xenproject.org with outflank-mailman.1517386.1706204 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXEZ-0004RF-KJ; Mon, 07 Dec 2026 11:50:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517386.1706204; Mon, 07 Dec 2026 11:50:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXEZ-0004R8-HT; Mon, 07 Dec 2026 11:50:19 +0000
Received: by outflank-mailman (input) for mailman id 1517386;
 Mon, 07 Dec 2026 11:50:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaXEX-0004R2-Jk
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:50:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaXEW-008trj-Vx
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:50:17 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b169d6e-2eae-0a2a0a5409dd-0a2a4508d074-32
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:50:16 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b169d78-f659-0a2a45080019-d155dd32a9ff-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:50:16 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso2881280f8f.1
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 03:50:16 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17426821asm23875279f8f.45.2026.12.07.03.50.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 03:50:16 -0800 (PST)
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
        d=suse.com; s=google; t=1796644216; x=1797249016; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wvsep71D8Pm7Fz+hhIVSn3UFHN3OIEOrbCiVkFKuvWg=;
        b=gh991eARYguUlopldT9TrRloE/gHJlISh+EkKK9BIKwVozF7XhuJxwkSAdQKyQw4Uf
         1AVzFlNkdah1Mv7hP2/kLIyYfwvCNxdMnvOf/C4XJCObNdnwbMNohDKeY91sV2DjwygD
         tqG3FIovmlVS8a0Z/Zz3DiJBAsdqbr9IXPD74GVIYhVz0V2/SbTBEOlO6upGOoV88sqX
         +2YhH3M33M2+3ci5K9etr7eew7cbg9xd3lwoKXJssLjjn0OqAK0S3OLEM19eN1gGwolj
         HqHVvjFb3iYYuX/Arf0YoHIlRnaBhNL5++q2femg9uqus5L1hpf0XBdaI9Uq4JyQY+/s
         FUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644216; x=1797249016;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wvsep71D8Pm7Fz+hhIVSn3UFHN3OIEOrbCiVkFKuvWg=;
        b=MQdJ7n3+Ahx9Sp5nJEt0qxOpFlH4hh5c5wFknzBAI+BqU6cIKk8rloECrMVBVEtl3r
         bLE386E+uw6QBn60aFRPXBLl/5/AnHOzmizjmdeF4vpd/dR1Yx/sri3gMjV5NCkBEJV7
         346NcsgLdJaMY4JDu+0aAuXM635vmNPVchRuJVuyDU8LaO5McI4sw91b9aX/WPJdXma2
         E63f/3I1NWmTuqnjCb1kIV38D2jZYwqQeeqJ7F4oyhogMAPlJLvMCl8c0P6SW6DWc5BC
         j50S1SdFSETYVjd611Qzf4H1g2F5KcnSHD0Hi3l8Dh+ca/5+HSVk8hhRVKWwBnVKk5MF
         60HQ==
X-Forwarded-Encrypted: i=1; AL+hErENaSZVQxmL4Xx45/z0lYGHM7S0oQjz0KHwzyREmL9ERV2t/sNBuTaQE9KPFyZ8+dbDkYS/SiIsZY4=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGRzAZrBRY+O9qpTRWblZPCait1KIk2geqncP0a4COb9WqyXFBb
	d1WwY6iVFXDIPa2OxKJjQNlrrXmjHi43pMGNkx9kgNS6A7erBOt0kr+a6xGFNLko7w==
X-Gm-Gg: AZFdTZchuj0DmvwCQr4rbjbDcjKt9ZOeT9gri78lpcNUMEgltlqaGIe1E48QgFehdVl
	FwJSQvCXaAmPWld2Rp7XXF7hiC0DxMClHvhiu9i62Z0tkrwojYuYfHxNEtqDeGwI2Bezd6yFisv
	kTKIJ1HiZXakNIIn80v9DvaHPHZo1bQq/2u8FLjZ78Ix8oTs3xd1YiwWbcWXW48qqTRI9D1tHsj
	avChdGVO0cY+eFQzqh/DoRQ75BQTPFr2Wnm7vVy3l8zOkvm7Y3EZPgZ9Krlql/fkdW5dtyjXxNW
	3AvoNII2jEVfFPFL2yXNhEICouNKSWIOWY2RSSE28cfC8BefPgA3FQv4lrYYzxuh2DNahv6ofop
	JI6UPDZuI5ENB7UF8jQy6PYi4x+ucVRPEcYxBFcdxt9SxxW0DldCX153dtV+tWRUzhQOri1jWVa
	7BkREKeREUxgoqfNk7tIo6pdSO9Pi7fRJ3Lau3WGdzJjXKxLdKZw3xcX/yLDxKAphtu8QCcH4Rm
	OpTRorSCJNHghS8mdEU6GU1im3ocg7WNaq7tmarUpKLmCop0XPgM3C8ZpywhqMy6vtYVOkAGggH
	Yv/tGJPsGDKSq9NZCXVbtgdD7xPTyxQlqOO/gsTE6p/aCNyl7pggVvr6kk0UefIXATkZQqzkKbM
	0aWwpthjIaE4y1bY=
X-Received: by 2002:a05:6000:2209:b0:491:c392:1f31 with SMTP id ffacd0b85a97d-4cf4c5c25c9mr29134780f8f.28.1796644216257;
        Mon, 07 Dec 2026 03:50:16 -0800 (PST)
Message-ID: <602e03c7-c1f6-44d4-91b1-4ab472edbdf4@suse.com>
Date: Mon, 7 Dec 2026 12:50:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xmalloc: correct _xrealloc() for large or changing
 alignment
To: Stephen Cheng <stephen.cheng@citrix.com>
Cc: andrew.cooper3@citrix.com, anthony.perard@vates.tech, julien@xen.org,
 michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org,
 xen-devel@lists.xenproject.org
References: <b1ea2805-fffa-42f2-914a-abfcbd748c9d@suse.com>
 <20261204025555.436959-1-stephen.cheng@citrix.com>
 <2dfc3602-e4a0-423a-abcd-3ea95399cd33@suse.com>
 <20261204090308.28785-1-stephen.cheng@citrix.com>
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
In-Reply-To: <20261204090308.28785-1-stephen.cheng@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1796644216-DFCD387B-14F24739/0/0
X-purgate-type: clean
X-purgate-size: 2470
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 10:03, Stephen Cheng wrote:
> On 04/12/2026 08:11, Jan Beulich wrote:
>> Upon looking more closely, I think the code is correct as-is. curr_size
>> describes the full block (from p0), and what we want to subtract is the
>> padding size that add_padding() inserts. The (possible) amount of
>> (original) tail padding doesn't matter. Whether we read into tail
>> padding isn't overly important, I think - maybe that you you meant with
>> "harmless". If we wanted to be more precise no matter whether size grows
>> or shrinks, I think it would need to be
>> min(curr_size - min(p - p0, ptr - p0)). Yet that extra complexity
>> doesn't look warranted.
> 
> Thanks for looking at it again. I also looked more closely after your
> reply, and I should not have said "harmless", sorry. As you said in
> your earlier reply, reading past the end of a block is rarely harmless.
> 
> The read is not only into tail padding. When the pointer moves down, it
> can go up to (ptr - p) bytes past the end of the block. If the block is
> the last one in its pool page, that is past the end of the page. On x86
> the directmap only maps RAM, so the next page may not be mapped.
> 
> For example, _xmalloc(32, 64) gets an 80-byte block at p0 = 0x10, so
> the block ends at 0x60 and ptr = 0x40 (48 bytes of padding). Then
> _xrealloc(ptr, 80, MEM_ALIGN) re-uses the block with p = 0x10, and
> memmove() reads 80 bytes from 0x40, up to 0x90. That is 48 bytes past
> the end of the block:
> 
>     0x10          0x40          0x60          0x90
>     +-------------+-------------+ - - - - - - -
>     |   padding   |  old data   |  next block
>     +-------------+-------------+ - - - - - - -
>     p0, new p     ptr           block end
> 
>                   |<---- memmove() reads ---->|
> 
> This needs the pointer to move down, the block to be the last one in
> its page, and the next page to be unmapped, so it is unlikely. But the
> fix is small.
> 
> Unless I am missing something, min(curr_size - (ptr - p0), size) is
> enough in both directions: the re-use check already makes sure size fits
> after the new pointer, so only the old pointer needs the limit.

Yes, upon further thought I agree, in particular when putting it this way
(clarifying which of the arguments of min() apply to which of the first
two arguments of memmove()).

> But of course it is your call.

Well, it can't be my call if there's a bug.

Jan

