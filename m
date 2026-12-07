Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1971A606A31F
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=hET7g7+T
Received: from list by lists.xenproject.org with outflank-mailman.1517466.1706315 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaYV0-0001FS-Vl; Mon, 07 Dec 2026 13:11:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517466.1706315; Mon, 07 Dec 2026 13:11:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaYV0-0001FL-TA; Mon, 07 Dec 2026 13:11:22 +0000
Received: by outflank-mailman (input) for mailman id 1517466;
 Mon, 07 Dec 2026 13:11:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaYUz-0001FF-92
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 13:11:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaYUy-00919l-Ly
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 14:11:20 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b16b06f-2eae-0a2a0a5409dd-0a2a4509ed1e-32
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 14:11:20 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b16b078-be1a-0a2a45090019-d155dd30c17c-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 14:11:20 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so1823567f8f.3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 05:11:20 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e06sm24021018f8f.24.2026.12.07.05.11.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 05:11:19 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Content-Language:Cc:To:Subject:From:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796649080; x=1797253880; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yyKiWhOoP51wL85MqzBRgnajmTMioyMFtHPyfNYhfYo=;
        b=hET7g7+TZ9tUr73R+8NotBALg+Kb6GGAMxbAuh6lqoNDSC2hcHUCNTc5vcTle8lcth
         gzIxj8TPs1ATcue4a0kRp9VBRMQ+77umrDQL9lGkm7tv9KZ36c6iwTpwyqQRGdnIz2yO
         IaCDwMmd5jH1muYk3ngE5A/pSALOA9RcBVvW/rEVXo+xw0J+CGKh0LulA+cmjSs+/Ypi
         z7hVyUpCXOUH1qqIDp3P0HCLx9ZnUBHZiIUhL2rVIQfFTBnPEgRjYFGfqJCoDmXrmH54
         JeUcNxqpj8kfz5F9jcq2kZRR3BoUSgOrjyVxRPYmGIJtn+aF5LMddhzgl10rGRpNWEh5
         iSyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649080; x=1797253880;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yyKiWhOoP51wL85MqzBRgnajmTMioyMFtHPyfNYhfYo=;
        b=Pb4/98cf3IG5ipWubI2wPPoxj7g2N+zmYgnw7vFQQkjZ+YeJ7YeZ2GKwFvx5c/QdBS
         s1EojnlXusqQ5gjCxph70G0jM16ouH2HkWeUP7mmmfjh2ik5RzAhPa3OUhWMk+Ou1kn3
         HGEdbPoiN6MGoe2mVJXjvyasivrJRuK+MXBCjGu3/r6ztpQB/cq7voYGAqma+uPQfxLN
         kkFJ4X+uYAbO99hBpfGxQHl+TSUQAup9EPmZjDyGRMjjctSTUkniAbGMH91Q6lPxW0Lo
         klM3sRYaLtXeuGAbHi+LAMU7bx1w4Jelj12H3roeFbMutxjcs0Pd4R0c1Vu2rBmujswa
         4F1w==
X-Gm-Message-State: AB4q+uHd1ha52d6k092AgnXayU1idF3KbqdqMvCipCfHeKrsbphBOu/E
	lFi64vD6OoJLgYtufyTIdeBcAskNTms/NCI/QTSX1UvlsLDG6Ep07AARhc8J3zl6Xa9Zr3uPPZq
	k+BSByg==
