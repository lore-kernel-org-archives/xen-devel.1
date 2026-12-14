Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52130606A327
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AqA0+rt5
Received: from list by lists.xenproject.org with outflank-mailman.1529582.1712363 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd17o-0003vg-Po; Mon, 14 Dec 2026 08:09:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529582.1712363; Mon, 14 Dec 2026 08:09:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd17o-0003vZ-NJ; Mon, 14 Dec 2026 08:09:36 +0000
Received: by outflank-mailman (input) for mailman id 1529582;
 Mon, 14 Dec 2026 08:09:35 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xd17n-0003vT-Ai
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 08:09:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd17m-00E0BT-Ee
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:09:34 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fa43e-bab6-0a2a0a5309dd-0a2a4508e218-0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:09:34 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fa43e-f659-0a2a45080019-d155802bb46f-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:09:34 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso5582485e9.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 00:09:34 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd87fca15csm3796755e9.4.2026.12.14.00.09.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 00:09:33 -0800 (PST)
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
        d=suse.com; s=google; t=1797235774; x=1797840574; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eUPPQi09kxTarNKceitQFznQkZ7weqhGvZHsjzNV8a4=;
        b=AqA0+rt5ILHOxIdZsoyjGexrL+IZvabMQaqbkt+ut161E/vfVxgOyOiKj/Jqbntc/7
         oLsfuB5fHIcR89/Tts4E0M3MjgjN65AocGVSOjMLsW0e0FDTOsE+CpfG2D2Nw4NfIyYL
         T85zazNHvQhTtUAjHIery5goxJpk47S8NSlkimz3/G5wXR5URzfX9nDfsNtHdhpeJdtF
         8ShNGLPfsLiDjo/PFi9fxOXHOCyka2x3pC1rAodgJmm4SsbCjjZBG5I+l1zSb7BCSEVk
         s7eFOndRLAlO3qox/uTzHgLBaja5+Sgsqgei7AEwyMb2jAs+YaxRT3p3mxRFeC7T3aJo
         62tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235774; x=1797840574;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eUPPQi09kxTarNKceitQFznQkZ7weqhGvZHsjzNV8a4=;
        b=axgSnroDa2NckXKYceGnTwCqKzQ7rFx0jwso2dYwS3fOidt4HsM8pmuBnEOY8ISQfP
         cG/IDgmOBcvUmaU1sT3Me9udnpvpoaxaL9oLZH1NUZubECtrbp5lBMBWch/pyKq8O42e
         06G9uVRuge26pehH3HDLxo5AMGmFU39I5J8JmHHwYQV59oeNuYJNUTMgq1kC3gI3nKVW
         kBObouRWXpf3BWSlCnclhFv2YQNoGMIfdUnVATCYlVR+dTFkdW/z+eqyd9UOL2RKW9RU
         H0/x1iMoGXdP8RrjERNroQNtShWvv9R/iB3bOavEEkViV4K7V6s7GPSMTC7SbrzdAqbF
         SToQ==
X-Forwarded-Encrypted: i=1; AL+hErFNHvx8iBeqYj3nPnyqysJ91ak3PD3CVK+ad7DOtCnz2/y99ai+VQgRH7S5y8ael7vNxZW6kOXsS4E=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/Y2jg/QZe+fmJWoduE12wZWFCStl3J1eHoB4iOKvoU4RjOBfFh
	IcQ197R0DuHt267QyQqUPfgnA53xbVCe6qCvFoMVPtH8K1BNGj0a4gREk8ErLfOYlA==
