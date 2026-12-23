Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBCD606A333
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OHQeCVSK
Received: from list by lists.xenproject.org with outflank-mailman.1546022.1721117 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgCWK-0008WT-Gl; Wed, 23 Dec 2026 02:56:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546022.1721117; Wed, 23 Dec 2026 02:56:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgCWK-0008WL-Dn; Wed, 23 Dec 2026 02:56:04 +0000
Received: by outflank-mailman (input) for mailman id 1546022;
 Wed, 23 Dec 2026 02:56:02 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <2024302183046@whu.edu.cn>) id 1xgCWF-0008WE-4d
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:56:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgCWC-00Elzy-OP
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:55:58 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <2024302183046@whu.edu.cn>)
 id 6b2b3824-8faa-0a2a0a5109dd-0a2a4505a30e-8
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:55:54 +0100
Received: from [207.46.229.174] (helo=azure-sdnproxy.icoremail.net)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTP (eXpurgate 4.57.1)
 (envelope-from <2024302183046@whu.edu.cn>)
 id 6b2b3837-4cb1-0a2a45050019-cf2ee5aed9cc-1
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:55:52 +0100
Received: from whu.edu.cn (unknown [10.1.14.8])
 by app1 (Coremail) with UTF8SMTP id Bg4BCgC3Zh40OCtrVtTBAA--.49593S2;
 Wed, 23 Dec 2026 10:55:48 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.95])
 by mtasvr (Coremail) with SMTP id _____wB3f18yOCtrTcIfAQ--.3910S2;
 Wed, 23 Dec 2026 10:55:47 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=dkim header.d=whu.edu.cn header.i="@whu.edu.cn" header.h="Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:MIME-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=HtkzNRT+uSmGhS5hNd03n
	q5auH2trle9IZaHOJbcU9s=; b=OHQeCVSKj2CMN1QSFSOJwL8rOveqhNWLq6HSp
	AFpYfIK6/1rgHdnpQh/LPS/6Zuu1w+AF/YBZ8pI4T9xW3b2mVmexAmF8amM/rbS2
	ie9qbBUiPdZw7+MVPWjEMRetLQRnExYcpiobm/75Vk2q7SY3zemHlWD1WtLeDzkt
	GIiz/A=
From: Keqin Zhang <2024302183046@whu.edu.cn>
To:
 Stefano Stabellini <sstabellini@kernel.org>, Juergen Gross <jgross@suse.com>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] xen/pvcalls: avoid holding socket_lock across passive socket teardown
Date: Wed, 23 Dec 2026 10:55:41 +0800
Message-ID: <179799454115.30141.12757142602307221546@whu.edu.cn>
In-Reply-To: <2a985161-27c3-0a71-7baf-a304cfe6f596@kernel.org>
References: <179792717634.243262.9598188321358830915@whu.edu.cn>
 <2a985161-27c3-0a71-7baf-a304cfe6f596@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgC3Zh40OCtrVtTBAA--.49593S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGF43Wr4UJFyxtF45Kr4xXrb_yoWrGFW3pF
	WfCF45tr4kArnavFsrAanrWFWFvw13t343G347G3sIyr4DKr48K3yjy3W0vryjyFWkXw47
	Jan8Kryakr4qya7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcIj6xkF7I0En7xvr7
	AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAI
	w28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr
	1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
	14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0x
	ZFpf9x07jGCJQUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYKCGsql+UVtgAAsV
X-purgate-ID: tlsNG-c201ff/1797994554-71CA82A1-C9B6F26E/0/0
X-purgate-type: clean
X-purgate-size: 3733
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

backend_disconnect() acquires fedata->socket_lock and invokes
pvcalls_back_release_passive() -> destroy_workqueue(mappass->wq) while
still holding it.  Meanwhile, an in-flight __pvcalls_back_accept() work
item on mappass->wq calls pvcalls_new_active_socket(), which blocks on
down(&fedata->socket_lock), deadlocking against destroy_workqueue().

In addition, draining active sockets before passive sockets allows an
in-flight __pvcalls_back_accept() to add a new active socket to
fedata->socket_mappings after active teardown has already finished.

Fix both by reordering backend_disconnect() as follows:
1. Call disable_irq(fedata->irq) first to stop new ring requests while
   keeping the IRQ bound so in-flight work items can still call
   notify_remote_via_irq(fedata->irq).
2. Detach all passive sockets from fedata->socketpass_mappings under
   fedata->socket_lock, drop fedata->socket_lock, and release them via
   pvcalls_back_release_passive() (matching pvcalls_back_release()).
3. Release all active sockets from fedata->socket_mappings (including
   any newly accepted ones) after all passive workqueues have drained.
4. Unbind the IRQ, unmap the shared ring, and free fedata.

Compile-tested only (no Xen PVCalls environment available for runtime
testing).

Fixes: 0a85d23b8164 ("xen/pvcalls: disconnect and module_exit")
Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi Stefano,

Thank you for confirming the deadlock and suggesting this clean teardown
order!  Here is the patch implementing all four steps (collecting passive
sockets onto a local list under socket_lock and releasing them after
dropping socket_lock, then draining active sockets).  Please let me know
if you would like any adjustments.

 drivers/xen/pvcalls-back.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/xen/pvcalls-back.c b/drivers/xen/pvcalls-back.c
index d97c5eca5..33d7a2a0e 100644
--- a/drivers/xen/pvcalls-back.c
+++ b/drivers/xen/pvcalls-back.c
@@ -1004,19 +1004,16 @@ static int backend_disconnect(struct xenbus_device *dev)
 {
 	struct pvcalls_fedata *fedata;
 	struct sock_mapping *map, *n;
-	struct sockpass_mapping *mappass;
+	struct sockpass_mapping *mappass, *npass;
 	struct radix_tree_iter iter;
+	LIST_HEAD(pass_list);
 	void **slot;
 
-
 	fedata = dev_get_drvdata(&dev->dev);
 
-	down(&fedata->socket_lock);
-	list_for_each_entry_safe(map, n, &fedata->socket_mappings, list) {
-		list_del(&map->list);
-		pvcalls_back_release_active(dev, fedata, map);
-	}
+	disable_irq(fedata->irq);
 
+	down(&fedata->socket_lock);
 	radix_tree_for_each_slot(slot, &fedata->socketpass_mappings, &iter, 0) {
 		mappass = radix_tree_deref_slot(slot);
 		if (!mappass)
@@ -1027,11 +1024,23 @@ static int backend_disconnect(struct xenbus_device *dev)
 		} else {
 			radix_tree_delete(&fedata->socketpass_mappings,
 					  mappass->id);
-			pvcalls_back_release_passive(dev, fedata, mappass);
+			list_add(&mappass->list, &pass_list);
 		}
 	}
 	up(&fedata->socket_lock);
 
+	list_for_each_entry_safe(mappass, npass, &pass_list, list) {
+		list_del(&mappass->list);
+		pvcalls_back_release_passive(dev, fedata, mappass);
+	}
+
+	down(&fedata->socket_lock);
+	list_for_each_entry_safe(map, n, &fedata->socket_mappings, list) {
+		list_del(&map->list);
+		pvcalls_back_release_active(dev, fedata, map);
+	}
+	up(&fedata->socket_lock);
+
 	unbind_from_irqhandler(fedata->irq, dev);
 	xenbus_unmap_ring_vfree(dev, fedata->sring);
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0


