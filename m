Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B7C606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZ06uYRh
Received: from list by lists.xenproject.org with outflank-mailman.1544878.1720065 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxSy-0000Fz-UA; Tue, 22 Dec 2026 10:51:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544878.1720065; Tue, 22 Dec 2026 10:51:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxSy-0000Fq-QS; Tue, 22 Dec 2026 10:51:36 +0000
Received: by outflank-mailman (input) for mailman id 1544878;
 Tue, 22 Dec 2026 08:57:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <mohammed.saad.alquraini@gmail.com>)
 id 1xfvgi-00079A-LU
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 08:57:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfvgi-0037SZ-1y
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 09:57:40 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <mohammed.saad.alquraini@gmail.com>)
 id 6b2a3b74-e002-0a2a0a5209dd-0a2a4506bdf8-36
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:57:40 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <mohammed.saad.alquraini@gmail.com>)
 id 6b2a3b83-195a-0a2a45060019-d1558029b46e-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:57:40 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso4058345e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:57:39 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net
 ([2001:16a4:13:60fb:f46a:92ce:2d9a:7e74])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102b098sm209992535e9.7.2026.12.22.00.57.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 22 Dec 2026 00:57:39 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929859; x=1798534659; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d7vTMXl5+RLH4m3Rxb3PHxnol5HQ/ud0VSGa7ufFkxY=;
        b=GZ06uYRhCOxVfsOL2j/jeixFJP8lM4I84tJz4LLiIDiBFbXHlMsUrqFNPt8kBPsIpU
         3tr0cMr9cwb4b0rkszTNl5GwdrAiwkH+w5O2qvL3sseDRnPoLXxMcdBsQNVeeg9n+jHX
         O5B5DR032UyuYMIeMKkpbem+KD3swt9TuVe0o6k9H+ob3GUf4UhkW9zvvOwSfRvPh0OI
         zDZGlZtqX6x0UaQjogMzmDemln4asvtoYUG1bN5q/BjAIymMhULAbgEuPKvau2S9O8f4
         dGRW23qzf1v2ZXsQlVUtOPKg0wfoejQxqPr9Va18CJwYaTe44uLei+ROhIFzpDZoMhGJ
         p2SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929859; x=1798534659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7vTMXl5+RLH4m3Rxb3PHxnol5HQ/ud0VSGa7ufFkxY=;
        b=dgtaHhRFoln4X1LjxqNM4I3kASUQNdZoMbWvPapnvL1K3lay+BG84UbDZe7nJ639Qv
         CDTjF9bNwssLW9CSIVWQn3SbLe+j92umZxSI2dhY8loAJkvRWdmRv31VJLPDNpwsNrjf
         QINtjLt63YuhuYo8SJuzmSrMXSBdSDk74BBCW7u8pSBZAGilpmhAevUuMfLUvSNCwV/6
         ENF5ZAXlxoykAPL/wTjpSgVHJyaLm64iDmgk6+1EK3IOa3zwl1DwwAGk67BIkGmLN+1S
         cm4iIq9R7TZjPS4EZh/LFKxazFn7hmlTsgSXCia4jKH7CHQUGcYUBh/4xRQEEOo4SEkZ
         bZWQ==
X-Forwarded-Encrypted: i=1; AL+hErGuSIghcuV9OtiFZ0BfZzytRT/DpaKRNkBmIgubddspF9rD5kHbOO9yhbVX1twoHJEjbNdpgpxhGOQ=@lists.xenproject.org
X-Gm-Message-State: AB4q+uG++arV6hW2/CiWvs+UCO+TQm3dmqWOoENgbyViMvH1NTfNUiW3
	QYeOlmlgjPiTPPg0+2j3Zcv8r7AdnXFff6iGzEZkUNIPrHo3v2LfscXS
