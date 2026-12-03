Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A4A606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YMaaSiqJ
Received: from list by lists.xenproject.org with outflank-mailman.1511915.1704264 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2qs-00043k-Tx; Thu, 03 Dec 2026 09:11:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511915.1704264; Thu, 03 Dec 2026 09:11:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2qs-00043d-QV; Thu, 03 Dec 2026 09:11:42 +0000
Received: by outflank-mailman (input) for mailman id 1511915;
 Thu, 03 Dec 2026 09:11:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ2qr-00043V-H6
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:11:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ2qq-003Nm3-Hy
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:11:40 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b11323e-2eae-0a2a0a5409dd-0a2a450692c6-48
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 10:11:40 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b11324c-195a-0a2a45060019-d1558030d41d-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 10:11:40 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so129306565e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:11:40 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm87678035e9.11.2026.12.03.01.11.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 01:11:39 -0800 (PST)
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
        d=suse.com; s=google; t=1796289100; x=1796893900; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7MCPr4BV4TRo0I7cZ62Y8koA4f2q0C6rHMEY6qfNSFk=;
        b=YMaaSiqJhYV79jLdEL7+btvD7NSjmDxxtNbmil1ab3iSqnNK7OneeuSJw7OsoZ9BzQ
         dFdMlgUJ6OPdLTJ0in4AOCYA0VOPwv4KkTmwfDDGA6MvRBrEYnkRCFWVkaxshezlu3Q+
         vzM/vpm4Wono+lW8RZ4wfhMzBwgqXK4nvoMPRjgoKOAwupBsG48F7xW8tm4+vJQ096jU
         Wo55UDq3TqJDJO4XUdyL2eNR8CTLBpYD3l7JHmYA9Re/P7yok6QpRApJVoPo3PtsXzbc
         EKXOhZDX7xNtH8oA8IvKiXFQVIfMb1ZoVGYxa1LU+rEnteyhUSbE21Uh+T09XhpB2sML
         mddQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289100; x=1796893900;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MCPr4BV4TRo0I7cZ62Y8koA4f2q0C6rHMEY6qfNSFk=;
        b=slUUf4oUBTlMW9qXTR+N0wKEKtqytbjdwJsEvs/DwQV9m4KbQh0qeuiGniILXaWuPw
         HAHFOEihi7/eQblqn8TypaQPo3db1jcv2w0Puw6fjERV8iEnWRfKXtpeAJ7k/f+tzsdU
         ZlYtKeCRMvBacefjnV08ulbwWSRwVgyFa8hW/CaauQVVzP0abZhkM1wkCsCrX3oFF4n6
         7bLP4tx38hVF0mVMAB/hFSyTjy2SZqltDn3S2HC+34hdVOBHT/u3W7mZnHZX2yLAJoF1
         bpklZAcot/3ceFHwWEY0dUNa740zEpzRrNtMtSXMV4RQ5LWx2AYuvSwUiOg/KWR1zicA
         R+KA==
X-Forwarded-Encrypted: i=1; AL+hErFqanw0pgBEgOCBUqjXopcxMpAAVwgDN1ah4RnCpyiT0la31BSC+79NgM4fFxIJJ9GsQ4WjGFuXaog=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/+xXSXnTfNnrGh+sOBeLms+0jln+8n7tq6fj8AsWcC++L62ZpN
	zZmlwht/rZS7XmSW7mwLdVcEzozYsccRzHLweo8WJdMNOzcdsj3KBBe3TOYxUAq37w==
