Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CD0606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwn3pLq5
Received: from list by lists.xenproject.org with outflank-mailman.1535227.1716224 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdw5U-0007Ku-OE; Wed, 16 Dec 2026 20:59:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535227.1716224; Wed, 16 Dec 2026 20:59:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdw5U-0007Kl-Kg; Wed, 16 Dec 2026 20:59:00 +0000
Received: by outflank-mailman (input) for mailman id 1535227;
 Wed, 16 Dec 2026 20:59:00 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xdw5U-0007Kc-3F
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 20:59:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdw5T-008d3a-GQ
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 21:58:59 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b22fb8b-bab6-0a2a0a5309dd-0a2a4502e450-16
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 21:58:59 +0100
Received: from [209.85.218.53] (helo=mail-ej1-f53.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b22fb93-4900-0a2a45020019-d155da35b967-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 21:58:59 +0100
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so12240166b.3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 12:58:59 -0800 (PST)
Received: from bala-Latitude-5580.. ([102.245.6.109])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1a2csm109902966b.36.2026.12.16.12.58.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:58:58 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797454739; x=1798059539; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZMMbELKZtevzit4zrFINDR+jfd/yOAX6z+G3yUMucNk=;
        b=vwn3pLq5IlyNcAvAXyebG4U23YkQijpf73cz3h8nbvlcJZ90mgvebQzk9deXiJqZx2
         Bv8eLvPDpeB1eWWWZ1sTFHZmMkXG1JqIl5LB7k9hkB5gYeuYC+9vxJdVgOng5GzW6PFF
         GdRWYwLLwlyZDOcFJ2p9ELa484U5HOO+a4s08WoWlx5QGrdTeV6pFs6XLJAyzzcBM9eI
         AfWypPbSjHzyJ/sdoFJKlJ1e3JOSgGYDx3NbKy7p8FlJFW8djnkUb8OdClH4gHSvHgUl
         Om5qQIjqLHxis3m662rJaVTu4ZySJTe2AFRY025qPTmtkuSz2nKeac0Ank0Rh+tDNary
         jn4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454739; x=1798059539;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZMMbELKZtevzit4zrFINDR+jfd/yOAX6z+G3yUMucNk=;
        b=rgctyaDntFatvLLzu3GG6bsLWAH9mFuljuXkMyZZ/Y+BSe9jsDQC42ZVDkYWxce/zy
         VMy2KNNL/tS44LOiQXKv+yGJ9DHsxgn/tA9iqlJkE2sJiFTLM5Ah8a/ifmxoVjJC33TP
         RGbEVvDXq6EuwCBv6UgTNe4zomeF6uD78/WE75/lC9ARyW2uzjOMpVz6awaX3K1+6j1/
         AIp3/i3nFjoZd06FPAo/BxP7TBX5eCkYuqJ4bzSQBp0vXfxfgg2/zAbx2D6kNnkFgQlW
         nPhyASmnk/+EH1jsIpKM8EAbTYwgBLC+89GlNTTbKKa7k5G3Y7PqxPY0MHvErMefHN3l
         BdjA==
X-Gm-Message-State: AB4q+uGVM0loX8ckPLNTNqVdQ/hlOd1Bq/6pVulzqLHeUU9TpYhdwtmX
	OgOXknn53L+qmSgBIxUVEb8kXPJMuCkzXixYsmTaMMFwhW9BGJEknzPWOAk2tg==
X-Gm-Gg: AZFdTZcM6ttLrGFK0kQRaltVWnxGy1+gxA+Zn6mlY2cLbtpNLKhNao6nE3ggTrkKhc+
	8u1dA3ORPAykEIjI3pR8OgO1H2IsXrh0wlVX0tBin6+bv2IbO0z/q7kQACnvOe2ULkqIOhVuGYa
	5dmfHBmsr1QpGZv2kSXphmFiLqj7qlokp0gER82L7tEX61sHHoXHYO3eilRi1Y6HFAAmmXgD4ci
	l+Dauqdr54sgGcy6eRa0Psd33SCiaJuX53K/KhDony/6aNDMBlIWvfGmMgCPWogwkndYDLZn9tD
	YgGBf58pGULGVNcFPNgcyDwU4eTvsha7ZOAGS/sWBeye34xtuYPMp2zWUEynuHQjIIjDn6jrKE7
	VR181qm1C8uWzVDTTBNgyU/Wh94AoaAhenkwnv8QRguR2kk5ymQRCn5kKgMuvf8JxxASgQclyzP
	BY1Cezwrhf/pA0lCZjCcrspsHvZmsUDXvywqRXZTFa+h9YrlSsZczgZcZTb5s/bJ5qO+t50HYVB
	Cf42MD7wC0A/ad+A7VG4ymiNj1wc0gALOQW3bVFuJMSex94e6pWm+HIfaMuc4Hw68Zpeu9ByUUq
	s1O6wiHQT92YjCIPotd1ltCKKMXL8o0Z79kn/ixXDC7F6+iYGerWzhoHAcqXKQNlinXeqhue7cK
	3r8PzZA==
X-Received: by 2002:a17:907:968f:b0:c52:77bb:df6f with SMTP id a640c23a62f3a-c566e627d38mr340689066b.28.1797454738935;
        Wed, 16 Dec 2026 12:58:58 -0800 (PST)
From: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>,
	Juergen Gross <jgross@suse.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH 1/2] tools/9pfsd: add 2 byte integer format to fill_data()
