Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE72606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=V7IJym1f
Received: from list by lists.xenproject.org with outflank-mailman.1519533.1707891 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbIUE-0004bd-U5; Wed, 09 Dec 2026 14:17:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519533.1707891; Wed, 09 Dec 2026 14:17:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbIUE-0004bW-R4; Wed, 09 Dec 2026 14:17:38 +0000
Received: by outflank-mailman (input) for mailman id 1519533;
 Wed, 09 Dec 2026 14:17:37 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbIUD-0004bQ-GJ
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:17:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbIUC-00HJmC-Sp
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 15:17:36 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1962f7-e002-0a2a0a5209dd-0a2a4504bc02-32
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 15:17:36 +0100
Received: from [209.85.128.54] (helo=mail-wm1-f54.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b196300-b57f-0a2a45040019-d1558036bd09-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 15:17:36 +0100
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bc0b0c5eefso7633915e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 06:17:36 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed116e1sm41301145e9.1.2026.12.09.06.17.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 06:17:35 -0800 (PST)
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
        d=suse.com; s=google; t=1796825856; x=1797430656; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TR49dRFYgsEZ2GnWsVr+hhlZ6w5P5mtUTBtnsBpV8s=;
        b=V7IJym1fpyl8r7fRPMsCJOHBksMA04RPuEL5rj+Yl+pS8MoYy0gLA2ekGQKzP2Lq9m
         nePK3wrA7FtVqtgDvuRrqdyaRstWiRo+k96elBORB7hjrkkqgLH+gjLu7F2Rc5Q+PH4s
         C1oHrqtiGmDWVH766Y9GI3Pgmeh7FDOwk6n5Y/1pImasZNmoE0Y3ITfTdjy4/q9Z09Jh
         P9dugpElzZhTrNaTo9PQ/b7gEHxVrCGwpYP8h1in1uHjYrjYr9ruvnZli4QFoT/uGmnI
         woLei/mZjgyeU86txYUfbsDTxgUIXk06A2Kk5LHPoWL90Vzge5jnoeV+VYgQL7QPs+QH
         hXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825856; x=1797430656;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2TR49dRFYgsEZ2GnWsVr+hhlZ6w5P5mtUTBtnsBpV8s=;
        b=W5cjDHIm0JQicjTDoj6WwraSHtiQo1HsOVloEUYBlA0r/8S+cTsk1GEj3OA4zntOP2
         CEXn4WkqvXQGTLJVPnWZWkHF4DkIRUID25v8QmHHeXG2dRZeQmcbbVthMtn+xvAL7JNP
         thEVJVA6TF1SuiE8fEPXtVE0Lz+a06ZaXYVhWw50k/T7YcAyzamTO9hb/W4TA6nkKE4/
         PHyuVhSmJWtALxQ8zjPnml/fkKu3pvy1bPZ9ZdeqaVbH8Np31MEvnssI8uApp92Ya++R
         uDJ+L434cvJUVZCEQxcxywQXTYgWIz6FAu2ivui1XtVh1EupV+EJwatHkPxbfVd5hGGC
         5vww==
X-Gm-Message-State: APuU4Z/p8ytvHlrFMHC7aN0W5HZaRuM4uWcyjmxx4v52dtWJ++6T7n1s
	V2qdYFY5Yw7rKYplpCHLjs0B5oCOVKHTtYEW75U75SnkC+p4HUum9Dmwy2WI37HB3Q==
X-Gm-Gg: AZFdTZd7Wy6RZf1hVE+MVQg2fu3rS0/boRP0iOTD/DmBvQOCqpk17jFkz8vPjsQOguY
	53QDdad6pG8+41315mDsVwQ8tHFmIv8x9UouZvEbVkenCoDa2fYcSJWJzc+SP3iUJHqFS8+lyhc
	BF0qewMf4SnO/jJPsLkXzDe6TsNEJV4ZWguazLqjv7i7Axs6fC9qSbFhUsTNu695x5i7DVPYvyz
	Mb+/XrJwokhu11SkpeDnuMmZJW2ELrG65qjVcQI+rzBzdEkHZ978bJWmQaDCgSlqlkZ7P2MnYE9
	Jbdf4BWCMSbqS6j4/JXUOTN5SDESNo2st8jwbwqtq8r4hzAErlKfPEkFThXPBwYsgMoxmqbH9cz
	7qj9LvGohjB9co5dAztQi9zb3VbWuK7318VJesw/YqFT8M+LV3s00IPuw6nG9Qf+/a3r60Vorhy
	ZhArG9lH0bzoa0m4nQaiPg4T0L9bMrOGdZpbWGCqDWY2FdK/txOQ9Rj2UY3wCQR/eAsR+rM336P
	Dq/bkMHc9e/emkl3LzUQtdjmEjaK5dnXqgJU+O6asPIfvRpBhEXftES9r6JX4XygnyECso/TQat
	9z7OVlLP6q6RwStO2e1jb1KQiUnvJ0l9V3woWuFHKtKkBNcdlxRn/yK2JxYuorcZi6UGTzgQvZH
	CtVd/RrVjEmr4Tp64kE3jmz+5wVqEe5DrLD1F
X-Received: by 2002:a05:600c:828f:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bc0ed48007mr51636115e9.12.1796825856251;
        Wed, 09 Dec 2026 06:17:36 -0800 (PST)
Message-ID: <41817f7c-a2cc-41ab-9fa0-406d80556947@suse.com>
Date: Wed, 9 Dec 2026 15:17:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 07/42] xen/riscv: introduce device-agnostic MMIO
 emulation dispatch
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org,
 Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <3fad8494f657cf24524befaff9d593c4fbeea515.1794562488.git.oleksii.kurochko@gmail.com>
 <1795797728.8631fc262581453bbf619ec5b2062170.1a21de2bb3d0004767@vates.tech>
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
In-Reply-To: <1795797728.8631fc262581453bbf619ec5b2062170.1a21de2bb3d0004767@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1796825856-C2AC8B50-D07A71B3/0/0
X-purgate-type: clean
X-purgate-size: 1653
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27.11.2026 17:42, Baptiste Le Duc wrote:
>> [ ... 206 lines skipped ... ]
>> --- /dev/null
>> +++ b/xen/arch/riscv/mmio.c
>> @@ -0,0 +1,205 @@
>> +/* SPDX-License-Identifier: GPL-2.0-or-later */
>> +
>> +#include <xen/bsearch.h>
>> +#include <xen/lib.h>
>> +#include <xen/rwlock.h>
>> +#include <xen/sched.h>
>> +#include <xen/string.h>
>> +#include <xen/xvmalloc.h>
>> +
>> +#include <asm/current.h>
>> +#include <asm/mmio.h>
>> +
>> +#define MAX_IO_HANDLER  16
> Nit: Only one blank is needed here.
>> [ ... 70 lines skipped ... ]
>> +/*
>> + * Check alignment and dispatch a decoded MMIO access to a registered
>> + * handler. On success (0), info->data holds the read value for loads.
>> + *
>> + * There is no "retry" outcome to handle: find_mmio_handler() returns a
>> + * copy of the matching handler taken under vmmio->lock and the ops
>> + * structures are never freed, so the lookup result cannot go stale
>> + * between finding the handler and invoking it.
>> + */
> Nit: As do_mmio() is non-static, this comment would better live on its
> prototype in asm/mmio.h.
>> [ ... 45 lines skipped ... ]
>> +    /*
>> +     * The array is kept sorted by base address, so rather than appending and
>> +     * re-sorting, find the slot the new region belongs to and shift the tail
>> +     * up by one.
>> +     */
>> +    for ( i = vmmio->num_entries;
>> +          i > 0 && handlers[i - 1].addr > addr;
>> +          i-- )
> Nit: This fits on a single line.
> 
> Preferably with these adjusted:
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

Acked-by: Jan Beulich <jbeulich@suse.com>


