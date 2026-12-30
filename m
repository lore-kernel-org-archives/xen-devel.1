Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249DE606A684
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=IxUAmvAz
Received: from list by lists.xenproject.org with outflank-mailman.1552846.1724327 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizdW-0004k9-9g; Wed, 30 Dec 2026 19:47:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552846.1724327; Wed, 30 Dec 2026 19:47:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizdW-0004k2-7B; Wed, 30 Dec 2026 19:47:02 +0000
Received: by outflank-mailman (input) for mailman id 1552846;
 Wed, 30 Dec 2026 19:47:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xizdU-0004jq-II
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 19:47:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizdT-008gwV-Q0
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:46:59 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b355f95-02d0-0a2a0a5309dd-0a2a450bab92-32
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:46:59 +0100
Received: from [209.85.219.43] (helo=mail-qv1-f43.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b355fb2-c87a-0a2a450b0019-d155db2bc079-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:46:59 +0100
Received: by mail-qv1-f43.google.com with SMTP id
 6a1803df08f44-924912b2c25so65398316d6.2
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 11:46:59 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92685826534sm80490256d6.36.2026.12.30.11.46.57
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 11:46:57 -0800 (PST)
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
        d=edera.dev; s=google; t=1798660018; x=1799264818; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qq7CdADcL4xPEfgeCMTC3AFkA/V25y9HBwsTf+Vz3ls=;
        b=IxUAmvAzDZmna5YlxeaddRDJtaSnNhV/3QAh5Upz/4zbWbnrmNuxxwB+gmU4Zq/AIR
         fFp5SbVar9DaVORSEYtUy0L0nmbWTo3cMsWJhL4oNKLJ+P4TdxEafhauWMIg3AWSl5yR
         0UPrBiQsByQjBXCLX0VdpdWfEjmAVXKSpuWVQq1+4A1FqR5fDjerPiRbPFK+/MDIpbvu
         uE1fT42SM9PdSGLbROgeZiGZ3W5+4+hud+vwUIh1eSK21B4JUezuRiXYxs8lzCfLg+w7
         El1CoiiCkkbvqbjIOUsinvDZrM8bjqpEZXVpwd/qPxZWm9gmhuinLOs77UVYGSXpXJ0f
         04vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660018; x=1799264818;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qq7CdADcL4xPEfgeCMTC3AFkA/V25y9HBwsTf+Vz3ls=;
        b=Uc/nwGjpP2SV9gkZ1B5Lw7U+qTcbTfrQgtCXCAGsScxBkpPx3N83hqf7XewaoJc0SD
         HO0n0h9YPkVReSoA1LLQajCNtKdIEjBqI7ItU1FrkVU0lvxGZakrtwuLUdCySjSPa1qm
         NjezJR47k26uD+kIM5oiwfJ7QggBRxA0aqClHbkixOiRfhK2VUSOcAgFwVuHJ4U5b2x6
         Ywy+MjJIx5ZfQvR4vtuGREFq5SaBhjKdFKKQbe8Y1uZJaS24ENxbXL2Z4AUfBbO2CEEh
         JwHwx3D6679YJ6T2nEVxvcJpRBWPISm8ePK6jH3vo+44+N81kQ5GvBmwDora5NAKfNXL
         kOzg==
X-Gm-Message-State: AB4q+uGCwD+BNclcIHsKPMlm8qL9sLM+SlcaCPTzW+enGZkbXTpeRGYd
	CWCY+pilYbsCOMQZYiOFbrWj/E4LrANKN0HqJKJJO+GflqFb/cnTWC56gCsLf4ZwcZSU5jzLQV6
	tHgy3lzXmkQ==
X-Gm-Gg: AZFdTZfCk7uLf9YzJ3ryizbYkba1qRCSRVxur9HAYiX+zSWpVol+lxLk+AFy02gO99B
	jv9Oe7HN1zI5nzVg3LhmGxgYOCC4/ZKc+bVHZbUHrztQntNALXQ/YHilGINnlA1UPieiLPIlzXy
	FPEN5SgE5oqeiHOnWgaM75f//s2xZsSB5aRb+wO8k2n/6yAYWNHeCIc4v1ti4TFoUKjL6jAOBPV
	te+EjjIcRSyz7JBX1yiyFGWfx+oOFkFQyLprilSqk1juqJI/cg4v6WHu8jMCKWRb7l2xIOyRym1
	FCaZm7oRnkXjnbbqJLyQXuIhzJS/DIvcxZzHuYAaptfJ25c0gzAN7Kmzb5ZI2yCUdyIzSlln9aD
	0eopIOBfQ0Gs5aAB3OYh//AQl+pk4F8ID4ipfuaprFLRSY19vpgRP6E7ZLbSSj9+QG8pciI8xRe
	8x4VpjnH4igiP2sDjm4ZjNT6OnCiouX1dBVh56kuLmAMD6JVYkjl8YRXMBix8ooRIBrRFHcfKVw
	bPIRnnnZU7wAax7O/Y4Eo4IOkhGw65fnNu1sI2H9AB30VcI0h9Wvxkw5RxF+WPQYQd/W4JpnB7k
	qw/0TOvxStiglLD/78SQ8xKOyux2hM/RDXKdeXwAnkQI+FmV70IzM6iw6ZZgjB4LHxpyuoT0+T/
	yXuJyW65+hjHMbHPdXM1C27rpT6TY6NJDrA==
X-Received: by 2002:a05:6214:21a9:b0:926:5397:2898 with SMTP id 6a1803df08f44-926539728fbmr447480896d6.37.1798660017579;
        Wed, 30 Dec 2026 11:46:57 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: Kavitha Daula <kavi@edera.dev>,
	Juergen Gross <jgross@suse.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH] tools/9pfsd: free the fid on a remove request
