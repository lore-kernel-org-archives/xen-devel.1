Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6082F606A680
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pge88S6t
Received: from list by lists.xenproject.org with outflank-mailman.1544673.1719855 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfobP-0005yQ-IF; Tue, 22 Dec 2026 01:23:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544673.1719855; Tue, 22 Dec 2026 01:23:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfobP-0005yJ-Fe; Tue, 22 Dec 2026 01:23:43 +0000
Received: by outflank-mailman (input) for mailman id 1544673;
 Tue, 22 Dec 2026 01:23:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oss.patchbox@gmail.com>) id 1xfobP-0005yD-0M
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 01:23:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfobO-005IlZ-Dc
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 02:23:42 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b29d09e-2eae-0a2a0a5409dd-0a2a4502eb8c-40
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:23:42 +0100
Received: from [209.85.210.51] (helo=mail-ot1-f51.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b29d11d-4900-0a2a45020019-d155d233e9ed-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:23:42 +0100
Received: by mail-ot1-f51.google.com with SMTP id
 46e09a7af769-86649c37069so213797a34.3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:23:41 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8665745946fsm7717130a34.14.2026.12.21.17.23.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:23:40 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797902621; x=1798507421; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ttWeNkWu/LRs6ElyOwn2P8ayqJUcCjYsAVS/9hbVkeI=;
        b=pge88S6tKM3cyt0IQp6/FM0xANX21/VdcPLyY7dPZ+s39Wk6/Svl1Rx3qptAHcqZJu
         lc1zqjazNhWK7mMZ8lsdkK+TeWUo+o09XRshdGqF8H80vs3S1gs+y4tES5Wsr8OiYNcj
         8KnoB6C4i4IJrbOoV3P/eceFWBorhP/G9wYPuGtbIIHzNU7N376ZePRzSPe/6Qn+CpwQ
         DUZvXV7mvHn0DjntL2V+EEFZSj/uEdrtmVBN5+cn8xI+MvO8drpIRyPVIYRWBvrCJgvj
         x87rtc+xZ0KSWCTw+CmeycgloABPEsWyAC0+rlMT6pa2gjexmUXfNz0Y08cO5ALBFljt
         sAJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902621; x=1798507421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ttWeNkWu/LRs6ElyOwn2P8ayqJUcCjYsAVS/9hbVkeI=;
        b=Sk2fGkngpfDsaYV84Z/xLNDLl8+xyL13CNX+1x2x4WWnpPezsesE/TyXZ4DuObizFE
         t/lpnFdrRRC3eW8HLLolwcfRt+bglj/WV4l7+eNUiA66FX6K8BNymRvaJH97VpqXWob3
         2NpFV+j3QvuRq8GlLIgSwcQXZkuRAO4/VefA3djiPDDvKIUwCZ7tEF0+45mL1d/rYhLE
         3gv/VMSoc9q3ZLiz2ZxeRzbiyHSrJhiEzoOUFCj6i+0f991U/YyK+ZleOw8gg0IaGXDy
         3071ukaQ3WZw6yIACwcA3hHCAsRXbaRb5aNzVEm3tFaWNJ0BTAvVfQoLuGbfQmD1I1ne
         nACg==
X-Forwarded-Encrypted: i=1; AL+hErEjHEimR7Hs2xnxsLhzwiI5DY3SBWsptwmQb/frjOVM8RdFEfcfF0KP62rDFjED2VzquKMUge4AUwk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFtQYtXM0pFJ9RzbEoEmGLlYqcKwSMo5WjbQfsWPTyObvku3U/M
	99vSKVN/Kdq8dsflvV3s+QqI/5J+3NVo+Y6IRNYmDnIrUz7KBHihSsMc
X-Gm-Gg: AZFdTZf7GmWwuNn3KfpFJMgv4dEKY5O9pePcET6ksNlZhDdadNPBuPOPfTYl8+1mI8S
	/Xq44Bsu2RDhUz8ccAsL+swnrzA6FiOb/85RfsnreOeyYSo5/Aa7JsKjSqr0N6Axu+4JJGsg/mv
	1lJ9XC1cUoErvvvD45RwTRjIDiqvGGYcA5e8Cwu8BeYiRymOAzikl9dSzMoeYYMWvj/Sv2QgU0I
	yFKqm+DDie4Fe42CcwGQl6Jn3uFC9wGawldQChXKnszpXsWQlalqKpMCxTrztlFJBN+RFdRci1X
	k0zmaNNiIMZS5tQUb+VMgV1MTVGGmPrYdCmA/ZqTyu9L42t39ZYQRIomRFYcQwPxsmn7a9uHzh+
	FV7udgi3F0Vtc4Y7tWQUstM+jKZQE3KO97N+bnoO4EPaJcTPfPRE2CX8MydQYddYO/riSk2sF73
	JjqbtzgqSpS5lAIXO9OuJKz4aZKko0MTKYkny01tGhNCqsrx8rbzKB/Qz5ktCulrhHa74ho3I8d
	YkGKgV+sV8hLyQQwWaz1/mFY7rflM6rioTgyn+2JhkPY6LV6C2TqBN76ZShb6qzBPk4t2ojbEqO
	yFeL3VLHayb5T5JgzjYaeOSngU4iiQK/ItyPW/AyyJergmMTSCtAEK4N5f/wsD3H52lQkEUZXoL
	/mQF8iy4iuwRlOu+KLTZPrxYkyM/VbTHGDczK/pUolUKrNBk7TUGA8o7653Qk/1aRXOHEqRzCmq
	b6njJIGCfVRH2R
X-Received: by 2002:a05:6820:1354:b0:6f7:b0e0:63c3 with SMTP id 006d021491bc7-73ac863efa1mr476996eaf.86.1797902620690;
        Mon, 21 Dec 2026 17:23:40 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	xen-devel@lists.xenproject.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/pcifront: Cancel the AER work after unbinding the event channel
Date: Tue, 22 Dec 2026 01:23:33 +0000
Message-ID: <20261222012334.1125418-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797902622-F1B8F6C6-F1806E68/0/0
X-purgate-type: clean
X-purgate-size: 1430
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

free_pdev() cancels op_work before it unbinds the event channel. A
backend event that arrives in between makes pcifront_handler_aer()
queue the work again, and the work then runs after pdev and the shared
info page have been freed.

Cancel the work after unbind_from_irqhandler(), when nothing can queue
it any more.

Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
There is no reproduction test.
xen-pcifront runs only in a Xen PV guest with a pciback backend, which
I could not set up here (QEMU's Xen emulation runs HVM guests only).

Compile-tested only: make W=1 drivers/pci/xen-pcifront.o on mainline
f0457033b41d (x86_64), no new warnings.

 drivers/pci/xen-pcifront.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/xen-pcifront.c b/drivers/pci/xen-pcifront.c
index b8f2921cc253..4f2e519945e5 100644
--- a/drivers/pci/xen-pcifront.c
+++ b/drivers/pci/xen-pcifront.c
@@ -730,11 +730,11 @@ static void free_pdev(struct pcifront_device *pdev)
 
 	pcifront_free_roots(pdev);
 
-	cancel_work_sync(&pdev->op_work);
-
 	if (pdev->irq >= 0)
 		unbind_from_irqhandler(pdev->irq, pdev);
 
+	cancel_work_sync(&pdev->op_work);
+
 	if (pdev->evtchn != INVALID_EVTCHN)
 		xenbus_free_evtchn(pdev->xdev, pdev->evtchn);
 

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.56.1


