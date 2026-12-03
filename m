Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA83606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LrMmJA1t
Received: from list by lists.xenproject.org with outflank-mailman.1512082.1704394 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4U1-0000Yw-00; Thu, 03 Dec 2026 10:56:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512082.1704394; Thu, 03 Dec 2026 10:56:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4U0-0000Yn-Qf; Thu, 03 Dec 2026 10:56:12 +0000
Received: by outflank-mailman (input) for mailman id 1512082;
 Thu, 03 Dec 2026 10:56:11 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xZ4Tz-0000OJ-0I
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:56:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ4Ty-003ExF-Cw
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:56:10 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b114ac8-e002-0a2a0a5209dd-0a2a4502e74e-18
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:56:10 +0100
Received: from [209.85.208.46] (helo=mail-ed1-f46.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b114aca-4900-0a2a45020019-d155d02eed10-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:56:10 +0100
Received: by mail-ed1-f46.google.com with SMTP id
 4fb4d7f45d1cf-6bc4867022dso3287050a12.1
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:56:10 -0800 (PST)
Received: from bala-Latitude-5580.. ([102.245.3.143])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba37108c8esm17533034a12.31.2026.12.03.02.56.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:56:09 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796295370; x=1796900170; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ASgG740KmzLtI8qQx2H/CtXXAtdtnuFSz1wDwjnN7M=;
        b=LrMmJA1tf+EbG6ToVTlgPE3+eJgeDceQmo/2nYp7enThZQFTdco4+WNp+cFIHFEwzb
         /Ep1CUVSW2ASxg3pEj0rqM3Auwc8USs9sHD6urER3HpZEaV2jMlELo7MA4vdhM74ieRa
         qHp6eBws5fxWQIfKb/EHZiy0JVVgv/Ft9angugA2HVdK6GX0YhKDadWAbA4Z9drHS62R
         Ke7fV26oLJZbbqmxl0aNkHKVRki4yNbD9K+iJp2LNxm+srSmUCo2dypbO+HmUA45bT7+
         HB1Q3g5haFeNF6vfsGTwOL3nDxjKKYcUBrx1xjqtq+hoGxGgAlIVatCqvO0ts1t+4QEd
         vINw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295370; x=1796900170;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ASgG740KmzLtI8qQx2H/CtXXAtdtnuFSz1wDwjnN7M=;
        b=Q7S1YVK87MyTxNQJ8+d7LoWORPdtnMsGjxbghN0aWsUKZZsLH260Absrtdo4ZeJ5QB
         9WbE1pD/0V75+eK309uAW2nMb3N4HVwAVOL0y3QIO7q4mERxNyw024hUYX/I7ZvaiPf7
         2YjQuLRdjYjRw3cqVpLKriy80k96Y5ZtG12t9kJ6oh1pMRsdSaEf2rl/0k+L1/6J7/uz
         sBQ27mmndSfaLwfynOLBKgH6DgycThEwmXPNWLsCc1OxGKFYX6aSZpdXV/dH6Q+2E3ZY
         7L7rHKsFMX8pE4tFaWb9fpjsHNdoBpC9CfgPJAy2xN7kf4/cNMMUqOZ9K5Jw2FXo3y7w
         IEdA==
X-Gm-Message-State: APuU4Z+KgIJBHy2D5zR7ofZ6HlN+/eawy2VgRsDIZrj8GVNAWuTOolXg
	tKwCT0YUf6wK9G1iT/3C4sAAd1G9J6ZuT5RpxWPgdCiBNpa99z9VT5cjKshbeA==
X-Gm-Gg: AZFdTZfWNGu9eEcXBzCaSkCnxYyN+K6gPHcBHpaOe/EcItYAVz5fuqJCcDaYB9QHxLC
	O8Qh7/68AAIGjNkQ2Al/L+iNZ9T0pbI25GduIFjkvMyzepHMGsyIhP/9xzmbfEzK/sRDIoW1hUL
	wqS57Nr6HY4wZDcMj8cW80cHGygmIinDsQfR+VfN6Yr60S4zoKkp1hbcad6uwdpIJjwVKv8xrxL
	+t576Ylg1I348OSYGWOfUSnasDgBTd9KtdSQlvjzwFEINMQcUWnKnAWR7tvM329a+jjroKutWj9
	MGzD0Af84FLEBsfT1xlfqdxe4uC+yygt7zPni/mjxGjvicUfk5YH6vyJMPk1mX1cSwgLnufdY6x
	Khayr8XvQLioOAySFWgzQgXIjKbbV5yPCR77yRSDsMmZ/bNVyQ52oJFOs+2O7JyUWgtZLx0GvTM
	8AcavZKZBpS1dcyUqUFS7m3TPubbAewWreZpw1db+M4Yrn63p9lu4o+fT2ZRlLXlYz18TEtlg5t
	ln/Ve4bRZTX/UtXVxGyHadQFD4nodw7BS6+FSFn8Z/b59kgo2/iz34LnHulrunXQUvKPMZkimQe
	7EkLbH0rTuNgUtGDeGoasIEJFkXCp7qkGsNXSbEOrxEBBKRbBjUL85RdFlPh
X-Received: by 2002:a05:6402:e0f:b0:6bb:7b37:2e66 with SMTP id 4fb4d7f45d1cf-6bb7b37306cmr14509247a12.28.1796295369475;
        Thu, 03 Dec 2026 02:56:09 -0800 (PST)
From: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH 1/2] tools/xl: use xrealloc() when parsing llc_colors
Date: Thu,  3 Dec 2026 11:54:23 +0100
Message-Id: <20261203105424.765145-2-balaandeguefrancoislionnel@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20261203105424.765145-1-balaandeguefrancoislionnel@gmail.com>
References: <20261203105424.765145-1-balaandeguefrancoislionnel@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1796295370-F9D296C6-88228D20/0/0
X-purgate-type: clean
X-purgate-size: 1374
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The return value of realloc() is not checked when growing the
llc_colors array in parse_config_data(). If the allocation fails, the
loop that follows writes through a NULL pointer and xl crashes.

Use xrealloc() instead, as the rest of xl does. It prints an error and
exits if the allocation fails. The cast is no longer needed.

Fixes: 748bd725fbec ("tools: add support for cache coloring configuration")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
---

Notes:
    Build-tested only: an allocation failure is hard to trigger here. The overflow in patch 2 shows the same NULL pointer write when the count wraps to 0.

 tools/xl/xl_parse.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/xl/xl_parse.c b/tools/xl/xl_parse.c
index 0ccece3e8a18..4aa29f75f3d5 100644
--- a/tools/xl/xl_parse.c
+++ b/tools/xl/xl_parse.c
@@ -1555,7 +1555,7 @@ void parse_config_data(const char *config_source,
             }
 
             b_info->num_llc_colors += (end - start) + 1;
-            b_info->llc_colors = (uint32_t *)realloc(b_info->llc_colors,
+            b_info->llc_colors = xrealloc(b_info->llc_colors,
                         sizeof(*b_info->llc_colors) * b_info->num_llc_colors);
 
             for (k = start; k <= end; k++)
-- 
2.39.2


