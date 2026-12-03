Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8782F606A33F
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ei4Vgro6
Received: from list by lists.xenproject.org with outflank-mailman.1511688.1704082 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1Z3-0005I4-EC; Thu, 03 Dec 2026 07:49:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511688.1704082; Thu, 03 Dec 2026 07:49:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1Z3-0005Hx-BD; Thu, 03 Dec 2026 07:49:13 +0000
Received: by outflank-mailman (input) for mailman id 1511688;
 Thu, 03 Dec 2026 07:49:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ1Z2-0005Hr-27
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 07:49:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1Z1-00DoAf-Do
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:49:11 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b111eed-bab6-0a2a0a5309dd-0a2a450ae530-28
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:49:11 +0100
Received: from [209.85.221.54] (helo=mail-wr1-f54.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b111ef7-f2d2-0a2a450a0019-d155dd36b1ff-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:49:11 +0100
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so7865027f8f.3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 23:49:11 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ceabeb4c7esm4226387f8f.18.2026.12.02.23.49.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 23:49:10 -0800 (PST)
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
        d=suse.com; s=google; t=1796284151; x=1796888951; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I+9SzuofN2ChXeR/Rlbz6/7W3wPXJ1I0DQoLUETAqiQ=;
        b=Ei4Vgro6Inf+9UcMlE3ABSWF16nxVyZKeKRQeMd3YWKweAt6D9pbTIMoAdbXzalKUN
         IQv7uKkE1vg33xGAUQ00h8H4abKR2NhV3/kpuSuBj6D3KmerZWwDwSyzW2/cIivIwnln
         7Mhs+gh/MObr9bOWSh1ofJSZ09GgPI7skyGJvBCgyRsL8SvpFSGtl+VXfpxOw6xO9x0l
         /XXV2LkESLTwrE4mcJUYGfVwnLv6si2oja/ixzT52K+8fNku2HHbtWaSDFbkcmkXGDls
         UwQ6xMQU1G8yWsFIBJTgmXiT8OWQLXHZQYA2svZQxvqmMCjbVfzlq2OS/jns8EtuLIDM
         KUWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284151; x=1796888951;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I+9SzuofN2ChXeR/Rlbz6/7W3wPXJ1I0DQoLUETAqiQ=;
        b=l2s9MkPE/syq89f8vs8XjxY5E5LuSxLcw+7tuYLOd/8gSHtY5kS5OI9jT+q/mXzGDl
         GdpLEjDYwlzmjs5XAq/gghIragvBeQNokh0CGzggvWqCimZ04iH8uBPkg7BshJ31dMbR
         ulohVuxoB1rPlc5kRsf/A23UCkn5JMJpL2hf9MeIBFEqRfxg8Q6bPqWx3XTqFoVKFjqJ
         9L/EB94gFPNqQicb+hP0cyBzVk7QnMzdfWHQ0CBHyWZGoYtDYglIUH7ieYVbyDVgCeT6
         UmZ77y4BaEBuVzJTAhVvSbgjexFGmebjdtgWDw5JLA/xJypPjpSkn5f9QPFAAD0DsbSk
         jwbQ==
X-Forwarded-Encrypted: i=1; AL+hErHsZFQ3J1eBhEKS/1Ia5dDejLySdSjiwTxaMEMRIndLPLdGXxIBbxjjo4BXPoMpqKJdFlqwKGhOkn8=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8EeTOdT0bJ7bipUfidNYovqtaHSvSKdWc9XQtQ0wEJCN7jIA5E
	G0o13hB68SVSa8JnyZu2U37wZZg4BP/T6AeiRrZyOL3fLULyVHItCJz/4sgyzMxZtQ==
X-Gm-Gg: AZFdTZd0kA848ziPh22prTNzHzBm9DkxEsgsnoR1xe1OAjtfE9JvFctP1+++reLc27m
	XKTQUSQ6X/ERzDtFMow6/30N0ATFanjzPs5IX8q3PvXjwt3p9mqCXtLSbjfLnfQtd2HZYKyZAEu
	zyphjx4ijkzJ6qEly01ddQn17wLZtjkkhPBKYqrCgJ1XnKDMViceDNUrziM4YyC25VDK4sDAbNt
	JijzuzhV1LIzaZyIKpSJZKEJA5PHZFztg/y9X08dMCajJGesILafEP/mOHVoqFyvFlBHyGseG3p
	JDpYLIQSZkfUYuBp5RrLKTmv3LWbv9ScX0tzCeSLBli9UGxOjUCmcc+pn6oSd9iiuSyRpBQzqGY
	s3PQXcGRbodg4at0KBGOZQSllFWIUEgOonqPkn3zOOk3jrq+PSukcpbvr89PNpOXofK3TumDLi/
	n4aULV12mN6RcizHCiDKwYfTCOtoB9sUz+WEntERL3QTU1iugqzhYGbVCgI5uol9mfL75S++oZy
	eK9uUye1ZsQzbTBGcs5bAWRxwyoLWs+I4rkA4RSgMAlmRjZp4eomcHB8LmgGUpc13zHTCdH3kD9
	saEVz0Br2edbw+KcY9jBgBWmQnB7GWjO+izCr1uNw+Nce0Cz1DFRGCShcwUJEIsQONMJ+xJj5jP
	a648E+pvhE2m5uX0=
X-Received: by 2002:a5d:4605:0:b0:4a4:14db:2348 with SMTP id ffacd0b85a97d-4abb29105d1mr63955150f8f.35.1796284150673;
        Wed, 02 Dec 2026 23:49:10 -0800 (PST)
Message-ID: <fe5dc771-2838-425f-8e98-18044d920147@suse.com>
Date: Thu, 3 Dec 2026 08:49:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/14] XSM: fold xsm_{,un}bind_pt_irq() hooks
To: "Daniel P. Smith" <dpsmith@apertussolutions.com>
Cc: Julien Grall <julien@xen.org>, Stefano Stabellini
 <sstabellini@kernel.org>, Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <51370c2d-89dd-4c82-9cc6-53a560d1c9ac@suse.com>
 <719f6b06-704e-41c5-8173-67eb125e8b4c@apertussolutions.com>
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
In-Reply-To: <719f6b06-704e-41c5-8173-67eb125e8b4c@apertussolutions.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1796284151-502F0CFC-B9D7823F/0/0
X-purgate-type: clean
X-purgate-size: 1022
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 21:02, Daniel P. Smith wrote:
> On 8/17/26 4:56 AM, Jan Beulich wrote:
>> Like other resource management hooks they are mainly different in "add
>> resource" vs "remove resource". Hence like in other cases a single hook
>> can easily serve both purposes, with minor tweaking of
>> flask_bind_pt_irq(). While adjusting that function, also defer the setting
>> of "dperm", which is only needed in the "map" case.
>>
>> Rename hook and functions to fit xsm_{io{mem,port},{p,}irq}_mapping().
>>
>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>> ---
>> v2: Fix inverted part of conditional in flask_bind_pt_irq(). Rename hook,
>>      functions, and new parameter.
> Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>

Thanks for the acks thus far, yet this one is a duplicate (as the list
archives also show [1], so it's not just a mail program anomaly here).
Was this possibly meant for another patch?

Jan

[1] https://lists.xen.org/archives/html/xen-devel/2026-12/threads.html

