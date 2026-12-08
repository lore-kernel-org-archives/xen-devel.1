Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64923606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NgGkDob2
Received: from list by lists.xenproject.org with outflank-mailman.1518243.1707096 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xasmd-0002Oe-09; Tue, 08 Dec 2026 10:50:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518243.1707096; Tue, 08 Dec 2026 10:50:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xasmc-0002OX-To; Tue, 08 Dec 2026 10:50:54 +0000
Received: by outflank-mailman (input) for mailman id 1518243;
 Tue, 08 Dec 2026 10:50:53 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xasmb-0002OK-JW
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:50:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xasma-0017rD-WF
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 11:50:53 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17e106-bab6-0a2a0a5309dd-0a2a4506cdfc-44
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 11:50:52 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17e10c-195a-0a2a45060019-d155dd30e945-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 11:50:52 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so2917099f8f.3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 02:50:52 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d168a63852sm30206076f8f.0.2026.12.08.02.50.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 02:50:52 -0800 (PST)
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
        d=suse.com; s=google; t=1796727052; x=1797331852; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89e4/PnNyCWMHva0yMs55mpZxXgXNSotnDJnoDVrOJY=;
        b=NgGkDob2q3ol3Q+L7+5nMQYGnFsThS8I0mDKFX0HBPis2trMjYmXTBg8uywMFuyhj/
         1Mde51IJv0LryUu9E1kvSymuWeeyzFTf6nk0r3Zlk4lAXZnF36yG4V8zVsQgbVhR5XwB
         iFK4UC1oxMDXemKPEfnjOqc3xFigAV7HWuRZ4LrCyS1bjMjfyiGRs1NUykuEdjBchz7h
         TzMGovqHyVWAcZiajroIZ9xlmZy9iO7mgLwEpLC7DiAzVm5l15nMaLLFIdq6MnlgT9t9
         0i7KRHW0Hg3Hk/c1EaB767bwD96Jto6Y6704RLZNbGJmrhfghmy82CefA119QdevAqqW
         9BSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727052; x=1797331852;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=89e4/PnNyCWMHva0yMs55mpZxXgXNSotnDJnoDVrOJY=;
        b=ilhpWj8iHo6IG7ahkbZLQjZkEvqAgT6TPnvoD1X/OFCeu6RZ0oDePjs3s7qSCKfBe8
         ALeu9JWfG/eJyu7wxxvy8ua8kSddyqJz6l0jodcEX2c7NDPSviD8+hSO3HpMKw/il5Qk
         zmIQKCsVYL/eHxeglsXfKtir/n8nldqxrsy04ZHgooOqunLQUMm7g6fsgiM+qgT5Dbrq
         0FtCPy6Z5RthB1oX5D78TYo3J+ZWdeSm71Voflv40F4cYtpVJonDnc94xhGR5Orgjgep
         PaKV81zjhQor9tZ+1Mcq/8gRLMT3piLt65shjzc53TRd9eAMhDsy/wzcvUWtgcE/XD/o
         8syA==
X-Forwarded-Encrypted: i=1; AL+hErHwtUNMJAzSG3WFGtb4QCWXfg3zRdR3Z8DT67nDrrLXB9fhzd/DTpz+S0mJ6wK+/Ogr3P22KRSEk98=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFeF+/eWQsGMKeKiUL2ZZbgDsOW1aAzgLr4SXsqlXNOyJHc6CqI
	g5Kix/BZSWWs3+bkaopROnXPmMRikalMd4nOKNDbtBC4uFFEPli9zWwQOeI4t8s9AQ==
X-Gm-Gg: AZFdTZdfCkVUkbgQiH8LqCQS2gnJgroTD9Jt1uZcwu3DFQ5W46MHhUi3t+h+uHaWkQO
	+ANKWHfG6yhORw7Nj9eKTExAv9xfQnpojYROPv57qk+kRTb4OB7xvJSqeAFfCkiHrdBOXBP0AlB
	Ci+pkxtfZiKgyw/l8A9R1unBXBrfaWivO78K5xJu6sXq+RJw6sVOn7Qnk/MVrqtWd06NJvg8C0U
	QnlcCIxQ7op7K7bMNxWXWcQVns9EFPF9xkd554tFuIPjP24j+iMYmQaHEOmk3m+xd1Nbx3yWiYr
	UINVXYiFZgq0x0Vk+TxXTcppxHLKPqiyk8TLv6/EeTlFbZTaQvup9K561OCV8PUfRB7jaibwvEE
	osIRINIAhvQid7DEH9bKjfKFiPdWpIPgvJK+TioFBHHTBb4ODfJAAFtjb6XGXhcFbKxP0gRF0Bn
	whlQt8J/HxSg5L8WoSkD7cUFKlOkm3aPPz0TrR1glFX5VU2gO/k5pzqsLoq6RRXNp8nhzlmEwYS
	GajbBaqU1M/3tj4YhJ+QYrzOHKSqI3n/fCiPmRxVtiGHbbxAHTBPDTREar57YQAEVO05iZfMnYH
	70R3T1CDoja1Mm3CNxDHFhLusG28JGqbjMB+WuwkzUhE17Lv69ObYdaRzVZdOttZeD7IFnTuRBK
	sJ4jXM2a2Iia35D4=
X-Received: by 2002:a05:6000:299c:10b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4d1e9b208camr20568613f8f.17.1796727052382;
        Tue, 08 Dec 2026 02:50:52 -0800 (PST)
Message-ID: <266c8da9-8e62-410e-91ff-6519dcedb597@suse.com>
Date: Tue, 8 Dec 2026 11:50:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/shutdown: Sort and trim headers
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261208104948.1250753-1-andrew.cooper3@citrix.com>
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
In-Reply-To: <20261208104948.1250753-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1796727052-FE87577B-5830C1B9/0/0
X-purgate-type: clean
X-purgate-size: 283
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 11:49, Andrew Cooper wrote:
> The following are not needed:
> 
>   xen/irq.h
>   xen/sched.h
>   asm/mc146818rtc.h
>   asm/processor.h
>   asm/regs.h
> 
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>

Acked-by: Jan Beulich <jbeulich@suse.com>


