Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2867D606A333
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IMuEZW5O
Received: from list by lists.xenproject.org with outflank-mailman.1518021.1706847 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaqG2-0002F6-6p; Tue, 08 Dec 2026 08:09:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518021.1706847; Tue, 08 Dec 2026 08:09:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaqG2-0002Ez-3i; Tue, 08 Dec 2026 08:09:06 +0000
Received: by outflank-mailman (input) for mailman id 1518021;
 Tue, 08 Dec 2026 08:09:05 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaqG1-0002Es-9C
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 08:09:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaqG0-004gPe-7M
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:09:04 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17bb17-8faa-0a2a0a5109dd-0a2a4503dcf4-30
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:09:04 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17bb1f-fae8-0a2a45030019-d155802bc432-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:09:04 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so3535905e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 00:09:03 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07bf39a0sm61174145e9.1.2026.12.08.00.09.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 00:09:03 -0800 (PST)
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
        d=suse.com; s=google; t=1796717343; x=1797322143; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFy4T3RrXbDm78zB10WQP6RuOu6c7Jqqy80LCKcX50Y=;
        b=IMuEZW5OI0zhQsUx64Ibxz9Q9Pn/RkFfWjkJ/kgsnGXHXvJemGFdfgL2LMp8DrIOt+
         Uf+29SpAzkBRU7e1o0/CtntLduuvm6y4J3p7py28ufOiG9fCKM9civ7mvTNTxPh0FDa3
         gjtM8eRp2ID6AVfwyIG4R1Xgr0QvwZPpuy3+d0JdK8ai5yufLsJaTG+8M5lb5KLtdSju
         Kys7ReDyfXTDEG0jSSxjNRZaVNjJjxP/1ozKFpWWeEPcnGkvVzjgXxzcJqOZ+VBpGLn9
         SMCH8VKRNxNcLdoXnu4xox5tHxeR52aQRow2kUNs1ljgoP/DH/j28bkH2/ctbNFCUC88
         XUDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717343; x=1797322143;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFy4T3RrXbDm78zB10WQP6RuOu6c7Jqqy80LCKcX50Y=;
        b=ME6f7FRir+WIlOq1YUzOjGeF+9ARGX5PZCKnDKgre0HQZ//HKPFPwVP3x8gV/vsGXR
         2evFXHYd4f20FH81Lm7BVjcJJOYgr7rxmj+hXArm1kzkxoanXZ8xLWnbLF3zePwAKp1W
         +yz0wu3riGbqyzzCl+IN+iaI/3Bd2BWIAMpUb3DR3S8O1j39Qvkv2SzyxNyczOQBjTSz
         pB41kjbi/9U21MGPdUubmB9DdTGbWF+8uVRfe3VT6eFGTCRwAX76yEimj4olsqD7Jqka
         QSEfZJWcY1LGO77oM8D7lyAaKTUJfi4nzXEYxlixU/dcKJOziqmiOFDksg9Sn/bk8q3p
         9NDw==
X-Forwarded-Encrypted: i=1; AL+hErGQpnJoFr9Xpqm8JuUMKq7X+9VxevB1p2/eJSu0PR6wjytbniOWqbhOrwN4f36YIj/WGfrTKxM5mG0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9lo/0oKDY6Q7rF4Do43P7sDy872i1qK7ZtBAFyVWKi0tJESL/M
	W7+TdGnoAqIBCG8iIcraUnTNmT/kt3b7DBGt+jnwjWiLdcLV5wNR9OjMR1hWbY+L+w==
X-Gm-Gg: AZFdTZdhXNCbWgNdTpcae1xXfnTwKUHIFvVDAluUXZpeBjjsBLlLCJwuLVgwKM1Uv9B
	pg6NStol96fSz+53zL6iworPGE08f2fnr4bhTpoxsbGoBZTCfB7rwP6Ish7Eky6uDeN/SNed6wt
	iPDBpm0ayoN9fkyRGr90R0DFVAk+CmENZjyS9FMly25lS5LQdaMK9TusSojQxTHhimn4eR9Sjfe
	o9t/y8NjTIgcJrlWJpJ4wQyhJ0FPnrquwqkeF2LgD1dhBo/5xgpFXxzlAzSJxTZCEZA5NlnpZL1
	Kxl2jvkWcp2cxh8Fxz1qBMxgpaREmu6JYSGgQOUuqcXLm83VLomuUKYjHQH0B/jHliqQDKO3Hdo
	kHgwjD3/0cTgH3RAkA/D+XTmP90LfOb0lRs79bbL1DlDseY0g1lbFUfpQZGHHUO3lnIyxLC+k0i
	HMSBAMkbbaywu55UoaIWpScvSUbf3hNBaNxdKFsDMWMemrIyqMPZCPel8NdqqXz3dBA0YmVdlXX
	C9tLxfYcXbHTE9mcE0Mq9TusjSwIau3RdZ4cWnNtGvGQlCzFjF2WvzGbgbS5MqMOc37CvkmBrAx
	7Kd8RUb/IJ9UX97cEYzciPdiOQVrhYWiN2Odj56TpMBGJ5B6ITW+b2EGCA3A3mO2fQ4p0SGWtw0
	hIpFUdg+IjV6n2wM=
X-Received: by 2002:a05:600c:3ba6:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bbeb8997ffmr321393485e9.13.1796717343486;
        Tue, 08 Dec 2026 00:09:03 -0800 (PST)
Message-ID: <4c3af6da-6e0e-4b34-8aff-be47a4365cfb@suse.com>
Date: Tue, 8 Dec 2026 09:09:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/traps: Correct setting of last_extable_addr in
 extable_fixup()
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261207162524.1182092-1-andrew.cooper3@citrix.com>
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
In-Reply-To: <20261207162524.1182092-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1796717344-776F34E9-4D3CEC36/0/0
X-purgate-type: clean
X-purgate-size: 521
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07.12.2026 17:25, Andrew Cooper wrote:
> Write last_extable_addr prior to modifying regs->rip to be the fixup address.
> All this effects is diagnostics in asm_domain_crash_synchronous(), and only
> when the caller has nothing more specific to pass in.
> 
> Fixes: c65da4f721ef ("x86/traps: Factor out extable_fixup() and make printing consistent")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>

Reviewed-by: Jan Beulich <jbeulich@suse.com>


