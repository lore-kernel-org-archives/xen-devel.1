Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620A8606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yX1w9fr
Received: from list by lists.xenproject.org with outflank-mailman.1512083.1704402 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4U2-0000mg-8S; Thu, 03 Dec 2026 10:56:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512083.1704402; Thu, 03 Dec 2026 10:56:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4U2-0000mZ-4y; Thu, 03 Dec 2026 10:56:14 +0000
Received: by outflank-mailman (input) for mailman id 1512083;
 Thu, 03 Dec 2026 10:56:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xZ4U0-0000Ym-S4
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:56:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ4U0-003ExF-8Q
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:56:12 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b114ac8-e002-0a2a0a5209dd-0a2a4502e74e-30
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:56:12 +0100
Received: from [209.85.208.51] (helo=mail-ed1-f51.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b114acc-4900-0a2a45020019-d155d033cd59-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:56:12 +0100
Received: by mail-ed1-f51.google.com with SMTP id
 4fb4d7f45d1cf-6b88d143160so16548274a12.1
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:56:12 -0800 (PST)
Received: from bala-Latitude-5580.. ([102.245.3.143])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba37108c8esm17533034a12.31.2026.12.03.02.56.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:56:11 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295371; x=1796900171; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LMp7npyH8jaUjzQ6HRjzWGTnTryHrDzKPs661ZugK34=;
        b=0yX1w9frXePoPmzoWVWd9LyK3Znp9KVK9Zt+9pw974+YYdw5PJdKtrXWse5qMiaFdI
         Zv2VzsF6nT1dVmVKkxwPqynSoeAdNN6MKBcV0eOhBoCNQo+7vKxYgnoiYr6BXSAkuU7I
         P7MsbhE36nTNOqolpoG566i2DoKlxy/Y59jWuXk7aSM28ytlN1CezDMegFPt7/BwdMsB
         UnUH7ohJI2fvu6MdaUSJt9EIHwsa8YMLNAAguWIVvAJrnCEmiclVvz+jmnM6SrJIXgZv
         TbRfWCmxqslYJW+YZAAWX+pn2PRnyQWQZda/99xHKe/41kVdd+znT1yw24pqWrcaPHyl
         gKuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295371; x=1796900171;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LMp7npyH8jaUjzQ6HRjzWGTnTryHrDzKPs661ZugK34=;
        b=I//WO9gDFhC1/k0TrbgsEdiWL0rKdkvScK5UHOT4Ji4GgoB6YDT/db8P18FoVsetXy
         F7WO0DqEQtsUT36UOY8vUcUd3QLFTXmBs1mYIowBscBmYT5lo4ugK2vnafzI0HMh6csZ
         6ircqZ+ty1mLrsoj+d81s2EX9sfW7+E7Evb/6a59hKwg4ixoQDWQ/HrMoHi9YJf7KOCJ
         WvKfC7y6luN/RTc8+8Qu2htXp2OoFjXUU7ylPbTNXQaux5EI/v4yL2DOXbZB/KJK3ssg
         dEqsH+DuhhWu2S68g2HYjuUqQN3AMEvBEHPj6U3qeafI2CpIAqAPo2o+c7IdJDmPOUfn
         Rt5g==
X-Gm-Message-State: APuU4Z9qwX3MbkQLagW3rCyoDrUTdeSdXukps+V+g4pi5R2ekamVByKv
	k7nLJeaLdprMu2JAUX4jMgjVpFbatV7NkKEHfAOxfYtZVEGs/U0fZYXQ60u4dA==
X-Gm-Gg: AZFdTZf5WWlrAA+xYZUZJGh+0FVYBcoPrLE6/ZsHbjcutHWIK4f6b694sGsEqwzPXwG
	lhpy29D89V/5OGtIH7jJsJv4xdgBVOd74BdI7Nc0hvdHtGGdoX3O2Ibr5moeWYwTKeyXZ37Nu2y
	CQIVY8q9MQ2IA9jwhD/UjcEhGXwlFVkJrZTmUBhr/31q/zE+p8tmNOoIcK/BgWZtef5Te36YKzF
	FE56Jbc8VQqWBZYH8Qraxtxk4Qr4szoGy0tBjL9KsGQIPOrGyRSZcaPy5rk9LZJUKoAnpBBSSu1
	UW5ZhToh6HUYNXTLeLvloMfzw76sGU46tbfuAUSxSGap+scbtCfV7A77U/cTZNHqMm2FUZb54l7
	rhzsQS7PjQEKiJE9SAgTcsE7Jzz/2kD5NkN1L4YW058Gr/9hVwSLPkHppkMmk/xZewbiXAAsGzZ
	aj4WevFRrZAKhKsJXe1e+ae5+MXLdddklyqq50r/MhZA+Uq1W6eY8e9ociYHKWhi2Pp38jw5dKj
	OAE6ZFUiJY8ePwGs5CAnhjkBlhZ2StrSHQFP8ZPBlBF5YwbGBcXBp8slP0N43r4NU4o0BZ+gKq0
	bNc7NgyNwfYDC99SnzfkBhg0SnNJfkIsYWeMtQZzCJowVMUHLpuR4bpE1bWW
X-Received: by 2002:a05:6402:501d:b0:6bc:4a26:9986 with SMTP id 4fb4d7f45d1cf-6bc4a269cbemr5177338a12.29.1796295371296;
        Thu, 03 Dec 2026 02:56:11 -0800 (PST)
From: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH 2/2] tools/xl: fix overflow when parsing llc_colors ranges
Date: Thu,  3 Dec 2026 11:54:24 +0100
Message-Id: <20261203105424.765145-3-balaandeguefrancoislionnel@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20261203105424.765145-1-balaandeguefrancoislionnel@gmail.com>
References: <20261203105424.765145-1-balaandeguefrancoislionnel@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1796295372-F1B8F6C6-E4B6ECC5/0/0
X-purgate-type: clean
X-purgate-size: 2448
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The number of colors in a range is computed as (end - start) + 1 using
uint32_t arithmetic, and the loop that fills the array compares the
color with end. Both break when end is UINT32_MAX:

 - "0-4294967295" makes the count wrap to 0, so the array is not grown
   and the loop writes through a NULL pointer.
 - "4294967290-4294967295" has a valid count, but k <= end is always
   true, so the loop never terminates and writes past the end of the
   array.

