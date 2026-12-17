Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F47606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cm3bUrxT
Received: from list by lists.xenproject.org with outflank-mailman.1537196.1716902 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeBA6-0007Yp-Nj; Thu, 17 Dec 2026 13:04:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537196.1716902; Thu, 17 Dec 2026 13:04:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeBA6-0007Yi-L9; Thu, 17 Dec 2026 13:04:46 +0000
Received: by outflank-mailman (input) for mailman id 1537196;
 Thu, 17 Dec 2026 13:04:45 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sashal@kernel.org>) id 1xeBA5-0007XV-6M
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:04:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeBA4-0055mG-Am
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:04:44 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sashal@kernel.org>)
 id 6b23ddd8-bab6-0a2a0a5309dd-0a2a4502a50a-48
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 14:04:44 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sashal@kernel.org>)
 id 6b23ddeb-4900-0a2a45020019-ac6904fe9c4a-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 14:04:44 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7109062435;
 Thu, 17 Dec 2026 13:04:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EDE11F01565;
 Thu, 17 Dec 2026 13:04:40 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="From:To:Cc:Subject:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512682;
	bh=YERRwo46tvd6AKkeipoe2OOgGkXK7GF0v85i5oyzpIY=;
	h=From:To:Cc:Subject:Date;
	b=Cm3bUrxTFZawpm+Ukg3q41XLKsqD+V5Ieg+xCuTPHa8E7Pj39uFYh6/Je7YwrH9wP
	 LWwGb7jNnQoVOGFAtX+tYzWtA+RhPKDdC5w0Zi08dj7CImTz5J+rAuvPKfb2CBQYYV
	 B0KFtIKotiYhgiUC1VzSX1Job4mPKRO6wLGt950duYwi1g3UIkMfs60nsidP5zGIkL
	 /rpv6Zv7vuL3ByLmzd3Eddg0UzrBVPzic98D0ybxz/B5NZ0C6re+ZGPV157oHV/0C1
	 hbNeeYrAyTb9JGSsJQ2HX8YnqtA37EalbRIqdSc4pSYsTVQZ4YgzsMn3ZRKUj89Bzy
	 72JLILtxE3awg==
From: Sasha Levin <sashal@kernel.org>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	xen-devel@lists.xenproject.org,
	linux-pci@vger.kernel.org
Subject: [PATCH] xen/pcifront: make sh_info_lock a raw spinlock
Date: Thu, 17 Dec 2026 08:04:39 -0500
Message-ID: <20261217130440.2742547-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797512684-32D906C6-311F2B0B/0/0
X-purgate-type: clean
X-purgate-size: 2716
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reading or writing the config space of a passed-through device in a Xen
PV guest through sysfs (lspci, or any user reading
/sys/bus/pci/devices/*/config, which is world readable) goes through
pci_user_read_config_*() or pci_user_write_config_*(). Those hold the
raw pci_lock with interrupts disabled and call pcifront_bus_read() or
pcifront_bus_write(), which take sh_info_lock in do_pci_op(). That is a
spinlock_t, so on PREEMPT_RT it is a sleeping lock taken in atomic
context, and it can really block, because do_pci_op() is also called
without pci_lock from the lockless config accessors and the MSI paths.
On other kernels lockdep reports an invalid wait context on the first
such access when PROVE_RAW_LOCK_NESTING is enabled, which is the default
on x86 with PROVE_LOCKING.

Make sh_info_lock a raw_spinlock_t. The section it protects copies the
request to the shared page, notifies the backend and polls the event
channel with hypercalls, may print and may queue the AER work. None of
that sleeps. Without PREEMPT_RT the section already runs with interrupts
disabled, and under pci_lock it does so on PREEMPT_RT as well.

Found with slockdep.

Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pci/xen-pcifront.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/xen-pcifront.c b/drivers/pci/xen-pcifront.c
index b8f2921cc253f..62ed0f7760802 100644
--- a/drivers/pci/xen-pcifront.c
+++ b/drivers/pci/xen-pcifront.c
@@ -46,7 +46,7 @@ struct pcifront_device {
 	int irq;
 
 	/* Lock this when doing any operations in sh_info */
-	spinlock_t sh_info_lock;
+	raw_spinlock_t sh_info_lock;
 	struct xen_pci_sharedinfo *sh_info;
 	struct work_struct op_work;
 	unsigned long flags;
@@ -117,7 +117,7 @@ static int do_pci_op(struct pcifront_device *pdev, struct xen_pci_op *op)
 	unsigned int irq = pdev->irq;
 	s64 ns, ns_timeout;
 
-	spin_lock_irqsave(&pdev->sh_info_lock, irq_flags);
+	raw_spin_lock_irqsave(&pdev->sh_info_lock, irq_flags);
 
 	memcpy(active_op, op, sizeof(struct xen_pci_op));
 
@@ -167,7 +167,7 @@ static int do_pci_op(struct pcifront_device *pdev, struct xen_pci_op *op)
 
 	err = op->err;
 out:
-	spin_unlock_irqrestore(&pdev->sh_info_lock, irq_flags);
+	raw_spin_unlock_irqrestore(&pdev->sh_info_lock, irq_flags);
 	return err;
 }
 
@@ -711,7 +711,7 @@ static struct pcifront_device *alloc_pdev(struct xenbus_device *xdev)
 
 	INIT_LIST_HEAD(&pdev->root_buses);
 
-	spin_lock_init(&pdev->sh_info_lock);
+	raw_spin_lock_init(&pdev->sh_info_lock);
 
 	pdev->evtchn = INVALID_EVTCHN;
 	pdev->irq = -1;
-- 
2.53.0


