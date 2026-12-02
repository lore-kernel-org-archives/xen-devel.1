Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4AC606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HAHiGBxf
Received: from list by lists.xenproject.org with outflank-mailman.1509537.1702154 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfO9-000178-Ap; Wed, 02 Dec 2026 08:08:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509537.1702154; Wed, 02 Dec 2026 08:08:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfO9-000171-8D; Wed, 02 Dec 2026 08:08:29 +0000
Received: by outflank-mailman (input) for mailman id 1509537;
 Wed, 02 Dec 2026 08:08:28 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYfO7-00016v-TW
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:08:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfO6-00APLc-Qa
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:08:26 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fd1fa-e002-0a2a0a5209dd-0a2a450ba214-0
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:08:26 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fd1fa-b7e8-0a2a450b0019-d155802cd015-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:08:26 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so118389195e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 00:08:26 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b8429sm1698364575e9.14.2026.12.02.00.08.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 00:08:25 -0800 (PST)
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
        d=suse.com; s=google; t=1796198906; x=1796803706; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VGyfgjYKNDH7mIYB9XlXKyCeJmFfbJ4Rphe/Nkj0/k0=;
        b=HAHiGBxfYzY7hg7FyB38YucIij+PCDRKf2+bJhjqHs7PdC4751JiX2mGQHUWfPgXGa
         /2WxwPt9jxZWSJfmMrcvoXtS/+CT2hIc1lIvCnhCUNuhT9nWeRdOQtpnkxsZQXhaPCE6
         pSJQdglr2jdq5uFfLxpLM3aieIse/qHu8+Gg6AJTuU5h3XurM39tjNmuK9jMwL0dZcpG
         mjBArwJL9Rhi5MscybWyA1gHGFj1DrivxhOhEHMGIz7Pn00DVQyzNIyZGn6Y/L0W9gqY
         Q3mU3HWKqdigs0Pc8susAzmhrWNeqMU9d4p7sbZaKD6UrsnVOBtzKAPvb3qu39Vl5sA7
         8WcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198906; x=1796803706;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGyfgjYKNDH7mIYB9XlXKyCeJmFfbJ4Rphe/Nkj0/k0=;
        b=e9W73HOfyiNKzHR2nrN6qJJQfygbLsLkSfP9IWe7C3BqYYIIxWUVak75zWY4D+9+KD
         6E9mZP9EaqgX0kPLcQo+ckqfSxC9ONqyItc/uzxEdKBeHPX9cMZENDeDEFOtGLDD0lg+
         5RUUVvSKvnUdzS+mPeDe7DDC4jJcAO27lJl1xiz5Sd3TKBLqxTRIdGVVJv0FRkwfYIMT
         EdlGY7gXLClYZTi89PX/RRU3O5BweAfgXho2t6fYT2PtCgZdVza4OmYebcC9Z+/II3zV
         xwUSHq0PK/bTNG1cRyPd/0vyXdHVtAI9wqIdpem4xSmIc40/1O/UP+G04APifNHuIfnm
         ZrYQ==
X-Forwarded-Encrypted: i=1; AL+hErEYRgUS8hYRgyyumL5kqizF6UFAOHLJOn1w1y4pX/VOCr3t4ph30sNTEHVHgCULlq0cdpvTRlxGhDQ=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+r6MbfY2JWjGEyF2/0A4ChygpletCIqrfTMUptMW+J0ZAh2cA7
	3dJt2N8yioYyNbISLL0Dtk2HLCRhDBAGUve0BrSOq0wzMHpBwmRFBsIJMHxW28MPKA==
X-Gm-Gg: AZFdTZdV9UZ7hhTxLWxNFq9XUNetHKwMegRY9EtBSuPOl5Dd9vLISJ+fMcpKdlOsT+O
	gRyQAVBNt0wyR6T7gi0h8Iokz9h6B/EQYe6fyxFeT0B2c/f51duC0HCz9dwKbsVknmEw03vsOqW
	DkFzS0cWQ2zU+JQz3KDAWyf+nvoJ8ewr1xyjQh76fpYToYFjEWbwCYo4TkP4tuiBS8Qoyv0N2DQ
	aB+ZgDHEjlDnQBMeCJ7x6GFqwQrEBATednizRGkeDVK6unv2IvnC8QRcQNRaWu0S2vjiFuVNQLk
	4RrfRw9HS7En7jzyzemmSnvDBjRe1I7NhN1CvCl2icFn//XLFCJQWPj+yqby2CYZRqsisSGWb3v
	uSW4sb9AGY8/jfFtf1w1+wTL9ob7Mp1xgrxB+2u4gY+kxF2yPHVUDv1AOfdnajnBZ9r3cVXv8Ns
	IhABvxfFOva3Ium7uANmSN9oLqenuQquGRD/a8xXfmQpLo3SD3DVg0ZiDk8jHAQx41GqvpUGfKH
	VaP7I8bujY3yYnLLRu76fKf5LgpbwhfeL/mJDm7njDRtMgzoP0TEYwG6pFLsV3VEi9in36TX9jr
	MAF4axslyTV2X3Dcd+6UftmaR5orRjW8M5qkt7RFitX07cF8rCfZjquL2bBohdI0w7+kfSsS8Bc
	8KB9JHGv+lq0zUmRIWO0W+khiqYi5Vkluhda4
