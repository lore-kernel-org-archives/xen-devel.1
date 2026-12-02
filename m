Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB604606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bLSNW6dP
Received: from list by lists.xenproject.org with outflank-mailman.1509489.1702109 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYf3I-0003JE-Ep; Wed, 02 Dec 2026 07:46:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509489.1702109; Wed, 02 Dec 2026 07:46:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYf3I-0003J7-BV; Wed, 02 Dec 2026 07:46:56 +0000
Received: by outflank-mailman (input) for mailman id 1509489;
 Wed, 02 Dec 2026 07:46:54 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYf3G-0003J1-KU
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:46:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYf3E-00Bc9B-QJ
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:46:52 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fcce9-8faa-0a2a0a5109dd-0a2a45078098-14
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:46:52 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fccec-b4ea-0a2a45070019-d155dd30ec52-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:46:52 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so10722810f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 23:46:52 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b2437sm1440287315e9.13.2026.12.01.23.46.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 23:46:51 -0800 (PST)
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
        d=suse.com; s=google; t=1796197612; x=1796802412; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JmWG43a8ftUTiVDf4baad4YiSCU16IACH3KfcYVbUVk=;
        b=bLSNW6dPM3v53IGfCQb/PJJFPs5kr8auNgRuIufo3cvwZY0YMhZ2nuyXK1cj6CFOeh
         ASwdA2CXpzPEBCQLUWPTIX2NGM7P7v7TFXRRKWyR37x2zfmCJdSPqd2SNRI4FKW6upid
         k26PJaPOkuSn5VqiMM/fDiGy4iEBk+lFpVTlxpMl6/iar7MtWLEhHsLgiFc1ZnzUeplX
         94xu2M1xVCxNhpHfMCUSBdkrRwHIyrv+zbhy8zoFFzPWITkD2gPnibRLSe++PELKiLdD
         mODeE9I5IGe/6NT3tog8Q+tRGohei/p+e/zWdTNjxPNgqGyOudBtIU3brSNihNGKCYqa
         oVJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197612; x=1796802412;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmWG43a8ftUTiVDf4baad4YiSCU16IACH3KfcYVbUVk=;
        b=jLwDlyu/o/KWsdlYESPlHcKyQSXYZpuwNpMHABUJ29FfySc7ngiuDNfgrxda0Qww/E
         hIuwYJdQTBFtzEuYxsctz5v0JplVccwStY8Ho1rhvX6+hU6lnMvXBb3YmlBEQMb8S3ts
         JRZtRWTEpcVkmLVJNFNVK7NVi/hOvxsNhuP1HLHINYi6IHwAsgBKS34/KV/HKZTxaHAs
         atanO3akTU9ChM3pzh6UwD/ZFY5tx2nD3D1dzynNtxNc2W/pDS1XR8LnTadE9WCdWxbP
         Lool+gmNzuZ3MmAR8G2AiZ2CfXLrTG99XaPkEGqwL5N42WiC4LYWnTC5bIpQI+FJQLVC
         VQDw==
X-Forwarded-Encrypted: i=1; AL+hErG1yGUEY6Xb6pY49YCkGeN4tV6KyxEeh28lCKmbiDCwma6O+z+sJZdChc1zZl6TLB4Mqw3WeXWOn1Q=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/nszFbPLanEgM1wZjjKlx8PGMTHmR3aazHOgoKJ6GxZDfsDACM
	MNibpFWacHR9IzrLsSyAPOZ6cClCj47iy5g8ZaQIZC54g2ZrDBhrVNbLL/zy/lUeOQ==
X-Gm-Gg: AZFdTZeS1jAyGnBPsUCI2XkEsgEuAz0Ao5Cl15o9zMb0OWpSNBTZf5B/H06GPNuF7uE
	3axWrIKVXyHrkSfutpe4dp6fKrdz4B+7eYi+GP8qgRLuCBHjPrbTGryikd7quPqn/iQM/xy0B3h
	V97q2yj2RdXKOgLJLTRiep0utsCOAD+SGNTSP0Ne+k4uJSjMC97m1DYO2bBdPhsW9NZbD8AAU95
	2u552DL6LepFlC9pbIZuR93cwb7QxrlYcWnfNUwJ+peUUY2MCKicGrkNo66oetbX/VXcIgYFXZk
	ywrecKqx9gwi4DI+Rbug5azdxKAgiaeztLgXhAjbZPGztd1o3ZvMnazS41177N5GA2a0+/IPoLj
	WoCuIFZjZnezjFEijHtoNXmcJLJxDjL5Hd+/ZwWIYXuCXekpiZF7jNJCKQ1rXkJ8Y/6JMbg5pqm
	5WeUh4YBQXKaEEzJfnqz7PDORfElQRVmdOX2xOkqi8Qzr5K3JVws2C6cq7poX0mEHUz4svNKT7k
	8xGYvsJCAEH0lBRxdCqx41HLO4Kc+WOGhvYxEI44Ylr6qc6A9lR8IjafWLuolZFidhQsKj89W5+
	UBxjJuEvdfkMejzkN56+lSAbV8bIs1LmqOoVtICUWiUkZ036C+5h1IfsZ3RUFRIc/YLZthE7Fjn
	DMthfXtF7DGqx+cg=
X-Received: by 2002:a05:600c:8888:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bbaa4fc136mr338315265e9.2.1796197611947;
        Tue, 01 Dec 2026 23:46:51 -0800 (PST)
Message-ID: <5fb81d1b-6d1d-4825-8b9b-43d2f178f25d@suse.com>
Date: Wed, 2 Dec 2026 08:46:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misra: deviate MISRA C Rule 18.3 for linker symbols
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
Cc: Nicola Vetrini <nicola.vetrini@bugseng.com>,
 Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <828b7d1a3e7f8095a3a9c22687bc430452cbfeb7.1796156489.git.dmytro_prokopchuk1@epam.com>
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
In-Reply-To: <828b7d1a3e7f8095a3a9c22687bc430452cbfeb7.1796156489.git.dmytro_prokopchuk1@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796197612-36CDFAE4-5C6DBCAF/0/0
X-purgate-type: clean
X-purgate-size: 800
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 21:24, Dmytro Prokopchuk1 wrote:
> MISRA C Rule 18.3 states: "The relational operators >, >=, < and <= shall
> not be applied to objects of pointer type except where they point into
> the same object".
> 
> Comparisons against symbols defined by the linker (e.g. _stext/_etext
> in is_kernel_text()) are used to check whether an address lies within
> a given section. Such comparisons are safe, as section boundaries are
> laid out by the linker.
> 
> Deviate the rule for relational operators where at least one operand
> refers to a linker symbol, in the same way as already done for
> Rule 18.2.

Imo covering all linker symbols goes too far. We have a number of cases
where linker symbols denote array boundaries. I think those would better
not be deviated.

Jan

