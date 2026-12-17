Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA815606A322
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 06:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DH3W8tph
Received: from list by lists.xenproject.org with outflank-mailman.1536271.1716519 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe5I3-0006mz-DD; Thu, 17 Dec 2026 06:48:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536271.1716519; Thu, 17 Dec 2026 06:48:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe5I3-0006ms-9y; Thu, 17 Dec 2026 06:48:35 +0000
Received: by outflank-mailman (input) for mailman id 1536271;
 Thu, 17 Dec 2026 06:35:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <SrihariBabu.Ravi@amd.com>) id 1xe55p-0004xs-3g
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 06:35:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe55o-005xbl-4j
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 07:35:56 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <SrihariBabu.Ravi@amd.com>)
 id 6b2382b7-bab6-0a2a0a5309dd-0a2a45049130-24
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 07:35:55 +0100
Received: from [52.101.85.23]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <SrihariBabu.Ravi@amd.com>)
 id 6b2382c9-b57f-0a2a45040019-346555179013-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 07:35:55 +0100
Received: from CH0PR13CA0054.namprd13.prod.outlook.com (2603:10b6:610:b2::29)
 by DS5PPFDF2DDE6CD.namprd12.prod.outlook.com (2603:10b6:f:fc00::665)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 06:35:47 +0000
