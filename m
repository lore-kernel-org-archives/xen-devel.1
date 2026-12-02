Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A56606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AQoLSwuh
Received: from list by lists.xenproject.org with outflank-mailman.1509550.1702162 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfTO-000335-0L; Wed, 02 Dec 2026 08:13:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509550.1702162; Wed, 02 Dec 2026 08:13:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfTN-00032x-TJ; Wed, 02 Dec 2026 08:13:53 +0000
Received: by outflank-mailman (input) for mailman id 1509550;
 Wed, 02 Dec 2026 08:13:52 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYfTM-00032r-Bi
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:13:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfTL-00F77d-OE
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:13:51 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fd33d-bab6-0a2a0a5309dd-0a2a450bdd1a-22
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:13:51 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fd33f-b7e8-0a2a450b0019-d1558035bd3c-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:13:51 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so116283155e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 00:13:51 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853368d3sm1037463115e9.1.2026.12.02.00.13.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 00:13:50 -0800 (PST)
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
        d=suse.com; s=google; t=1796199231; x=1796804031; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ClFL4drHUFHxarFhGD1IGI7GrJWaJcnFeuUEs4VxLTU=;
        b=AQoLSwuhV3gQrEyZgcT4IkomURVhO2MC72WiDiwqKDdt1u+ZoFaDMIH1Mo7+fO2/Ec
         o9z+QdhIU13Xpfhp+Y/NFvj+nSV4RuoFlUcIU74l+rI2G+wpobAUJsyJ0LD0wqGWCCsW
         lxcoGDbwcPT6lLaOi3j2usdhKR9KxUe56fih3t5BY1vLbjhtqGPyuT5eg2J5pAMorbTg
         xio3wWYW7lMTOuXPSNQvLprvMSNkt+GJHGnKEeZDlnqxIzRGoYN0+uYy0exAoAU5RoQj
         YWoL2SdMRO/BUZuzFIwz1lDEOk+QYORH+sReknY80Sm0XBiAL2vdrjsFoGMP2pqAXkXh
         q+4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199231; x=1796804031;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ClFL4drHUFHxarFhGD1IGI7GrJWaJcnFeuUEs4VxLTU=;
        b=mVcRhheomTgCHEL14UdRM36RScIGBO7bvMBrEJQFTv4MqCQee5CsYK9iteP8VH2Ix8
         iVD8FUBqSYcnperzzohB22EbArui8lAiYam5NwOcQt47TZ1+f5ym2Jz7R53NVIwmtGRq
         AKn+zNirbzpkqlKzszPG6ZggL9cyVqC8xHc56poOn1qOc7Oyxs6e94Njq4XlfmCq42Jl
         CVRwHHlC1dlxBsZ7iIYNUKcsjF787pWmrKEAk6MFK7Z2DQrXRkCO8b5vOTYx3IxYlDfv
         UV7IoUpGWxXHFg0E8366JvxnXhCXiOYGK9IBKPKUHRhA0gykTLRF9LjUI8uO+LTLLKdR
         H6DA==
X-Forwarded-Encrypted: i=1; AL+hErFwNv/bJ+Q4WFZE+g7LBnCzzgH3za7MKLz0NQBmP6BxRcoLY4lC9E3N0KA1+42V74kNYj5sbb1N3Ok=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+9t01fe68TvYLx1d5nVuouCHU2eqoesB4kP2Bnz7ec2gwqLOJ8
	X7Rz7huth3GD9eg0hw3an4iEb1AbWOhGYrxE6MMRD01IQ80NWFoFFNAtwuRQqf93MQ==
