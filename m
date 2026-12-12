Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E244606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcR9Qm1i
Received: from list by lists.xenproject.org with outflank-mailman.1526757.1711769 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPVn-0007gu-Ro; Sat, 12 Dec 2026 15:59:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526757.1711769; Sat, 12 Dec 2026 15:59:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPVn-0007gn-PF; Sat, 12 Dec 2026 15:59:51 +0000
Received: by outflank-mailman (input) for mailman id 1526757;
 Sat, 12 Dec 2026 15:59:50 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oss.patchbox@gmail.com>) id 1xcPVm-0007gh-JU
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 15:59:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPVm-00C4jH-0Q
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:59:50 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b1d6f16-e002-0a2a0a5209dd-0a2a4502db38-26
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 16:59:49 +0100
Received: from [209.85.161.52] (helo=mail-oo1-f52.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b1d6f74-4900-0a2a45020019-d155a134b449-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 16:59:49 +0100
Received: by mail-oo1-f52.google.com with SMTP id
 006d021491bc7-70b875f6f13so2257769eaf.0
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 07:59:49 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4ff50423ce4sm644951fac.0.2026.12.12.07.59.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:59:47 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091188; x=1797695988; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cBsZ5FGyL2TNPgtVirhKVeKB25qF4T28F24Bnhbiyno=;
        b=gcR9Qm1ix61hMeOCW1RDwOQYICrgew++7ObVRXgcdjJ/HQdkIl9TDPNAnlYDyZrxGj
         eTnk9rOkSFpEpEuEiXK+fvRjmORkgDQtzwuNuJs3KJ34LQeHESjMzMv2uP25MRoUJqLS
         nkHr6tL7VDlJpKCkhyDFSJ6b8SwXkQ3nbRKaK76001UCP2MaJ3BtkH375lbznra1sJ0Y
         otCp0FYjwE3i17upSWck3f4Cn0p6MwbqD7xo7TnVgMQtCevcxZbldBJNqRbXsm8w78PL
         VcslRk6+61GneOJgb3R7QNRDjbjLayQ9VKHztjHB1ccEq2ufs/cU625Xl6T/6iOaXyNJ
         KU1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091188; x=1797695988;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBsZ5FGyL2TNPgtVirhKVeKB25qF4T28F24Bnhbiyno=;
        b=oACr47lh5Iqpp/VGusb9uKEMHrgw1hQoB28PFe9xJiKwpU4IOpPmXrdIEpORXRfVxF
         8CmT+wGp0Vae1kdri1mdrnOd+OXkgY1UVhE4wX8Ga/sFhyGKUJ/JsuG535uASMnsmDss
         M5WnbNFc6nh8Qc8zzfGpR6/iuItB5pxsRBVu+2QmktwuPvaCPE0f9l3t1XwhSv/ZUTiO
         ACZ0GMho86uLx3fMyaTX5nMklMrtWQBR0LV6mFVGmUJj1Ffdx5HFB/a+/hEbujyQlO9T
         hyV7oVq6Z53IZfk0ih3WNzq6t5ZORgv7vNlBVF35dkyn//daOz7wljzH5e6lXb/TujFn
         SZbw==
X-Forwarded-Encrypted: i=1; AL+hErH5dzl2DC7vemG4QYUvKNvcoADR4djdxv87BhqKBptLAn3qZ8Ah9n4En+Mn3g24oWaxdqIZ+UmbWBU=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9EwGgsVgPRGCV611s+ZWrQ8cYIcf6PsjTv/wJrVkIHvbjzxktS
	kfbwwb3i3/TyIVd4LI8HyuAbMi4C4RBdmB1tL0Hh8cDp2ng8JCtgpdWS
X-Gm-Gg: AZFdTZcxA/sUxaW6m/6wilAc+poGNwwkFYUvkcIQO5RntYYADMA7CXFDHBt47JOt+EM
	A4+omtb40uWXDcqit3ngWHblcvocpT0Gt2D0iOFABzJr9utn51GpF+Q6safZXshRnp9XccgR3iV
	gdSmMw1IAQMyLQxohEusUYATIEpQn3czCUp0t92SthLEIje7wR8/5Ip4rIeYx2cI5y3dbx32v3y
	/N/km/F7tmiI2YBj6wd1JAK9XPQKKTTUt2skUryAYg6C5/wwHuov7MIFtLtgJPyOh9W4nwG8bcU
	HeYQPCYu/7eowk1h9JwrC9JOvzCyHTesZ3/2IsgB9Pw58I6NRBSt7jl1YUnU3K9wWT9AHm+yVWc
	keXwH57ujPhTL+fx1eBUcSkUfx5edeBpf9+vDNJibfxA9Bysa7fHe+kSG+teyoiOWIS4i6r+LJt
	I1b4EkyuLDk0lKDdP9VJZIX0KYCRJxe4a3mhqLFZZEKCfWeQT0658pn8khQd9i/AtJmNlTtM/vy
	xq5kW8P76CI7+PMqmCbtKLxjyhdqeHrccygmRgqCVxZhDluBKcooWi449zxaxyPhXDdiDn2RGSW
	W/o6ZiKsneWfo//GTlW/AhhZXmPo+NIlLEt6o/09j+LTSxvRaIQ7Kwe9clZkQ6wfLD2PfyLfss1
	07k+GOwce4U8l3M4Ys9VGm/ugVc+2/4s/HFkYUa6rYkh8K2o3sCKkMF92n9FNNRO4P5Y=
X-Received: by 2002:a05:6820:2016:b0:716:c04a:4771 with SMTP id 006d021491bc7-71c5fb9c06cmr1876233eaf.24.1797091188016;
        Sat, 12 Dec 2026 07:59:48 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/pvcalls: don't trust data grant refs and ring order from the backend
Date: Sat, 12 Dec 2026 15:59:37 +0000
Message-ID: <20261212155943.905304-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797091189-32F916C6-FA131D5B/0/0
X-purgate-type: clean
X-purgate-size: 3576
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The data interface page of an active socket is granted to the backend
writable, and the frontend keeps the data grant refs and the ring order
only in that page. On release and remove it reads them back to end the
data grants and to free the data ring. A malicious backend can rewrite
them, so the frontend ends other grants, frees the still-granted data
pages for reuse, or frees a wrongly sized range. Keep a private copy of
the data grant refs, and free the ring with the order the frontend
allocated it with.

Fixes: 235a71c53903 ("xen/pvcalls: implement release command")
Fixes: 9f51c05dc41a ("pvcalls-front: Avoid get_free_pages(GFP_KERNEL) under spinlock")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write this patch and run this reproduction test.

Tested on xen/tip for-linus-7.4a 2b66f2cc7532, as an HVM guest under
QEMU's KVM Xen emulation. A local, test-only pvcalls backend rewrote the
data interface page before answering RELEASE, and a test module opened,
connected and released one socket (nothing in the tree calls this API).
Without this patch, with ref[] rewritten, all 16 data grants could still
be mapped after the release, and page_poison=1 caught the backend's
writes to the freed pages (3/3). With ring_order + 1 and DEBUG_VM (4/4):

  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:1990!
  free_pages_exact+0xd8/0x150
  pvcalls_front_destroy_active+0x229/0x300

With it, no grant could be mapped and nothing was reported (3/3 each).
As with d33846c8dcc0, this only matters if the backend is not trusted.

 drivers/xen/pvcalls-front.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/xen/pvcalls-front.c b/drivers/xen/pvcalls-front.c
index 3e7aa807c317..f9ca96a1c107 100644
--- a/drivers/xen/pvcalls-front.c
+++ b/drivers/xen/pvcalls-front.c
@@ -63,6 +63,8 @@ struct sock_mapping {
 		struct {
 			int irq;
 			grant_ref_t ref;
+			/* The backend can write ring->ref[], so keep a copy */
+			grant_ref_t data_refs[1 << PVCALLS_RING_ORDER];
 			struct pvcalls_data_intf *ring;
 			struct pvcalls_data data;
 			struct mutex in_mutex;
@@ -277,7 +279,7 @@ static void pvcalls_front_destroy_active(struct pvcalls_bedata *bedata,
 	}
 
 	for (i = 0; i < (1 << PVCALLS_RING_ORDER); i++)
-		gnttab_end_foreign_access(map->active.ring->ref[i], NULL);
+		gnttab_end_foreign_access(map->active.data_refs[i], NULL);
 	gnttab_end_foreign_access(map->active.ref, NULL);
 	free_active_ring(map);
 }
@@ -387,7 +389,7 @@ static void free_active_ring(struct sock_mapping *map)
 		return;
 
 	free_pages_exact(map->active.data.in,
-			 PAGE_SIZE << map->active.ring->ring_order);
+			 PAGE_SIZE << PVCALLS_RING_ORDER);
 	free_page((unsigned long)map->active.ring);
 }
 
@@ -426,10 +428,12 @@ static int create_active(struct sock_mapping *map, evtchn_port_t *evtchn)
 	init_waitqueue_head(&map->active.inflight_conn_req);
 
 	bytes = map->active.data.in;
-	for (i = 0; i < (1 << PVCALLS_RING_ORDER); i++)
-		map->active.ring->ref[i] = gnttab_grant_foreign_access(
+	for (i = 0; i < (1 << PVCALLS_RING_ORDER); i++) {
+		map->active.data_refs[i] = gnttab_grant_foreign_access(
 			pvcalls_front_dev->otherend_id,
 			pfn_to_gfn(virt_to_pfn(bytes) + i), 0);
+		map->active.ring->ref[i] = map->active.data_refs[i];
+	}
 
 	map->active.ref = gnttab_grant_foreign_access(
 		pvcalls_front_dev->otherend_id,

base-commit: 2b66f2cc753243a6adb3e9a5c038b0fc59ba7ec9
-- 
2.56.1