Received: from DS2PEPF00006E26.namprd05.prod.outlook.com
 (2603:10b6:610:b2:cafe::72) by CH0PR13CA0054.outlook.office365.com
 (2603:10b6:610:b2::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Thu, 17
 Dec 2026 06:35:47 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS2PEPF00006E26.mail.protection.outlook.com (10.167.23.219) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:35:47 +0000
Received: from ATG-SHARE-U-02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:35:46 -0600
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hgfzA8isnq9Vr/tzSa1QMAD2JoEcIRadjT4c4bmo+3V6xuccTgYV8F9r1ZF40j7YuHUhTrfwqZZ9M5n85yckDhhPkRpPxOs+/c+f1q2xFcwpDgY8sJ5REcqf56xIXSX/ESKFbXurqB1DdIf6cWlyR9lZNhGjOJU2tDPtSJ68VDoiXR6YAB+Ij11BdtlBST45J0WXaRwshBxIqAO6nym0KI+/lOAN5hGRgIi+XhzoPnFTacpn1woTx0sXXmDaT6IprLBoGOJ7fZs1lxzghECxj+cJGlkHxnEJ/UiOKHGhK9mCf4hgkZy8Z1Wv5iUlckW3gw73ix6/F8L5xJNFneTExA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m5RmSUNngQoxlyltfv1EPCa0VnJs+Kx9XQQnjp9CHXs=;
 b=dtP6tfyW9uiH+WYptZdML8B7qxs6ZQXrqDHN1KDadhQvsyywa+iVESNQ1nuL/nmW1R6lwSYH7FjJZJ0pZ4747FRY9eEapTQ18xgbV8UQZgQlOtk9tn7sKC9oabatVRvugttt7ZH3PmxCVa5Bo717t97YARKCPJKqnkPnNMPoPzqABC7z2EA5359VIdgkzNYHkx0tVzFAu539oQS8kiAT1D1Wyg12gMo6o9RwWePj2CMALJg9t0A137G5CPlCuYOLTNy9GlMfip//SO5tcv777HLwhUXiTmrR3hE+NIQhIkw8hps4OomMrakM9NOkL/c9Vl5B4lVTWvG6SZhaCyj1iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=suse.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m5RmSUNngQoxlyltfv1EPCa0VnJs+Kx9XQQnjp9CHXs=;
 b=DH3W8tphLEqobjKFkP4jyRvJhVl5125nt7fSPVE7oIgGI1iMtIOQSDBVENM6n5wSVOogE+/fcgsxCVrRpCCFaAlhyF3nZyTUjPT+oxVqnHaubx73z3BUglohIJwnj2TP4hMV/lxIJzFPU4Ou4xpkkT9NEwpGI7JWOM6mxwWfKkw=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
From: <srihravi@amd.com>
To: <jgross@suse.com>, <sstabellini@kernel.org>
CC: <oleksandr_tyshchenko@epam.com>, <xen-devel@lists.xenproject.org>,
	<linux-kernel@vger.kernel.org>, <linux-api@vger.kernel.org>, <alx@kernel.org>
Subject: [RFC PATCH] xen/manage: delegate toolstack shutdown requests to userspace
Date: Thu, 17 Dec 2026 01:34:45 -0500
Message-ID: <20261217063445.276913-1-srihravi@amd.com>
X-Mailer: git-send-email 2.51.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E26:EE_|DS5PPFDF2DDE6CD:EE_
X-MS-Office365-Filtering-Correlation-Id: 887bc366-c8b0-44ec-4f2a-08df5c07fc1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|23010399003|36860700016|376014|18002099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261102130727099003|261009223327099003|261009220027099003|261009221727099003|261009223027099003|6133799003|56012099006|11063799006|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	AUgfoTUY8P0sRZ5wuAqUl5pJDNIUb/i+lW+SkctpRLlnsB7hfuR55PyMV2j26r8+2GCwcTgpLVYDIgmGI4GS6La+edOCM2O1zBz929q4agNf9E7MPCiZun2tY0S3qVlqBbYZN9TWk0YxWzsJnmBXH8kWe6z3vUvxm+3gyERr2oBguU0WKcJr1gSglidBhZup6y7wCUOl/1pi5nv1M2kAgZRMpUe8OZ/T9MNTJ9/vTlsncSzd0sm/Xkx9GwOezfQCuJJ3W7bYQBqb/yAV1XbNBGh6906JJJnnpC8GER7FlT0Vur17ETO4L/8dtG2qGejzzVSb/4FRu/FHBiWatt86YMMvJ7HnaGijbpYmLkSvURM1q0h6sBtmRX/QgrJGegNTE4h98xFnZyEO7Ps1LwFPA4adimDEqP2sy3u6KHzspMNIGDQxG7u6zbNng4M3C1/S0WZYffpQ55aWpxKY0ERpBdJDjtomJKwn/R7qGFPYezlZZylX034kTQUDqZ8ez5gn9kxqeVWZZLRB/qHoMGOsvFvtNOxBq1vF3DXKfO9OR8xItBQVdnvPsjhlJmtUfKXge8QeaMf1DGRXRY0KEEomAFDhy9Whg3lddUOnQM3soj5sPgHDNhORJaGnUGq0leg8dI9PjOjqST/v5Y2fRAL6+HSuIKjeS+c1EqMlNrtu2vXYn9LqE031SfJFhnbc4DL2AgnL4O66x7CQAkcn2gu5iA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(23010399003)(36860700016)(376014)(18002099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102130727099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	B3kO+JCJsoUhJHUhB0Yvx0nkOEYfHDy/KKazjqdb2iLZubJpTMfofRUgp58VS3AyLCBUGs4wz4Nt1PJUXUkehL69EhLbkGnGha+/7du0G0ZPTf2X5oTpEFzTcpoSQUdCi92A7eA+JfRP5Elvd99PdjJoi0I4Vp9QuQvzDbCQ7ApHn/4rb69r63I9MDY6Jy7BYPz2hEXsO2lRxyW6te1j8hD9nq/0tuD4waivsy4wH4N8RuG8SumUIzi6HgBOdDu9bolGkR/bQ5FP7lPVJrx82iQrnjyhcg/qj325Sx1NmRMx5k8/jI5aQkKjcGftFkNRelh0YIlhPTog4Om4hDkbK+c26LnLlxvBeakIEE3RnRXSKnLmwrkdXF/SP1IscAf9R2YpMOU1NFDduNKroR2PulqxOfBnjN+dmOmXVUW6D8YAIQIBvfl4SOHv3Bp9E7U+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:35:47.3517
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 887bc366-c8b0-44ec-4f2a-08df5c07fc1f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E26.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFDF2DDE6CD
X-purgate-ID: tlsNG-ebf023/1797489355-C16D2B50-4905B434/0/0
X-purgate-type: clean
X-purgate-size: 10914
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: srihravi <srihravi@amd.com>

A Xen guest with a disabled usermode helper cannot handle toolstack
reboot and poweroff requests through orderly_reboot() or
orderly_poweroff(). Allow userspace to handle these requests instead.

Register a xen-shutdown platform device for guests, with sysfs controls
to enable userspace delegation and configure a fallback timeout. When
enabled, emit a KOBJ_CHANGE uevent identifying the requested action and
let userspace initiate the shutdown. If another request arrives while
the first is pending, ignore it. Keep the existing orderly shutdown
path as the timeout fallback and when delegation is disabled or
unavailable.

Document the sysfs interface and associate it with the Xen maintainer
entry.

Signed-off-by: srihravi <srihravi@amd.com>
---
RFC notes:

Tested on an Android Xen PVH guest running a 6.18-based GKI kernel:
"xl reboot" completed an orderly Android reboot, and "xl shutdown"
powered off the guest. On the rebased Xen tree, drivers/xen/manage.o
compiled with the x86_64 Xen configuration; that kernel was not booted.

 .../sysfs-devices-platform-xen-shutdown       |  36 ++++
 MAINTAINERS                                   |   1 +
 drivers/xen/manage.c                          | 190 ++++++++++++++++++
 3 files changed, 227 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-platform-xen-shutdown

diff --git a/Documentation/ABI/testing/sysfs-devices-platform-xen-shutdown b/Documentation/ABI/testing/sysfs-devices-platform-xen-shutdown
new file mode 100644
index 000000000..335442d1d
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-devices-platform-xen-shutdown
@@ -0,0 +1,36 @@
+What:		/sys/devices/platform/xen-shutdown/userspace_shutdown
+Date:		December 2026
+Contact:	Xen Developers mailing list <xen-devel@lists.xenproject.org>
+Description:
+		(RW) Boolean controlling how a Xen guest (domU) handles
+		"poweroff" and "reboot" requests written by the toolstack to
+		the XenStore node control/shutdown.
+
+		0 (default): the kernel runs orderly_poweroff() or
+		orderly_reboot() itself.
+
+		1: the kernel emits a KOBJ_CHANGE uevent on this device with
+		the environment variable XEN_SHUTDOWN set to "poweroff" or
+		"reboot" and leaves the shutdown to userspace.  If the system
+		has not started to power off or reboot within
+		userspace_shutdown_timeout seconds, the kernel falls back to
+		the orderly poweroff/reboot path.
+
+		A "halt" request is reported as XEN_SHUTDOWN=poweroff.
+		Requests received while the system is not fully running
+		(for example, still booting) are always handled by the
+		kernel.  While a delegated request is pending, further
+		poweroff/reboot requests are ignored: no new uevent is emitted
+		and the fallback timer is not restarted.  The fallback timer
+		is cancelled once the reboot notifier chain runs for a system
+		restart, halt or poweroff.
+
+What:		/sys/devices/platform/xen-shutdown/userspace_shutdown_timeout
+Date:		December 2026
+Contact:	Xen Developers mailing list <xen-devel@lists.xenproject.org>
+Description:
+		(RW) Number of seconds the kernel waits for userspace to start
+		a poweroff or reboot after emitting a XEN_SHUTDOWN uevent,
+		before falling back to the in-kernel orderly shutdown.
+		Valid range is 1 to 3600, default is 30.  A new value applies
+		to subsequent requests only.
diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab455..722d9d294 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30556,6 +30556,7 @@ L:	xen-devel@lists.xenproject.org (moderated for non-subscribers)
 S:	Supported
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git
 F:	Documentation/ABI/stable/sysfs-hypervisor-xen
+F:	Documentation/ABI/testing/sysfs-devices-platform-xen-shutdown
 F:	Documentation/ABI/testing/sysfs-hypervisor-xen
 F:	drivers/*/xen-*front.c
 F:	drivers/xen/
diff --git a/drivers/xen/manage.c b/drivers/xen/manage.c
index 05d7de128..e2208be19 100644
--- a/drivers/xen/manage.c
+++ b/drivers/xen/manage.c
@@ -15,6 +15,10 @@
 #include <linux/freezer.h>
 #include <linux/syscore_ops.h>
 #include <linux/export.h>
+#include <linux/jiffies.h>
+#include <linux/platform_device.h>
+#include <linux/sysfs.h>
+#include <linux/workqueue.h>
 
 #include <xen/xen.h>
 #include <xen/xenbus.h>
@@ -176,6 +180,168 @@ struct shutdown_handler {
 	void (*cb)(void);
 };
 
+/*
+ * Optional delegation of toolstack initiated poweroff/reboot requests to
+ * userspace.  When enabled via sysfs, a KOBJ_CHANGE uevent carrying
+ * XEN_SHUTDOWN=poweroff or XEN_SHUTDOWN=reboot is emitted on the
+ * xen-shutdown platform device instead of running the orderly shutdown
+ * helpers.  A fallback timer performs the orderly shutdown if userspace has
+ * not initiated a system poweroff/reboot before it expires.
+ */
+#define XEN_SHUTDOWN_TIMEOUT_DEFAULT	30	/* seconds */
+#define XEN_SHUTDOWN_TIMEOUT_MAX	3600	/* seconds */
+
+enum xen_shutdown_action {
+	XEN_SHUTDOWN_ACTION_POWEROFF,
+	XEN_SHUTDOWN_ACTION_REBOOT,
+};
+
+static struct platform_device *xen_shutdown_pdev;
+static bool userspace_shutdown;
+static unsigned int userspace_shutdown_timeout = XEN_SHUTDOWN_TIMEOUT_DEFAULT;
+static enum xen_shutdown_action pending_shutdown_action;
+
+static void xen_shutdown_fallback_fn(struct work_struct *work)
+{
+	enum xen_shutdown_action action = READ_ONCE(pending_shutdown_action);
+
+	pr_warn("userspace did not complete %s within %us, falling back to kernel\n",
+		action == XEN_SHUTDOWN_ACTION_REBOOT ? "reboot" : "poweroff",
+		READ_ONCE(userspace_shutdown_timeout));
+
+	if (action == XEN_SHUTDOWN_ACTION_REBOOT)
+		orderly_reboot();
+	else
+		orderly_poweroff(true);
+}
+
+static DECLARE_DELAYED_WORK(xen_shutdown_fallback_work,
+			    xen_shutdown_fallback_fn);
+
+static ssize_t userspace_shutdown_show(struct device *dev,
+				       struct device_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%d\n", READ_ONCE(userspace_shutdown));
+}
+
+static ssize_t userspace_shutdown_store(struct device *dev,
+					struct device_attribute *attr,
+					const char *buf, size_t count)
+{
+	bool val;
+	int ret;
+
+	ret = kstrtobool(buf, &val);
+	if (ret)
+		return ret;
+
+	WRITE_ONCE(userspace_shutdown, val);
+	return count;
+}
+static DEVICE_ATTR_RW(userspace_shutdown);
+
+static ssize_t userspace_shutdown_timeout_show(struct device *dev,
+					       struct device_attribute *attr,
+					       char *buf)
+{
+	return sysfs_emit(buf, "%u\n", READ_ONCE(userspace_shutdown_timeout));
+}
+
+static ssize_t userspace_shutdown_timeout_store(struct device *dev,
+						struct device_attribute *attr,
+						const char *buf, size_t count)
+{
+	unsigned int val;
+	int ret;
+
+	ret = kstrtouint(buf, 10, &val);
+	if (ret)
+		return ret;
+
+	if (val < 1 || val > XEN_SHUTDOWN_TIMEOUT_MAX)
+		return -EINVAL;
+
+	WRITE_ONCE(userspace_shutdown_timeout, val);
+	return count;
+}
+static DEVICE_ATTR_RW(userspace_shutdown_timeout);
+
+static struct attribute *xen_shutdown_attrs[] = {
+	&dev_attr_userspace_shutdown.attr,
+	&dev_attr_userspace_shutdown_timeout.attr,
+	NULL
+};
+ATTRIBUTE_GROUPS(xen_shutdown);
+
+/*
+ * Returns true if the request has been handed over to userspace, false if
+ * the caller should carry out the shutdown itself.
+ */
+static bool xen_shutdown_to_userspace(enum xen_shutdown_action action)
+{
+	char *envp[2];
+	int ret;
+
+	if (!READ_ONCE(userspace_shutdown) || !xen_shutdown_pdev)
+		return false;
+
+	/* Requests are only delegated while the system is fully running. */
+	if (system_state != SYSTEM_RUNNING)
+		return false;
+
+	/*
+	 * A delegated request is already in flight: ignore further requests
+	 * rather than re-arming the timer or changing the pending action.
+	 * Callers are serialised by the xenwatch thread, so the check and
+	 * the scheduling below cannot race with each other.
+	 */
+	if (delayed_work_pending(&xen_shutdown_fallback_work))
+		return true;
+
+	WRITE_ONCE(pending_shutdown_action, action);
+	schedule_delayed_work(&xen_shutdown_fallback_work,
+			      secs_to_jiffies(READ_ONCE(userspace_shutdown_timeout)));
+
+	envp[0] = action == XEN_SHUTDOWN_ACTION_REBOOT ?
+		  "XEN_SHUTDOWN=reboot" : "XEN_SHUTDOWN=poweroff";
+	envp[1] = NULL;
+
+	ret = kobject_uevent_env(&xen_shutdown_pdev->dev.kobj, KOBJ_CHANGE, envp);
+	if (ret) {
+		pr_err("failed to emit shutdown uevent (%d), using kernel shutdown\n",
+		       ret);
+		cancel_delayed_work_sync(&xen_shutdown_fallback_work);
+		return false;
+	}
+
+	return true;
+}
+
+static int xen_shutdown_register_device(void)
+{
+	struct platform_device *pdev;
+	int ret;
+
+	if (xen_shutdown_pdev)
+		return 0;
+
+	pdev = platform_device_alloc("xen-shutdown", PLATFORM_DEVID_NONE);
+	if (!pdev)
+		return -ENOMEM;
+
+	/* Attributes must exist before the KOBJ_ADD uevent is sent. */
+	pdev->dev.groups = xen_shutdown_groups;
+
+	ret = platform_device_add(pdev);
+	if (ret) {
+		platform_device_put(pdev);
+		return ret;
+	}
+
+	xen_shutdown_pdev = pdev;
+	return 0;
+}
+
 static int poweroff_nb(struct notifier_block *cb, unsigned long code, void *unused)
 {
 	switch (code) {
@@ -183,6 +349,12 @@ static int poweroff_nb(struct notifier_block *cb, unsigned long code, void *unus
 	case SYS_HALT:
 	case SYS_POWER_OFF:
 		shutting_down = SHUTDOWN_POWEROFF;
+		/*
+		 * The system is going down, so a request delegated to
+		 * userspace has been acted upon: drop the fallback.
+		 * SYS_RESTART is an alias of SYS_DOWN and is covered above.
+		 */
+		cancel_delayed_work(&xen_shutdown_fallback_work);
 		break;
 	default:
 		break;
@@ -197,6 +369,8 @@ static void do_poweroff(void)
 		orderly_poweroff(true);
 		break;
 	case SYSTEM_RUNNING:
+		if (xen_shutdown_to_userspace(XEN_SHUTDOWN_ACTION_POWEROFF))
+			break;
 		orderly_poweroff(false);
 		break;
 	default:
@@ -209,6 +383,8 @@ static void do_poweroff(void)
 static void do_reboot(void)
 {
 	shutting_down = SHUTDOWN_POWEROFF; /* ? */
+	if (xen_shutdown_to_userspace(XEN_SHUTDOWN_ACTION_REBOOT))
+		return;
 	orderly_reboot();
 }
 
@@ -398,6 +574,20 @@ int xen_setup_shutdown_event(void)
 
 	if (!xen_domain())
 		return -ENODEV;
+
+	/*
+	 * The xen-shutdown device is only needed by guests. In dom0 the
+	 * toolstack shutdown path is not a userspace-delegated request.
+	 */
+	if (!xen_initial_domain()) {
+		int ret = xen_shutdown_register_device();
+
+		/* Not fatal: shutdown requests are handled in-kernel. */
+		if (ret)
+			pr_warn("failed to register xen-shutdown device (%d)\n",
+				ret);
+	}
+
 	register_xenstore_notifier(&xenstore_notifier);
 	register_reboot_notifier(&xen_reboot_nb);
 

base-commit: 8ad9434335a28a826943eed95420f99b19d69f98
-- 
2.43.0


