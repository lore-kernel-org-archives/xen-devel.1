Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE31606A681
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SwNb8/Zc
Received: from list by lists.xenproject.org with outflank-mailman.1511945.1704280 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2yB-0005Zm-S2; Thu, 03 Dec 2026 09:19:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511945.1704280; Thu, 03 Dec 2026 09:19:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2yB-0005Zf-PD; Thu, 03 Dec 2026 09:19:15 +0000
Received: by outflank-mailman (input) for mailman id 1511945;
 Thu, 03 Dec 2026 09:19:14 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xZ2yA-0005ZZ-0b
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:19:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ2y9-00FLe0-Cv
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:19:13 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b113401-bab6-0a2a0a5309dd-0a2a4502b716-46
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 10:19:13 +0100
Received: from [209.85.221.47] (helo=mail-wr1-f47.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b113411-4900-0a2a45020019-d155dd2fccd4-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 10:19:13 +0100
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so12988349f8f.0
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:19:13 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c4353d6sm79313098f8f.56.2026.12.03.01.19.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 01:19:12 -0800 (PST)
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
        d=suse.com; s=google; t=1796289553; x=1796894353; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWhVYWft5e1r28CCzv/fuTLMHp8KN1hedBF5BXiB21o=;
        b=SwNb8/ZcMs7lu+dv7rb/8WZUtrfoiSHLfBFDerPDn9FiflM09KbZ1K6zM/PALifjUQ
         ie/0/52dsP9R76+m2A3Uxtrp3j7IgjAw8wsT7GeZZrnhWtWR1lVO5wJ71YOeSWCRbdA5
         GlDLPP3fXFprrAPwh7MvJ8og5G97VN2ePmHJ951BvsATlvVEDgnclMPU34Htp6RDsIAX
         5O0lF/t5uzrhfL/weDfGjT6y8pdIEwS/czk0Thd+Zm4f8JQ3Wq46oTlCrjsuLnM38Ejx
         VLYnNoqroBIr8tWmqm9g+EY68ymQNFAha8wEh+ZUhn3JhJxLgcfm9MtbY+rqjJvS7ud2
         1p/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289553; x=1796894353;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YWhVYWft5e1r28CCzv/fuTLMHp8KN1hedBF5BXiB21o=;
        b=a3RBprwSsTm+7tdaxfuOT7cgxIHH67fd7tns398xWztf6co6U0z1go3P4fhMvxgF86
         yFs+rc3xXgqB3UeFPHF+v3ZtzEfHoAS1ljG3edi6oAibs/fLQXMBie8q21ZDDN0p62FM
         iZ6qVoQdoHL1Szxpb5F47h5xAc+4O3aHQGVNXLr8rkGtFaMxqLARpIpbWOqhffaVhmro
         lNomQHEfPRJ/4piznUSMV1+bn9i6N8TwTEjtwLTOb1Qpq6H6BX3CMh1H6AdZEGg80BQh
         wg686nkhJqfL2S1zVtMnrBGsyCEjrk7zuTstCtJ9P7scIcNDbFy0DhSw7bdjMFGBlFXs
         khWg==
X-Forwarded-Encrypted: i=1; AL+hErF0ZUydTrJrA/dOoHWeT5Qavvqo+uG2DmYTFbT5sni28UOBMST5yioBBhJDFH5JsbFnndfc4DIuwMo=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9rFrezyxvqX8fhq43G1b7SKIziB1BN+JidRqtGdu2sOlAbMsTf
	8yJYHtzGb6U2uIc1miikqZ7iKp5orm//DJGt5sJihFQUic9JaWnjPi6nBChpAECS6w==
X-Gm-Gg: AZFdTZd10gp4u+5U7m05XJI0jbYSaZyoCcSp7aUPQuRzdMU94ZGR17K8E4jK0c64G82
	BW6jUEpLlHHqMlThjC1IW4mbWTTZXQzPZw0vroZcLkm87i6tDKA7FaYqmREZdrnfTDMc+ZpfBS5
	0BgtQK+cm9W9ul7WuJbmmPPKFcpILFP3+GRQiJJqgMrsKMa2sRAkSqO0CcbwxPNyVWAACJSeIyd
	95Ylmm14YCnqDX3/vIs+deRgWXa4OGy90curEy4vtvZTc8DdSO1DL4RnyifGadl5Q2IpyKjTZWN
	WVirOAwsL9BDcUg2QQtQLnCtwAsefS5XVyEiwd7YQMzxDgVN3TDbpY1WWtKomSuc8Dce6PbQ7xK
	TtQAE+d6e8ycY4L18VX9GnBVhHmxIPxrwk4PmXk1JlIDX1bDsbf7AJLkrX5o8OwxCC3ezVAbfOc
	Aw8eHeqKdz3zAmG2QzH9ys+cPhDw4Y40nH5XRsKmfN/Ru1lf2WItiIdkgAp4TN0yUnAWMJjjck5
	n7CpqITbM5b2v6tXDWjiJQ8EyWiFOMvHlwwvjYhzOMhZ5hpD8ZXe33/aXLQkV77fKocfdXsZGNB
	ka0sETbpw/l4zc9/OhfbbyOAqXJywMzPng0c0wYuNvJr+lBV4IinvThUaiY9lgNMZhbCCHHkEKj
	ONdHc1CLXsfU4s8M=
X-Received: by 2002:adf:e014:0:10b0:4a7:7bec:e159 with SMTP id ffacd0b85a97d-4abb400bb4fmr61272513f8f.15.1796289552821;
        Thu, 03 Dec 2026 01:19:12 -0800 (PST)
Message-ID: <9ac4dfcc-798c-4de4-a37d-718fb728790d@suse.com>
Date: Thu, 3 Dec 2026 10:19:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: print the actual FID for unsupported vSBI
 extensions
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Bruno Verachten <gounthar@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261203090400.38509-1-oleksii.kurochko@gmail.com>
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
In-Reply-To: <20261203090400.38509-1-oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1796289553-F2D906C6-79B3B69D/10/73395122804
X-purgate-type: spam
X-purgate-size: 1196
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.2026 10:04, Oleksii Kurochko wrote:
> From: Bruno Verachten <gounthar@gmail.com>
> 
> vsbi_handle_ecall() reports an unsupported extension with
> "FID #%lu" and regs->a1, but the SBI calling convention puts the
> function ID in a6, already read into fid a few lines up; a1 is the
> second argument.  Print fid instead.
> 
> The decimal format is kept as the SBI spec refers to function IDs
> in decimal (e.g. "FID #3"), which makes the log easy to match
> against the spec.
> 
> Tested on QEMU with a guest module calling EID 0x0a000000, FID 5,
> a1=0x1234: the log read "FID #4660" before and reads "FID #5" now.
> 
> Fixes: e717a5a4 ("xen/riscv: introduce vSBI extension framework")

Nit: Too few hash digits here; wants to be 12: e717a5a4ae52. Will adjust
when committing.

> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Bruno Verachten <gounthar@gmail.com>
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Reviewed-by: Jan Beulich <jbeulich@suse.com>

> I put my Signed-off-by as I applied some comments mentioned here [1]
> before sending it to ML.

I think even if you didn't make any change, you'd still need to add it.

Jan

