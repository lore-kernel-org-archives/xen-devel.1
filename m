Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C67606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ElAIASqJ
Received: from list by lists.xenproject.org with outflank-mailman.1529749.1712509 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2vx-0000h7-QV; Mon, 14 Dec 2026 10:05:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529749.1712509; Mon, 14 Dec 2026 10:05:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2vx-0000h0-NS; Mon, 14 Dec 2026 10:05:29 +0000
Received: by outflank-mailman (input) for mailman id 1529749;
 Mon, 14 Dec 2026 10:05:28 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xd2vw-0000gu-E8
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:05:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2vv-00ETEE-FG
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:05:27 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fbf5f-2eae-0a2a0a5409dd-0a2a4506e632-44
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:05:27 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fbf66-195a-0a2a45060019-d155dd29b1e0-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:05:26 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so1745755f8f.3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 02:05:26 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64a1528b3sm9411235f8f.4.2026.12.14.02.05.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 02:05:25 -0800 (PST)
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
        d=suse.com; s=google; t=1797242726; x=1797847526; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xta4VagQqhxhzbgXHAhHaSQlVW0lEOq4mHYzz74Cw+0=;
        b=ElAIASqJlwQt2dDU63O2/TbP7s1Gu8t7JnLXL+fRTFW+M/FGwpVXeO7KbnPbTg879E
         zAYuh91oC2u2jeRZj/B95ZQ9x9V+XnT8WQigbxmUC0hXik9RimSCNH2rade0zf/NjT+Z
         71c59Ba0oGtr5rVfUb7hT+vTrLFXrm0F6cGXOgWdseS/14uFh0ipqLbsD9LBcVuqiPJl
         t1YgOyTNLhpPP9IGlXOJVo4rwOG+MfHP2gpI9S0bevGfAHGjjbAg9qWOLseqwy+yCG4T
         w8CLuVyHxAyD5qtO6Fxq4HtNemC6eZuFXEyQ/SioUlEkq15XqAhMTXYVASq/EoIxCYGG
         iw8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242726; x=1797847526;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xta4VagQqhxhzbgXHAhHaSQlVW0lEOq4mHYzz74Cw+0=;
        b=orolQVOYAlTR25iy6+F4lbzmKqFjdPRaAcGDZbn+DsdxLRDXiaivQhIA83SUUo15/X
         5Qk3nuwfwPVoyYMJoeJrHm+JRtSgmKd9uUUme3+WE5P/k9DzJscLdn9KAeTNA6G/k4Tf
         bdo6Hh+4uAwTVw1JqiMDjKjn3tvmYCG3CpwMMahhoI2w6ozesdbg4ih+4x7VO7bC2PAg
         g6VZyMeFQuTEqIg5o/Tz+SkaCvBv6tjVuW7KN9M9ZFX9zLqAo7Cb+v4iXqnLFhTseH01
         qu9liCZw0SewUIragCWFPEspb27CFlLHWl+454Qjhe9Zdf6WT0UCAXylGql38TpaXG42
         zOzg==
X-Forwarded-Encrypted: i=1; AL+hErGoa7XgNpKUgQDPutxdy7zJaZQjR/Iq/RO7wiydiPtUPJg52LX6l9pvv48rnebAnd7L/wlZbX5k8DY=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGe2O4QtWJa8TBdqLX+CbPJwiFTOx/toqCWCVzxdi6xWYVadxn2
	PzdxTyqTDbD454zweexqH9IIARxw2g/82IqEyTajfbvaZTYpEfB3OIw9lU3cNlBE2Q==
X-Gm-Gg: AZFdTZdnvefm8QlQc4IEedK/VsiKvfyaJVh8uEQ/a8jJOsuGMd1LYdIO5pU1Vo/+iOW
	HLrj8TCG/RlFUgGY5+WqCq/UwSygDhC5mJ/eEcM1A7LtA7DGeTjkn/oUF5i0AMOqJFBw4mdiaNK
	JZGTiLD/C7zMVH79FRO4HZwskkn4uSJewxb0ZCXMKXsa9ON61trM3YuRd6mVUmWzE+tzNM8fLnv
	pseNUac9qE4bA33VD7hloDZYxa1IqxglWajWJ1D7VM9InUrFYcB+xVFXTc6+Oc4hYRJptkVq5Sm
	XLLZckFjflLCe1VZdZrdyIkDhkn6tZe0MZA96ZVRvEi8By2AlczG+R7nfCFp5sFctrhsdlrQuWI
	wg3DOksbwR74/BdqtVxLCVYM771/YIXvAl6qpCS6P+cDTm9eVoaAx4tHBZxVZ2Pw3qWWwArDbsU
	a8sb0iCJ20azSuv1u9PRxluxl2xNkEEmYcM2Gz7suOqrqS4LQqg9z8NWweBu1HSb4xu4BgJG4Ou
	nz5/PM23txaex4h1p1ewSu6r+kJGAawafJYszK/7qH4zsLCX+rExvW0N5w2YyjOzYrVj7+1jKE/
	88+JEMq61gk99nJ21BA/m+Osq5DGPl9zMIBkfRcjj3yRIfS1v/aFz4zPyOrnY+ftDvYMXnUP6cb
	9CtsL1IbqfGsmR8Uq
X-Received: by 2002:a5d:5d87:0:b0:4ba:18fa:1187 with SMTP id ffacd0b85a97d-4e4e8474e78mr10514489f8f.46.1797242726125;
        Mon, 14 Dec 2026 02:05:26 -0800 (PST)
Message-ID: <8c6fa918-e27f-4c1f-9814-3d8824c4b67a@suse.com>
Date: Mon, 14 Dec 2026 11:05:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] xen/riscv: implement udelay()
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 "andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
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
In-Reply-To: <MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1797242726-F6C7777B-0D2005AB/0/0
X-purgate-type: clean
X-purgate-size: 1252
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14.12.2026 07:14, Anandu Padinhare wrote:
> udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used
> on RISC-V, for example to honour the delay in machine_restart().
> 
> Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V
> __delay() does. Convert the delay to timer ticks once, dividing cpu_khz
> by 1000 first, as x86 does, to avoid overflow in the multiplication.

This only reduces the risk. Big enough usecs will still cause overflow.
Furthermore, ...

> @@ -29,6 +31,21 @@ s_time_t get_s_time(void)
>      return ticks_to_ns(ticks);
>  }
>  
> +void udelay(unsigned long usecs)
> +{
> +    cycles_t ticks, start;
> +
> +    if ( !cpu_khz )
> +        return;
> +
> +    ticks = usecs * DIV_ROUND_UP(cpu_khz, 1000);

... the multiplication is going to be a 32-bit one on RV32. Either operand
wants casting to cycles_t to force 64-bit multiplication there.

> +    start = get_cycles();
> +
> +    do {
> +        cpu_relax();
> +    } while ( get_cycles() - start < ticks );
> +}

Overall I'm also not quite convinced of the early return path: The same
(unhelpful) effect will result without that if(), and then the function
would be in line with Arm's and x86'es.

Jan

