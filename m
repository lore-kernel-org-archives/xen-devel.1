Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7986D606A31F
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=A6fcrslM
Received: from list by lists.xenproject.org with outflank-mailman.1517087.1705859 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaU1U-0002kb-MW; Mon, 07 Dec 2026 08:24:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517087.1705859; Mon, 07 Dec 2026 08:24:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaU1U-0002kU-Jl; Mon, 07 Dec 2026 08:24:36 +0000
Received: by outflank-mailman (input) for mailman id 1517087;
 Mon, 07 Dec 2026 08:24:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaU1T-0002kO-K7
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 08:24:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaU1S-001JUI-I1
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 09:24:34 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b166d31-e002-0a2a0a5209dd-0a2a4508cc06-38
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 09:24:34 +0100
Received: from [209.85.221.46] (helo=mail-wr1-f46.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b166d42-f659-0a2a45080019-d155dd2ec153-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 09:24:34 +0100
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so1621547f8f.3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 00:24:34 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435daf3sm22131643f8f.49.2026.12.07.00.24.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 00:24:33 -0800 (PST)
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
        d=suse.com; s=google; t=1796631874; x=1797236674; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VNw+iP804d0W0E0Pygj3YGOXvFNCKCfuSQwH10a9cng=;
        b=A6fcrslMjO7DuD67/pvj5i5Cqtp64jpnQ/kkHmn+SQNjoegFBGEWlMCu36fEGd8qOX
         I242Jm0wBuG/KDBJQ4VjH2buriSDVvqzpfu5aZTlYxi8AXhZ0E0NP/c7gOH3sR32A/mQ
         2JkK5EXo6E/y7h/pOwjE01mn1EWQ3AtZh6DEfPh84lD3pEQWrqtij+VY0+AwK1+WMa4T
         ZahPmswKPID3RDAS0zWAu16BzT020RlmB7jUTEVkvEyGn5L3kLJBP7Ue2T8GULQxKQOg
         PWlETC/BAz55qlDIhGAqKNwzgi6RhN6tyOwEc5EvjAf4gQdZsD88F0WJ0ymto0dTzu3X
         G+8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631874; x=1797236674;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNw+iP804d0W0E0Pygj3YGOXvFNCKCfuSQwH10a9cng=;
        b=KShbcbyGt6Jq1BdaFqqNoRKc7udChXhvCuS7CV3CjO4Hn+dKe9DPvP52prdxO+1pWh
         Bk8EDI3rro0DusxcYqJnT/bDnSAefsIXs5yLPW0BsXsFWnLpKjHZtT2Qus5/i1Umsv4g
         IqsuWU+m37MrlzF6x6ikYW3HAWKELeFrOSTU+66zu4lJs2/Anewd9ct92Gb1BSHcwBCO
         97qkXQTFT7OODhgwzVoFOCsrlPSosSfk9RtpJXMxJUCrMd4S2t4zw5pKIP+fBU0t3G3h
         oMnRRUaW5tzs/7BPeSOH1CKp7+t6nxs+V2XVNT7pN944ObwjBW2/0BrP0W3PMnnPARLv
         WjlQ==
X-Forwarded-Encrypted: i=1; AL+hErFbG3t8TuC5/pCTJjRsXBquvDCNsKGOXUnr4oq9CegAAptJQlrkaveHdEgZ3UTGQVC9QupPo0MVIyM=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHykmOLXDB/5ebf4xc//BkoVawYGJpr7BRtzJ5RRpDBbcZysAfg
	zBjxkIXrTC3iUXpL9GSIsjUTqawXl63KFI0cts1m4afFXBHmOvWvEhsppidNNibqvA==
X-Gm-Gg: AZFdTZcEkLjH5ufq+4uwYp465WRPOdbPMl2PhtOaFjZ835YuPYwfKhIOLne1JVza3wc
	PGOXwPuIt1HObtn3gr3AxCXWNcI6iwRVFBgxHp5NaTUmkb8Pm0QKPTEqVteXNsg2Pt/j60eyFjn
	rR/FCheAlVLcSMsxobVu/2vvps5awsK4iU9dlfx4x6zl/q6ImSIwzPj8p6R2/eo3z7cRhCstzO5
	eFgmj198o3rki1w+yu82i8QgIxdA59/Nvzgqk/7ke0y75wXX1UM1zQ+qpnRAQElJ2CeGftsX2XJ
	7lwZy67MAYxJIH0oVePeKCPrcdjnS6EEN3pjVD/3iXMTfxA5P3YbIw4gV76G76tmUA6votf6IcL
	thiQ31mg3xPRkJrpp6lrJn9y2/vtpKDdcYTeb9adY17nBjn2/ig69pmXw7GmBeAbcj2kYfvblbq
	QgDlFGxuTmm1YQ6zGzIHnKPogxSR639j3wCamw80qJKwvzDYZ26nFOGm9fy7MSy+t+qozul/uM2
	LubJMFzLLGH9YLcuVtOSL+yRlS3rws2diOQ9wIQ5+4WGkC65N3pHeo0kfnUL4i/mgHLdXhbEYAE
	bcC5z0CQgNtWZALFKEtUazUkFCkM464A4Z2GuxMb6aV7RYMG90zX2xxO4ONfbPPQB9u/5Af72f7
	YnnlCdrRtJxtrSRGCSfh+drCnCMJQvbhlFBmm
X-Received: by 2002:a05:6000:4518:b0:4ce:4963:cbd8 with SMTP id ffacd0b85a97d-4d1e291e142mr11603164f8f.1.1796631873878;
        Mon, 07 Dec 2026 00:24:33 -0800 (PST)
Message-ID: <11a21591-3bd3-4875-aa21-237f74b35068@suse.com>
Date: Mon, 7 Dec 2026 09:24:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 05/28] x86/hvm: cleanup svm_create_vmcb()
To: Andrew Cooper <andrew.cooper3@citrix.com>, dmukhin@ford.com
Cc: jason.andryuk@amd.com, roger@xenproject.org, teddy.astie@vates.tech,
 dmukhin@xen.org, xen-devel@lists.xenproject.org
