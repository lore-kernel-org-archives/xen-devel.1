Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9906C606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Xf0YkgE9
Received: from list by lists.xenproject.org with outflank-mailman.1512431.1704556 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ6hH-00025g-00; Thu, 03 Dec 2026 13:18:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512431.1704556; Thu, 03 Dec 2026 13:18:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ6hG-00025Z-TU; Thu, 03 Dec 2026 13:18:02 +0000
Received: by outflank-mailman (input) for mailman id 1512431;
 Thu, 03 Dec 2026 13:18:00 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ6hE-00025T-P1
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 13:18:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ6hE-00G8GG-3H
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 14:18:00 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b116c06-8faa-0a2a0a5109dd-0a2a4509cd00-16
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 14:17:59 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b116c07-be1a-0a2a45090019-d1558029a4ad-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 14:17:59 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb55cda775so6005315e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 05:17:59 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00704ebsm77578415e9.13.2026.12.03.05.17.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 05:17:58 -0800 (PST)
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
        d=suse.com; s=google; t=1796303879; x=1796908679; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qTcCv/PiggMPzAcLPw3O3U8Wfy0MyROxeQtO3g+MoUw=;
        b=Xf0YkgE9PPuqe+cpDXVTP16Q3HGBGwxNONuteli7532lYXoIHww+0PUQLwQtSjKQel
         lfseZ4SgHm7M73bG0s9GBxd2XShYPhkbj3KXFei9YazD6zH9n0bix/I4T5BokwKMfMPX
         aAGGzTcD+eNN3LHwIC0UYitw5QPF8yKvdKxKHTTDquXVbtqdADaOqEDgHyIYIdIECDYF
         BHBG1foDvgsNg5qjwKVXVxis+eImKBXmcSGTobCE1cBDr15RIbZuwn9FtgJYhE7COEkr
         weLU0a3Yr1JwElTVCrymqaJwR7syeC59VD1a2Jb7RZa0fckCrfhVGnZpp8ZCiHiBul3M
         nNUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303879; x=1796908679;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qTcCv/PiggMPzAcLPw3O3U8Wfy0MyROxeQtO3g+MoUw=;
        b=Vab8Tfrs6Rx0oSaTh8BalJj2pb2jaX6InMUPBgn9whahUfg2TjbU7T5t3ZgM7przQA
         JannYrJ5/brax2nHA8oSYy7cWi7jdH7osovn0lWxDPWBMNiX03Ws/Gf9uBzaeHpOUbJd
         7ZkpcRUpPfToKAqNcSc/zq9awemiNsFRBU59qpZYZKlFN52wI4AZyOfOWhLwslVW6cGg
         UuU5j1Doi1jabFvLfjuvux5mRnomoV/ggY7rc5TdgW/XZvv2utsRycNB7FnMBkbGE++9
         V9ZKrD5c42jvBXR535Te9Krhj+r4LcyOYg4HFZHnf4Ihc9KRMJZP0aAE1bo4PYmEKf/9
         4s9A==
X-Gm-Message-State: APuU4Z949n7CDdgqxiJX0gSUGaOP2iiSEThzUtRo06FwCfnfHwB+yyn4
	JClYfbA1Ki8BZOPhavGmf4SfUF46PnN9ibqUplV3wrY4LLcw1f5gTZFgrtDXnan/AWvRTZDjteK
	rOjlM9w==
X-Gm-Gg: AZFdTZcr6DgEV7KRsVuKQLvM2SXV/RcXQHaHOA3GBa2qh1fneteeMW/6hMIeadZDrgB
	MPOKSrkkqO2baZRjw+UhPF5MatOPbw9DPxCPhk6848m/OB6B7TNQGBbXcOWt7uYvKyHgwafvod+
	jIEsoFOvfyllVLIIB4mHqhjnrdQtXCfRpCyFCwu89yIPtbKMEdwxRQ0kc8Ocr80cJS4FaLx+4GZ
	jMRjGFV7ksG3jHSgQKkZwD3Jh21gkxpAI9xtKHlkgBLLybvP5e13zd7k+R5zqReGC7o+J2DNTE2
	mXusgP2otU6G9934Fqf/CHqmNnMziYEkwb0B2adTvYmBwB0qy6g6CEgVBaI1GSqg1FjTuCd9GIg
	PVc6VrQIdbZuvuIPVf1jOHNhxiNH3PaiYQx4kaIz6ASx0yUEcy4O7nmFgaff3eCsKlRGqTldtIH
	ZVSO+oUl6ov9/yZ4hACWF8UVkzxOk9VcQMcYwqa956bvPIHfsVlCxP1VoPza0ojXXLYDNjH+joz
	ml4T8StOHAlbG7qyR/GXMBEjXdO7wYAGFI5cKjiIIHUtV28GArwbWEhr1yLv4LZzIydsOlrQzr9
	/eXJng6JzM6T2PVlJbT9YaYKkg5k0k8xelAcxR1teKMN0ibX6yzOgNEXh5K3Rim/YgCw/ukBn12
	siQB3VvToJb4y/7M=
X-Received: by 2002:a05:600c:3b0e:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbe1990930mr40101155e9.13.1796303879225;
        Thu, 03 Dec 2026 05:17:59 -0800 (PST)
Message-ID: <b1ea2805-fffa-42f2-914a-abfcbd748c9d@suse.com>
Date: Thu, 3 Dec 2026 14:17:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v2] xmalloc: correct _xrealloc() for large or changing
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
X-purgate-ID: tlsNG-bad1c0/1796303879-BF6D2034-482DAC5B/0/0
X-purgate-type: clean
X-purgate-size: 5027
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
---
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
+                ptr = memmove(p, ptr, min(curr_size - (p - p0), size));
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

