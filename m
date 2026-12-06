Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE46A606A31F
	for <xen-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UGf84jrT
Received: from list by lists.xenproject.org with outflank-mailman.1516549.1705743 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xa7f4-0003W2-C2; Sun, 06 Dec 2026 08:31:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1516549.1705743; Sun, 06 Dec 2026 08:31:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xa7f4-0003Vv-8c; Sun, 06 Dec 2026 08:31:58 +0000
Received: by outflank-mailman (input) for mailman id 1516549;
 Sun, 06 Dec 2026 08:14:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <zihengw03@163.com>) id 1xa7Od-0001FP-4U
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 08:14:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xa7Ob-00CDF5-4t
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 09:14:57 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <zihengw03@163.com>)
 id 6b151975-bab6-0a2a0a5309dd-0a2a4501d8fe-6
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 09:14:54 +0100
Received: from [117.135.210.3] (helo=m16.mail.163.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <zihengw03@163.com>)
 id 6b15197b-5bcc-0a2a45010019-7587d203be68-3
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 09:14:53 +0100
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDX_xBnGRVrwnfeNg--.709S2;
 Sun, 06 Dec 2026 16:14:32 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=s110527 header.d=163.com header.i="@163.com" header.h="From:To:Subject:Date:Message-ID:MIME-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=MM
	nwJ5doivXHfX769/HrIXAk01fmHJZsZ7kUsSaNCdk=; b=UGf84jrTdLKnsgO1T+
	Q4Vyh2UptwVrM+Vx+ZD/REcNaOz6DN0FP3bBWGPmYUX9z8LrfxRJesKzARIdiJOq
	ElJRK0K92c10PrlYVAAlHyVHY40gkQiSGdEyzwuuFmg68Tpzu4p1rvRm1RZoNJKK
	mvTiIaqO8BeC6RhRDXrXaEjzk=
From: Ziheng Wei <zihengw03@163.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] xen/pvcalls: use free_page() for sring in pvcalls_front_remove()
Date: Sun,  6 Dec 2026 16:14:31 +0800
Message-ID: <20261206081431.97210-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDX_xBnGRVrwnfeNg--.709S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrtw1DtF4kArW8JrWUArWxtFb_yoW8Jryxpa
	9rJF1F9ryUtw1SyFnrX3WjkFy5C3ZFq3srWFyxKanIvF1fAF1jyayxA3yFqryjkrW8GFn8
	A3s7Xryfta9rAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZ9N-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QiA0GsVGWgO7gAA3a
X-purgate-ID: tlsNG-d62444/1796544894-BD0ED5FD-D2E49E9A/0/0
X-purgate-type: clean
X-purgate-size: 1182
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pvcalls_front_probe() allocates bedata->ring.sring with
__get_free_page(), but pvcalls_front_remove() frees it with kfree(),
causing a page-allocator vs slab-allocator mismatch on disconnect or
probe error unwind.

Use free_page((unsigned long)bedata->ring.sring) instead, matching
pvcalls_front_free_map().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: aa7ba3767830 ("xen/pvcalls: implement frontend disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/xen/pvcalls-front.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/xen/pvcalls-front.c b/drivers/xen/pvcalls-front.c
index 3e7aa807c..8f250c425 100644
--- a/drivers/xen/pvcalls-front.c
+++ b/drivers/xen/pvcalls-front.c
@@ -1200,7 +1200,7 @@ static void pvcalls_front_remove(struct xenbus_device *dev)
 	}
 	if (bedata->ref != -1)
 		gnttab_end_foreign_access(bedata->ref, NULL);
-	kfree(bedata->ring.sring);
+	free_page((unsigned long)bedata->ring.sring);
 	kfree(bedata);
 	xenbus_switch_state(dev, XenbusStateClosed);
 }

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