X-Gm-Gg: AZFdTZfFpq3PwJ6TJb++jw31UGHUCvHGUstezf1nywXB3m60IPiRFV3L5Oy4G/DC9Hi
	1P0/NZOAqwhd0d0xg8rds1pESaAMjtqYoMnIXvd3oXtIXcYSLUk03cn8tqlGA5oE/GKjjuqBrtc
	SG6mZ+OSnzJ4AtzpDa4/jnnQgKJO8tt0j3lG2V4+dUQBVNwhXCrByr1lIqpDK61Xqu3hmzB/qYI
	bVJbs/08ONyMP1AcUiA4l1Tzj0ugMqhDhlKeaSiAJtEK7OtOEvdyvN2e0AXkSN/DGjYHvmee1IB
	QMa6eJmaM0/7JKKQgXW5fMhNiV1tRVl5V9J4Pz5llWYE3Qjg+gHlGiK0QwsWveYO/WnC9dwE70h
	G3CKLGkmh80bsSAdkuG3PmprADu4ATHWi2Z9L0RgvdxsWjsCg1pBwtj9B6pZXxy4sAsn87kTtuk
	ql5PGXw9VAEM1neBhUXzxK61CyPBayajeVsihTpm6Cy0zkSw+KSRBfj4RTy+ES2zBVuC+juEAUv
	nEg0QO58lxwFnZkuDX8QcBXmCnZEMqvbUgqhxaZOg/YRQRtQk5DhudS2T7f3t4BQYIB9Zl0FhT1
	W7TtV3k9FULt+dVa6QQlXKZ927PN1ZkprfArl97LAYOK2VOZhl2zO6v+PHhIW6ppVF7dknbp4pY
	/GMyvM+wHtVenT1NR
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bb88944bf5mr832720605e9.35.1796289099888;
        Thu, 03 Dec 2026 01:11:39 -0800 (PST)
Message-ID: <cfe9e6f6-3c13-4076-a7a7-c8e747d1d26f@suse.com>
Date: Thu, 3 Dec 2026 10:11:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xmalloc: correct _xrealloc() for large or changing
 alignment
To: Stephen Cheng <stephen.cheng@citrix.com>
Cc: andrew.cooper3@citrix.com, anthony.perard@vates.tech, julien@xen.org,
 michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org,
 xen-devel@lists.xenproject.org
References: <98b59682-fb65-4403-9f67-45404d898550@suse.com>
 <20261203080649.291044-1-stephen.cheng@citrix.com>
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
In-Reply-To: <20261203080649.291044-1-stephen.cheng@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1796289100-FD40B77B-BBB9E3C6/0/0
X-purgate-type: clean
X-purgate-size: 1633
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.2026 09:06, Stephen Cheng wrote:
> On 25/11/2026 08:35, Jan Beulich wrote:
>> --- a/xen/common/xmalloc_tlsf.c
>> +++ b/xen/common/xmalloc_tlsf.c
>> @@ -681,13 +681,20 @@ void *_xrealloc(void *ptr, unsigned long
>>
>>          if ( tmp_size <= curr_size )
>>          {
>> +            void *p0 = p;
>> +
>>              /* Add alignment padding. */
>>              p = add_padding(p, align);
>>
>>              ASSERT(!((unsigned long)p & (align - 1)));
>>
>> -            return p;
>> +            if ( p == ptr )
>> +                return ptr;
>> +
>> +            return memmove(p, ptr, min(curr_size - (p - p0), size));
>>          }
> 
> When the alignment gets larger, the new p can be above ptr. Then
> add_padding() writes the padding marker (b->size = pad | FREE_BLOCK at
> p - 8) inside the old data, before memmove() copies it. So 4 bytes of
> the data are lost.
> 
> Would it be simpler to keep the block only when ptr itself can stay, and
> take the _xmalloc() path otherwise? Like the page-aligned path above:
> 
>         if ( !((unsigned long)ptr & (align - 1)) &&
>              size <= curr_size - (ptr - p) )
>             return ptr;
> 
>         curr_size -= ptr - p;
> 
> Then nothing needs moving inside the block. As you mentioned, no in-tree
> caller changes the alignment, so the extra allocation should not matter.

Hmm, I'd like to avoid discouraging use of xrealloc() because of it being
incapable to re-use the same block. Granted uses with changing alignment
are relatively unlikely, but still. v2 coming. Thanks for pointing out
this issue.

Jan

