Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E6E606A33E
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFcigPTs
Received: from list by lists.xenproject.org with outflank-mailman.1543454.1718870 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9Q-0005J7-MY; Sun, 20 Dec 2026 23:17:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543454.1718870; Sun, 20 Dec 2026 23:17:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9Q-0005Iw-Ia; Sun, 20 Dec 2026 23:17:12 +0000
Received: by outflank-mailman (input) for mailman id 1543454;
 Sun, 20 Dec 2026 23:17:10 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQ9O-0005Gp-Fz
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:17:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQ9N-003SlB-TP
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:17:09 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b28618a-2eae-0a2a0a5409dd-0a2a4501e46e-38
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:09 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861f4-5bcc-0a2a45010019-ac6904fe9e18-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:09 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 92F726135F;
 Sun, 20 Dec 2026 23:17:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8019B1F000D9;
 Sun, 20 Dec 2026 23:17:01 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="From:To:Cc:Subject:Date:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808628;
	bh=zknUmw1lf4YoXko5/xrP+/k5m14XmhbL4pdRkF+OA+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GFcigPTs1rTc0oeqqaGPC1jud7oiVsHFub3LeSxLlOXduCihvJSxiV6FFhvMO2432
	 G6wtspDrbr6koKkqc79vcGcBYrN7mFvDsuqUK9/oVASWAw1tPGZz0VPy3mmUHWlniH
	 z64xg37Vx+3LqR0mRTkZnC744Rny1yxuGqdE8PcylflzqCl7s31V/sYP81DfAux2IN
	 o8tTC6YXjl6TyhJxiAA/vyfwffg7kuiTo/BDGZiVPpkkYbYXXMV/OIC3thEwTx5A4B
	 /TRD7Ll/FCJ5l2+8M3DMyikYwL5C5nOpIbamNlIQNw04xfazEk13ccUD9qQqgZWrFJ
	 1TKHJOOQAHdcw==
From: Danilo Krummrich <dakr@kernel.org>
To: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	broonie@kernel.org,
	geert+renesas@glider.be,
	linusw@kernel.org,
	brgl@kernel.org,
	vishal.l.verma@intel.com,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	iweiny@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com,
	jgross@suse.com,
	sstabellini@kernel.org,
	oleksandr_tyshchenko@epam.com,
	baohua@kernel.org,
	xiaqinxin@huawei.com,
	m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	u.kleine-koenig@baylibre.com
Cc: driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	nvdimm@lists.linux.dev,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:50 +0100
Message-ID: <20261220231616.2142382-7-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1797808629-4E9475FD-CF46A79E/0/0
X-purgate-type: clean
X-purgate-size: 1634
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 539fec78edb4 ("vdpa: add driver_override support") added
driver_override so userspace can choose which vDPA driver binds to a
device. Without an override, vdpa_dev_match() matches all vDPA drivers
and the first one to probe successfully binds.

Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
rejects matches via driver_override for both drivers by default.

Set .support_driver_override for both drivers to restore explicit driver
selection.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/vhost/vdpa.c         | 1 +
 drivers/virtio/virtio_vdpa.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index c912ac40ca37..44efe17b297e 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
 static struct vdpa_driver vhost_vdpa_driver = {
 	.driver = {
 		.name	= "vhost_vdpa",
+		.support_driver_override = true,
 	},
 	.probe	= vhost_vdpa_probe,
 	.remove	= vhost_vdpa_remove,
diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
index f9559b6b2e0b..47b745ff2a49 100644
--- a/drivers/virtio/virtio_vdpa.c
+++ b/drivers/virtio/virtio_vdpa.c
@@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
 static struct vdpa_driver virtio_vdpa_driver = {
 	.driver = {
 		.name	= "virtio_vdpa",
+		.support_driver_override = true,
 	},
 	.probe	= virtio_vdpa_probe,
 	.remove = virtio_vdpa_remove,
-- 
2.56.1


