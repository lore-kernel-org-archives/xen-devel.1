Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8B2606A689
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OGt5M/oM
Received: from list by lists.xenproject.org with outflank-mailman.1507488.1700490 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxlv-0002nt-Il; Mon, 30 Nov 2026 09:34:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507488.1700490; Mon, 30 Nov 2026 09:34:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxlv-0002nl-Fi; Mon, 30 Nov 2026 09:34:07 +0000
Received: by outflank-mailman (input) for mailman id 1507488;
 Mon, 30 Nov 2026 09:34:06 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xXxlu-0002nf-HP
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:34:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXxlt-009oXr-Tj
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 10:34:05 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d4302-e002-0a2a0a5209dd-0a2a4504b014-40
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 10:34:05 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d430d-b57f-0a2a45040019-d1558035e0f3-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 10:34:05 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so92148585e9.2
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 01:34:05 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbb97e5356sm252052575e9.4.2026.11.30.01.34.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 01:34:04 -0800 (PST)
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
        d=suse.com; s=google; t=1796031245; x=1796636045; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pR/H2LcD2xmaGPNv6yoVo2Y5/mVEsSD1RoHHhFqvqxc=;
        b=OGt5M/oMo7rlaNtB39wCZdUqYGEDzNhQkvQSzFn2er/HQey/WdTm+T/VNFdygLf5t3
         VuUg2UxIXXpQoYFCvicKraCVtHeUHFAVAkXE4S1LK5RedzsaVxzd7FflBIslZXd6yznJ
         5N8PDYyMMIE3WAneznbwKsLgrY7e5YB3yoQaJa0njnoHZroPc87MLcrR4uIgBRxwzxNh
         Krpwtbrl0KKC8NPm6acDmPxIJpUZOXCriJO+siNNP8xHja3IF//UHBRCNu5Tqq6baAtE
         5+Etk9ug9jhnw22D9Vk2imUIvKyObQ9V+kcFGeyQ7lW43ZASWCxrO4mM3CeXmbuSB1JO
         Ex3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031245; x=1796636045;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pR/H2LcD2xmaGPNv6yoVo2Y5/mVEsSD1RoHHhFqvqxc=;
        b=SL8WZ9BEILT/bkFx+7//+jxmm5KtE1YU9/xTlD4QiFdwphV6F5s+mRcRL+VJyRKl4B
         5pikzk3PUxIIWt/TXNJGiq6l9FHVQogt5dzHpJ1NMZID7Jl/inBkUfDT7BWtFjRnJaPV
         tcDj2kebcwZ0wOy/B4n5pHrFWGepndzs/C5dGxjBIyWbjEDNdgmRbPmVt1iAOqOgJHv6
         FPadFdDWBF6n2kQ1/2gbhJmh89fLoRRilTKQQyAiuA5NHCCLhYPa4x5XqPJ62PB+KzA0
         39Flh+CN31ieUCcwoDQw5BUezYHC3Oyz7yFMslRCPgm5nvRMMQUq9/r5sQntq85VK+z/
         k/YQ==
X-Forwarded-Encrypted: i=1; AL+hErFvXwje8QFZls7wemiuwbrvAhYfMyMCZRVJQUwrl9ILv6vwgSUm7rwo+YDIMJcOGSBYfyiaOjFPliI=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8XM29zWo91rAxFCJ8cNO7liI8a5A97+SS/Zg2oYt9xLxblNEay
	ed1VjE4TfaIB/vIJ5kttgH/9O7KYoBfoLfxN6lJjh/WQXXKlZvuR3kAny+JXr1bN5A==