X-Received: by 2002:a05:600c:8b2b:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbc0b76e34mr224867685e9.2.1796198905935;
        Wed, 02 Dec 2026 00:08:25 -0800 (PST)
Message-ID: <e3254679-0ff8-4338-97d5-abb281db4adf@suse.com>
Date: Wed, 2 Dec 2026 09:08:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] xen/ns16550: preserve XScale UUE bit in IER writes
To: Ronaldo Nunez <rnunez@baylibre.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Zhang Zheng <zhangzheng@iscas.ac.cn>, xen-devel@lists.xenproject.org
References: <20261124-v4-uart-harndover-v4-0-90c4412cb95e@baylibre.com>
 <20261124-v4-uart-harndover-v4-1-90c4412cb95e@baylibre.com>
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
In-Reply-To: <20261124-v4-uart-harndover-v4-1-90c4412cb95e@baylibre.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1796198906-186CA9EA-724869BB/0/0
X-purgate-type: clean
X-purgate-size: 2552
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24.11.2026 18:30, Ronaldo Nunez wrote:
> From: Zhang Zheng <zhangzheng@iscas.ac.cn>
> 
> XScale-like UARTs are enabled by setting UART unit enable (UUE) bit
> in the IER register. Clearing IER to mask interrupts therefore also
> disables the UART, breaking both interrupt-driven and polled operation,
> and prevents Xen from taking control of the UART from the SBI (RISC-V
> IP variants).
> 
> Introduce ns_write_ier() to set UART_IER_UUE whenever the port is
> flagged as an XScale device, and route all XScale-related IER writes
> through it. The flag is determined by matching "intel,xscale-uart", and
> that compatible is added to the DT match table so such UARTs are probed.
> 
> Signed-off-by: Zhang Zheng <zhangzheng@iscas.ac.cn>
> Co-developed-by: Ronaldo Nunez <rnunez@baylibre.com>
> Signed-off-by: Ronaldo Nunez <rnunez@baylibre.com>

What does the Co-developed-by: convey that the S-o-b does not?

> --- a/xen/drivers/char/ns16550.c
> +++ b/xen/drivers/char/ns16550.c
> @@ -64,6 +64,7 @@ static struct ns16550 {
>      bool intr_works;
>      bool force_polling;
>      bool dw_usr_bsy;
> +    bool xscale;
>  #ifdef NS16550_PCI
>      /* PCI card parameters. */
>      bool pb_bdf_enable;     /* if =1, pb-bdf effective, port behind bridge */

The flag is added here outside of any #ifdef. With this, how did you
determine "all XScale-related IER writes" (as the commit message puts it)?
Also not that for hyperlaunch x86 is going to gain DT support, too. So
keying to DT may be wrong as well. I think you want to either alter all
calls, or make the field's presence conditional. Especially in the letter
case ...

> @@ -654,7 +664,7 @@ static void cf_check ns16550_start_tx(struct serial_port *port)
>  
>      /* Unmask transmit holding register empty interrupt if currently masked. */
>      if ( !(ier & UART_IER_ETHREI) )
> -        ns_write_reg(uart, UART_IER, ier | UART_IER_ETHREI);
> +        ns_write_ier(uart, ier | UART_IER_ETHREI);
>  }
>  
>  static void cf_check ns16550_stop_tx(struct serial_port *port)
> @@ -664,7 +674,7 @@ static void cf_check ns16550_stop_tx(struct serial_port *port)
>  
>      /* Mask off transmit holding register empty interrupt if currently unmasked. */
>      if ( ier & UART_IER_ETHREI )
> -        ns_write_reg(uart, UART_IER, ier & ~UART_IER_ETHREI);
> +        ns_write_ier(uart, ier & ~UART_IER_ETHREI);
>  }
>  
>  #ifdef CONFIG_ARM

... the need for these two changes (which don't clear UUE) would also be
questionable.

Jan

