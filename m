Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265EC606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=mVLlMxsq
Received: from list by lists.xenproject.org with outflank-mailman.1552875.1724377 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj0FX-0004u2-V6; Wed, 30 Dec 2026 20:26:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552875.1724377; Wed, 30 Dec 2026 20:26:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj0FX-0004tv-Rv; Wed, 30 Dec 2026 20:26:19 +0000
Received: by outflank-mailman (input) for mailman id 1552875;
 Wed, 30 Dec 2026 20:26:18 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xj0FW-0004tp-RP
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:26:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj0FV-000QFw-PX
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 21:26:17 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b35689b-8faa-0a2a0a5109dd-0a2a4502b1d6-48
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:26:17 +0100
Received: from [209.85.160.174] (helo=mail-qt1-f174.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b3568e8-4900-0a2a45020019-d155a0aed96e-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:26:17 +0100
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-55eafee7931so107344811cf.3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 12:26:17 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef4244asm290157606d6.41.2026.12.30.12.26.14
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 12:26:15 -0800 (PST)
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
        d=edera.dev; s=google; t=1798662376; x=1799267176; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
        b=mVLlMxsqB/1qyp51iJaliSREZewz98HhB8FPNjOpxZQf4y8X0tAKq7KrQteUXsouCD
         guu0+fT+9RoTvBvBr1BZGvUCvA9qx+Amj0IhkHbZIaQS5cpJUok2XlWTsnCOJ2uYvLit
         TL7fW2w2/P9lD35iIUmf/LKd3cCqkE0ch6O+hHorgvpBxkSWqX0A4y0LJKvCbjZk24SW
         Yrtg1KfUT0alaFK9HL0y7BpAqOMD7/9goedn2A5tZb9zZkL0Ac2UJtLXyqkb5emFULAq
         orge+Oxz8l70u9rFhwC22iCAp3gZcQGxQ9o7vVU4NKq5j2Jn8z2vLdj8+xIVgevF9Uvg
         tzrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662376; x=1799267176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
        b=gl9l7mQZx6uyQDEgnsHMMMffP70zfFMMWWi0Uh2Ht4pAUfRO0ILK3cjF7iFnuOwi0b
         N4kqyfERjXrVVznce3E/N0Mtnmrip6cn5tXGj173Di5PLlxqtW89bP6u4VkVKDG4BjDc
         TZS4zCxFslu0VywKpJi+ElVuoAPR/yODhv/lFdhq3o4L7/bMn2aiYfEy3r6rQ+0X0dQe
         f00I7FLk+8vAJPcfWOk5BMMIT1CzmVzTsH8VfrXDzwHo7Xgt7Bwhsnkh9ey1yuNrnAo/
         UhA2UvhX0A0l11DsurLouPgsN035zFRhEiD31Y8RMq1grEc6fDYeCyZtDGfFyDDCJRGZ
         thvQ==
X-Forwarded-Encrypted: i=1; AL+hErFOm3y81EE9zFLTcrAcKmxqqAOS52030XVDW41MoNCs3FHVuION3+QkvixlhEPH3KF5kUaOOkVGfYM=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGNOUzZCFMsg2ZQT2sHPTmuhsxRDQBjk/FfYfC03OJ1TlmPudeW
	ILef9C80+w6bKR8bJBcNCaPUCmYKNkPKp+aJSnAW9CL218SuydUNFolQl+ou8ZMG4dg=
X-Gm-Gg: AZFdTZehbvBdz9h6f5oJHXQUxoeOLJziHKARyzZ6hu0ap/p0NhxWFB56MuA7chcYI+m
	RwooTC0g6klVvHkZEo0nJ1sFnyRL+uQTT4oprc8SzLwDQYSCx0xZZ/z6k9gYUjc1tL5pRj0Grrn
	WA9RfQYcYGCrZqZMFS67U1UcwPy33RO0ZCRu03GsF00UQgFeenOEjk/JYV0YGiw0oSOIqsD3JoA
	FlTD4c4IgPE8DzH8Fm2pI1twvlik18fYuzVAUTxo2NvgSHZCw/Qf/667IQTTBl0d9xL5UEbdYXU
	iUnY8I6EO0b/CtP2UjlM4kwY5w+YqH8dzB52vit7S2xeXbifaO7OYxF332PsKJ9NhbFNs1IwdRi
	Kgs9XbBhVxDgztW3R/Npmc2WEXjplwPb8rm7tKQHnBWVVlbSU0Ivm3w/Q9wgIM2o9MV7NXkdYeh
	kNl/g/gK//gf6qmE0PAzNT2HzWCltJozk1eECt2v92+O+rBhDobfEtqygiyggZdNfqPxxLR+Mp8
	4U0Kz1wjdfn4hNjQDNdD5RkK87yXnriqO4FA5Om3q316nf3RFvrGziibRc2caCzWE+f6EdJVDk4
	fPDXfb4kJZgoyTErbPyKBHrXlF0PoLpJvHkuL+ZDtFuJkjWnvn5ziaTkk5+Ceu0dBs7qXokC00g
	lOrr5buJekCv2
X-Received: by 2002:a05:622a:13c9:b0:562:54bc:3a71 with SMTP id d75a77b69052e-56254bc3ec7mr45849161cf.44.1798662375660;
        Wed, 30 Dec 2026 12:26:15 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	v9fs@lists.linux.dev,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] 9p/xen: grant each ring page by its own frame
Date: Wed, 30 Dec 2026 15:23:54 -0500
Message-ID: <20261230202354.48797-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1798662377-3218A6C6-E9E4F7BA/0/0
X-purgate-type: clean
X-purgate-size: 1977
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xen_9pfs_front_alloc_dataring() looks up the frame of the first data page
and grants the frames that follow it for the other pages. The pages come
from alloc_pages_exact(), so they are contiguous in the guest's physical
address space, but in a PV guest the machine frames behind them can be
anywhere. The backend then maps the wrong frames, or fails to map them.

A PV guest can get into this state by ballooning down and up again. With
xen-9pfsd as the backend, mounting a share then hangs, and the daemon
logs:

  xen-9pfsd: 1.0 specified illegal request length 0

Look up the frame of each page instead. This doesn't change anything for
guests other than PV, where the frames are always contiguous.

This patch and its changelog were prepared and tested with Claude Code.

Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 with a PV domU under Edera's Xen 4.22 tree (in
    QEMU) and xen-9pfsd in dom0. After ballooning the domU from 512 MiB to
    160 MiB and back, the mount hangs without this patch. With it, the mount
    works and a 3 MB file reads back correctly. A domU that was not
    ballooned works with and without the patch. Only compiled on Arm.

 net/9p/trans_xen.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 690d94123..4dfb60401 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -374,7 +374,8 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 	}
 	for (; i < (1 << order); i++) {
 		ret = gnttab_grant_foreign_access(
-				dev->otherend_id, virt_to_gfn(bytes) + i, 0);
+				dev->otherend_id,
+				virt_to_gfn(bytes + i * XEN_PAGE_SIZE), 0);
 		if (ret < 0)
 			goto out;
 		ring->intf->ref[i] = ret;

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)


