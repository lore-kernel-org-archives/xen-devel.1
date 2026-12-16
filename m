Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5721C606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYEBQmHF
Received: from list by lists.xenproject.org with outflank-mailman.1535228.1716233 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdw5Y-0007Zi-UZ; Wed, 16 Dec 2026 20:59:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535228.1716233; Wed, 16 Dec 2026 20:59:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdw5Y-0007Zb-Qz; Wed, 16 Dec 2026 20:59:04 +0000
Received: by outflank-mailman (input) for mailman id 1535228;
 Wed, 16 Dec 2026 20:59:03 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xdw5X-0007Xg-7m
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 20:59:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdw5W-00BSwI-Kn
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 21:59:02 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b22fb8e-e002-0a2a0a5209dd-0a2a4507db4e-8
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 21:59:02 +0100
Received: from [209.85.218.43] (helo=mail-ej1-f43.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b22fb96-b4ea-0a2a45070019-d155da2be935-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 21:59:02 +0100
Received: by mail-ej1-f43.google.com with SMTP id
 a640c23a62f3a-c55e81a5ecbso15641666b.3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 12:59:02 -0800 (PST)
Received: from bala-Latitude-5580.. ([102.245.6.109])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1a2csm109902966b.36.2026.12.16.12.58.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:59:01 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797454742; x=1798059542; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9wcvErBWi/42Qy3qp28a+UZlRvbWZOf2Fxag86zlog0=;
        b=NYEBQmHFMYw9Ca4KOeqlE33FhresgWut3m47X7dklbFDVROB7FbK8nDI3yCYH3W3RZ
         XTkLLNXeJPWiGmbINoWW+VbM+3+KiSWpi9TUI2eOw25FEi1Zljk4p+XnZIpxDurKcYbD
         6yhbxc4SJthi45fyTPS+XSOz86DGlt0X1qNAp7pIt1X3/4PWIqnM5e20jRzlf+sx//wf
         toToKSH4oa7fA2P8hb0ylhg87oo9qiBWF5Zz6PzLqEB3kalGrx0qDl5erjsDzKIbVTZP
         5rYtAj6zWwkNF7gCa8Wj5v+icjyCIN12F7ppCCPP+7qRT9wN02grGVbQr3Mg4iXuWTRs
         vQ0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454742; x=1798059542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9wcvErBWi/42Qy3qp28a+UZlRvbWZOf2Fxag86zlog0=;
        b=lnR035nBqr2R5DW+E3He1+2pDbMCL/Z2BroRy7hokgIjggjef+f1ClYhjQv8+3z6rj
         sGA8ld9VipoRZ4nv/h30gA6jreWAI3wIhTcvTnFLKOTHmqmOu+odWoEzy0RgKMd+38wq
         9gt71FSLfSUV7WRXZcqvkYz/8/fIHVKaOGTvhIohM0c2pzo3oQieUYuN2jhSLHKYaRxW
         KYJhA5YRXfzcEpyCkgoa2N1p1Dra/AGNq8hpK4C3YM5PqqSkwpo0JP7wbcyiokt1PN2A
         xVOV52g4nK+E+oZkP0nxnzZ8YL8UzmrIJdCz+0Is4cZe0+bVZgIS1tPNYCX6my6E5qsF
         azuw==
X-Gm-Message-State: AB4q+uG/eRVXYzm2hZynJHqOck7vmfv4E9bxZvrxHsfvju8IlIce/cHA
	cwevPF+xuL71wJTJuXVE5NANE9tv3FoPzmVnlUzmws8ERv8tXp5cBuZct9r7rQ==
X-Gm-Gg: AZFdTZfLvxgl8B2ugVsIqfjzRSHCRefTEUT+ecgP1cAXQdmh5JQEN45df3gV2Og6+U8
	TsjaUA+/+VQ+DTK9R1cQ11NW/U7A/OuwdP+Z2e0iDezQo0wtn/YQyzrBMQV2jCE3Ill40AABzZU
	1xwbgIkU8GkvFaa/5QpbaghkiTfjAXBLN0wWkzaTM6fg9cx92NFTKMSKOBDZR3+Dd63HvmIOFeI
	Mu7Mm+O4IvVox3bYyw3lmTILl9IOp7tNRtr9MwpmOQCHYeqEC5iCWqOJo3b5upY10hl2lCvLW/X
	r//cbaIYraDIdTCMhMhT7qNIZbXYnyxpbqKNR65KaRP+VloQ8zXAzmxzDb8UjSeMe1mRdXLIKLB
	Z8+zQh3dBf167l7iJs9/lHmX8WZ3b2SqYF5W6AhLfwpJqYxaDBrEMsCGXdcJtMZmI8pIZ7kGL+z
	H+pgwHokICRiDy/kWcuyrPUiFskIfeR90cVxilNowYC1qH371t0olC3Bv2pvdXznmGqbkyN0G2l
	C42FOuvuxHWJwQ9wi+R03uEi7XIsyzKeumkczfh8EH6aDhBj+QqUiNtf3gMIF35bJhzX5oBF4ZJ
	U1qeIkqlDAoaS7naLaK5Bk51bPkWhV/nuAmvrTfTHxQg2TWVpBm4qlpLzoncPNL6m8RMFAvmv2G
	tp5vtxg==
X-Received: by 2002:a17:907:d16:b0:c52:5e86:a973 with SMTP id a640c23a62f3a-c5675031fb8mr305733066b.16.1797454741768;
        Wed, 16 Dec 2026 12:59:01 -0800 (PST)
From: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>,
	Juergen Gross <jgross@suse.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH 2/2] tools/9pfsd: support syncing a file via wstat request
