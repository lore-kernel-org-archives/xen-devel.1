Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E73A606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pb3CuwAT
Received: from list by lists.xenproject.org with outflank-mailman.1513838.1705271 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZOOO-0005X6-N2; Fri, 04 Dec 2026 08:11:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513838.1705271; Fri, 04 Dec 2026 08:11:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZOOO-0005Wy-HL; Fri, 04 Dec 2026 08:11:44 +0000
Received: by outflank-mailman (input) for mailman id 1513838;
 Fri, 04 Dec 2026 08:11:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZOOM-0005Ws-EF
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 08:11:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZOOL-004ILw-RK
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 09:11:41 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1275b7-bab6-0a2a0a5309dd-0a2a4506a324-30
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 09:11:41 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1275bc-195a-0a2a45060019-d155dd2ac573-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 09:11:41 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so349442f8f.1
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 00:11:41 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435daf3sm3821420f8f.49.2026.12.04.00.11.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 00:11:40 -0800 (PST)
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
        d=suse.com; s=google; t=1796371900; x=1796976700; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFLzKhWnz50uINGUwT63D0FVI4oJUBOcujEL59HDbDE=;
        b=Pb3CuwATHkT3lqJ4tSGgFg2I8U933o3WeWDGM6Tse7nAgMiayTDHHhCJ7zExI/uhrc
         4LGPwtP7VVYxQ8qdYqWh1/1L8VVZ9YFKLt8EPxLfk3WyB/yngmkMF2R6BLvSVMbgN4ez
         u7J/+3D+hFnaxGjrKwOuBKtU68w9V7GgXtEJi6VApinCzTqC0CNmImjP/Qj24CWZF6KM
         Ok1pkePhJvOqWonRnTbpBnwjgp/etucKqsl6rgo8LQTaeUem0rbeSrLJXXL93O0bYH4S
         SHnRwqHNeF1BhPpjsQWNdQ/ZP/Laa2fT9xLzJTpJazUWuIS26VeJN8cktKIiOZBgZsM8
         6HFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371900; x=1796976700;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aFLzKhWnz50uINGUwT63D0FVI4oJUBOcujEL59HDbDE=;
        b=R16LLC52xJnB6OWse+9EoXbw5VuXERd9Qrw0ohSAmEu+tIZQiXNyqY8aKHu2eYQhBu
         bav9035EVUjbM5sQeW2YSw9KxQBwcC47rMtTx5EKb4uA8HXDtNznzxaJKe27sRaeqXWM
         xzHpPXnueXdOdvryBFRtlRhsRSv60yzOPVkVc41LuVWm9oUv/qHeJIX1BWgeoymL1X3p
         IuPkpd5sXtKofvqPaEVSTgPYwz8sdLOwdy17+TnHOEwXR+xBpbkCg6f1Gb0UaGLNWGxg
         hJq2GLfeh0Ud5ar5Zn3EGiVd5c8X0P/ExEWQ7oDf0Q+l67iXNQnls77XbKXOEzHHrKq9
         i5vA==
X-Forwarded-Encrypted: i=1; AL+hErFDX+mrBS7ArNRkdgKohM/6LMCygMbuCmCAz1IO018GS6qyIhsteeztDHNbXVn9/MAKykckeXP7d5U=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+NTqcgE7nuqmp2mwlUKNcd75pU3B+rF6c0JSZmgMX65DCeEjJ6
	sTpr/22m0SC4gdhvjzhEKDds1sDavUIuhETsXudeH4VY0WWpLN+0Slk5icHz9ZoEjA==
X-Gm-Gg: AZFdTZffnypZoZFaq8462YmOGK6+YwJ4COLCU1bwJmkuplbT2NvQppwiyI++X4I1kTp
	6lMLST+6M/HLjG8IpbfdEkw5GWB+fFnS+4tPSeOeU2y4XnObhPL7qL41OEYKD+x89DNCwGJxmdu
	KRV8Ki2HDXzmho4aH+fpKnGZ+EVXLRMrDeQHZTHwbiT86vRsmgGUZfm6Jin7Zhf43oIVZNPUzlj
	1mPFJxhzdmVKAJ6WzKvMEGGgEsBpORZtnJIjJGoylFaTbLgt42WU6hAjmniwmJnsy/PUNThvA9z
	w9RN7o/nBb3tVTzPvLzP/HksEbwP6vntVFTf6MJkX506FzJCVB+k58sWGLd3kHZiWMzbzzGf9YH
	qVZyhPhvsx2DEbXBZD7ZqOHXITPVHcQzIk5WcmDX9bXxYvKoCNO/OcStkfgOJS7ureN6OSgxb3+
	vXcARplklb9SQUIVz4WPixKkIBru7lEVMzCHaeDRNjh6KiLYpSuov12gg+Ae628E1nU+0HdgVL2
	cyGFzszlVqw+M6TSLNPdhE83nu9rv9IjYN29HcgO39Y0ffhBUe62ZNYabn9ZDPJdbmT0SwkffIf
	IO8v6lXOUniQ80h103LqyLytAUf8i1aPTX0NWsmAnFLoHlwHA+h1X4keeZBc61UVyVW9HirfnU4
	6rAWsGeQd8HupyDIy1ba6vHEzI7U2OkNnYPVXCw==
X-Received: by 2002:adf:e011:0:10b0:490:39ba:4359 with SMTP id ffacd0b85a97d-4d1e909a82fmr1561908f8f.23.1796371900518;
        Fri, 04 Dec 2026 00:11:40 -0800 (PST)
Message-ID: <2dfc3602-e4a0-423a-abcd-3ea95399cd33@suse.com>
Date: Fri, 4 Dec 2026 09:11:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xmalloc: correct _xrealloc() for large or changing
 alignment
To: Stephen Cheng <stephen.cheng@citrix.com>
Cc: andrew.cooper3@citrix.com, anthony.perard@vates.tech, julien@xen.org,
 michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org,
 xen-devel@lists.xenproject.org
References: <b1ea2805-fffa-42f2-914a-abfcbd748c9d@suse.com>
 <20261204025555.436959-1-stephen.cheng@citrix.com>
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
In-Reply-To: <20261204025555.436959-1-stephen.cheng@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1796371901-FD00977B-BCC4E07C/0/0
X-purgate-type: clean
X-purgate-size: 1057
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 03:55, Stephen Cheng wrote:
> On 03/12/2026 13:18, Jan Beulich wrote:
>> +            if ( p != ptr )
>> +                ptr = memmove(p, ptr, min(curr_size - (p - p0), size));
> 
> Should this be min(curr_size - (ptr - p0), size), i.e. use the old
> padding, like the "curr_size -= ptr - p" below? With the new padding,
> when the pointer moves down and size is larger than the old data,
> memmove() reads past the end of the block. That is harmless in practice.

Upon looking more closely, I think the code is correct as-is. curr_size
describes the full block (from p0), and what we want to subtract is the
padding size that add_padding() inserts. The (possible) amount of
(original) tail padding doesn't matter. Whether we read into tail
padding isn't overly important, I think - maybe that you you meant with
"harmless". If we wanted to be more precise no matter whether size grows
or shrinks, I think it would need to be
min(curr_size - min(p - p0, ptr - p0)). Yet that extra complexity
doesn't look warranted.

Jan