X-Gm-Gg: AZFdTZe5MGH183K7dzKqv7PvSUItx8P1uTCimWfBjR4A/k1+AnSAjzi4hUvX8lbqysG
	sl0syOSv+PM7/rGNq+gTiaHVGJ2ER+dZVw7bbQSKIIxmO0BBDvCNp8TxsyDJR3ESRBlrjM6rk/L
	hFt6HVVZ8kQ7BMqC3khh4j/pl3+0tmmoy+hKe6ANiLGgu+DXHDB0Oqk/T4fp0kUDsZ572X6JRS2
	eKvky2gye1QaXZgGc071kc3uV5FoKn/zbjgLK0qujJpJC9dWMPPdUTYqskBXChiPfe0M/bP1LkP
	KWh3eF4ga6ogIBknb/RVizpPReG3YL4FR1yDmJnkmDKuGw9YMcOcJmpmluPFVqV0Xa9kKAS8yh9
	GsF9v1vdDqXOZv3xG9r6/7Yde+b2bKkogv7QVUH9i+vBn1OtR7uAwPFYcnyjWfoOufW1ovoBX8A
	UKXmP+BmFQaNWlquVCNMCI9QCbqtxpqNQ7qjpDFQSRLs77lq1XQuHSzf4XSF3uYw0yoDZB0fIi8
	FqMICt99WpukQvKtsF2wgspUytAT0OCoC0pRN/tWifvMP7Kdfkje/SOfp4pmsnN85uyF3xOBQO7
	LfZriyB08ymZTHdiwJH7Z8a3Z4YRph1ZoPi4/7ikq74Lj4XroMffqZ/qrqhSjwX/HFjhxA6hURd
	NTWFbXgVx6iERLSaFZw==
X-Received: by 2002:a05:600c:468a:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bc34d8c542mr109662235e9.29.1797235773406;
        Mon, 14 Dec 2026 00:09:33 -0800 (PST)
Message-ID: <74470711-c2c8-498a-a7e8-61737ff9a033@suse.com>
Date: Mon, 14 Dec 2026 09:09:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/6] x86emul: move two definitions that the decoder uses
 to util.c
To: Roger Pau Monne <roger.pau@amd.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>,
 Anthony PERARD <anthony.perard@vates.tech>, xen-devel@lists.xenproject.org
References: <20261211134732.68134-1-roger.pau@amd.com>
 <20261211134732.68134-2-roger.pau@amd.com>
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
In-Reply-To: <20261211134732.68134-2-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1797235774-CD94A87B-EBAF9016/0/0
X-purgate-type: clean
X-purgate-size: 1581
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11.12.2026 14:47, Roger Pau Monne wrote:
> decode.c and util.c make up the instruction decoder: x86_decode_insn()
> and the x86_insn_*() helpers.  Together they use two things that are
> defined in x86_emulate.c: the table cpu_user_regs_gpr_offsets[], which
> decode_gpr() indexes, and x86emul_unhandleable_rw(), the read hook that
> x86_decode_insn() installs.
> 
> Move both to util.c, so that the decoder can be linked without the
> emulator proper.  A fuzzing harness for the decoder that is built for a
> host other than x86 cannot build x86_emulate.c, which executes
> instructions on the host.
> 
> The emulator's fuzzing harness did not link util.o so far, and has to
> now.
> 
> No functional change.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>

Reviewed-by: Jan Beulich <jbeulich@suse.com>

I was fearing this might conflict badly with the APX series, yet instead it
looks to actually help: I'll be able to ...

> --- a/tools/fuzz/x86_instruction_emulator/Makefile
> +++ b/tools/fuzz/x86_instruction_emulator/Makefile
> @@ -32,7 +32,7 @@ GCOV_FLAGS := --coverage
>  
>  OBJS := fuzz-emul.o x86-emulate.o
>  OBJS += x86_emulate/0f01.o x86_emulate/0fae.o x86_emulate/0fc7.o
> -OBJS += x86_emulate/decode.o x86_emulate/fpu.o
> +OBJS += x86_emulate/decode.o x86_emulate/fpu.o x86_emulate/util.o
>  
>  WRAPPED = $(shell sed -n 's,^ *WRAP(\([[:alnum:]_]*\));,\1,p' \
>                        ../../tests/x86_emulator/x86-emulate.h)

... take out this hunk there, as (luckily) decode_egpr() already lives in
util.c.

Jan

