Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6234606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=e7fbPvi5
Received: from list by lists.xenproject.org with outflank-mailman.1509308.1701975 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdZk-0008N6-9U; Wed, 02 Dec 2026 06:12:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509308.1701975; Wed, 02 Dec 2026 06:12:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdZk-0008Mz-5z; Wed, 02 Dec 2026 06:12:20 +0000
Received: by outflank-mailman (input) for mailman id 1509308;
 Wed, 02 Dec 2026 04:42:18 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chenaibing@cmss.chinamobile.com>) id 1xYcAb-0002rs-34
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 04:42:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYcAZ-00EYGS-8d
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 05:42:15 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chenaibing@cmss.chinamobile.com>)
 id 6b0fa180-bab6-0a2a0a5309dd-0a2a450be750-26
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 05:42:09 +0100
Received: from [111.22.67.137] (helo=cmccmta4.chinamobile.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTP (eXpurgate 4.57.1)
 (envelope-from <chenaibing@cmss.chinamobile.com>)
 id 6b0fa19f-b7e8-0a2a450b0019-6f164389f44e-1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 05:42:07 +0100
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
 by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b0fa19d980-2c733;
 Wed, 02 Dec 2026 12:42:05 +0800 (CST)
Received: from FHD-W7400297 (unknown[10.55.1.70])
 by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b0fa19cef7-37ad3;
 Wed, 02 Dec 2026 12:42:05 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=default header.d=cmss.chinamobile.com header.i="@cmss.chinamobile.com" header.h="From:Subject:Message-ID:To:Cc:MIME-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=e7fbPvi5rAI3UB2PfhabjVAC5sECmq+WcIyEwG7L2Zl7vf/w/yIk08/vP2yLxES3pmj6SVpNLvJMR
	 Rqf4XjR9/WnbTi2f/iCCwLwePuurFl7KKb4SSyB0FCLd0VIYfBkVucLRDwL9Q7T52XPKw0gHFKctj8
	 7c4wtkucsFNEGJg0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
X-RM-TRANSID:2ee86b0fa19d980-2c733
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
X-RM-TRANSID:2ee46b0fa19cef7-37ad3
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>
Cc: xen-devel@lists.xenproject.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next] xen-netback: size the queue name for multi-digit ids
Date: Wed,  2 Dec 2026 12:42:03 +0800
Message-ID: <20261202044203.292-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1796186529-A96C29EA-18384DE3/0/0
X-purgate-type: clean
X-purgate-size: 1963
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xenvif_connect() names each queue with

	snprintf(queue->name, sizeof(queue->name), "%s-q%u",
		 be->vif->dev->name, queue->id);

QUEUE_NAME_SIZE is IFNAMSIZ + 5, which has room for a three digit queue
id.  The interface name can be 15 characters and %u can print ten
digits, so the format can produce 28 bytes including the terminator into
a 21 byte buffer.  gcc notices this in a W=1 build, and CONFIG_WERROR
turns it into a build failure:

  drivers/net/xen-netback/xenbus.c:783:65: error: '%u' directive output
    may be truncated writing between 1 and 10 bytes into a region of
    size between 4 and 19 [-Werror=format-truncation=]

The id is bounded by the multi-queue-num-queues value that the guest
requests, which xen-netback validates against the max_queues module
parameter, but gcc analyses the full range of %u.

Size the buffer for what the format allows: IFNAMSIZ + 12 covers the 15
character interface name, "-q", ten digits and the terminator, and
IRQ_NAME_SIZE, which derives from it, still fits the "-tx" and "-rx"
suffixes.

No functional change for the default configuration.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/202606111107.k8nf2OCl-lkp@intel.com/
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 drivers/net/xen-netback/common.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/xen-netback/common.h b/drivers/net/xen-netback/common.h
index 17421da13..b12fbb19a 100644
--- a/drivers/net/xen-netback/common.h
+++ b/drivers/net/xen-netback/common.h
@@ -98,7 +98,7 @@ struct xenvif_rx_meta {
 #define XEN_NETBK_LEGACY_SLOTS_MAX XEN_NETIF_NR_SLOTS_MIN
 
 /* Queue name is interface name with "-qNNN" appended */
-#define QUEUE_NAME_SIZE (IFNAMSIZ + 5)
+#define QUEUE_NAME_SIZE (IFNAMSIZ + 12)
 
 /* IRQ name is queue name with "-tx" or "-rx" appended */
 #define IRQ_NAME_SIZE (QUEUE_NAME_SIZE + 3)



