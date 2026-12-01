Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1A3606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Lws53rHR
Received: from list by lists.xenproject.org with outflank-mailman.1508249.1701173 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYIbs-0004up-Mr; Tue, 01 Dec 2026 07:49:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508249.1701173; Tue, 01 Dec 2026 07:49:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYIbs-0004ui-KH; Tue, 01 Dec 2026 07:49:08 +0000
Received: by outflank-mailman (input) for mailman id 1508249;
 Tue, 01 Dec 2026 07:49:07 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYIbr-0004uc-8B
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 07:49:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYIbq-00D5Eh-DW
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 08:49:06 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e7be0-8faa-0a2a0a5109dd-0a2a4505e4ec-40
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:49:06 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e7bf2-4cb1-0a2a45050019-d155dd30d48b-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:49:06 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso1444765f8f.0
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 23:49:06 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b8b7888sm69319857f8f.42.2026.11.30.23.49.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 23:49:05 -0800 (PST)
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
        d=suse.com; s=google; t=1796111346; x=1796716146; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5cBBjUFJQF56mrdA3tT2fqsxCXZAJmRmH1uWUS8bWhY=;
        b=Lws53rHRx20uRqv1OQ5uvqYRQwmgx8bHxaC/zw4+qotfMdasLs4OqOp6a7kO+1UqSs
         0lQp0P4V2nGVkw0AUnTJKehyNoxybPsh2NXeS4fWs0VM5LZQIMj9/ax8571QJBJIHNf5
         bNt1XgUGadXXoccbT7RAznTPMX4Qqyfh7iVDxnYN1QN4k31CTBpYkUEDvF4cKUH4216m
         yk9ZlAdhIr5sCIGIUUd42stEhzdq0Pu8oCcfMLxQJ55FnSeVeJKiwtSkMex3WPCk7OLE
         smA88DaPKIr7ZuTCctaUS31ecehBqz6YDa6iP1Nj9oxFuoPZb5kbYHg5pIVdEIehhtna
         PIuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111346; x=1796716146;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cBBjUFJQF56mrdA3tT2fqsxCXZAJmRmH1uWUS8bWhY=;
        b=P79jXRIe00Es6O/5rMWobzVNrxkbku2z9mrtBvXL5ZqAwUF8A/bpHYxsk5vxokcXY9
         JMowJZQGjhr2ZrHrxar00wcTXcyAGpkjr7q2bKbHzd5VrmdJ0AJ5c9aZMzGsiaHHyQht
         8n12zU4/YKUmHRdGMPpCO6aNbGDgCfHdwa/BBCrIFXvdkp4ntHOnaWVw2RWDepehdX8k
         +H754fRiHImqdfHs6KriU/cTFQNQD3sCC+p7h6t0McVhrLUXCbyegheCua4nUhMICiOz
         XjRcmD8suNbuxXy87llwv2U4vpYsS3lgJ3C3UYdAX9m/jMbOSNIPQPVnoAjEsSGaYwBB
         3mFg==
X-Forwarded-Encrypted: i=1; AL+hErFymSOxCKmrwnp26nlupkAAW4ZMJWOrBrOR+Ga3tqPbk2KLh9crw0hqHHtPnjdjqSOiUg1WK1ho+h0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8701t8qAIb8tGSdXB0pDIAKWXkX4EUu93diXcPmFYlv8WQkDft
	UUb1CuR0A2Immo+GsWAk9CJBaxSpSVxOAW/iMnxtpsaG8Trae4wHgTuXzM1m29dllg==
X-Gm-Gg: AZFdTZelKcZIfhtgl/UY3ZnsaLyuT0uqzGT+x7qekVVFFGLX1zD0r1rArhgLMD99dkt
	sToFHuK/HyCcEYCAdOgdYNFarecdBTjYahCzkiorwX5JXbK3/6Uz2twoMee+KFQfXD+7TXuANLm
	qwRSlBSTnulliJsmA0wWkCwRS1PPb9nx9dRL+V19cuiimV1QKm/OtGFDLiq0aqa4I1BtyrUtfK6
	2H7CECqNI+STjM9TcwXPAA5Krya4Zb+7WTqVq2rnWCsQYsY+AQXwqKTt0pFNhhb8nW1YxOZcXSz
	JHf6vdcY6IPQwQ665Jtm/tgk04MlIHEzgsv5utBtYnSNbBB7/8bmnaa5UoH/SFN94W6tUaiJZC0
	i5xUrRKxzsvFdE6p2C+3Zg19zLh3DYmdLiJAh1v4ZtxIssrCkehqA8rcZOGZuCm1FGjqpodZYao
	hQa88nULHiQY2VwbSSKrGYOjHv3bgXnp0AjYREiJgtuxLFweZlPRq5Bl6VbDvOT75ymYcU+IxGI
	roieDgYcdz/1sx75Gw7T6XG+uPm/qOXeFEpcQe1GpaTUMSTSVVf6eIpf/HWPGUomWbJ1dAIey5Y
	0WswnERAdZJ9sJmbZ38lvcmjC/ArVyNXmeMiIip6ptKf6gUhXOWMjhk+Shn3QQfIvKTIB7uAmvk
	jbluHqbwx42eFZqo=
X-Received: by 2002:a05:6000:310b:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4b76dcbea9emr49267109f8f.21.1796111345768;
        Mon, 30 Nov 2026 23:49:05 -0800 (PST)
Message-ID: <4eb3141c-3fb7-4e73-94bf-872f732d1c42@suse.com>
Date: Tue, 1 Dec 2026 08:49:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] x86/efi: Move the trampoline into .init.data for
 EFI builds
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
References: <20261126210337.746228-3-andrew.cooper3@citrix.com>
 <20261130170456.879579-1-andrew.cooper3@citrix.com>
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
In-Reply-To: <20261130170456.879579-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1796111346-F7EB92A1-01D76E54/0/0
X-purgate-type: clean
X-purgate-size: 1623
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30.11.2026 18:04, Andrew Cooper wrote:
> ... but keep it in .init.text for xen.gz
> 
> In an ideal world, we'd remove all xen.efi writes into the trampoline while
> it's part of the Xen image.  Two (trampoline_efer, trampoline_xen_phys_start)
> are easy to fix.  Applying relocations later is doable (requires coordinated
> effort with the MB2 path), but EDID/EDD are problematic.  Both needs to be
> written before EBS, but the trampoline cannot be placed prior to EBS in all
> cases.
> 
> Several of these have plans to be addressed, but require other cleanup first.
> Leave a TODO to indicate our intent to move this all back into .init.text
> eventually.
> 
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>

Acked-by: Jan Beulich <jbeulich@suse.com>
albeit preferably with ...

> --- a/xen/arch/x86/xen.lds.S
> +++ b/xen/arch/x86/xen.lds.S
> @@ -200,6 +200,9 @@ SECTIONS
>         _sinittext = .;
>         *(.init.multiboot)
>         *(.init.text)
> +#ifndef EFI /* Non-EFI wants the trampoline in .init.text for disassembly. */
> +       *(.init.trampoline)
> +#endif
>         *(.text.startup)
>         _einittext = .;
>         /*
> @@ -232,6 +235,9 @@ SECTIONS
>  
>         *(.init.data.multiboot)
>         *(.init.data)
> +#ifdef EFI /* EFI needs the trampoline in .init.data for StrictNX compatibility. */
> +       *(.init.trampoline)
> +#endif

... the comment here softened some, similarly indicating this is a temporary
measure. As worded it may be unclear whether / when this can be undone. (I.e.
minimally I'd like to see "for now" added.)

Jan

