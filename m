Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF708606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=nB9AxUX8
Received: from list by lists.xenproject.org with outflank-mailman.1552905.1724407 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj0nG-0003Ap-Pj; Wed, 30 Dec 2026 21:01:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552905.1724407; Wed, 30 Dec 2026 21:01:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj0nG-0003Ai-N5; Wed, 30 Dec 2026 21:01:10 +0000
Received: by outflank-mailman (input) for mailman id 1552905;
 Wed, 30 Dec 2026 21:01:09 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xj0nE-0003AJ-Sa
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 21:01:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj0nD-00CEy1-UX
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 22:01:07 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b357111-02d0-0a2a0a5309dd-0a2a450384de-6
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 22:01:07 +0100
Received: from [209.85.160.172] (helo=mail-qt1-f172.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b357112-b64b-0a2a45030019-d155a0ace4d6-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 22:01:07 +0100
Received: by mail-qt1-f172.google.com with SMTP id
 d75a77b69052e-56081eabcefso65064941cf.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:01:07 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951df522d83sm2638140985a.18.2026.12.30.13.01.05
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 13:01:05 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798664466; x=1799269266; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WaBTSnj1psp8hJvjXd/OfPWqTYQ2pUy+ufL2znxl+Bo=;
        b=nB9AxUX8qXCRG/dkhNDNqadQ1eKnaQNrqP5EZeDmNBKU1kEHdxfpEitvVOx6NhS8b3
         QtCCQYU5PjFNDyp12I1APu1ZxlL3fH28boQl/sKOnpPT4OlXYDbCmQm939dQtm/ltCXg
         hDQfTkjBw6R37+TjGavxnKBvqMVjSHKrUh7sY3h9+ZGxAdedpSE/X1ILrS3a4kFL2q+u
         f2GnstMBEjq+qxNur+99toAyiwXtxYLgCIHCSsd5wXmNZXiUZe25MAefbDo7eKQhw7ab
         XiM/+Cb5pDYO30Ki9kXhpGko/JQLVtgh+QK+fbFCrgfwEqjE/9A7ogsvHP46PUc061Yd
         hf8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664466; x=1799269266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WaBTSnj1psp8hJvjXd/OfPWqTYQ2pUy+ufL2znxl+Bo=;
        b=kc3w/61A5d3DQ5C5tZiI9MBu6MwGUzjs3dS1mK5dENGWiaHPD3gCyMOFCxyTt6srnq
         TcNQUD66BmvVRF3YkRSvnORvTn0SdwH69wHKXXHEt4vKBJxRAcDsRwWO10jj5BW5UF05
         /HUjtJFJX4NGwmyzlzOKOexhLbL8JpPqeEQF1/tZqP/uw3JqRX7twAzURD25HjefVRCj
         EQ7/gBtUyqyRAQs2ybOzcfUyHS+JRvCWo0HLzQdl1zSPQe8djshLqi7bQyrD+HHW7ejt
         Hay6N82ZIBHIOuOpOXfKZ7c/YdptabqAfeC67UYfe/9p0GVlcy0YLiNXC8ylJOn3zIZK
         OhgQ==
X-Forwarded-Encrypted: i=1; AL+hErE7KifHmeBL2PjzjoyohBhoXfsPAmebOETmkqonZcnHEK8IBKeYMKqf5qSRxZ1qyS0pjyYgRWp/QaI=@lists.xenproject.org
X-Gm-Message-State: AB4q+uG1JlMAmIz3fc5kpPCaN3AJ6nAUg21w98uuDojAZ0Aqjh7Emfqs
	Bhx2JwzkSyeHg5LVeDPHHmZ3t9xyvp+/tqbQWtGcMEgwJa6PQft8jgZJbErjyp7vjeo=
X-Gm-Gg: AZFdTZeLVBXIH/y5Bw/E3KBIdWKMGLa+wkuPjAhQIL2DCuj7bHCn0AuFlyJTZKJDTnV
	Dvqu2LaDfAd1JTz9CnIUDltcdKiD7BSI2YZUAuo/q2wDDoxlijS03BoePKL6SZk6cwKrX114xmS
	dkaLE2xmQspjrBwpiy1o1B2YTWSQ5nq50ZtWhITV8/4NuttPqwK2ippbuGX2m5PxLszraryvhK2
	8RQ9jgUIq1+q5aW2R2EKyhTdQ0OeA2t66gLPZS0qpFn2Df3tfvLzGzOHT0KVJODwLTnqh6x/ch7
	xjohVYBB/XX8Xpy8ESCWDi1YqsM7ZkjUU0FtOo5hWtiwqPPuqxqr0pEtZW/pAXXcFHrPgEgrSex
	b2rLeggtG18yKMlnCb/invHsp02cLRQBC/oCUMKcXcJ416YyPA0ekewam1NyYr2BLIBbwNglJPX
	rN9/bwmgawRb6MQ5B3TTXKdwmyrXohDwQrpCpJPyhgzNQlVuiBJcvW+s5D8kW0Isvt/qto6+sDZ
	Y/G8aFmcHMw3UG2SeJiQkt+3LYmJJrmPGMjne19vwZdK9ZlnvF+dhS2DwLV7017F47CBRSko/1A
	RgK4mmsKUoBBMcnGOHcq5rutrMm+Va/XggNTsCeQpRtp7sL9tihAN0KEK5WRDBdVAo1pziVx1qW
	+B36IeenDhlBf
X-Received: by 2002:a05:620a:a78f:b0:954:bfab:f24e with SMTP id af79cd13be357-9562d93af8fmr3874213385a.40.1798664465944;
        Wed, 30 Dec 2026 13:01:05 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>
Subject: [PATCH] xen/gntdev: initialize the writeable flag of a copy batch
Date: Wed, 30 Dec 2026 16:01:01 -0500
Message-ID: <20261230210101.51389-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1798664467-32B5887D-85216BD9/0/0
X-purgate-type: clean
X-purgate-size: 1774
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gntdev_ioctl_grant_copy() resets nr_ops and nr_pages of the batch it uses,
but not writeable, and a newly allocated batch isn't zeroed. If
gntdev_put_pages() is called before gntdev_grant_copy_seg() has set the
flag, e.g. because the first segment is rejected, it reads the flag
uninitialized:

  UBSAN: invalid-load in drivers/xen/gntdev.c:833:66
  load of value 107 is not a valid value for type '_Bool'
  Call Trace:
   <TASK>
   dump_stack_lvl+0x64/0x80
   __ubsan_handle_load_invalid_value+0xde/0x110
   gntdev_ioctl.cold+0x10/0x29
   __x64_sys_ioctl+0x80/0xd0

This is harmless otherwise, as no pages are pinned at that point.

Reset writeable together with the counters.

Fixes: d6bbc2ff68fd ("xen/gntdev.c: Convert get_user_pages*() to pin_user_pages*()")
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 with UBSAN_BOOL, as a PV dom0 under Edera's Xen
    4.22 tree (in QEMU), by passing a segment without any grant reference to
    IOCTL_GNTDEV_GRANT_COPY. Booted with slab_debug=P, so that new batches
    contain poison, UBSAN reports the load without this patch and stays
    silent with it. The ioctl returns -EINVAL in both cases.

 drivers/xen/gntdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 385ba47d0..c1bbcc2e8 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -985,6 +985,7 @@ static long gntdev_ioctl_grant_copy(struct gntdev_priv *priv, void __user *u)
 
 	batch->nr_ops = 0;
 	batch->nr_pages = 0;
+	batch->writeable = false;
 
 	for (i = 0; i < copy.count; i++) {
 		struct gntdev_grant_copy_segment seg;

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)