Date: Wed, 30 Dec 2026 14:46:56 -0500
Message-ID: <20261230194656.41694-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1798660019-F434364D-B2EE69B7/0/0
X-purgate-type: clean
X-purgate-size: 3521
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xen-9pfsd doesn't support Tremove and answers it with EOPNOTSUPP, but it
keeps the fid. The 9P protocol says a remove request clunks the fid even if
the remove fails, so Linux frees the fid and reuses its number. The daemon
then finds the number still in use and fails the request with EBADF.

As a result, after a guest tries to delete a file, later operations on the
share fail:

  # rm -f mnt/a
  rm: cannot remove 'mnt/a': Operation not supported
  # cat mnt/a
  cat: mnt/a: Bad file descriptor

Free the fid on Tremove the same way as on Tclunk, and keep returning
EOPNOTSUPP.

Fixes: 052a3a7fd90c ("tools/xen-9pfsd: add 9pfs clunk request support")
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested by mounting a share with the Linux 9p client (9p2000.u) and relaying
    its requests to the daemon's io_thread() through a ring in memory. Without
    the patch, cat and mkdir fail with EBADF after a failed rm. With it, they
    work, and rm and rmdir still fail with EOPNOTSUPP. I haven't tested it with a
    real Xen guest.
    
    Listing a directory fails with EIO in this setup, with or without the patch.
    That is a separate problem.

 tools/9pfsd/io.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/tools/9pfsd/io.c b/tools/9pfsd/io.c
index a6487cf9399..bae87394b36 100644
--- a/tools/9pfsd/io.c
+++ b/tools/9pfsd/io.c
@@ -39,6 +39,7 @@
 #define P9_CMD_READ       116
 #define P9_CMD_WRITE      118
 #define P9_CMD_CLUNK      120
+#define P9_CMD_REMOVE     122
 #define P9_CMD_STAT       124
 
 /* P9 protocol open flags. */
@@ -1168,7 +1169,8 @@ static void p9_create(struct ring *ring, struct p9_header *hdr)
     free_fid(device, fidp);
 }
 
-static void p9_clunk(struct ring *ring, struct p9_header *hdr)
+/* Returns true if the fid was freed, otherwise the error has been sent. */
+static bool clunk_fid(struct ring *ring, struct p9_header *hdr)
 {
     device *device = ring->device;
     uint32_t fid;
@@ -1179,14 +1181,14 @@ static void p9_clunk(struct ring *ring, struct p9_header *hdr)
     if ( ret != 1 )
     {
         p9_error(ring, hdr->tag, EINVAL);
-        return;
+        return false;
     }
 
     fidp = get_fid_ref(device, fid);
     if ( !fidp )
     {
         p9_error(ring, hdr->tag, ENOENT);
-        return;
+        return false;
     }
 
     if ( fidp->opened )
@@ -1203,7 +1205,20 @@ static void p9_clunk(struct ring *ring, struct p9_header *hdr)
     free_fid(device, fidp);
     free_fid(device, fidp);
 
-    fill_buffer(ring, hdr->cmd + 1, hdr->tag, "");
+    return true;
+}
+
+static void p9_clunk(struct ring *ring, struct p9_header *hdr)
+{
+    if ( clunk_fid(ring, hdr) )
+        fill_buffer(ring, hdr->cmd + 1, hdr->tag, "");
+}
+
+/* Not supported, but the client expects the fid to be freed even on error. */
+static void p9_remove(struct ring *ring, struct p9_header *hdr)
+{
+    if ( clunk_fid(ring, hdr) )
+        p9_error(ring, hdr->tag, EOPNOTSUPP);
 }
 
 static void fill_p9_stat(device *device, struct p9_stat *p9s, struct stat *st,
@@ -1495,6 +1510,10 @@ void *io_thread(void *arg)
                 p9_clunk(ring, &hdr);
                 break;
 
+            case P9_CMD_REMOVE:
+                p9_remove(ring, &hdr);
+                break;
+
             case P9_CMD_STAT:
                 p9_stat(ring, &hdr);
                 break;
-- 
2.50.1 (Apple Git-155)


