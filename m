Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8827606A337
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgDkj+Ub
Received: from list by lists.xenproject.org with outflank-mailman.1543433.1718825 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ8p-0003L0-HF; Sun, 20 Dec 2026 23:16:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543433.1718825; Sun, 20 Dec 2026 23:16:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ8p-0003Kr-Ek; Sun, 20 Dec 2026 23:16:35 +0000
Received: by outflank-mailman (input) for mailman id 1543433;
 Sun, 20 Dec 2026 23:16:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQ8p-0003Kf-3B
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:16:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQ8o-00HGAp-Gc
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:16:34 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2860bb-bab6-0a2a0a5309dd-0a2a450a88e2-48
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:16:34 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861d1-f2d2-0a2a450a0019-ac6904feb952-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:16:34 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A726B61147;
 Sun, 20 Dec 2026 23:16:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ACB51F000DA;
 Sun, 20 Dec 2026 23:16:25 +0000 (UTC)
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
	s=k20260515; t=1797808592;
	bh=St5kc+yEDoBpfw8gEFIo1QQQVSsgiHf98sYq/Fqp2fg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HgDkj+UboKaQYa33NYyLIAuMHUEs9LUtj0b2FI9s3oN2PgckBLrGY48a/hRPR6mvj
	 aS53dl8h2jEw5SQL8YJQrW+zJDThjw2tqJwcQMQLJinI7BQd+vh5/aYE7Ry9iliDy3
	 0WSLKjl1V+u1PxGWhkFKVnGqERgr6eySbfdlOak34ej35LJ1V0z3ary7yNXs4ADW3p
	 ht3UQnloC0mAK9sCT1KG6wQXefq0pfIu/f30gDI3cuUo7+NwoX+X5Sg6FkCdLYZ8P6
	 ybbCV9tjbrvJH4HfFGRhrM2jfK+s0FFXjDDF9+letDmRo/gJ0QdOVC32J+ShhT1I+0
	 3dWyxxYPtiyGQ==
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
Subject: [PATCH 01/10] driver core: fix allow_driver_override in the workaround comment
Date: Mon, 21 Dec 2026 00:15:45 +0100
Message-ID: <20261220231616.2142382-2-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1797808594-512C8CFC-9AFC6EA5/0/0
X-purgate-type: clean
X-purgate-size: 1003
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

allow_driver_override_setup() rejects any argument, including "=1".

	[    0.049435] Unknown kernel command line parameters "allow_driver_override=1", will be passed to user space.

Use the bare parameter in the comment in device_match_driver_override()
to match Documentation/admin-guide/kernel-parameters.txt.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/base/bus.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/base/bus.c b/drivers/base/bus.c
index 9f1732cad2df..39de680f729c 100644
--- a/drivers/base/bus.c
+++ b/drivers/base/bus.c
@@ -639,7 +639,7 @@ int device_match_driver_override(struct device *dev,
 				/*
 				 * If you hit this warning and you need to
 				 * quickly workaround this check, boot with
-				 * allow_driver_override=1 on the kernel
+				 * allow_driver_override on the kernel
 				 * commandline. The right fix is to set the
 				 * driver's .support_driver_override property.
 				 */
-- 
2.56.1