X-Gm-Gg: AZFdTZd/wUGW713eDLpZd+qna4wHIXKwFq5arTCLnbtPwKELPNbALEJesIrCtvDLLZN
	eb+lkiuZMbwCrKg9SNwlWNTdBlLGxAVoQnRo9lPbVGJUjkVhgF1w4s8nPPNkLhlTzKq4Su6kxv+
	afa1yq7eyzO6nFPaKcHKZL+yEsJ9/TCqr23ZD1Yan0SyKmKbsMGNzPJySYcAE7UJ/erE6ZuLwAV
	Q2eQpYzNiQm8usGVH41vULEsGKhjJOme8eEDCUue36IwknOA8IhGNrf9lLbpBy1RGXpQoOv2Hyx
	34A0WylA3GJrciJkwbWjphjHCDjSrrt4fDzXqT0hr0xZlJZcAM7Su28e95FjPQX4Fyloq5s1WNb
	t8qrODH/mxw5OUQi51jlK/Dz5tB1xvYfL4gMvMbaU/crFyBeksnV9Ddw5l1cZ4H2aSIyG3iR6BT
	m8FsJNN/rCk2LWhxfiuXDj4AMzuYthn0GmEIdlKZMMtOvuJB0MbFVY4MpUGmnYp+i+FDpBzjaTb
	U6dHgAL0C9gcwk7eXQU+aqEPef0aZ3s419oXX4LkPLlRzFlqqiZXtohhaXjWp7/IOBhvBWpWxsm
	tE9wjV6O/CeA7DwBz9KC5sC52BWvO7HJDUBAK08HLZwy3iw4z/qrWmtiUjHyPAcfuR8JQoOu3i9
	faKvdQcrdRVy3TBpC
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id 5b1f17b1804b1-4bb88817f77mr642553855e9.24.1796031245224;
        Mon, 30 Nov 2026 01:34:05 -0800 (PST)
Message-ID: <83da5f63-1490-4412-9fc9-dc63719fe586@suse.com>
Date: Mon, 30 Nov 2026 10:34:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] x86/efi: Move the trampoline into .init.data for EFI
 builds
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
 <20261126210337.746228-3-andrew.cooper3@citrix.com>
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
In-Reply-To: <20261126210337.746228-3-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1796031245-512DCB50-3CBE4A84/0/0
X-purgate-type: clean
X-purgate-size: 3584
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26.11.2026 22:03, Andrew Cooper wrote:
> ... but keep it in .init.text for xen.gz

Imo quite a bit of what you say further down would want putting here, to
understand why what is being done is done this particular way.

> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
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
> In an ideal world, we'd remove all xen.efi writes into the trampoline while
> it's part of the Xen image. Two (trampoline_efer, trampoline_xen_phys_start)
> are easy to fix.  Applying relocations is doable (requires coordinated effort
> with the MB2 path), but EDID is problem write.  EDID needs to be written
> before EBS, but the trampoline cannot be placed prior to EBS in all cases.

Same for EDD afaict. However, for both there's no strict need for EFI boot
code to write directly into the trampoline. We could write into some staging
area first. We could even leverage the new BRK allocator to obtain the needed
space (perhaps relevant more for EDD than for EDID).

> It isn't completely ideal to use "a" rather than "ax" or "aw" but it is
> necessary given that head.S is built only once.  It means that the trampoline
> is only disassemblable in xen-syms, not head.o.

And disassembling xen-syms is quite a bit less desirable: Relocations are
gone, making the output harder to interpret. A disassembler a little more
intelligent than GNU objdump's may also suffer more from constraining the
ability to disassemble to just xen-syms. Plus in case of linking problems you
wouldn't have xen-syms available in the first place.

> I admit that this justification is getting a little flimsy, yet I do
> disassemble the trampoline on a concerningly frequent basis.

No, I'm fully with you - this needs to be possible to disassemble we well as
we can manage. It's sad that in x86 there are no markers to identify 16-/32-/
64-bit code boundaries (or else disassembly output here would be yet easier
to manage).

> --- a/xen/arch/x86/boot/head.S
> +++ b/xen/arch/x86/boot/head.S
> @@ -711,7 +711,19 @@ trampoline_setup:
>          /* Jump into the relocated trampoline. */
>          lret
>  
> -        .section .init.text, "ax", @progbits
> +        /*
> +         * In an ideal world, the trampoline would live in .init.text, as it
> +         * is necessary to disassemble during development.
> +         *
> +         * However, xen.efi writes into the trampoline while it's part of the
> +         * main Xen image.  xen.efi needs to be StrictNX compatible
> +         * (i.e. writable sections must not be executable), so must have the
> +         * trampoline in a data section.
> +         *
> +         * Put the trampoline in a dedicated section so the final link can
> +         * place it appropriately.
> +         */
> +        .section .init.trampoline, "a", @progbits

In case the double copying isn't an option: Linux used to link head.o
separately iirc. We could move to such a model, using two slightly different
objects for xen-syms and xen.efi. Which would then also ease e.g. excluding
of multiboot data from xen.efi.

Jan

