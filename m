Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FB2606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bHXVRGtF
Received: from list by lists.xenproject.org with outflank-mailman.1521635.1709197 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbeXj-0003d7-VB; Thu, 10 Dec 2026 13:50:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521635.1709197; Thu, 10 Dec 2026 13:50:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbeXj-0003d0-Sc; Thu, 10 Dec 2026 13:50:43 +0000
Received: by outflank-mailman (input) for mailman id 1521635;
 Thu, 10 Dec 2026 13:50:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbeXi-0003cs-6m
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 13:50:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbeXh-001biU-JF
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 14:50:41 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1aae27-bab6-0a2a0a5309dd-0a2a450cc1f4-46
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:50:41 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1aae31-f479-0a2a450c0019-d1558029ac67-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:50:41 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so15826395e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 05:50:41 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a338d12sm13255251f8f.56.2026.12.10.05.50.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 05:50:40 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Subject:From:Cc:To:Content-Language:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796910641; x=1797515441; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6zapUVYw9d+TIKZYxbsZEltddrpkV5IRX7CRrof6HKw=;
        b=bHXVRGtFl1K4q+iOd2gGt5WAOY2hawpjFNFMwiql6MmeuWhxhliaZsy3fp/AfFQV2J
         Gxl9/JfI1VHCAoFvldUu9w62TQtYAk3pfyyxBKnWze7Aza2GyAsLTKfG0yQ13rKqPaFI
         d4hEgDspusZu5GwccVoHtXtNLkgkwS3+Qmm/LVPGDkMaiYOr+b2wDfeHzQYlM/+Mdr2F
         bh8yBqn+vZ7bmTNWKoCc+gUxkqlWBMOt9ZxH8y5lVrsmSPaJlOlyr2d5GHBj7wUGJa7P
         w93i7/PpgrcQ/6MU+opZdYvRXmk5EuD0UL15YUv5/vIsuHXvHfp/+8T3CGnmw5HNNkJH
         eC6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910641; x=1797515441;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6zapUVYw9d+TIKZYxbsZEltddrpkV5IRX7CRrof6HKw=;
        b=uwCt0975a2xl/KRNpDrLSx2gAo4zBT2J5AiUP75q3KtV1HeO85KBFoYuQ8C7wz3lMU
         0mhF8lo/yPTTBSHSvYd53klXOsDuhUGdv+x83QZzGT/K0gdXMS+OdWOoJGR9iZFiY4QM
         YNeUY0VBK2Z3xobNGQeocGj45vTgRXpDz++5mKm6Jl6RIxaw1+dv2w87L3XaGXnt8rZz
         yHXoZQBvBDdFyvCjCxMXFSZuK7kq5dx6fEdEUE+d26K7LvqKNtIMKVmjL/miA3nKYJMo
         /tKeiAI2e9NRpTOZr2soQtZvMtsUm48BsTtHkWW/XWTEGqb7eJu8j7edeYU7AcRpgV69
         U4yw==
X-Gm-Message-State: APuU4Z92BGeXTtoC2HFxfXA4nP70w5ZIu0x/YtL8JQkBM9D5vrfvtn3Y
	Ey6NvWN5ZQVFyzwyddoEfcVc6qf7y/CSokYExd7fR9zbdiwTUIi/pi/gukDm0SGJYlBdYZUo2xx
	N4edMjw==
X-Gm-Gg: AZFdTZfLKCDWNqjUrHF+xj8IFuxAUA11MnnzrNQTkcceQykBUNr9GT51Xtzi/KH1A68
	+KvYkYx0CQhQ5bWqcTNatDxYgueo/ys+hvgWh6Fs77WzQGaU1FKH1vb2XJS2MA+FG2CwZCd4oNG
	5b0ZLIWmsHePJW7OCd5GKbLTLvZAz5FJ9Y7UzvN6ca+nnmVqz1hNG40PU/E5c5Pt8pwjuqvjMSk
	FUdz+l7eOkT9F1Qp/GPr6zoLWx8ISaIOitg11ViptyRfZrGr6bLTw5cKk6Dsl+Y8QnuvVgLDOQw
	wedGQUbHSBFeNt1GTzFoV1HXOQCP7MPq+TyNtplPTuBQiUcsLXnj1z3Uwe2hRz4KpJw6S3UMMNK
	vE3Odr6cjVL5tW09peQrV9f2s3OyKb5ExMcw/0DqHG8MmnUqpFsBgZUdRrD3qHPRVmH96e7cXpP
	efnAixyyelWZ22korzn+quKTpytRSOSZcppkX/Yr+B4fRU6r/FTx6jrUG0qZ9+2G0GTGfYv97MK
	vonJS9q4f9nqAcBw25oFA+aPRMTVDEzwq7QbbC81kfve5a4YW40OciTpz1GfjFWTE+ngi4wZVOZ
	f+3CvlhgSrDCMINk4GIs39356uJmOeltj2aMK1LuSdOayib7BkuOfcMwoVsPvONOu99sCJeqBMp
	51+y1+XGnXm76vFPa4Vc8fv9lo0KbTdrSY+FkMQ==
X-Received: by 2002:a05:600c:6d56:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bc0ecc7b1emr77796075e9.4.1796910640774;
        Thu, 10 Dec 2026 05:50:40 -0800 (PST)
Message-ID: <7a06083b-0f1e-4851-9d01-a357c5c543ff@suse.com>
Date: Thu, 10 Dec 2026 14:50:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86/E820: avoid calls to reserve_e820_ram() for reserved
 regions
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796910641-51B35A5B-96818E6C/0/0
X-purgate-type: clean
X-purgate-size: 1348
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that reserve_e820_ram() is noisy, we shouldn't call it when regions
are already in the intended state.

Fixes: b7c0ac446722 ("x86/boot: Force error checking for reserve_e820_ram()")
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/xen/arch/x86/e820.c
+++ b/xen/arch/x86/e820.c
@@ -487,6 +487,7 @@ static void __init reserve_dmi_region(vo
         if ( !what )
             break;
         if ( ((base + len) > base) &&
+             !e820_all_mapped(base, base + len, E820_RESERVED) &&
              reserve_e820_ram(&e820, base, base + len) )
             printk("WARNING: %s table located in E820 RAM %"PRIpaddr"-%"PRIpaddr". Fixed.\n",
                    what, base, base + len);
--- a/xen/drivers/passthrough/iommu.c
+++ b/xen/drivers/passthrough/iommu.c
@@ -737,7 +737,8 @@ int __init iommu_get_extra_reserved_devi
         paddr_t end = pfn_to_paddr(extra_reserved_ranges[idx].start +
                                    extra_reserved_ranges[idx].nr);
 
-        if ( !reserve_e820_ram(&e820, start, end) )
+        if ( !e820_all_mapped(start, end, E820_RESERVED) &&
+             !reserve_e820_ram(&e820, start, end) )
         {
             printk(XENLOG_ERR "Failed to reserve [%"PRIx64"-%"PRIx64") for %s, "
                    "skipping IOMMU mapping for it, some functionality may be broken\n",

