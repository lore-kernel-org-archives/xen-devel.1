Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1762C606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TUx/Sbw4
Received: from list by lists.xenproject.org with outflank-mailman.1517360.1706178 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWyQ-0000F1-Vv; Mon, 07 Dec 2026 11:33:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517360.1706178; Mon, 07 Dec 2026 11:33:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWyQ-0000Eu-TJ; Mon, 07 Dec 2026 11:33:38 +0000
Received: by outflank-mailman (input) for mailman id 1517360;
 Mon, 07 Dec 2026 11:33:37 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaWyP-0000El-Lo
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:33:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWyO-0024bN-Hz
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:33:36 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b16998f-8faa-0a2a0a5109dd-0a2a4502b3a6-6
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:33:36 +0100
Received: from [209.85.208.50] (helo=mail-ed1-f50.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b169990-4900-0a2a45020019-d155d032edbe-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:33:36 +0100
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6bc4867022dso3498981a12.1
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 03:33:36 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dce37dc422sm83853f8f.37.2026.12.07.03.33.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 03:33:35 -0800 (PST)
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
        d=suse.com; s=google; t=1796643216; x=1797248016; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gs6ihPjGJb1onORgzWJUT/WmCYx8DNdS0P33xY7pwuI=;
        b=TUx/Sbw43Oa2YFVnetF1yA997j83c455AuMXO9TmuntUbIbKK7gG6SB5FSI1gE/5qI
         jQ4ix6h7X5oiQ6fKzC8aj30xWgWCyof4lg0so+mh03QPP6DJeZHBxneEfHSgtlQfpXdM
         AwzID8iHfufwzMYDBQebOdEflvXuapPudUsZt+UWP+hbs8UPA+iEYDrdl0jWeFI5j0i0
         5H7PhbVTojp9YBO38WmWbEUBDqM9unnZfsjwoCDGj5heYlOErmhimo/35sOumcyBJcIQ
         SYG9Tx6e4G6J2If0ZvB1azOa2RT5csiZRiYwv4/ysvfY7AuJGn3m2WCjgG8511x0Mli5
         AF+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643216; x=1797248016;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gs6ihPjGJb1onORgzWJUT/WmCYx8DNdS0P33xY7pwuI=;
        b=YUhFdwXaj8xRSKEmETprBhmxNas4tD3IW+qz9yzFG6WstCCeUOnqzcU8z/i477HxSY
         b9/OTZegBSnil+ar3l+6TfoH3dMTNEHfqhuCsOKKt8vXyax4aSZ+w5CA2UsYaD2rygXD
         m/07vH46ayDjMlFzMXxZ+97pxzXG6qrny27EfZ7hf8Vw3kMxRCq8b9ZeQwAVmw90/k7p
         xXN+bEJXeKLVBUvawdhPbER7P3Xa7OCACpyJSARmC5S0cGktUUt9q+BoRJR11hJUHGEN
         C+yWVFDUCvTmpSvSU9hTUxTbD1Svhi0nZwk3wB8ONYwadOMb8X4xHFDcIFHUl8Rfpkhb
         qLkQ==
X-Forwarded-Encrypted: i=1; AL+hErEmprTDEp38Wyph107EMI7RijPmKvcqusdC9AuLtZr3zRBKMVlguktoW3pZilryUAtNWspmfLOeHF0=@lists.xenproject.org
X-Gm-Message-State: AB4q+uF7fpvKN0XIJyL2Ylt09l1MvtBY309Doyj0UdPQCUVaDm0d1mo0
	4zxNzJNSk48kGk+719C1McV/vSBwzDrtqGyiZNSNemL52plk1UetJ+JsZZVCMep13w==
X-Gm-Gg: AZFdTZecwgl995DlrQmHSJxl+i+c6eguumPh1UTdddDNAerDTIhGCma/QQe7OObSMvM
	Ru0E28pKzkL/V74rzc9H1qsi+WY0HO/OMv8RAkEYodMtBDXvm08TsGBTAl4uf2WFJWGsCeu+TK7
	Zu+IvaT8Iy5Lyo/Usw+o8u9mZDn2eXBfUhmhXIjAtCHG8Z4v5GXn6E5q/Oi2EZ7yO2u7j0VwFdA
	uoNez6Fcmu38ep0Kn5SxnRlFa8LCCBDNA06G1siPemObZ1eZgAYbODbGMEt/X9DTPKyxMUnsAHx
	Z+c+oY58nWAquSqP1F6DUjbgdMbqE6rAkU4iHiuNqGyKuAvF6i30NSGjPgeP9TRC2GP/Qx/qLe8
	uNO79zhEpQ5NmjLj5/BElB6Oxs1fkY/oDKknd0sV7PM/kCGcYfO7fqLqMk7+WPBHWxTJzGK8zkG
	hua0mIS5hcsWzo3eKl79mjPeoAnQ+eOpjKw4oOSBBCAucWSxeswHfGDte3UtpwLIHJEoaeNbdsA
	mL+cIgUjzjtr0Owbyip88NnoZVASgbfpZJ1GUpDtD6abssnWrfh6CFwaQ2j9G/CIKHN+aNjdCh9
	TgRDzH1Mj7BYZ4FnQXr2WVcUwlmUIQGcTAF3dUk+EzTfl9rHGTLNo/6035q0oyekEf/kqMiv3p6
	FAXEnzwIA3kf4K+q2
X-Received: by 2002:a05:6402:540e:b0:6ba:9c67:8669 with SMTP id 4fb4d7f45d1cf-6bcc1356744mr5396920a12.9.1796643215918;
        Mon, 07 Dec 2026 03:33:35 -0800 (PST)
Message-ID: <9e0e6071-b045-4c3c-960d-38758365993c@suse.com>
Date: Mon, 7 Dec 2026 12:33:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/altcall: Fix crash caused by code generation in
 alternative_callN()
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: James Dingwall <james-xen@dingwall.me.uk>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Xen-devel <xen-devel@lists.xenproject.org>
References: <20261204110207.1119348-1-andrew.cooper3@citrix.com>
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
In-Reply-To: <20261204110207.1119348-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1796643216-F3B9F6C6-E7F76F97/0/0
X-purgate-type: clean
X-purgate-size: 1469
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 12:02, Andrew Cooper wrote:
> The "g" constraint is not actually used by the asm() block.  It's there to
> communicate to the compiler that func() is referenced.
> 
> Unfortuantely, "g" is permitted to be interpreted by the compiler as "irm",
> and both "r" and "m" are explicitly unsafe for certain altcalls.
> 
> James reports that GCC 13 from Ubuntu 24.04 emitted the following code:
> 
>   do_memory_op (inlined xsm_memory_adjust_reservation, common/memory.c:1577)
>     mov    0x2210c3(%rip),%rdx    # <xsm_ops+0xe0>
>     ...
>     call   *0x2210a9(%rip)        # <xsm_ops+0xe0> // Patched to direct call at boot
> 
> With CONFIG_XSM=y and CONFIG_LIVEPATCH=n, the xsm_ops structure is __initdata,
> causing the MOV to fault.
> 
> Remove the constraint entirely.  Because [addr] "i" (&(func)) is a pointer
> capture, it ought to convey the same "func is referenced" information to the
> compiler.

Indeed, and I (now) wonder why I had put that extra constraint there.

> Fixes: 67d01cdb5518 ("x86: infrastructure to allow converting certain indirect calls to direct ones")
> Fixes: d6385ea15f70 ("xsm: Switch xsm_ops to __alt_call_maybe_initdata")
> Reported-by: James Dingwall <james-xen@dingwall.me.uk>
> Debugged-by: Teddy Astie <teddy.astie@vates.tech>
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Tested-by: James Dingwall <james-xen@dingwall.me.uk>

Reviewed-by: Jan Beulich <jbeulich@suse.com>


