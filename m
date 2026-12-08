Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7C8606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Osk3IHEh
Received: from list by lists.xenproject.org with outflank-mailman.1518217.1707069 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xasTh-0007BA-31; Tue, 08 Dec 2026 10:31:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518217.1707069; Tue, 08 Dec 2026 10:31:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xasTg-0007B3-Vt; Tue, 08 Dec 2026 10:31:20 +0000
Received: by outflank-mailman (input) for mailman id 1518217;
 Tue, 08 Dec 2026 10:31:20 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xasTf-0007Ax-SX
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:31:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xasTf-00DDqO-5V
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 11:31:19 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17dc6c-2eae-0a2a0a5409dd-0a2a4509ce0a-40
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 11:31:18 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17dc76-be1a-0a2a45090019-d155802cd430-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 11:31:18 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so33382415e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 02:31:18 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc088759bfsm50459275e9.12.2026.12.08.02.31.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 02:31:17 -0800 (PST)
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
        d=suse.com; s=google; t=1796725878; x=1797330678; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOM5tHJH2LZtpk5o7f8WztjGgwdlapBTejLJRcK0iak=;
        b=Osk3IHEhEtwj5ZmEh4zGnk9SEJNZyGrQ6Qp+B4s8A7+6cQfMFqav9RMfLNBHkkQvVY
         qf4JnpFN6zwv/kdHKyUo4KX8eGxaepplmMBfQ/ToLgMP1JRfdf3ELDrK2W/1DiU8/Mpr
         JN5Kh8FjZ00ogBrWWQELAL4RhYt4ZfjPWwvAsOkkS4COtBD1+LJrnbjhjIN6Da1t9G1l
         Ati1/TA9PKzv/t2GF5ciKv3KD2B8VWegKkKFpc960Z8o5tUm/hUM2Iuk0H7BXF+Bw5QD
         uHF+rQresOqnUUAcxIgQ26Njw3sjMPhspTOSLyEh9yuvbW593S9JM3Nb/+9CrbBNYmSw
         ovjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725878; x=1797330678;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOM5tHJH2LZtpk5o7f8WztjGgwdlapBTejLJRcK0iak=;
        b=cZCBh7zN/e8MJY9bzeYwJgsXRTwq9DghW9QQdWi2y10dwR7Wix4+Bdgwd7CZYMT8xO
         Gt79rfK7PDEQQ9UkuBUv9AjI13dT1m96W3bUy1tYa1P26Yhx26jpTG6OSbJSnkoNOlQk
         yMC8MDlkfykjHO0Y2PMtoeulv80076lGtBWpG5Rq9OX7U5bxPAa1pLV5VStz6XKt3705
         eHJjPmJEuOy2orcpSr/u7Tj9Y4ERGYcUyE3Fi7B5dmQyIFWOCrfZUl7i9HBSy3buVQXR
         WgqmjKOv2lIB75Uz95DAGIHM0ExZOEd4fr8Rl2yDjfuIumKWQ6Dp9LbDlJwtgPYw4heA
         g2eQ==
X-Gm-Message-State: APuU4Z/nsj3XFZY8HE04TPRdDF2Wdv26ECLTmJQ5B5TwVyykiRwrBa8Q
	ZJmau1u+h7MmEZ5HEGfAWmUjwXAyz7VVGZ69GH/fvp/WgKJS/ow/8+L2Ss7R5v3mIg==
