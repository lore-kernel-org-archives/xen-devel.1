Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C708E606A325
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EEN0sDoU
Received: from list by lists.xenproject.org with outflank-mailman.1507506.1700509 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxta-0005YO-JK; Mon, 30 Nov 2026 09:42:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507506.1700509; Mon, 30 Nov 2026 09:42:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxta-0005YH-Gb; Mon, 30 Nov 2026 09:42:02 +0000
Received: by outflank-mailman (input) for mailman id 1507506;
 Mon, 30 Nov 2026 09:42:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xXxtY-0005YB-P3
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:42:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXxtX-001odQ-3V
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 10:41:59 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d44db-e002-0a2a0a5209dd-0a2a450293d4-32
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 10:41:59 +0100
Received: from [209.85.221.44] (helo=mail-wr1-f44.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d44e6-4900-0a2a45020019-d155dd2cb468-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 10:41:58 +0100
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so7368294f8f.0
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 01:41:58 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3882sm62194486f8f.49.2026.11.30.01.41.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 01:41:57 -0800 (PST)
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
        d=suse.com; s=google; t=1796031718; x=1796636518; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrtHlmBAs6gVFtgzr/NW7iyzuzzLFrh5f2A1h0p2mys=;
        b=EEN0sDoUMrBqMBfS1pHDW0xkEjsNDP0bHRToq7hC8qe7/N0zYJfMlP06upp++66rxo
         J2Shld8h1hCDfXWMLA5d3gecZauny4064qt+Fx4RkxzCUIbqpMPicbkqQBxWbRb+nnbq
         W6nKLLB5v7xI0MVwU7PO0uQYaaTUDTjSeqvahd+SS2duykonfxq5UnRyPD2jglV6pYEA
         SCJIwE5h1CqcO9dh1yl6NgAQSk6XWIa6XQ7kAlXCz/ZmWnBcR/51tkwDZiw+3xMrkE/6
         Ik25XblTw47ET4Vk+CgMq6bkylktpm08b73e28qOmwMRICLLY2YhIUzvhDuoPKIsDTrs
         BI4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031718; x=1796636518;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nrtHlmBAs6gVFtgzr/NW7iyzuzzLFrh5f2A1h0p2mys=;
        b=oG2ZSfs6ngZ7Pc9JMGaBLs+dZyWBPeQKpf34SHRtxE66/e2JfbOyS2E+hyK1hSmFGy
         ZYotjEcpzW2MswHZZQ2mgrVX71Pi5s6J2nd6S5EDrJWXz+z2bcFpjYGxycgh+V5m3E7D
         BVROUlU0PaLeqbb/Vw+kO0i4M6xN9h5h6ZFh4ldyquGrGXChE5yATZM/mKWw681JUkup
         0rw3xzzbND4UcEmVUnlxAiuAhEnIv5BOId7+jiTRZDe1ki88QPPSaDLUD8ZgR6Y+PWKW
         UZQ6kWoYW3wh4xsbW4JNpXm5094SDG0wVnwAQG2KJN34rw0u3HaPHBBarEemwXIPrj+a
         8+ag==
X-Forwarded-Encrypted: i=1; AL+hErEfkZ1sEQGHiX1OqPDLJ6EpAf3jiqW5IOskBLeUuumEf6MEyebTXHiKOha7tM/nrYF0LBmdtRJrmzs=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8yi13udliHhRl0nl1d565221Of2lcuUX0eUxRTzcuhNP8I8D2Q
	V1bHeeDAtdLRVaqGXE8ajcJjyLLb9zfalSM33bN8Pe2xjfhiFh+T8F6vXQqUp6GztA==
X-Gm-Gg: AZFdTZfYiKP+qRTUFPIF+oXwnoT5YJkr4wblJSvmw4cPN5nAYXpJ+BrlXs42265fbqI
	5OPFDhbtN3djqf08cBZCcbFo1Ff5K1zFBFjp5q/vSL1LmDvJyl/U5PLGjo68u2XXMqqZlvkf5Ff
	85ZVfJb1QWjz+PXToR4qpR7NbvsFZBPf4NRdEoW9EwPmVwDUWZRM3HcJoQ0NmhTHE6QEjQwxzvC
	7h+x8D4qpDQcDCFkp0wJk0KXbbeTOUqAC+vFjQsynYWCfZU7nJ2bc0B+sl1SDe3gXmacXxDBUt4
	ynWkGNlkP1GPHJsWwYIPY7AWLNNK430nsOKTyPXfRdGto3AMWyISATh3rrh5shcGpbyayIBC6wN
	WvkC7OEg66zbMyhfrXtJxKaA/pt1fewJI0uLndnuXt9EO/SBa4ClHTLtaEfVVueEF48JB489X5u
	owwyxANOowOp78dxq+3Z8VBY9ISTVdYy1krcuQ5emVgSRwqIT9kXTbn05qPv0CtIT0u9/OxutY1
	ZQ4s0wgSYKQ8EHX8DHkJa8q3LiEH0r/cacTonhGWif7SsQM45md5ukyww8ta5if2xUf/nKYIUJ1
	eR40U5xujB5j/+7JRpSa5MjHEDnTuTGyfyK9E4MaTF7BU4BkKRy1Ja3ytiL9H5ZK4PqwQ85yKR0
	iyBnuK0ATNXdJXgzUjQ==
X-Received: by 2002:a5d:64e5:0:b0:4a4:f208:6a37 with SMTP id ffacd0b85a97d-4abb4e642fdmr64592885f8f.42.1796031718415;
        Mon, 30 Nov 2026 01:41:58 -0800 (PST)
Message-ID: <7609ec83-f8d6-46f1-ad96-82a4121c774f@suse.com>
Date: Mon, 30 Nov 2026 10:41:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] x86/efi: Split .init section to satisfy Microsoft
 UEFI signing requirements
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Anthony PERARD <anthony.perard@vates.tech>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Michal Orzel <michal.orzel@amd.com>, Doug Goldstein <cardoe@cardoe.com>,
 =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 "Daniel P . Smith" <dpsmith@apertussolutions.com>,
 Frediano Ziglio <freddy77@gmail.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261126210337.746228-1-andrew.cooper3@citrix.com>
 <20261126210337.746228-4-andrew.cooper3@citrix.com>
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
In-Reply-To: <20261126210337.746228-4-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1796031718-F91236C6-44A5E9FE/0/0
X-purgate-type: clean
X-purgate-size: 1958
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26.11.2026 22:03, Andrew Cooper wrote:
> From: Frediano Ziglio <frediano.ziglio@citrix.com>
> 
> Since 2022, Microsoft require that sections are not both writable and
> executable, in order to be able to apply W^X restrictions.
> 
> Xen specifies SectionAlignment=2M, which technically requires that all
> sections have such alignment.  For now, only separate code and data sections
> in this way.  This is good enough to get an OVMF based StrictNX test working
> in CI.
> 
> In the longterm Xen needs to be reworked to use SectionAlignment=4k, which
> will allow us to become fully compliant without more than doubling the size of
> Xen in memory.
> 
> Link: https://techcommunity.microsoft.com/blog/hardware-dev-center/updated-microsoft-uefi-signing-requirements/1062916
> Signed-off-by: Frediano Ziglio <frediano.ziglio@citrix.com>
> Acked-by: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
> Acked-by: Jan Beulich <jbeulich@suse.com>

Doesn't this require your own S-o-b now as well?

> ---
> CC: Anthony PERARD <anthony.perard@vates.tech>
> CC: Stefano Stabellini <sstabellini@kernel.org>
> CC: Michal Orzel <michal.orzel@amd.com>
> CC: Doug Goldstein <cardoe@cardoe.com>
> CC: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
> CC: Jan Beulich <jbeulich@suse.com>
> CC: Roger Pau Monné <roger@xenproject.org>
> CC: Teddy Astie <teddy.astie@vates.tech>
> CC: Daniel P. Smith <dpsmith@apertussolutions.com>
> CC: Frediano Ziglio <freddy77@gmail.com>
> 
> This reverts part of commit 1308f0170c1f ("x86/EFI: warn about r/o sections
> requiring relocations"), following the work to ensure that Xen does not write
> into read-only sections.

Imo this also wants to be part of the description. Talking of r/o sections, you
may further want to explicitly mention that .init.rodata* (need to) remain part
of .init.data, for the reason that caused 1308f0170c1f to be put together.

Jan

