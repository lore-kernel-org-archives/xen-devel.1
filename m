Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A01C606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLT8rRTx
Received: from list by lists.xenproject.org with outflank-mailman.1518089.1706979 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar7s-0007HJ-AN; Tue, 08 Dec 2026 09:04:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518089.1706979; Tue, 08 Dec 2026 09:04:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar7s-0007H2-3Q; Tue, 08 Dec 2026 09:04:44 +0000
Received: by outflank-mailman (input) for mailman id 1518089;
 Tue, 08 Dec 2026 09:02:16 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <azpijr@gmail.com>) id 1xar5U-0004SD-S5
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:02:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xar5U-000lTz-5V
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:02:16 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <azpijr@gmail.com>)
 id 6b17c798-2eae-0a2a0a5409dd-0a2a45018b64-2
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:02:16 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <azpijr@gmail.com>)
 id 6b17c797-5bcc-0a2a45010019-d1558030bcf9-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:02:15 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so33513685e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 01:02:15 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06ba1898sm85649185e9.2.2026.12.08.01.02.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 01:02:14 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720535; x=1797325335; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0jWFKJfsj/7P3LNYzsK62mpvrCL9/swh9ewUUwPHLs=;
        b=xLT8rRTx4uV+5bMdVFE3F0sY1uWqEbRUCajU5Kx8gdYOCV0oCjsHMO5H29xflCcSQF
         +wfkc/dnPUKbTaFdEuQ18JUqieurRfMD0ZFshxfuHpvWMS8cEmJlxTuMohoc7AeUj205
         6IgcPTbYZ5VA1g/C8vuyIajMa5YxIIHQlJXPHkTWBN4N1bYt7MKQYHQ0BLYo0R2x+BKe
         aDT8d/8IGmlWaxE5PX2R0RV9u3J2s3H8atOp1ehtUBujsNZfaINHxpWFrTZH8JSgZabQ
         hcKzMyTCsUKTHhgvX4xNK0OSGuoYhEqKynZxP307Y1zQqInSZfW0O2h2jPdGUfMUSHtS
         VdoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720535; x=1797325335;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0jWFKJfsj/7P3LNYzsK62mpvrCL9/swh9ewUUwPHLs=;
        b=2WDiu1IcwAJ8uPvRFCzxLpFOpI6Jnc0qNrm2GBgpUh3t55/nARajUgxvztQ45Konf4
         WMPSe9t3LZbEANa/MnZuaa7bc94Lj4FGE75jUYCpUmFvGb40Gxzu7BHbShiyiK4hrXTD
         MT9iDMo6x9XYUD8s8UA0NXgJa+LDU+uC9saElaZgSsqG9RogjzmY+mDgYC3DTOodN83B
         UsCXBiMRVVX69Nz1BE3x9c0NrifHBEmL7ryGmet4vKBQqPf3j+Q7XjUzq2V8eksNSdUY
         2/fXWNHuLSbM+1yxjqU8Z0Y0nUdazOZAvLdz2r1UX2MIVcxddf1tsEExAjJQJXCrce4H
         kApA==
X-Forwarded-Encrypted: i=1; AL+hErFoWe+zs8cOx5lh+JQIrWbuPOUYezODXdHXZxn95COArvcfF1klEQFa7oFULNcrqKOuwlXXzh1Nocs=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8gCrl4zAcmPG7kf3pLlqAfTxXkJ9KO0HfP680l9Uo3uwuG0Na+
	YYID4U4BjVo9ma1OxVVlWGT2cEF2SQ961wyn3Hm7TM6dDG57gAi7SWZR
X-Gm-Gg: AZFdTZdDkiEphbQgvyxdg81pmPnzpoc/WaDaAk2wmhNJbbdHjTzIiOvvZlvSeoAEo0S
	6S8Xru6WXoAa5ukg5OCDfHnhwrXufBZn/YQueKztjzR2SWleQvwMjq/VDARHIWBKyOSVB3tSFoh
	THh2S6CRSlIax5WBp15KRumXnaZ8RdOcfU8QWjot1d6G1FkerlhG6r4vcOucJASJG2RE0hbfsDh
	3hRk3PoHk6lFWru+eIvSP/6OvKWPZWVEUjJBscMhifRHtsh1HMeGIBNcMFlXEHuS7D7xuVXJokz
	rKSwXjeO5EePNmhKlZkmH/SCQsY/ixlOXDth9t0h73PjVW2Xx7MsTGEFa6UdkUMNnOOObOyoqSH
	gqH7breMQ2usH6Zq5EmvpSqjV/NlQ+18KLa9vrHMVZXuxQl76rjTdCaJBpvzwdzo+A3QxvIciwd
	ljfz58rt5Mo94N9oY4WFuDRsT3M7fHLZUe92ozF6+5qXdjkvUh8/qO0hz+EB/QW7NfjcdTl7chv
	Pt38C4g7+9pecwqRwhotHfpbS4kUpVW6QMI7JClUX1qrUtTyB6moW/1uOY1ykRf4JMnuyQ53Wj5
	2VAZM0WXm46XBtMlu2jy2YIVmKEYeQEP9mDjKbRwwaYssBm0yas17eE=
X-Received: by 2002:a05:600c:c4a7:b0:4bc:8f7:5e4c with SMTP id 5b1f17b1804b1-4bc08f75f2bmr22280015e9.16.1796720535087;
        Tue, 08 Dec 2026 01:02:15 -0800 (PST)
Message-ID: <da349909-4206-4694-b596-70683dd2ea64@gmail.com>
Date: Tue, 8 Dec 2026 10:02:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
To: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
 <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org,
 Juergen Gross <jgross@suse.com>, Stefano Stabellini
 <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
 <20261208034431.2106799-5-songmuchun@bytedance.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208034431.2106799-5-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796720535-4FF485FD-0D7BDCDA/0/0
X-purgate-type: clean
X-purgate-size: 478
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:44 AM, Muchun Song wrote:
> HPG_vmemmap_optimized duplicates the state recorded in the shared vmemmap
> backing page and must be updated on every mapping transition.  Derive the
> state with folio_test_vmemmap_optimized() instead and remove the flag and
> its explicit updates to simplify the code.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

