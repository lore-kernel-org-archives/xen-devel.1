Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCE6606A681
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=V2ox+O/m
Received: from list by lists.xenproject.org with outflank-mailman.1519476.1707846 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHeo-0004Ci-Aw; Wed, 09 Dec 2026 13:24:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519476.1707846; Wed, 09 Dec 2026 13:24:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHeo-0004Cb-7k; Wed, 09 Dec 2026 13:24:30 +0000
Received: by outflank-mailman (input) for mailman id 1519476;
 Wed, 09 Dec 2026 13:24:28 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbHem-0004CV-Jl
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 13:24:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbHem-00Fc3K-01
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:24:28 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b195684-bab6-0a2a0a5309dd-0a2a450c8a46-34
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:24:27 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b19568b-f479-0a2a450c0019-d155dd33b854-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:24:27 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so888062f8f.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 05:24:27 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5d60sm6758635f8f.16.2026.12.09.05.24.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 05:24:26 -0800 (PST)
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
        d=suse.com; s=google; t=1796822667; x=1797427467; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bf3S7BfRKnKLM5jdsF1ESkgo40TIf6N51B33n53mu78=;
        b=V2ox+O/mQA/eIO+RhCQ+BRyVbI98eCKBWAl2w5wgLk2zwzBJMZ47xNKwMDpn8AX0KG
         sY7Q8kndMRnGSAS0uqbkF08AzNzEZGhv5LNYHIgjUHhbYyKGA8bhduuXSk0nqjZYyy1+
         xsHHzNB/KXSU6MROn2IqHM4V+Mts9tiImKOeAI7HnfqiPbXE4o858DP2JskPsLvtwn7r
         55xBfkhSMnfIxcPl7AJ/17fDDtiZMiiB2WoROVa2+M9nv2Iwkv88jG+SBJQHZzbREMmh
         VnlmcMJ//nT5ofrJwZOJ/fx2oijSQMRqMKNrffCWP2SqU1/vtNYiirmaF98ZBdpuxx9P
         DiEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822667; x=1797427467;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bf3S7BfRKnKLM5jdsF1ESkgo40TIf6N51B33n53mu78=;
        b=K9oWa9tuQ//L0L8cjndcl6w4LLC1vjydbRb6jeNUfjTiVK6SI+9FJFHkktdbIxZJOt
         G+LWrRF9f8R9qXECWx04jnlviBKTxJuNvw2TYOthokrAmy62lHslhRocHsns1Q9Ppoc/
         Zcz3I7Zy65ecykM9CC8O7ZW+LzUdTeHfdM1fOh6V7IcQHDR2H3VFxOs++x61ZBuIvUcw
         /6LASYd8Zqx8WVY8Nz1uu2e5ybqUGQpqSbDeNSLR2kobefkIgMXlZqrLSMxn9+dLVYD+
         Ya2QtDg3WkSBCuND5bd4mwgDdTlVoXJPl+c0Q8T8JL96s3btkHdvKEJa6LP6s6JMdYsW
         m14g==
X-Forwarded-Encrypted: i=1; AL+hErHZhBmwCkHLAVJnMZ60EpIhCOcp2zRa8CFB9m2BgZy7/uKT+2R/VePm87j7msBNp/fdXCJj3fuZB8E=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGlHndtHlkrzJh5wQzUwWVLFoiXlKc7+Io0W2Xz6saWJgvoNYpp
	iDhixsbmnYFwvHPmwwUItfYJuppzSxOD08Tj/Ev/1CXVMGvQ+T+YjQg59aktpD163A==
X-Gm-Gg: AZFdTZet0sooA1joj5/tMvkSBTxH92NSK2xEc5WEKRk8/p1k+Xqh42r4hNzIAOlv+s0
	0UJuz3RiMJcNS2y7pYKN5wD0R1hOfW+jWES6cu9gMV7sJTNmElxVWtLttIvzIY4KdIdub3vf7Pv
	36mOFEownatpj5UFaiRye820o+eZinfUXnJTxIUP3NQsfN6ggSODfzn/FMFDb+XGVZ4WIXz+At0
	Xbc9iTTKsL4oipKRJfCj0vPLLzCXHlZhZPApgfMErn8u9Pfud3cl0EYFgez2BjmuwiqfsJjJl0+
	sAZACdfPfUQlkN7RT/C4mUAhjjgM9/hGq8YDe35Z4SzsXUs8ThBl7yxp/i+lsAi+BIBX5nnJ8T8
	/QBDGvNNtOwFQP60Li2MOHUrdZbsztxDNOAZ8of/rJelrB8NCUGxMRuAIR+2+zCpVowq0WfpRq9
	oYY38cDvgvxku0/FxKU+3AGryWcQUqGaRZE3XR821D50JUShHvJrGStROIoNP3AeCjXC/EXEfox
	HPsGZqvzUh8pXT+dzu7aBITxamHc43Qxz3JdVGt6K/5pgbU2b5Jf6pR/MnJUJMXyCPsY3TIqGhA
	xpU9TlYTfx4qz2h2FOg2qzW9VP6/dI8Q0ZudGWpNDZFpNMoy+W/K4tSwQ5jJYLXmBLVcqolDM9v
	lriJH/53FIf8L9A4g
X-Received: by 2002:a05:6000:4608:b0:4ab:f5b0:a7fa with SMTP id ffacd0b85a97d-4e04c20a339mr5362009f8f.33.1796822667163;
        Wed, 09 Dec 2026 05:24:27 -0800 (PST)
Message-ID: <437528dc-ee1c-4b8d-8fb3-73913439f916@suse.com>
Date: Wed, 9 Dec 2026 14:24:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] vpci/msix: make MSI-X table and PBA interception
 conditional
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, Julien Grall
 <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Jason Andryuk <jason.andryuk@amd.com>,
 "stewart.hildebrand | Guest" <stewart.hildebrand@amd.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261208-b4-vpci-msix-common-v2-0-1521b1c28756@epam.com>
 <20261208-b4-vpci-msix-common-v2-3-1521b1c28756@epam.com>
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
In-Reply-To: <20261208-b4-vpci-msix-common-v2-3-1521b1c28756@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796822667-010C9A5B-2A915B48/0/0
X-purgate-type: clean
X-purgate-size: 424
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 09:20, Mykyta Poturai wrote:
> --- a/xen/arch/x86/Kconfig
> +++ b/xen/arch/x86/Kconfig
> @@ -36,6 +36,7 @@ config X86
>  	select HAS_UBSAN
>  	select HAS_VMAP
>  	select HAS_VPCI if HVM
> +	select HAS_VPCI_MSIX_TRAP if HVM

To me it would be slightly more logical / forward-looking if this used
"if HAS_VPCI". If the condition there changes, the one here then doesn't
need touching as well.

Jan

