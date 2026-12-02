Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9285606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BqDdUHqg
Received: from list by lists.xenproject.org with outflank-mailman.1509910.1702510 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiKj-0004w2-7j; Wed, 02 Dec 2026 11:17:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509910.1702510; Wed, 02 Dec 2026 11:17:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiKj-0004vv-4w; Wed, 02 Dec 2026 11:17:09 +0000
Received: by outflank-mailman (input) for mailman id 1509910;
 Wed, 02 Dec 2026 11:17:07 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYiKh-0004vp-Jw
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:17:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYiKg-008ODe-W0
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 12:17:07 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0ffe1f-e002-0a2a0a5209dd-0a2a4501b5b6-40
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 12:17:06 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0ffe32-5bcc-0a2a45010019-d155dd32d539-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 12:17:06 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-48e47347279so7919144f8f.1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 03:17:06 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm52659914f8f.54.2026.12.02.03.17.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 03:17:06 -0800 (PST)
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
        d=suse.com; s=google; t=1796210226; x=1796815026; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r38pEfyNzaEQYsoBqDE5lSKSwke8px8jjDj21aMJ2WQ=;
        b=BqDdUHqgw9J5bv/MFISB/wG4TEmzD0By9bNsC6qfEjSTKO+6EgYN7if5Y4cyFEfBNM
         sXP/Jrb0nakYg0hnbW24BzqX7unpcJqJiAGy53DlTVDt2+Dr/ezmIb/BaNp6WySinrmy
         KsgWFy648bo1o0bf/z30rOuDCyT4dw7btI2piVsx0Wb4FpPz/hiHY7BKW8XiUsrf5+v/
         m13mY3+Brd1Iv20G+UVlpn1nHoWMateoP8jI5NXnA9+XJlOpPnN3FtQ8zz7EUfFATpZn
         aSQgsVi2r+3uIXDm90+1skclmiP0zD8z+DdJT+81KsSbYFYX1zKrhF6Cy4sF0qStOejQ
         prfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210226; x=1796815026;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r38pEfyNzaEQYsoBqDE5lSKSwke8px8jjDj21aMJ2WQ=;
        b=vz1jLY9VwBJyD7OKOE1EG8TNPZqY8HE7vK2Rv3/pw2RrqiqaPE0Wd0ntI0WKGXkQ+C
         15dpWPds7U+EZuLgfu7eoqB8+jye52B83dTQUMTv/G7f1/Kq2+L9k7WrqQe3r+ssh8P5
         jeJ42JV1aBg7DtetV4bP/9u4FpZxhbBbmnufdVKFOrXARLxlenFiUoK8uHX52JJUkI3a
         lUid117WEkb7SCxA87Vt5bOCUzAIGMY8/ORaogAaEh58RNko1lEAj04lYScaG9U00z7U
         SbZmyatlaJvIgvSGmBIK6qT6lTw0Tpnochd+0I5lb+GQ2iO05VM0LQa9Rz9UyQBisNjH
         MkZQ==
X-Gm-Message-State: APuU4Z9EwzJ6RMs2oJ+EcKVbHJIaTAHKLsV3K1kJkMaUFkEdqUrhbcoQ
	EYHrKS1hNBVhHD9XzHnp8KlhfW6AYT54Pd0WflNR73exghqwrQgZa6SsyFljLURkAg==
X-Gm-Gg: AZFdTZfgFcGOm2aacj2qaBn7f0iOnz/9eszqYlZX+WLSq5tGgWQQfiIx/VK05sAriYb
	0wZbH+/Z+jwfRHROXtM98tOWcyjusGXSAhwmzXI3vQrGdSILlh7SsL87HbAqAKnDbkJYP2MTFQw
	8uj89WFiEmbaqQ3rwK3SuYTTJHpvqvC1a92Nlm4w4BHeKH3dMgKmuQGOmzCXKc3DWveM+lTgE1g
	eyNwVSouHYbohLVSVgqH95QrG6gy3qqHSPq1eAHYNKYG7nSRT1j1zdsGGA8W1ctZkecGwFsmjIw
	mgJEU8MIXrEE1vv3ysykPLg/iBaSX+QQTSlniuUjMweUwXtlzAzsY7eTzRVNIcfgWh6myXK/iM7
	bJ0CPymQWpp2jPeSFMjsGYAcAIZiHWV9L82TSEh8i809JA/VDna/YcV/FiPiQCr9cnvXMRmos38
	FXV1b3cv4v22sK0m5WSTZn5mOQs4XuRm/xJH2UrG06ldaMZ2xJkptSvWfrYNlhwg1UrDKu6wpY9
	iDjWSZ+0FJO94Ly/XHvhnFtJIXPwrAEzn6yxyCMD60tC91HCITBSk8yELpy5FWWbqJ8veIEFTp9
	ot9JjMvM80cFVufmHVJYAEHVQRwvnLsyVXlO+V+GW8p1ha/8ANFWGawUdKU7Ev/PJvboKgGB/do
	JrFD+cL0NltCinIM=
X-Received: by 2002:a05:6000:178f:b0:4bb:ac0e:51df with SMTP id ffacd0b85a97d-4bbac0e523cmr41425706f8f.43.1796210226269;
        Wed, 02 Dec 2026 03:17:06 -0800 (PST)
Message-ID: <d1adcb82-4ccb-4781-a4e9-e566509ad877@suse.com>
Date: Wed, 2 Dec 2026 12:17:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: simplify aplic_init_hw_interrupts()
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
References: <20261202084022.42415-1-oleksii.kurochko@gmail.com>
 <1796206827.8631fc262581453bbf619ec5b2062170.1a236451837000637a@vates.tech>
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
In-Reply-To: <1796206827.8631fc262581453bbf619ec5b2062170.1a236451837000637a@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796210226-4CB565FD-656FDCC6/0/0
X-purgate-type: clean
X-purgate-size: 1444
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 11:20, Baptiste Le Duc wrote:
>> aplic_init_hw_interrupts() clears all enable bits via clrie[], then
>> writes 0 to sourcecfg[i] and APLIC_DEFAULT_PRIORITY to target[i] for
>> each source. However, writing 0 to sourcecfg[i] makes source i inactive
>> (D = 0, SM = Inactive) and, per the AIA spec, the pending and enable
>> bits and target[i] of an inactive source are read-only zero. Thus the
>> clrie[] loop is redundant and the target[i] write is ignored. Moreover,
>> domaincfg.DM is set right after, and in MSI delivery mode the low bits
>> of target[i] are EIID rather than IPRIO, so a default priority isn't
>> needed at all.
>>
>> Drop the clrie[] loop, the target[i] write and APLIC_DEFAULT_PRIORITY.
>> To still prevent a source left active by firmware from raising an
>> interrupt while the sources are being made inactive, clear domaincfg.IE
>> first, keeping DM so as not to switch the delivery mode.
>>
>> Also, as domaincfg.DM is WARL and Xen supports only MSI delivery mode,
>> check that DM reads back as 1 and panic otherwise, instead of relying
>> on the ASSERT()s in the IRQ paths.
>>
> Nit: don't we want to have a `Fix:` tag, it may be too much for this as it is
> not a bug, but at least I think we should reference the commit which
> introduced the write to target[i] no?
> 
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

Acked-by: Jan Beulich <jbeulich@suse.com>


