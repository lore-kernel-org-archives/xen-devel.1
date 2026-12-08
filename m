Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A77606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9tqh07L
Received: from list by lists.xenproject.org with outflank-mailman.1518082.1706974 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar7r-0007El-W2; Tue, 08 Dec 2026 09:04:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518082.1706974; Tue, 08 Dec 2026 09:04:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar7r-0007Ec-Rm; Tue, 08 Dec 2026 09:04:43 +0000
Received: by outflank-mailman (input) for mailman id 1518082;
 Tue, 08 Dec 2026 08:51:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <azpijr@gmail.com>) id 1xaqv4-0003Dz-Pj
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 08:51:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaqv3-00BQVn-R6
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:51:29 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <azpijr@gmail.com>)
 id 6b17c500-8faa-0a2a0a5109dd-0a2a450bdcd6-44
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:51:29 +0100
Received: from [209.85.221.44] (helo=mail-wr1-f44.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <azpijr@gmail.com>)
 id 6b17c511-b7e8-0a2a450b0019-d155dd2ccc6d-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:51:29 +0100
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so3472418f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 00:51:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4def4e64ad8sm1177454f8f.4.2026.12.08.00.51.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 00:51:28 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796719889; x=1797324689; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xg4cm14Widn3npsPC/KD6bKbV2hQborBI1+rCfyGFy0=;
        b=H9tqh07LCtJxWkbaRBTp7ex73cdEaskZHslnndPlZsSMXum94ujsNqUtrC04R3PDFK
         VYdtpfaYFmo7OAyeK9EgrXHNfRtunU2odSbcyKKLE8OE1kC/wTIdisMmgdBvZISht5Hn
         I+sPn26COl5Kv8TXVWQN5RSl5mm1RbdMz93+cq1SaY3M5tiErLGT9/nyXdRoQQKO2/r2
         CFAbcXuoXg3B690Q0++ooSduoyJ5SdR2xwOw+bwxblp+N7DzuH33BDBTMvASTV9KRkU6
         l7o0bQJmLHb455hp48vNYxX3OaWD15WPWnzwnvbyBbVLBPNPabBfSp+PFyy1Kia36Iz8
         yk6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719889; x=1797324689;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xg4cm14Widn3npsPC/KD6bKbV2hQborBI1+rCfyGFy0=;
        b=MvbYbbtuTqJ5C1N1mGN60Mx74wr8rQYmo/bSWY+hXRbyJ4wQZZdTnvVQE2xiIDk1TN
         amEyfM88LCL2Axa0gHJSUpOpd/2gRzLwlj1qUmfOuzGurUGilsN1DgOJ+c2M2KBGjYse
         kfVXae0emYtyGUFkY84PP45yugo4RIIW1uZZdOfGHsWxCOA5q1UStFZnTOIwET0G8xn4
         H7wQPdb0kqCt60Ns62OlITCNmh6SmIBuKNo9K4KvaJgg1BCGbkrlFqawnnhqeWqNXavG
         LLT9Bcj3Z0msfICTSnyM3xR5YFJsUavc/NBBKYxYVH4KTJnp90hZTPDU9IeA1GfZfRNd
         9kng==
X-Forwarded-Encrypted: i=1; AL+hErFgeblUhBhG4MsYFhuS3egT9nMOOjIXOr0LH458pmTNUA9HfbQlSksNYShnUdzFBnICFapoCOmDRng=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGas2ilefvlnbt39cTWSGcuS3Nnptp9mm3Vb5RylilabV9qfi56
	PixnuLS0OZSJxxOGZkfc7TcdaTHN3WDRm+vjq7ph47S/u2kgqo2x3wrj
X-Gm-Gg: AZFdTZf0T1pwDSVvNKEKT054yivSb0ZxavyUHEyrfwvPYI5MVtkq5HroL6YefEltqn7
	BStxQkEzI+qEm/G8NAS8rtSEXGXI0jTdIVM3svUjUiDgvPUXZQdUyhjsXZ9WSF1oHbYthVZJB9a
	wwqtvln2zrw3lmhbNUNZz7lIOjPkp5D5X8whec7X09qHH5nEKjk0719MvhJ2b2weez1GalSLPo9
	+HRyRp/amKBExgKDQZ8pYC1dUul0dBi8ltoIo7cfjuhpq9lsBw2Q6AlA6JqaxnY9wOQjQLbYn1h
	Fx4/tmKKgRuJfE2exXnXhEC0bGSUdQ1lijztMRNgBrIQv6ao5Ba7fFxBmUnhOYfnt0z4lujyWfk
	27W0kxg4PejPUbzwOwL571G0+tuBoJnXlOhbGtiJC/jt1U7+XM3Q9Tx53tEJ2rtBTsrUBQzCVnH
	22P48ZqsEf6AUvn4skiHdCbhyDUyNJ3mP2F+zCgwCgWOtV1376Ex+LD4bxlJwdFoI29uPBRpHgi
	vekWUsdv2Q64yTX6LjWKLz/Fwaw1vgaIsTWDTlvFEFcOUXwtrh9NTa4WtEVKtj1pdt0nl9Nzo1J
	YofSddcssG6R1fFM2ivqw+1DlZo0jjhnWC83EKiu9Rl2ZZycb9gQ3L0=
X-Received: by 2002:adf:f348:0:b0:4a7:1fca:e548 with SMTP id ffacd0b85a97d-4d1ead4fa67mr21658993f8f.39.1796719889181;
        Tue, 08 Dec 2026 00:51:29 -0800 (PST)
Message-ID: <ca7af38f-6c0c-40c2-80cd-3f44fb8a239b@gmail.com>
Date: Tue, 8 Dec 2026 09:51:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] mm/vmemmap-optimization: track optimization state
 in shared vmemmap pages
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
 <20261208034431.2106799-4-songmuchun@bytedance.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208034431.2106799-4-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1796719889-1BCD79EA-8AB95161/0/0
X-purgate-type: clean
X-purgate-size: 1309
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:44 AM, Muchun Song wrote:
> Updating HPG_vmemmap_optimized in __hugetlb_vmemmap_optimize_folio()
> is subtle and counterintuitive.  The flag cannot simply be set after
> optimization succeeds.  When TLB flushing is deferred, accesses can
> continue using the old head page after remapping.  The flag must
> therefore be set before remapping so that it is copied to the
> replacement head page, then cleared if optimization fails.  This
> couples the flag update to vmemmap remapping and TLB behavior.
> 
> A separate state transfer is required in gather_bootmem_prealloc_node(),
> which derives the optimization state from section metadata and copies it
> into HPG_vmemmap_optimized before the section state is cleared.  This
> extra action is needed only to keep the two representations synchronized.
> 
> Reuse PG_owner_priv_1 in the first struct page slot of each shared
> backing page to record the optimization state, and provide
> folio_test_vmemmap_optimized() as the common query.  This lets consumers
> determine the state from the folio's vmemmap instead of maintaining and
> transferring a separate copy.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

