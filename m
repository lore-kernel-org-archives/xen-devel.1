Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E942D606A325
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Xv84TtR+
Received: from list by lists.xenproject.org with outflank-mailman.1508419.1701327 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYKdp-00063N-ME; Tue, 01 Dec 2026 09:59:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508419.1701327; Tue, 01 Dec 2026 09:59:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYKdp-00063E-JC; Tue, 01 Dec 2026 09:59:17 +0000
Received: by outflank-mailman (input) for mailman id 1508419;
 Tue, 01 Dec 2026 09:59:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYKdn-000637-SO
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:59:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYKdn-005otp-55
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:59:15 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e9a73-bab6-0a2a0a5309dd-0a2a450cd718-0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:59:15 +0100
Received: from [209.85.128.54] (helo=mail-wm1-f54.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e9a72-f479-0a2a450c0019-d1558036f104-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:59:15 +0100
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so85319155e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 01:59:14 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906640a2sm610604035e9.0.2026.12.01.01.59.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:59:14 -0800 (PST)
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
        d=suse.com; s=google; t=1796119154; x=1796723954; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwkNu9Ks+KE0KQXxWEG4qOplQR4EQy0EP8dpi/0UO+g=;
        b=Xv84TtR+n2tOE6tmWzuHkag0tBFy9qVFWWQ5rCrrxOpX1g9Peke6S3frbHPI7D68/t
         VEKmznURsp1WOaa4TcfGGUvSr6KCL5+NtwnghFJpHgE9f0XFFxX2HDScbafVrT9idZlh
         KZ8wrwfQZY3IaV8BFLOjHlNLabaqllGfQlgmm5w4bGXUmM4s2nUnBCFu1GKfbfzpVc87
         AEuqXmE0dMU9Eq2gB4iXGbpkRBPFT2i8/qQWU5NDKFklPgWYh9zJKsFRxVCWffqCti4z
         MvrmbqOa376lNJm0CYf+rCgabcOrTePC3diGI2LvHZpHS4ZmL1a1CY+/oFxdRezdy6x5
         OHYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119154; x=1796723954;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwkNu9Ks+KE0KQXxWEG4qOplQR4EQy0EP8dpi/0UO+g=;
        b=Q45BivLA2z2sZEh4Z9CRPO+Ye4nIrLvaTE8wSDGH+P/HtgLGJ7CEEfoP8kjjbFArQq
         YY8Ou6Rfi5eINkrw6rr4AS7r8zKd6GbN7XZnu0xMUoNLsnzEA0KRbuxUZZIVgUteHhqK
         7QO/rhUXOfxp51xkkor9zkTFGPIfBX35zyMPmGfRdd+3FmQ2xfPmrlczWVy1HKuYdot+
         LTow2MMKuzCgvypHkliUV1bCkLWjhBtHTWO49aqTJPug4s4ySTRfBUzmK5E0cPlDJfgB
         Rh105gNQUmcabFr9QImbGAnlKHVHZqAhysM9R8GM2ao8N8a1otfMtRsfdxEGa4ebNYhP
         ziVQ==
X-Forwarded-Encrypted: i=1; AL+hErGckEPnGu4EpNTZ8DRy2QrbdFlmkbF61koEum82ypFY4LXMiUc7MzzgEuVScTzLNJRGICEZpSsvxO0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9qxPtvLmimGL7LXtun6YGNbZWuY5dCWkeC0X6FN67Z4z8wapZ2
	uvkcBNSxzBpoIkzpL1OHG5dRP4l8AGX+lNHkpgy3gLEE819YxT7xTMsRzUv7Y/GgnQ==
X-Gm-Gg: AZFdTZf42bcnv0MKIJ6Czum6sd34eYRYlDAHROdXOb+FgHWUh5Wf+CnDJO5k1VZFb2K
	SaJUx2ZpisXSij/Iz+CC2FIL/wriTFykDudwNC6gjDXTza8N75B3d+PrRuA5Vun7IP5UQt38F9S
	Qjzcqp9xZeSrV8o+TMYb3krIfsqnoiAMSQpE0GbFJ8nDzeNUeM2WnHxNU8/0WoDrn9n5A2yIACk
	JLbZ09DUElbvOx8WD9Eq54l6/3V9eqDAHaaPdav18SmdMWCPuFZS0GV9BDs3opx/doiLyA1xLqm
	zQRsnXK03y9XsDUz0tU5EqvOcoGqAPZWZgrT6Oj2u8TXGAlvgqlEPCDxSAuAhyG8JLkTAY2uFp7
	7uXs4pt5yuNR2uUnYCXZzFMQckmHBGY4RyYP2Hv9GHPmzUqypso2qYLPX7opE45/hRZMAac+i5R
	hXYNM+2G3++ASucRTHoi9sypFRmtiBuh5IeCM5TfPqfTtuQRk+VFiUrgLEZSjo2E/iPFCai+wng
	8phePyDbmtU4rrDcPFHbeljzeo1M/cxD1t/Z73LjVaRlY9+U36jZWify8e+DtVFD8194Gq0TU5n
	XuXcRlOn1buLRlATXjtqKtUImwyMxxyubODYZX+H+GQl5h8nDCO+3yKnnEVy+CEtEJzvdyS9NB2
	GgWE8lBz5LOIs27NKVRH48MnnjmRNdYA2Rrac+g==
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr722681815e9.26.1796119154494;
        Tue, 01 Dec 2026 01:59:14 -0800 (PST)
Message-ID: <0940847a-bd4e-4a08-a398-f706b3b5c957@suse.com>
Date: Tue, 1 Dec 2026 10:59:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/42] [RISC-V] virtual interrupt controller
 (vAPLIC/vIMSIC) support
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, xen-devel@lists.xenproject.org
References: <cover.1794487770.git.oleksii.kurochko@gmail.com>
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
In-Reply-To: <cover.1794487770.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796119155-51F33A5B-70FA5E4C/0/0
X-purgate-type: clean
X-purgate-size: 1137
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> The work breaks down into a few logical blocks:
> 
> Self-contained preparatory patches (patches 1-6)
>   - A helper to test for APLIC MSI mode.
>   - Make csr_write64() take the CSR name without the CSR_ prefix
>     (MISRA C Rule 20.12), and add csr_volatile_read64() as its
>     counterpart, used for CSR_TIME so that get_cycles() no longer
>     truncates the time counter on RV32.
>   - Define the IPRIO field of the APLIC target register, and build the
>     physical APLIC's target hart index with aplic_hart_index(), dropping
>     the last in-tree duplicate of the AIA hart index formula.
>   - CPU_NONE as an explicit "no pCPU" marker instead of NR_CPUS.
>   None of these depends on the rest of the series, so they can go in
>   ahead of it.

While this is a helpful indication for committing out of order, is sadly
is still ambiguous: I was reading this as "each patch is self-contained",
yet apparently it was meant as "this set of 6 is self-contained". I found
the hard way that 05 depends on 04. I've made the (contextual) adjustment,
but still.

Jan

