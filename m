Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C7B606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AopahFmH
Received: from list by lists.xenproject.org with outflank-mailman.1518080.1706964 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar7q-0006z1-K8; Tue, 08 Dec 2026 09:04:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518080.1706964; Tue, 08 Dec 2026 09:04:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar7q-0006yu-H2; Tue, 08 Dec 2026 09:04:42 +0000
Received: by outflank-mailman (input) for mailman id 1518080;
 Tue, 08 Dec 2026 08:46:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <azpijr@gmail.com>) id 1xaqqQ-00024M-L1
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 08:46:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaqqP-00D3dc-UA
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:46:41 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <azpijr@gmail.com>)
 id 6b17c3ef-e002-0a2a0a5209dd-0a2a4503928a-12
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:46:41 +0100
Received: from [209.85.128.52] (helo=mail-wm1-f52.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <azpijr@gmail.com>)
 id 6b17c3f1-fae8-0a2a45030019-d1558034bc26-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:46:41 +0100
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so33391075e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 00:46:41 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc08e0c76esm34055845e9.2.2026.12.08.00.46.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 00:46:40 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796719601; x=1797324401; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJEt8Blw2f+OPVWoiCoucHTI/OANLNDSgqmnZjTI5AA=;
        b=AopahFmHNKl06JiXfMFUG1I3S+4SYaOb4P/1PUOffP4wJBQRw8HqNNllXLtqna+uI1
         sLymf2Vbxe40Bq72vXQcWpIl9JUOu+0p3JYoVGPizSP9o0cCb8CjbtMf4eq8Ao25vK3v
         QDzQk6/qZWW0kZG/O6VdjTCXffp9RMMa7P9cpcxULPYl9MUPQk39eJ6q86xrLeNxQ31k
         KuawIzNF4WmsjFRvglKaQwR3gXb2L3Kk5dahW0k+auq2VexPqvTvTh7x4S+gGxxGqjyz
         0Qbasy+8n5YyABCwX9sBX8EapoAudtuOA8KzSIot9ZhXiCVPTFeRruTqPt1wuuCZOqAx
         pkFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719601; x=1797324401;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJEt8Blw2f+OPVWoiCoucHTI/OANLNDSgqmnZjTI5AA=;
        b=mpOtDju78XJRB/BwyipaYeNLlZcSR1EvfNAqFtHMDSdVBkGMwop2/+IkSlt5Rt7Ts0
         xv/2tWCgSFiZ5nwSBG8IW5ov5sVAIVdYcETMLOLqVAiHQnKKq2juMz4AMKjJwK0+lOnv
         +e5YOjAlRh3m3T7Fw26WLMrrAQtMdDGx8+RsqC0xwlMK9zVK7GRJc94PL89vQsfFaYFo
         ODeKrx6uct6SMJOxW7+lxz+LPFmO5Bek/nWdAM0R+Cce4QLZTSS8Ml4ZavYN/nwOXbD3
         FoY4kXzZHw4+oi6ZmVzNa3PGP4GtVRQSmo5m5ir3FQGCcXB11FsieVs1FoNJ6K8b1eat
         5zcQ==
X-Forwarded-Encrypted: i=1; AL+hErGRVd26DYm1169sumkkz8urPaK1sfCwMG2/M8bDHDbv1nr+VwQ9t4G5Yb1oeYyxHRWZS6P/u+vAnfY=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/Q3UnnrqxoG3Obdb3LIkMxC0u7EJGbH78D0pEaCgp/vq52Y3Ck
	lLzi8K6P9nWp2x+yLaTex9DAC+7/S6MApUh7yip/6VQCUq4ko272B3YK
X-Gm-Gg: AZFdTZdDWlvYThsV5QsIcbw55IxJH3gIDG92vonbhEROPyIwmmq+i8s+ZmDf7kH7U2E
	KscoUoZg8CkaH5uPx2KV9CfPRV7eddrYUNIehCJ68UdoLJ9xdspUJ61RIqdcDKDFNTmbM8U4rEs
	xbwSFXPFQgHc2cce6susL1NRCSe9+3D+T0iiiCq13VgauDgDlGLi6dfl+DAF+tcX6TqBS1Ah6al
	slS51Qr56qLYsKHF8mvX9EnJLLW4e5wyqhJww/PjYMbqeHWMeuLvmf+F+0sKVRbMQ5b6Z+f5eMt
	+ddEOMT1vfz9I8gmV8L0NTaTQPF1ej4jVMunj7/XlRoaOPMyz4Fhfb78gxSfe6tO7cS5PXi5hJ4
	IIfnHB+tUY0ehPjAli65HfpXgxw86I87tE5wncobv7eEpmWi2F+T0AVgi5jWc5AIFZt93uHMwpT
	6sHZrcTx4ZGqigvDNnhv1TIHhzqj/bsQP7HlDZpZ/6oy+VqbOzuLkCbGTkI8Jdyd9fVxvS3nuIB
	p34zgwpKimJe7oxIMctMGQI/iU+1+Gu0PobxWbHDiMvDIth39DQCIwVtAmGjgoUtGTsMs7QT9iH
	KvHF2/RhuprBSAwvOdVkJWe8sTPx8xlfUNuKIZ9MZTHe5a7oXh5hLdw=
X-Received: by 2002:a05:600c:8b10:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bbeb8bd9famr274148125e9.8.1796719601172;
        Tue, 08 Dec 2026 00:46:41 -0800 (PST)
Message-ID: <502a663b-8a25-406d-b643-a37cddefdf11@gmail.com>
Date: Tue, 8 Dec 2026 09:46:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/4] mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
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
 <20261208034431.2106799-2-songmuchun@bytedance.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208034431.2106799-2-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1796719601-76CF84E9-13C03146/0/0
X-purgate-type: clean
X-purgate-size: 776
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:44 AM, Muchun Song wrote:
> Mask-encoded compound_info requires every folio's struct page array to be
> naturally aligned to the folio size.  Move MAX_FOLIO_VMEMMAP_ALIGN next to
> MAX_FOLIO_NR_PAGES in mmzone.h and gate it on compound_info_has_mask() to
> express this requirement directly.
> 
> LoongArch and RISC-V include vmemmap-optimization.h only for this macro.
> Drop those now-unneeded includes.  This allows vmemmap-optimization.h to
> include linux/mm.h in the next patch without creating a circular include on
> LoongArch.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