Date: Wed, 16 Dec 2026 21:58:06 +0100
Message-Id: <20261216205806.214280-3-balaandeguefrancoislionnel@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20261216205806.214280-1-balaandeguefrancoislionnel@gmail.com>
References: <20261216205806.214280-1-balaandeguefrancoislionnel@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1797454742-352CCAE4-83F4F944/0/0
X-purgate-type: clean
X-purgate-size: 4062
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A 9pfs wstat request with all fields set to "don't touch" values doesn't
modify the file. According to the protocol, the server may interpret it
as a request to commit the file to stable storage before replying.

Unikraft uses this for fsync() with the 9P2000.u protocol, and it syncs
a file each time it is closed. As xen-9pfsd doesn't support wstat, all
those requests fail with EOPNOTSUPP.

Add support for this special case. If the fid isn't open, open the file
just for syncing it, as replying with success without having done so
would break the guarantee given to the client.

Requests to modify any field are still rejected with EOPNOTSUPP.

Signed-off-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
---
 tools/9pfsd/io.c | 78 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/tools/9pfsd/io.c b/tools/9pfsd/io.c
index ac320e0498c0..9e863c60f879 100644
--- a/tools/9pfsd/io.c
+++ b/tools/9pfsd/io.c
@@ -40,6 +40,7 @@
 #define P9_CMD_WRITE      118
 #define P9_CMD_CLUNK      120
 #define P9_CMD_STAT       124
+#define P9_CMD_WSTAT      126
 
 /* P9 protocol open flags. */
 #define P9_OREAD            0   /* read */
@@ -1280,6 +1281,79 @@ static void p9_stat(struct ring *ring, struct p9_header *hdr)
     free_fid(device, fidp);
 }
 
+static void p9_wstat(struct ring *ring, struct p9_header *hdr)
+{
+    device *device = ring->device;
+    struct p9_fid *fidp;
+    struct p9_qid qid;
+    uint16_t n, size, type;
+    uint32_t fid, dev, mode, atime, mtime, n_uid, n_gid, n_muid;
+    uint64_t length;
+    unsigned int name, uid, gid, muid, extension;
+    int ret, fd, err;
+
+    ret = fill_data(ring, "UuuuUbULUUULSSSSSUUU", &fid, &n, &size, &type,
+                    &dev, &qid.type, &qid.version, &qid.path,
+                    &mode, &atime, &mtime, &length,
+                    &name, &uid, &gid, &muid, &extension,
+                    &n_uid, &n_gid, &n_muid);
+    if ( ret != 20 )
+    {
+        p9_error(ring, hdr->tag, EINVAL);
+        return;
+    }
+
+    fidp = get_fid_ref(device, fid);
+    if ( !fidp )
+    {
+        p9_error(ring, hdr->tag, ENOENT);
+        return;
+    }
+
+    /* Only a sync request (no field to be changed) is supported. */
+    if ( type != UINT16_MAX || dev != UINT32_MAX ||
+         qid.type != UINT8_MAX || qid.version != UINT32_MAX ||
+         qid.path != UINT64_MAX || mode != UINT32_MAX ||
+         atime != UINT32_MAX || mtime != UINT32_MAX ||
+         length != UINT64_MAX || ring->str[name] != '\0' ||
+         ring->str[uid] != '\0' || ring->str[gid] != '\0' ||
+         ring->str[muid] != '\0' || ring->str[extension] != '\0' ||
+         n_uid != UINT32_MAX || n_gid != UINT32_MAX ||
+         n_muid != UINT32_MAX )
+    {
+        p9_error(ring, hdr->tag, EOPNOTSUPP);
+        goto out;
+    }
+
+    if ( fidp->opened )
+        ret = fsync(fidp->fd);
+    else
+    {
+        fd = openat(device->root_fd, fidp->path,
+                    O_RDONLY | O_NOFOLLOW | O_NONBLOCK);
+        if ( fd < 0 )
+        {
+            p9_error(ring, hdr->tag, errno);
+            goto out;
+        }
+        ret = fsync(fd);
+        err = errno;
+        close(fd);
+        errno = err;
+    }
+
+    if ( ret < 0 )
+    {
+        p9_error(ring, hdr->tag, errno);
+        goto out;
+    }
+
+    fill_buffer(ring, hdr->cmd + 1, hdr->tag, "");
+
+ out:
+    free_fid(device, fidp);
+}
+
 static void p9_read(struct ring *ring, struct p9_header *hdr)
 {
     device *device = ring->device;
@@ -1508,6 +1582,10 @@ void *io_thread(void *arg)
                 p9_stat(ring, &hdr);
                 break;
 
+            case P9_CMD_WSTAT:
+                p9_wstat(ring, &hdr);
+                break;
+
             default:
                 syslog(LOG_DEBUG, "%u.%u sent unhandled command %u\n",
                        ring->device->domid, ring->device->devid, hdr.cmd);
-- 
2.39.2


