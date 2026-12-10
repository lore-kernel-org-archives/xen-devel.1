Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C66606A32E
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=flwZ+M77
Received: from list by lists.xenproject.org with outflank-mailman.1520861.1708404 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZ8F-00007U-HL; Thu, 10 Dec 2026 08:04:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520861.1708404; Thu, 10 Dec 2026 08:04:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZ8F-00007N-Du; Thu, 10 Dec 2026 08:04:03 +0000
Received: by outflank-mailman (input) for mailman id 1520861;
 Thu, 10 Dec 2026 08:04:02 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbZ8E-00007F-FX
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:04:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbZ8D-00GsF8-53
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:04:01 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5ce7-2eae-0a2a0a5409dd-0a2a4508ed42-38
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:04:01 +0100
Received: from [209.85.221.47] (helo=mail-wr1-f47.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5cf0-f659-0a2a45080019-d155dd2fed8c-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:04:00 +0100
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so277117f8f.1
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 00:04:00 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca6bedsm12173410f8f.1.2026.12.10.00.03.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 00:04:00 -0800 (PST)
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
        d=suse.com; s=google; t=1796889840; x=1797494640; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asYC/3xE7muwIsxfQQBGl/j4Dx4s6CXz+R+A/GXKK7s=;
        b=flwZ+M77FrHRwWZxtaVrDyjHjINx89KKSMjJoSpFI2mxXr/Qd+jIZDdnSFOGeDvouS
         1NWx5ppwYeNpWCWd0wccFLAFFPJKnlhEKMDKRVBn1TDnyv6f8jMjvdKCMrhxGqzsJbiq
         6s4oXDOtKOCBuR0xx5FrYmDfA1KY0XGLc94RGYFhMH+WjauPOyQmXizPAOXkB+sy8mjr
         g4SphqrtqOu7mu2gep7Dmw1mIOpQjBWCBkwnA4xZc4tIRYdw9Z9EyVEIx9fkF+C34O9m
         QY88PzbDfRZlJqRRbi1L8tT0atl4dh2d/F3mYiLMpSoO0XU34HnDBEaOxxS+OHJ/e/uU
         rC+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889840; x=1797494640;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=asYC/3xE7muwIsxfQQBGl/j4Dx4s6CXz+R+A/GXKK7s=;
        b=qXGE/xdwuVr/9Fl+gl2mNSdAGDsdWMpbQY9EVueQwrJVget9LOcl8S4upcSg+Sog9w
         /PQU/6fXcT9xut9lt+8WVfv26AXT6bOLrWclmFS/fWJAd+ioXRBGzky38AFaWieI9aWI
         15zolGlufa3Rm0W5l8h6jF85is/1WvYLETMC6rTCV4mMUzKwMh3kjNt0Cxy3Oo8QNtEt
         jzqgXkKvfUR5ImwwfaBeJ7mzQJWTXu3YfQb3Oekw4rMEE9lhqY/V9CWkZwBPrnGT7m4W
         pcFK7jHqWLeGtsRYO0Dt0yCfJWd112Td2PreVMzJcVPQg1PqpzKtgQ565LgVzNOr7w/I
         XN+w==
X-Forwarded-Encrypted: i=1; AL+hErHtq993cEKRd1GzubsPNYWJ0fxbkdEnqLF/fDQKYAXlriIl8KtAJsQD8OPBkXFgHfXosixQVxVsWok=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHDpPjh+BQx335073VELDbIRi4D/Id4IoW02Ex9MFTnEkpc7HNo
	f0F8j8XFuDlTCPnAqmvZBDKU/YLfWKgKKcOPFFjOjFimjaG5zgMQMKHJvr2NtO2dsg==
X-Gm-Gg: AZFdTZf1japjtRa3eLvMHnkxjx/2Sf4X7bvyQSLSJwKZnA0CzJC9JQeLU5QMBnUJY3D
	bWGsUnkW74DpspgOIUz/+OiMoBgs3FBKkiFhFUUHcm1QdBQhTkH3ClxqTAA0jX+6qaX8zsRCRx3
	C9FXyOfEisYQDQTjD+WkyNTJc+C90GsTC9Qz6pPjN48VBKE7QgfYSDuDVjvHgkOcEC5/aXr3cZz
	r2ZNjEHXPywrUhq+ZGN2aQJOAFse/pUDIk/KcbXqBcWwRNQLdtl0fnO5ThcIZPfVPukEKb75t4p
	24n5OyeKJTB8hi0s4JtmY2nysFS7uzJmIs8lzSgd2ftgchpfbKvVZfNzpmycItoD7KFxSvMuM3M
	xWBTc+guqQ72ltFr5hduXu61udF9fmdKpVD80lVokbZwPX3iMbUaDdWecvX/O2sgiqEhk/5RtcL
	ES+D0T9FW5NBOxt+LnCL3mQsldAMTPgZj3xXTcCPpEXKuabVOCsnAw86vUS7sfUENpKvxHSXJC8
	JsxHoGvjhgB2Y5ueYYE8A8FS/qnvfkMTeEybBpEg13SYI5JVpriFOJKQJc8PweBwl6obCg9+vg+
	ESNpn3GKEdyU19IWtTFo2cA98ebFUzMEOhHMGNcyXmEIF11kQUH/SOKy73NZ9zx4HTkqsV7s5Bl
	5m8OcnySTc5OJvfp2gQ==
X-Received: by 2002:a05:6000:29ca:b0:4b4:55f3:a7a3 with SMTP id ffacd0b85a97d-4e04a07f49bmr6181500f8f.45.1796889840400;
        Thu, 10 Dec 2026 00:04:00 -0800 (PST)
Message-ID: <729d3c85-937e-4584-80c6-3469e9d1f772@suse.com>
Date: Thu, 10 Dec 2026 09:03:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/irq: Return -EEXIST from map_domain_pirq()
To: Jason Andryuk <jason.andryuk@amd.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261209195737.25362-1-jason.andryuk@amd.com>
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
In-Reply-To: <20261209195737.25362-1-jason.andryuk@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1796889841-D4B7187B-61019073/0/0
X-purgate-type: clean
X-purgate-size: 1277
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.2026 20:57, Jason Andryuk wrote:
> commit bfc341a65cfb ("x86: Make the hypercall PHYSDEVOP_alloc_irq_vector
> hypercall dummy.") modified map_domain_pirq() to return 0 when an irq or
> pirq is already mapped, when it previously returned -EINVAL.  This
> occurred when moving map_domain_pirq()'s call from
> PHYSDEVOP_alloc_irq_vector into PHYSDEVOP_apic_write.
> 
> However, this means other callers cannot detect when a pirq or irq is
> already mapped.  Since success is returned but the pirq is not
> connected, it will never fire.
> 
> Modify map_domain_pirq() to return -EEXIST.  -EINVAL is already returned
> elsewhere in map_domain_pirq(), so -EEXIST allows identifying this case.
> With that, squash -EEXIST in ioapic_guest_write() so the behavior does not
> change.
> 
> This patch originated from testing allocate_and_map_gsi_pirq() with a
> domU and Hyperlaunch.  The false "success" meant a GSI wasn't wired
> properly.  Returning -EEXIST correctly propagates the failure.
> 
> In allocate_and_map_msi_pirq(), an -EEXIST now results in calling
> destroy_irq() instead of leaking the irq allocated earlier in the
> function.
> 
> Signed-off-by: Jason Andryuk <jason.andryuk@amd.com>

Reviewed-by: Jan Beulich <jbeulich@suse.com>


