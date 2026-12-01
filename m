Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1889606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PtsDzlCX
Received: from list by lists.xenproject.org with outflank-mailman.1508676.1701559 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPgl-00077I-7J; Tue, 01 Dec 2026 15:22:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508676.1701559; Tue, 01 Dec 2026 15:22:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPgl-000779-4O; Tue, 01 Dec 2026 15:22:39 +0000
Received: by outflank-mailman (input) for mailman id 1508676;
 Tue, 01 Dec 2026 15:22:37 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYPgj-000773-PR
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:22:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYPgj-00ElhS-5a
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:22:37 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0ee634-bab6-0a2a0a5309dd-0a2a450788e0-36
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:22:36 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0ee63c-b4ea-0a2a45070019-d155802eb167-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:22:36 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so96995945e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 07:22:36 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:fefe:7cae:2734:b624:931a?
 (p200300cab72bfefe7cae2734b624931a.dip0.t-ipconnect.de.
 [2003:ca:b72b:fefe:7cae:2734:b624:931a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b09bsm1869634755e9.4.2026.12.01.07.22.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 07:22:36 -0800 (PST)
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
        d=suse.com; s=google; t=1796138556; x=1796743356; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0rLqf9M/Z9aLl6BM6rAydbV8Oi0f7EBmSLc8gOYyaI=;
        b=PtsDzlCXkhQTkaAfHmBu81B9NYRA1jf77MswyetWNh8fUNUTVxc/EJHT39a65mYGDp
         q7tDy14ZwYBNKYBPjlD1xBIpBdDmDBSIc5hX5zFIxGhr2J7RITnjP6AMZc7YP/qvZXOk
         2y6uD+N/gsvRX9ay0FIFD7xwemQ0Fsoxulm0I5affPQRCcB8KTaVFW5nLEyPF2ZtEO4u
         9GOlU2jQZe58D+2KVFPeRaaLAJ6+EwIDA7zwlLOsm861nNoUgSB4O0576TgAt4oLaCbP
         ddKFMFtQe+UgyH/BhWZkbGW9pcde9suGtJhUAXot6zza9/tmWJhVrOxy7iZ/UeJz8adi
         HPVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138556; x=1796743356;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0rLqf9M/Z9aLl6BM6rAydbV8Oi0f7EBmSLc8gOYyaI=;
        b=qjxkA7Uff6KCoUtxnRKX4RXVKVS9KuzYBH7uqps/1wAzpcVuAniasYB+yrZTwMdfkB
         gX6V3lkuVgt/qpBIfonjR3L70imjD+2hbhS1vBoKDnfgKB+plvWa1ofAuEwbw+ugKz2e
         a1UzEMbt+ptWNExemUehvR2akEVIkpDQFl2ySlWQhBk/afC62ci5xs3fta3vPeG8aYx5
         sPZ6R6M4eFZLO+HylBEsPziQKv11E3lvf2wpJf8MALzDTpvP8PZXpCqF1fA58X88eSpD
         kM3oCrWwSCEzCHnPN3jXkqjHS94N5/FfNr8RaNW69Bnfb7He7qNm/gLjx8No5JNO/rom
         Gctw==
X-Forwarded-Encrypted: i=1; AL+hErEywHmhd5XKMPcCGfmeG4//+zRVMvEYRnjRavC2vWistwY/MU6iUo+AmDONUdpGbR6f/M1XLJDRkRI=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8slEmIisK2l9Xqd0RYHDrzrU0SZUOtS293Hest5OPwY+yGJOGv
	IeEqkZsl/pxtCUuuExqfZobjvzJVbgiobTN7SFkQMRgc2YSQu87yKO52l8WtW+6OTQ==
X-Gm-Gg: AZFdTZcg4FVmAvO/IrgiJ15dnLlmSSagkJPlISQjfDTejRMdOuMnBAA8OHEgWCdEHiP
	yC0sHpDhCkG4XALG1YVM4bD3i8UJMCRNdKYTKdi8Zw1xaD9rRiuBKlrMdx9PV36R/3HRTtpr93j
	uqgU0+psW9PggNa3oo8I8ikihgmX/mBxtYjk5swqlVRGVbLmwLCXcEXcdkGHo1vx8kVdt/7Xh8Z
	BjE1nq8E9c1bxCJ0Ctqawfzil6v0v3k616cF7l/sUrwVULdXmJDuTJ0qCTtESYmsqU0f5vBjbUB
	v2awmAon9X3gGCJd61BnGfsmx1GjzFq798xDiH6d+gHeuxegeLUBfvbsmtzdSBredgfj1sXmMli
	jCOIRbfb4pLhwy2SoQk7O/DFmo3CzGcrkmcyDETbL8GmkzUZl5eqnljUMewIfCqSZAttDKFOR3N
	qBH7OS8kWtIbX0zRNFyMtRAGMqQzJXEi7E6DwqgXP9NhgKK9Qdst5V6eCnwKaEJR67zcEZycI8s
	6GfopEb78pbUDFrKNho8qgsD7MscwKasZNYtOVd6xrum0YHqX15N25Qo3CVCNINs967vefd7Dsa
	lmoBFXudvwbxJbarvmK44QbTqII/ikAmU+ehzdEyxMTxa516gwSutM/d7gfzRk0rpN1AUZX8FW0
	ttdNPVEIaGSFUdichi2Cenz94ZReZihrZZ5RN9Y+9dRJE0/oT7vrX9k+Tr7nk
X-Received: by 2002:a05:600c:19d0:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bbc483edc0mr139387105e9.4.1796138556325;
        Tue, 01 Dec 2026 07:22:36 -0800 (PST)
Message-ID: <19d022d6-c560-4bf7-b78e-aa8748396b3c@suse.com>
Date: Tue, 1 Dec 2026 16:22:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xen/domain: optimize domain_pause()
To: Juergen Gross <jgross@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Dario Faggioli <dfaggioli@suse.com>, George Dunlap <gwd@xenproject.org>,
 xen-devel@lists.xenproject.org
References: <20261201084146.3180387-1-jgross@suse.com>
 <20261201084146.3180387-2-jgross@suse.com>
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
In-Reply-To: <20261201084146.3180387-2-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796138556-344CBAE4-4131A1BA/0/0
X-purgate-type: clean
X-purgate-size: 404
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 09:41, Juergen Gross wrote:
> Today domain_pause() will call vcpu_sleep_sync() for all vcpus,
> meaning that the vcpus are put to sleep one after another.
> 
> Optimize that by first calling vcpu_sleep_nosync() for all vcpus and
> then wait for all to have entered the sleep state.
> 
> Signed-off-by: Juergen Gross <jgross@suse.com>
Reviewed-by: Jan Beulich <jbeulich@suse.com>


