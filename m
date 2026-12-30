Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039BB606A6A0
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=NmdtwnIj
Received: from list by lists.xenproject.org with outflank-mailman.1552860.1724360 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizvX-0000iF-4H; Wed, 30 Dec 2026 20:05:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552860.1724360; Wed, 30 Dec 2026 20:05:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizvW-0000f8-UM; Wed, 30 Dec 2026 20:05:38 +0000
Received: by outflank-mailman (input) for mailman id 1552860;
 Wed, 30 Dec 2026 20:05:37 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xizvV-0000ay-HH
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:05:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizvU-008inD-CF
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 21:05:36 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b3563f9-8faa-0a2a0a5109dd-0a2a45099812-14
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:05:36 +0100
Received: from [209.85.219.44] (helo=mail-qv1-f44.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b35640f-be1a-0a2a45090019-d155db2ce4e5-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:05:36 +0100
Received: by mail-qv1-f44.google.com with SMTP id
 6a1803df08f44-92651848f35so48137766d6.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 12:05:35 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92495da04ecsm243146816d6.26.2026.12.30.12.05.33
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 12:05:34 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798661135; x=1799265935; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kHpFwwZc4Z8dBPvGRJvsyQphZPwh/G4TVpwr0nd2xOo=;
        b=NmdtwnIjXLX9o4qCi+FyseB1DimIOLUrCMr4y+BGr7KRwW/IagkTKC3caifrzqHbN5
         LFBwPPbyJ9naKBOrD6lnFFF3wJcT0F3vKxY40LXr200niu7e/4XFPs3ucwlvwuC0x5dR
         An8BQJ1soTNNpIxKbk9dYEURkZclltLw/iEG0Se1R8jee4RiaeX+I/QtZRKKQ+f3s8KA
         YndUIXWY86Y2V9jBu98nR+KBKvpfPmdEQF9U50cqoBT7URfP8jKepL2mt5ssYvPcR6V3
         LcwRTtCDpqkdetkwGvdcluWFFe+q8ErhjngM2c3BTCGke90B3aems93zCFnX6zwYCn6v
         Y2lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661135; x=1799265935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kHpFwwZc4Z8dBPvGRJvsyQphZPwh/G4TVpwr0nd2xOo=;
        b=2jxrT/jOJDkCnvVb7BRMYKV7BYrirC1wOtCcDxKAj0ksxL+YEPYkQKiejngAz3GRnc
         DiPZSBxtJmO9mDnEjf4/TAkNCSuUNA3GUoBmBAzUhC+T5nAP1AdpZjFz19494zjzWnUe
         cAKSYhYJ8KNYzC9dkoBn6pf5Jaexrfy4S7kIDFkKt983cYf/oRkLruNBAMwrZg7SczqQ
         uU++lrjdVBGXnaGT0NynvtG6iGDq2EufCCF+wbWkFLfe2CwsmziVVEOgzTrPn8X24F6U
         DKGYG4uzrc3ZMoU1+gmK+CQ8MYEBCBC4b8OVVxl1A0IxmkJ1uDW8qvFjIjue0C+cbQbQ
         +pNA==
X-Gm-Message-State: AB4q+uENOZPfYsxsRQ6RsULG2EzFPjGPqKjz3Fqb0oXAyc7XiH/waJ3K
	56DRsWsWBtmAWro5CAyPDxrJQzjt1XymMJryLmzwftoLq8pi41bsWEoLZd9KlUbpc4lMbWWbCKR
	lJBOc2sPWXg==
X-Gm-Gg: AZFdTZeTvdu4B7dw8otwsX80x7IxFGBDtQJG3HLosy7Mdz3rCa8GOUe/JBtz/B63pI8
	7y9C5tFLf6dgKW0OyXDmxaw1b/34kEMFvF/Gsmdpdmol5J24ZXtHXN/YtXQuxD4OoDt0PcoWNd8
	19ph8yDP31jEPIJYGsKhPfu7q7Ti++D2/wjpnq8/uVjIF5eNUXAdJu4DdfVuJa1+PtVHmovtTxc
	K99gVvQk+MSD5c8mqnbQ0papE9QABAhNYSFHAGH4E9VZ/+IRQd/cO0bqeKZ0G6KruNeM2FDH5ds
	CL9G1m9Qt6n5G5bGpLu0EynyfPBlyA/BSRVzK5vbaRWTO7ltsz1Vxzi6gJY/aF5x6NpiQ92p66T
	1ORyEbtGRRRzzi/pJJaahriO5jMoNflCC0CB5cAU95jcPm1r1hPDQ3tbdDnhZSoO7JljYq/WUXK
	Nmagbfpw+jcxEzafTjEisL7UJhqbASi5Hp5wSRn/ro1z1+8MXiv5x+55A3pf5ApHHX8YBzX1KSP
	7h7J+gG/f7mRvOURhhLVUh2pZBqpGUggz9OFw9+iwPCsryuaentfkdj2WiP/NrSe7c0ozYrNAVJ
	oBV5bC4x3OtNTyBv8Unzzlr3Ha6sI+Ho4gpL8uiiFTPKFohpkfoZ443JkTzIVCUhNLFxI7Cf5Q/
	hN2RiMA09jIOn
X-Received: by 2002:ad4:5cce:0:b0:924:907b:8e0b with SMTP id 6a1803df08f44-9249fc2e8dcmr529166206d6.8.1798661134417;
        Wed, 30 Dec 2026 12:05:34 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: jgross@suse.com,
	anthony.perard@vates.tech,
	Kavitha Daula <kavi@edera.dev>
Subject: [PATCH 1/2] tools/9pfsd: fix the format of directory entries
Date: Wed, 30 Dec 2026 15:05:31 -0500
Message-ID: <20261230200532.44296-2-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230200532.44296-1-kavi@edera.dev>
References: <20261230200532.44296-1-kavi@edera.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1798661136-BE2C4034-4DB7A723/0/0
X-purgate-type: clean
X-purgate-size: 3661
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Listing a directory on a xen-9pfsd share always fails:

  # ls mnt
  ls: reading directory 'mnt': Input/output error

There are two problems with the entries returned by p9_read():

- They start with an additional 2-byte length. Rstat needs that in front of
  the stat data, but Rread doesn't.

- The size in the stat data is 10 bytes too large. The fixed size fields
  are 39 bytes, the lengths of the 5 strings 10 bytes, and the 3 numeric
  IDs 12 bytes. This adds up to 61, not 71. The size sent in Rstat is
  wrong, too.

Move the additional length to p9_stat() and correct the size.

Fixes: 01c569f3fca5 ("tools/xen-9pfsd: add 9pfs stat request support")
Fixes: 78398afae10b ("tools/xen-9pfsd: add 9pfs read request support")
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested by mounting a share with the Linux 9p client (9p2000.u) and relaying
    its requests to the daemon's io_thread() through a ring in memory. ls works
    with the patch, and stat still does. I haven't tested it with a real Xen
    guest.

 tools/9pfsd/io.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/tools/9pfsd/io.c b/tools/9pfsd/io.c
index a6487cf9399..4d77ea328e5 100644
--- a/tools/9pfsd/io.c
+++ b/tools/9pfsd/io.c
@@ -191,7 +191,7 @@ static void fmt_err(const char *fmt)
  * S: String (2 byte length + <length> characters)
  *    The length is obtained via strlen() of the parameter, being a pointer
  *    to the first character of the string
- * s: stat (struct p9_stat)
+ * s: stat (struct p9_stat), without the additional length needed for Rstat
  * U: 4 byte unsigned integer
  *    The parameter is a pointer to a uint32_t value
  */
@@ -203,7 +203,6 @@ static void vfill_buffer_at(void **data, const char *fmt, va_list ap)
     const char *str_val;
     const struct p9_qid *qid;
     const struct p9_stat *stat;
-    uint16_t tlen;
     unsigned int len;
     unsigned int array_sz = 0;
     unsigned int elem_sz = 0;
@@ -290,8 +289,7 @@ static void vfill_buffer_at(void **data, const char *fmt, va_list ap)
         case 's':
             stat = par;
             elem_sz = sizeof(*stat);
-            tlen = stat->size + sizeof(stat->size);
-            fill_buffer_at(data, "uuuUQUUULSSSSSUUU", &tlen, &stat->size,
+            fill_buffer_at(data, "uuUQUUULSSSSSUUU", &stat->size,
                            &stat->type, &stat->dev, &stat->qid, &stat->mode,
                            &stat->atime, &stat->mtime, &stat->length,
                            stat->name, stat->uid, stat->gid, stat->muid,
@@ -1230,7 +1228,7 @@ static void fill_p9_stat(device *device, struct p9_stat *p9s, struct stat *st,
      * Size of individual fields without the size field, including 5 2-byte
      * string length fields.
      */
-    p9s->size = 71 + strlen(p9s->name);
+    p9s->size = 61 + strlen(p9s->name);
 }
 
 static void p9_stat(struct ring *ring, struct p9_header *hdr)
@@ -1241,6 +1239,7 @@ static void p9_stat(struct ring *ring, struct p9_header *hdr)
     struct p9_stat p9s;
     struct stat st;
     const char *name;
+    uint16_t len;
     int ret;
 
     ret = fill_data(ring, "U", &fid);
@@ -1265,7 +1264,8 @@ static void p9_stat(struct ring *ring, struct p9_header *hdr)
     name = strrchr(fidp->path, '/');
     fill_p9_stat(device, &p9s, &st, name ? name + 1 : "/");
 
-    fill_buffer(ring, hdr->cmd + 1, hdr->tag, "s", &p9s);
+    len = p9s.size + sizeof(p9s.size);
+    fill_buffer(ring, hdr->cmd + 1, hdr->tag, "us", &len, &p9s);
 
  out:
     free_fid(device, fidp);
-- 
2.50.1 (Apple Git-155)