The total can also exceed INT_MAX, which is the limit of
num_llc_colors.

Reject a range if it would make the total exceed INT_MAX, and loop over
the offset from start instead of over the color itself. After the
check, end - start is below INT_MAX, so the loop always terminates.

The hypervisor's own parser for the same syntax, in
xen/common/llc-coloring.c, already checks for this.

Fixes: 748bd725fbec ("tools: add support for cache coloring configuration")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
---

Notes:
    Tested in a nested setup (Xen built from staging, busybox dom0 under QEMU/KVM) with "xl -N create" and three values of llc_colors:
     - [ "0-3", "8", "10-12" ]: 0,1,2,3,8,10,11,12, both before and after.
     - [ "4294967290-4294967295" ]: segfault before, six colors after.
     - [ "0-4294967295" ]: segfault before, "xl: Too many LLC colors" after.

 tools/xl/xl_parse.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/xl/xl_parse.c b/tools/xl/xl_parse.c
index 4aa29f75f3d5..d95e7b55d2c4 100644
--- a/tools/xl/xl_parse.c
+++ b/tools/xl/xl_parse.c
@@ -1554,12 +1554,17 @@ void parse_config_data(const char *config_source,
                 exit(1);
             }
 
+            if (end - start >= INT_MAX - b_info->num_llc_colors) {
+                fprintf(stderr, "xl: Too many LLC colors: %s\n", buf);
+                exit(1);
+            }
+
             b_info->num_llc_colors += (end - start) + 1;
             b_info->llc_colors = xrealloc(b_info->llc_colors,
                         sizeof(*b_info->llc_colors) * b_info->num_llc_colors);
 
-            for (k = start; k <= end; k++)
-                b_info->llc_colors[cur_index++] = k;
+            for (k = 0; k <= end - start; k++)
+                b_info->llc_colors[cur_index++] = start + k;
         }
     }
 
-- 
2.39.2