X-Gm-Gg: AZFdTZdJWdVbld7TjfjzwF4YBV+I5NIWR42Rj76YkCQ1NVQ1Z8nU0Ohl7yNchTyOm40
	VdXp8QsYa9aSTTEJZe6kiQKO+t88XAm6OTZY0U1WnwZx8H/rD/c6q4Da6Qw6pvsenSyNRGfLRg+
	MKkf+5SxSjB4SvbyxRN7fv6v3NjPeOZeUP3RffmCxKDpZd2HP+nK+8M3WQQg2uCuijATXNE/QtV
	engH1RyrT1onMVzkES0/tElDh/P/xHVTUc6Lr3D750vIfnIwWZ3hjzx149mBkyMn/jp/jzvebXM
	Pc1oSZr1x/3fNcpkrFMfs65kfMJa4t3WqxPV0N0MXnoWZaqw4cHmUsJq+Eiw/fwFQsqc5I1hcw2
	rkgacg8QNs7zKQcQ+/ZBK6EFlOblQ9Cot8vFhmosXa3plrJsxReLLfu6l8XuntUFYs6yso+VxO0
	JBuP2MBvs4LS7e2XQVuxOJF3jPVue2ByNGxcyBOAwj0rgb156wFc7x2oMCYnQyFWrogrTvw9M3z
	C4151g6Q3HOxXEg/6bTlv76NQljYLbIQOaZaNWW6Aqf2QCF70/MsmUoWJlinUKmDbsRC1jHQebH
	s5NXDEnC0KvmpMuJDQmBvKmI6dqVCMeyul1XF+f2T8X8eKBbSLI08eayV+j0ht0SI5l2xh0Hw0f
	OcqrtrhjHcSSSRhaZ
X-Received: by 2002:a05:600c:a55:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bbeb91331emr269398225e9.33.1796725878315;
        Tue, 08 Dec 2026 02:31:18 -0800 (PST)
Message-ID: <5f342177-0059-487f-aadb-cfc197b3aa62@suse.com>
Date: Tue, 8 Dec 2026 11:31:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: look up exception table entries by faulting
 address
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org, Bruno Verachten <gounthar@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>
References: <20261203165520.163545-1-oleksii.kurochko@gmail.com>
 <1796381323.8631fc262581453bbf619ec5b2062170.1a240abaf230003875@vates.tech>
 <66ec9720-8959-44ec-98b7-4f1d644ff560@gmail.com>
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
In-Reply-To: <66ec9720-8959-44ec-98b7-4f1d644ff560@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796725878-BF2DC034-400707C3/10/73395122804
X-purgate-type: spam
X-purgate-size: 1896
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 09:28, Oleksii Kurochko wrote:
> On 12/4/26 11:48 AM, Baptiste Le Duc wrote:
>>> fixup_exception() searched the exception table with a key built on its
>>> own stack: key.insn = pc - &key.insn, the distance from the key.insn
>>> field to pc. key.insn is an int32_t, so this only works while the stack
>>> is within 2 GiB of Xen's text. Today that holds, as Xen runs on
>>> cpu0_boot_stack, which is part of the Xen image, and the existing users
>>> (csr_read_safe() and the A/D update probe) run at boot.
>>>
>>> It stops holding once Xen runs on vCPU stacks: these are allocated with
>>> vzalloc() in arch_vcpu_create() and sit in the VMAP area, far more than
>>> 2 GiB away from Xen's text. The distance is then truncated, the address
>>> the key decodes to lands next to the stack rather than in Xen's text,
>>> and bsearch() misses the entry, so a fault that is meant to be recovered
>>> from reaches the BUG_ON() or do_unexpected_trap() in do_trap() and stops
>>> Xen.
>>>
>>> Pass the faulting address itself as the key, with a comparator that
>>> takes it as such. The entries keep their relative encoding.
>>>
>>> Fixes: a651dabf873d ("xen/riscv: add exception table support")
>>> Assisted-by: Claude:claude-opus-5-5
>>> Signed-off-by: Bruno Verachten <gounthar@gmail.com>
>>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>> I think you are more like a Co-developer of this patches rather than a
>> submitter based on our internal review. A Co-developer trailer + your
>> Signed-off-by would fit better imo.
> 
> I will add:
>   Co-authored-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> 
> after Bruno's Signed-off-by then.

I don't understand this: What else does your Signed-off-by: indicate? We
have the situation of patches going through multiple hands elsewhere, and
those patches only accumulate S-o-b.

Jan