References: <20261105013347.719392-1-dmukhin@ford.com>
 <20261105013347.719392-6-dmukhin@ford.com>
 <86bf2afd-45c2-46a4-b367-65c546b0af38@citrix.com>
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
In-Reply-To: <86bf2afd-45c2-46a4-b367-65c546b0af38@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1796631874-CD34D87B-244FA4CE/0/0
X-purgate-type: clean
X-purgate-size: 1879
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06.11.2026 19:05, Andrew Cooper wrote:
> On 05/11/2026 1:33 am, dmukhin@ford.com wrote:
>> From: Denis Mukhin <dmukhin@ford.com>
>>
>> svm_create_vmcb() does not need to be idempotent because in case of
>> failure caller must call svm_destroy_vmcb().
>>
>> Simplify code in svm_create_vmcb() to account for that.
> 
> This is more complicated than it seems.
> 
> There are two paths which need to clean up a struct vcpu:
> 1) The domain_kill hypercall (i.e. clean destruction)
> 2) A failure within vcpu_create()
> 
> Nowadays, both vcpu and domain create() end up calling back into the
> relevant destroy paths.  This is some work I started a long time ago and
> never managed to finish.
> 
> We had a number of memory leaks because each init/create function was
> required to clean up after itself, and several did this incorrectly.  It
> was also wasteful because we had duplicated cleanup code.
> 
> At the moment, both vcpu_create() and hvm_vcpu_initialise() will call
> the relevant destruction path.
> 
> In the future, we want to remove all the create() error handling except
> from the top-level, because that removes the duplication.  However this
> is a large task and it's the common/arch boundary where it gets
> particularly hard to organise safely.
> 
> 
> Anyway.  We can take this patch with an adjusted commit message.  In
> particular, saying that the "caller must call ..." is a hope, rather
> than a clear statement that this is how the code behaves.  I suggest
> something like:
> 
> ---8<---
> svm_create_vmcb() does not need to do error handling itself because
> vcpu_create() handles this at the top level by calling vcpu_destroy().
> ---8<---

If only this was true:

static void vcpu_destroy(struct vcpu *v)
{
    free_vcpu_struct(v);
}

AI has now reported the resulting leak as #962.

Jan

