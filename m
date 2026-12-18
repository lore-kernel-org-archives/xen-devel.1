Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE918606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:29:13 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1539857.1717895 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeVCu-0004uQ-Qs; Fri, 18 Dec 2026 10:29:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539857.1717895; Fri, 18 Dec 2026 10:29:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeVCu-0004uJ-O8; Fri, 18 Dec 2026 10:29:00 +0000
Received: by outflank-mailman (input) for mailman id 1539857;
 Fri, 18 Dec 2026 10:28:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <lin.liu01@citrix.com>) id 1xeVCt-0004t5-4E
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 10:28:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeVCs-009WUb-HG
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 11:28:58 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <lin.liu01@citrix.com>)
 id 6b250ae1-e002-0a2a0a5209dd-0a2a45039332-48
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:28:58 +0100
Received: from [160.101.131.9] (helo=na1pdmzitismtp02.tibco.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <lin.liu01@citrix.com>)
 id 6b250981-fae8-0a2a45030019-a0658309c868-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:22:57 +0100
Received: from cdev-nkg (unknown [10.113.40.46])
 by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id 25197896F3B1;
 Fri, 18 Dec 2026 05:20:40 -0500 (EST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
From: Lin Liu <lin.liu01@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: linux-kernel@vger.kernel.org,
	Lin Liu <lin.liu01@citrix.com>,
	stable@vger.kernel.org,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Subject: [PATCH RESEND] xenbus: Avoid shutdown deadlock on requests to a stopped xenstored
Date: Fri, 18 Dec 2026 10:22:20 +0000
Message-ID: <a368cd6b9650eef4012311007ca9ca2b706ed6f0.1797589060.git.lin.liu01@citrix.com>
X-Mailer: git-send-email 2.52.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1797589377-6D4D74E9-D7655C72/0/0
X-purgate-type: clean
X-purgate-size: 2787
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xs_reboot_notify() wakes all threads waiting for a xenstore reply so
that they can give up when a local xenstored is no longer able to
answer. However, the reboot notifiers run before system_state is
updated, so a woken waiter still sees SYSTEM_RUNNING in xenbus_ok() and
goes back to sleep. Nothing wakes it again.

If that waiter holds a device lock, reboot deadlocks in
device_shutdown(). This was seen in dom0 when xenstored had already
been stopped while xenwatch was removing a netback device:

  INFO: task xenwatch:57 blocked for more than 120 seconds.
   xs_talkv+0x248/0x330
   xs_single+0x4d/0x70
   xenbus_gather+0xd8/0x1a0
   xenbus_read_driver_state+0x39/0x70
   xenbus_dev_remove+0x9e/0xf0
   device_release_driver_internal+0x19b/0x200
   bus_remove_device+0xc2/0x130
   device_del+0x158/0x3e0
   device_unregister+0x13/0x60
   xenwatch_thread+0x99/0x170
  INFO: task systemd-shutdow:1 blocked for more than 120 seconds.
   __mutex_lock.constprop.0+0x371/0x680
   device_shutdown+0xee/0x200
   kernel_restart+0x36/0x90
   __do_sys_reboot+0x10d/0x200

Record that shutdown has started in the notifier before waking the
waiters, and fail XS_LOCAL requests once it is set, as the comment
above xs_reboot_notify() already intends.

Fixes: fd8aa9095a95 ("xen: optimize xenbus driver for multiple concurrent xenstore accesses")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Liu <lin.liu01@citrix.com>
---
 drivers/xen/xenbus/xenbus_xs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/xen/xenbus/xenbus_xs.c b/drivers/xen/xenbus/xenbus_xs.c
index 62274d377b3a..0c8600a04b84 100644
--- a/drivers/xen/xenbus/xenbus_xs.c
+++ b/drivers/xen/xenbus/xenbus_xs.c
@@ -72,6 +72,9 @@ static int xs_suspend_active;
 /* Unique Xenstore request id (protected by xs_state_lock). */
 static uint32_t xs_request_id;
 
+/* Set by the reboot notifier: a local xenstored may never reply again. */
+static bool xs_shutting_down;
+
 /* Wait queue for all callers waiting for critical region to become usable. */
 static DECLARE_WAIT_QUEUE_HEAD(xs_state_enter_wq);
 /* Wait queue for suspend handling waiting for critical region being empty. */
@@ -178,6 +181,8 @@ static bool xenbus_ok(void)
 {
 	switch (xen_store_domain_type) {
 	case XS_LOCAL:
+		if (READ_ONCE(xs_shutting_down))
+			return false;
 		switch (system_state) {
 		case SYSTEM_POWER_OFF:
 		case SYSTEM_RESTART:
@@ -897,6 +902,9 @@ static int xs_reboot_notify(struct notifier_block *nb,
 {
 	struct xb_req_data *req;
 
+	/* system_state is only updated after the notifiers have run. */
+	WRITE_ONCE(xs_shutting_down, true);
+
 	mutex_lock(&xb_write_mutex);
 	list_for_each_entry(req, &xs_reply_list, list)
 		wake_up(&req->wq);
-- 
2.52.0