X-Gm-Gg: AZFdTZfPtDMpTYnL0h2Ne4NcLu2/jYFoDaWHTnPDoiWMlgYivQraEdJ+FAWz4aV0wOJ
	eqfTpfTOYfWdNBBE/cRGseTz/IFTFzzj4mwnVaTkGy6UiH7ffL8cJSnMGiISfAQq99DzZiXHdC6
	EyJcWDZV8vXJPZU4cTEvFLvG5JwjlEZ3ezrFVgXs1Vn7wl+LRqBdQWszLQoKGW0PqpdVAPRD4Y7
	UKOQdHV4u1HeJfYxkcBXTAY1F6KhFm/JajRcW/+ecF8hNpuC3IulbHtavDoIUPRNCYU6vkyhf9C
	X8Dm3G4iZ3lDJekpQhSRxsv7gPw/3mdR7ryBJTpH0zbrigximceqCZ58YWpXmeBIWlxr0jc+CMd
	mFr2Up0xrPxBhWAI1P0nZGHViy1Mg+uNiExIQMw4/Fc2GbGrTaD5CFXRTuJ4+ZqW88Q1DzTKHzF
	SUbcckcsdwB/VYv9B5OCjWNAW0wJ4Zpnvj3bKbZi43gLwOeDcdDe0HOM3YV8n/VcK6HMqR43cHw
	tTHY43d7b5c37OW/V/u3qHgv5j1XaweALv8Bz29hv9BpIcz7ejtFuZtr92VcLM2H7p8p2BthW+o
	GqbA2vigQ/r4hgIUL+CskoSKAxjYShNT9lp/kemDIZnPMUzFKMNZN2UwmEfdwc7iM706GjEWXHe
	SiHSoTFSaKGzmMLuX3HedI+M2UW0nZvowiw==
X-Received: by 2002:a05:600c:4684:b0:4bd:9135:5a95 with SMTP id 5b1f17b1804b1-4bdcf85c88dmr26399275e9.2.1797929859415;
        Tue, 22 Dec 2026 00:57:39 -0800 (PST)
From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	v9fs@lists.linux.dev,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>,
	stable@kernel.org
Subject: [PATCH 2/2] 9p/xen: don't read the grant references back from the shared page
Date: Tue, 22 Dec 2026 11:57:13 +0300
Message-ID: <20261222085713.34698-2-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
References: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797929860-1F4C977B-2CB22617/0/0
X-purgate-type: clean
X-purgate-size: 2899
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xen_9pfs_front_alloc_dataring() publishes the grant reference of each
data page to the backend in the shared intf page, and the frontend
reads them back from there: xen_9pfs_front_free() and the error path of
xen_9pfs_front_alloc_dataring() pass intf->ref[] to
gnttab_end_foreign_access(). The intf page is granted to the backend
with write access, so a malicious or buggy backend can replace the
references.

The frontend then ends grants that it does not own, which can revoke
access given elsewhere in the guest and put a reference on the grant
table free list twice. gnttab_end_foreign_access() does not check the
reference against the size of the grant table, so an out-of-range
value can make it read and write out of bounds. The data page grants
whose references were replaced are never ended, but free_pages_exact()
still frees the pages, so the backend keeps access to them after they
are returned to the page allocator.

Keep a private copy of the references in struct xen_9pfs_dataring and
use it to end the grants and to reset the entries afterwards.
xen_9pfs_front_init() caps the order at XEN_9PFS_RING_ORDER, so a
fixed-size array is enough.

Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
Cc: stable@kernel.org
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
---
 net/9p/trans_xen.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 9c02aab53584..91fc90355c6f 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -48,6 +48,8 @@ struct xen_9pfs_dataring {
 	struct xen_9pfs_data data;
 	wait_queue_head_t wq;
 	struct work_struct work;
+	/* intf->ref[] is backend-writable */
+	grant_ref_t refs[1 << XEN_9PFS_RING_ORDER];
 };
 
 /* One per 9pfs share */
@@ -304,9 +306,9 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 			for (j = 0; j < (1 << ring->ring_order); j++) {
 				grant_ref_t ref;
 
-				ref = ring->intf->ref[j];
+				ref = ring->refs[j];
 				gnttab_end_foreign_access(ref, NULL);
-				ring->intf->ref[j] = INVALID_GRANT_REF;
+				ring->refs[j] = INVALID_GRANT_REF;
 			}
 			free_pages_exact(ring->data.in,
 					 1UL << (ring->ring_order +
@@ -380,6 +382,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 		if (ret < 0)
 			goto out;
 		ring->intf->ref[i] = ret;
+		ring->refs[i] = ret;
 	}
 	ring->intf->ring_order = order;
 	ring->ring_order = order;
@@ -400,7 +403,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 out:
 	if (bytes) {
 		for (i--; i >= 0; i--)
-			gnttab_end_foreign_access(ring->intf->ref[i], NULL);
+			gnttab_end_foreign_access(ring->refs[i], NULL);
 		free_pages_exact(bytes, 1UL << (order + XEN_PAGE_SHIFT));
 		ring->data.in = NULL;
 		ring->data.out = NULL;
-- 
2.50.1 (Apple Git-155)