Date: Wed, 16 Dec 2026 21:58:05 +0100
Message-Id: <20261216205806.214280-2-balaandeguefrancoislionnel@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20261216205806.214280-1-balaandeguefrancoislionnel@gmail.com>
References: <20261216205806.214280-1-balaandeguefrancoislionnel@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797454739-F91236C6-A092D799/0/0
X-purgate-type: clean
X-purgate-size: 1971
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fill_data() can parse 1, 4 and 8 byte integers from a request, with the
'b', 'U' and 'L' format characters, but has none for 2 byte integers.

The 9pfs wstat request, which is not supported yet, needs them: the stat
structure it carries is preceded by its 2 byte length, and starts with
two 2 byte fields, size and type.

In preparation for adding wstat support, add the 'u' format for a 2 byte
unsigned integer, matching the 'u' format of fill_buffer() used for
responses. Implement it like 'U', so it can be used in arrays, too.

Signed-off-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
---
 tools/9pfsd/io.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/9pfsd/io.c b/tools/9pfsd/io.c
index fedacd7390d1..ac320e0498c0 100644
--- a/tools/9pfsd/io.c
+++ b/tools/9pfsd/io.c
@@ -406,6 +406,8 @@ static bool fill_data_elem(void **par, void **array, unsigned int *array_sz,
  *    format character. The array is allocated dynamically.
  * b: 1 byte unsigned integer
  *    The value is stored in the next parameter with type uint8_t.
+ * u: 2 byte unsigned integer
+ *    The value is stored in the next parameter with type uint16_t.
  * D: Data blob (4 byte length + <length> bytes)
  *    2 parameters are consumed, first an unsigned int for the length, then a
  *    pointer-to-pointer which is updated to point at the data.
@@ -465,6 +467,15 @@ static int fill_data(struct ring *ring, const char *fmt, ...)
             data += sizeof(uint8_t);
             break;
 
+        case 'u':
+            if ( !chk_data(ring, data, sizeof(uint16_t)) )
+                goto out;
+            if ( !fill_data_elem(&par, array, &array_sz, sizeof(uint16_t),
+                                 data) )
+                goto out;
+            data += sizeof(uint16_t);
+            break;
+
         case 'D':
             if ( array_sz )
                 fmt_err(fmt);
-- 
2.39.2