X-Gm-Gg: AZFdTZfhiiWO2bzBJX+umSRUGEe9mEm1917ofZuzqMcfj8uFfsetBOtGwPmsYl2QD30
	esmzx3KcI7cyGmuo6Z/PHWuKKLtkVFFj6DL1TQct4MAAuUeThQyV8TdyxHtgPcPpwaIFbHj6nD5
	J6EvrINEWJhMDjJRNQqdpS92Li3pkqTBVUAd5jBCfUzJ0HXCaUGUsiaAS9b/zj62wJAKNcXkThx
	H8n4ET8YBXIxBON4de7CCPHljGoyLxAgiWe+M8UPfGk6EiLjkZROEpPJcUTJYOGALnv/DBwgzYU
	8CkHM6OFaAIP/Py36Fqb6Xfm9oT6+QdegYdXNoBvRJAAuOeYompj9stOlyhAgkOmnj5LrD8Sigo
	J613zpjItFTv4j1qV1kDwIjDE4dgah3+NpvS78+TPqVMdtf/mA7KydHnuSX8lXRSp9t0ihIwXeQ
	RqotGAPve+ng2LgzB8y0Sg4ca+Ta59gsFzCsPgYK5i3pecUKq+Y5Chc9Fpia1B41TEwQu8LY4Et
	wuT0Iz7U0cYa8DQGSj/Lp69BFFqHTnETW/q/K34CnaU7JRAifA0YyFkUQCkmblx73HnQnyXFlMv
	Bfwvmw8DvRfpKXnaEZFNa/b19p1S7BOJkQ30Ap/sOPd6oP4mOouUJGW3MwA4C2AsFQE2o51NVKp
	A6dI1jcJYS1dXiqHw
X-Received: by 2002:a5d:6f05:0:b0:4bf:35cf:ba89 with SMTP id ffacd0b85a97d-4d1e8dbd2famr19471665f8f.19.1796649079745;
        Mon, 07 Dec 2026 05:11:19 -0800 (PST)
Message-ID: <065f17dd-a473-490c-9e04-c139be24381d@suse.com>
Date: Mon, 7 Dec 2026 14:11:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v3] xmalloc: correct _xrealloc() for large or changing
 alignment
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
Content-Language: en-US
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
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1796649080-FC411034-4A0C1E17/0/0
X-purgate-type: clean
X-purgate-size: 5177
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The curr_size calculation on the non-page-aligned path may include leading
padding; therefore that size cannot be passed unadjusted to memcpy() (or
the min() used in its invocation).

Further, for the "can be re-used" case on the non-page-aligned path, if
alignment changes from what was used for the original calculation, the new
pointer could differ from the original one. Hence memory contents may need
moving.

No in-tree users presently exercise either of the problem cases. Add some
self-testing to cover them.

Fixes: 50879e805edb ("xen/common: Introduce _xrealloc function")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>
Tested-by: Stephen Cheng <stephen.cheng@citrix.com>
---
v3: Refine memmove() size calculation.
v2: Also include xen/errno.h in selftest section. Fix block moving up in-
    place due to higher alignment. Add respective case to self-test.

--- a/xen/common/xmalloc_tlsf.c
+++ b/xen/common/xmalloc_tlsf.c
@@ -578,17 +578,23 @@ static void *strip_padding(void *p)
     return p;
 }
 