X-Gm-Gg: AZFdTZetD3zPSLXQr98XaO1IofuhyTccUtsALQXniRfiomxQa7wPMcMtHBfSc4yPE1u
	/7VQuIIH7CUCu/k29d5GPmwNM00LFfZyfiKNyt+OU7zWBsQP8faCcTWPUXrWecd2z7uP5u7gYJA
	F9GtwecJVeCkCxadcOqYYWajDi4VdnM/8iaGVSr6lMVMQUKuVfvskj8WYUxSLMofIvvhJw5c2+i
	08HrOOTL3kahPcwYalt4XTfYS0+ithTp5q/kv+0YZz+TpbhTTKAEF+o/z+pEUF2JlWVonv5oNzv
	cQEctYNv8VSgHsXg2scC/XYWjutYMUTfNrf+8DGCoECoChWACOfT+cR0bfv41t2j9GGFq8+/946
	8MuYwHudnQtQHOwoVSGPa849hZpWfT916qljmKsqo19PIQsv0q97mYAcXCm29bhkc40YBwhcL7U
	SZL7dcBv9Cldu4CT3X4nUwDGxDmPbcW1qSWeBxkEm7V/IumzpTkddi85Tqm766wzZ0LFbnm5neP
	WC0bUkX7nV3HuvRuGEFy4NJI7ypRKcjQ69H+Z5dqJy+Siu5UpsdkjNzcAJfKoJdYKo3BS73DmF3
	RySTp/POtqMKiO/G9blrI6tM+HHUrvCdNUEDFGtCMRc8XZ40ML3+KcGe7rBngBEIJEhyCa8por7
	+SfYaP0U9qs0k9X5ng6JV6n9ENrqcQL2UT5jkPg==
X-Received: by 2002:a05:600c:468b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bb8881b511mr807187625e9.18.1796199230981;
        Wed, 02 Dec 2026 00:13:50 -0800 (PST)
Message-ID: <47fe13c9-163b-4c18-a084-52230685b840@suse.com>
Date: Wed, 2 Dec 2026 09:13:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] xen/ns16550: drain TX before reinitializing UART
To: Ronaldo Nunez <rnunez@baylibre.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Zhang Zheng <zhangzheng@iscas.ac.cn>, xen-devel@lists.xenproject.org
References: <20261124-v4-uart-harndover-v4-0-90c4412cb95e@baylibre.com>
 <20261124-v4-uart-harndover-v4-2-90c4412cb95e@baylibre.com>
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
In-Reply-To: <20261124-v4-uart-harndover-v4-2-90c4412cb95e@baylibre.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1796199231-182F49EA-F0CF74B1/0/0
X-purgate-type: clean
X-purgate-size: 1654
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24.11.2026 18:30, Ronaldo Nunez wrote:
> --- a/xen/drivers/char/ns16550.c
> +++ b/xen/drivers/char/ns16550.c
> @@ -411,6 +411,12 @@ static void ns16550_setup_preirq(struct ns16550 *uart)
>  static void __init cf_check ns16550_init_preirq(struct serial_port *port)
>  {
>      struct ns16550 *uart = port->uart;
> +    cycles_t start;
> +    /*
> +     * Assume system time counters (CSR for RISC-V and CNTPCT for ARM) running
> +     * at 50MHz and waits for 50 million ticks (~1-5s on typical hardware).
> +     */
> +    cycles_t timeout_ticks = 50ULL * 1000 * 1000;

This is common code. How can Arm or RISC-V specific assumptions
control behavior on e.g. x86 here?

> @@ -428,6 +434,15 @@ static void __init cf_check ns16550_init_preirq(struct serial_port *port)
>  #endif
>      }
>  
> +    /*
> +     * Drain firmware/early-console output before changing line settings or
> +     * resetting FIFOs. Wait for TEMT so the shift register is empty too.
> +     */
> +    start = get_cycles();
> +    while ( !(ns_read_reg(uart, UART_LSR) & UART_LSR_TEMT) &&
> +            get_cycles() - start < timeout_ticks )
> +        cpu_relax();
> +
>      ns16550_setup_preirq(uart);
>  
>      /* Check this really is a 16550+. Otherwise we have no FIFOs. */

What guarantees get_cycles() to function already at this point? If it
doesn't (if e.g. it only ever returns 0) you hang the system here.

Firmware not draining output is imo a firmware bug anyway. Early console
output may indeed need draining, but then this code wants to be
dependent upon an early console actually having been active on this port.

Jan