-static void *add_padding(void *p, unsigned long align)
+static void *add_padding(void *p, unsigned long align, bool dry)
 {
     unsigned int pad;
 
     if ( (pad = -(long)p & (align - 1)) != 0 )
     {
         void *q = p + pad;
-        struct bhdr *b = q - BHDR_OVERHEAD;
 
         ASSERT(q > p);
-        b->size = pad | FREE_BLOCK;
+
+        if ( !dry )
+        {
+            struct bhdr *b = q - BHDR_OVERHEAD;
+
+            b->size = pad | FREE_BLOCK;
+        }
+
         p = q;
     }
 
@@ -622,7 +628,7 @@ void *_xmalloc(unsigned long size, unsig
         return xmalloc_whole_pages(size - align + MEM_ALIGN, align);
 
     /* Add alignment padding. */
-    p = add_padding(p, align);
+    p = add_padding(p, align, false);
 
     ASSERT(((unsigned long)p & (align - 1)) == 0);
     return p;
@@ -681,13 +687,23 @@ void *_xrealloc(void *ptr, unsigned long
 
         if ( tmp_size <= curr_size )
         {
-            /* Add alignment padding. */
-            p = add_padding(p, align);
+            void *p0 = p;
 
+            /* Determine alignment padding. */
+            p = add_padding(p, align, true);
             ASSERT(!((unsigned long)p & (align - 1)));
 
+            if ( p != ptr )
+                ptr = memmove(p, ptr, min(curr_size - (ptr - p0), size));
+
+            /* Add alignment padding. */
+            p = add_padding(p0, align, false);
+            ASSERT(p == ptr);
+
             return p;
         }
+
+        curr_size -= ptr - p;
     }
 
     p = _xmalloc(size, align);
@@ -730,3 +746,83 @@ void xfree(void *p)
 
     xmem_pool_free(p, xenpool);
 }
+
+#ifdef CONFIG_SELF_TESTS
+
+#include <xen/errno.h>
+#include <xen/init.h>
+
+static int cf_check __init selftest(void)
+{
+    unsigned char *ptr = _xmalloc(1, 1), *new;
+    unsigned long align;
+
+    if ( !ptr )
+        return -ENOMEM;
+
+    BUG_ON(!IS_ALIGNED((unsigned long)ptr, MEM_ALIGN));
+    ptr[0] = 'A';
+
+    new = _xrealloc(ptr, MEM_ALIGN, MEM_ALIGN);
+    if ( !new )
+        goto out;
+    BUG_ON(!IS_ALIGNED((unsigned long)new, MEM_ALIGN));
+    BUG_ON(new[0] != 'A');
+    memset(new + 1, 'B', MEM_ALIGN - 1);
+    ptr = new;
+
+    for ( align = MEM_ALIGN << 2; align < PAGE_SIZE; align <<= 1 )
+        if ( !IS_ALIGNED((unsigned long)ptr, align) )
+            break;
+    new = _xrealloc(ptr, MEM_ALIGN, align);
+    if ( !new )
+        goto out;
+    BUG_ON(!IS_ALIGNED((unsigned long)new, align));
+    BUG_ON(new[0] != 'A');
+    BUG_ON(memchr_inv(new + 1, 'B', MEM_ALIGN - 1));
+    ptr = new;
+
+    new = _xrealloc(ptr, align >>= 1, MEM_ALIGN);
+    if ( !new )
+        goto out;
+    BUG_ON(!IS_ALIGNED((unsigned long)new, MEM_ALIGN));
+    BUG_ON(new[0] != 'A');
+    BUG_ON(memchr_inv(new + 1, 'B', MEM_ALIGN - 1));
+    memset(new + MEM_ALIGN, 'C', align - MEM_ALIGN);
+    ptr = new;
+
+    new = _xrealloc(ptr, align << 1, MEM_ALIGN << 1);
+    if ( !new )
+        goto out;
+    BUG_ON(!IS_ALIGNED((unsigned long)new, MEM_ALIGN << 1));
+    BUG_ON(new[0] != 'A');
+    BUG_ON(memchr_inv(new + 1, 'B', MEM_ALIGN - 1));
+    BUG_ON(memchr_inv(new + MEM_ALIGN, 'C', align - MEM_ALIGN));
+    ptr = new;
+
+    new = _xrealloc(ptr, align, MEM_ALIGN << 2);
+    if ( !new )
+        goto out;
+    BUG_ON(!IS_ALIGNED((unsigned long)new, MEM_ALIGN << 2));
+    BUG_ON(new[0] != 'A');
+    BUG_ON(memchr_inv(new + 1, 'B', MEM_ALIGN - 1));
+    BUG_ON(memchr_inv(new + MEM_ALIGN, 'C', align - MEM_ALIGN));
+    ptr = new;
+
+    new = _xrealloc(ptr, align, MEM_ALIGN);
+    if ( !new )
+        goto out;
+    BUG_ON(!IS_ALIGNED((unsigned long)new, MEM_ALIGN));
+    BUG_ON(new[0] != 'A');
+    BUG_ON(memchr_inv(new + 1, 'B', MEM_ALIGN - 1));
+    BUG_ON(memchr_inv(new + MEM_ALIGN, 'C', align - MEM_ALIGN));
+    ptr = new;
+
+ out:
+    xfree(ptr);
+
+    return new ? 0 : -ENOMEM;
+}
+presmp_initcall(selftest);
+
+#endif /* CONFIG_SELF_TESTS */

