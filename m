Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C8A606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=nS/Qhw/W
Received: from list by lists.xenproject.org with outflank-mailman.1532656.1714873 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdT0v-00025u-SZ; Tue, 15 Dec 2026 13:56:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1532656.1714873; Tue, 15 Dec 2026 13:56:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdT0v-00025n-Py; Tue, 15 Dec 2026 13:56:21 +0000
Received: by outflank-mailman (input) for mailman id 1532656;
 Tue, 15 Dec 2026 13:56:20 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <nishimura@valinux.co.jp>) id 1xdT0u-00025h-0e
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 13:56:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdT0s-00AuDT-VT
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 14:56:19 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <nishimura@valinux.co.jp>)
 id 6b2146f0-e002-0a2a0a5209dd-0a2a450ce46e-34
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 14:56:17 +0100
Received: from [52.101.125.79]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <nishimura@valinux.co.jp>)
 id 6b2146fe-f479-0a2a450c0019-34657d4ffc35-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 14:56:16 +0100
Received: from OS3P286MB2011.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:1a2::14)
 by OS7P286MB5392.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:383::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 13:56:11 +0000
Received: from OS3P286MB2011.JPNP286.PROD.OUTLOOK.COM
 ([fe80::acea:7557:d462:ab3b]) by OS3P286MB2011.JPNP286.PROD.OUTLOOK.COM
 ([fe80::acea:7557:d462:ab3b%6]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 13:56:11 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WuYnjD++royIDDBMH9l6enf9BVgowFjN5S++tLLInhglQ81LD7aIVVJSIVyxXIteRVMsotgXzs4fMxHv8wbrSYJlmtvXjRelVOydijleRtoHNZp51hNSaQs9s0+1iiy+1Bl/IbG39HKrw5ZB4TmvSmWPMerig3DIjN5j+pP4UIl2rNHBtSZ0D+3yoWCppD2+F+i2sL5p92sI2iCiv3ZkjttxN6eovEl747aixDf1XLI+eci3p4Dyt6hrbS4577v++MJX2yn2PTOC+GK3Byd9/7Zgaib1k5ibV5tUWx7TZoKFFQsAbV0bip5+f3KmppP70L23qN7BAOFAjwOhqBm2Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JWnjmANIvQxa1/BnvMhyXHS/wpECGVqFs+oijWBks3w=;
 b=CMBJ9DXAjYJpPRSqWu9N2Z0s4Ncgk7OcBZgCX7k4cF3z8xj8yTsvhiC3m3WJyL/bAnVGqzB3QJzcjTu5IdgIjQKv4oFrK49811yMGrvHmt0rmVgDEuBtw0G0A1y1r9xFBCb2Mvwp1JrRUcsRNVoGNBJILOv1hzjfkEUTRT+4X3GqNuxEWHceyPkgi8RMQIEw8XqQvNGtFPBkhlQWQB4lNoRvn10c0JcoIWGnfvQnx1EGQPeVqNrBTd7HVRte6jw4/pvENU4TauW8HG23N/y0SGfm8qcu8eBJkRb2idIjKFfhbMr266KXd1gDHdsJW5aBUW/VlRzNQlrYNkvPGjro1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JWnjmANIvQxa1/BnvMhyXHS/wpECGVqFs+oijWBks3w=;
 b=nS/Qhw/WUfUl/iLOjRHthwXdt5ovb91rEWrV9OuHi1qL5wlDg3tF3CLeya3FE8vfF49OLz08Gm/z/QQiPLfQryGcwG/Su2CiK8HHRpqXZ6h+0s6pQZHB+q++jSKZatY5sTX0kKoA8QPVHSXNk/O5C8RrJ83N4G+gAoCcssU+tyE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Daisuke Nishimura <nishimura@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Daisuke Nishimura <nishimura@valinux.co.jp>,
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH] tools: allow vchan XenStore paths more then 64 bytes long
Date: Tue, 15 Dec 2026 22:55:41 +0900
Message-ID: <20261215135542.2869577-1-nishimura@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0037.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29d::12) To OS3P286MB2011.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:1a2::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3P286MB2011:EE_|OS7P286MB5392:EE_
X-MS-Office365-Filtering-Correlation-Id: 735c550e-6d60-42c7-edc7-08df5ab32cdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|23010399003|376014|366016|18002099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	1lJFi/oVMilyPUq4aGeA6WnyvIlEIl8/eQ+XwDCr+ISE82V5hc64TNJftImWcsdEtejdkFZU5xG7Fo1qy5QU30pDaapLVxYuNt/ymYo/YO34rZYjtx7s9Uh/nUIB0pnR0O2qXAUmNRHR6qPZdYw6Px7CsKHFDRi2yDkiRUWEOqCj02fLhKmOxF+BaBxz4elGzV0/I17pgUZd1xUefpAbUn0p6ws5WELcP1QWFcRwV/9RGDnjoZLUYY+esKM51U6Jkr9FbxqX++wCcEsazc9H2kbht5twQlUgtRzxnfAOpw2gGqXNGocPlw/bjUhLRLCNBxZ1cbn2M+rkA7aRJRxyQcQ8bbjGmjBabGaMCTTn9uXzacZUBPW69qOZgzOFh4PbvL8pjoEQr/w7Z0jxqW2uvvDaVoREe6eCRlXHoIgPyy/boxKkBkJ89F/yL+TnISwH3FxVCOKsO8Qx2hMDATz1Gz+YjrK9iysdG/F2iFz7I9vWM+Moqv2Qu0b/PV39gbZBqf0MRjIytzcRDIm9ZDG6HNUxoCg5pFkMO7KMU6Ffw4igWAXbXO55DKhLEBsySeGDw+dpdAunAkFrRMTgAJPcekzjCxjbhfgdm5+JvYJgWfe1L1Jz4bD34GEXRj0Zuci/
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS3P286MB2011.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(23010399003)(376014)(366016)(18002099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4Hph9NRMxd18m7r2OdBS39WHXZ7jopVwsKPxoxTPdNbXT8mUlWinCjZC8/q3?=
 =?us-ascii?Q?a9+8H7rdqW8D2f+Ji7Wvt/DNocWsBTW8ph+bIF+s5khqXLYHFZXMESZnmzpU?=
 =?us-ascii?Q?cISBfjkm3hk2Dw/oAq9cbCgywx86BFnKxJwCewZLbttLV9ZQG1xBEy2wBuqJ?=
 =?us-ascii?Q?ja9XOtHHppKAXWa8YNrnTB67ioF9g3R4cCwQXvBl6OK9kyBMI9IPjHDSi58L?=
 =?us-ascii?Q?yVzptcvtXmucNVs4os2XvsobixUquRFUnW7/eVRB8EC7k96KY6+AhcV8QIgG?=
 =?us-ascii?Q?7M35T+tG0vamq3syfvhFA+QP3qs03tCEoNVrl6rEWePCMQ3WU9M6DEvIaNCU?=
 =?us-ascii?Q?Vgr800UcvB1W7e+N2aNprs22GVKeiV2t3qlpqSnhHWIaf4/+IFqOHtxcN9T0?=
 =?us-ascii?Q?VqOX/V64glax52KxN8lQUi5aOMxzQSHQR1L+9zL3Qeb1WKQdNAjr6Iya6+PJ?=
 =?us-ascii?Q?kMxHtBXurNHmHZ490LAu9tgu3AOZuR3kkl+hl58JxYdwG/aqBTCjOaHaT8y8?=
 =?us-ascii?Q?y0cVDd5IYwWSROlwsukfDQ9uoTzqwHFYG2KOfyfPUaMuF8XE7WcqTvAdwyyO?=
 =?us-ascii?Q?b9Bg4Fx/VfwvsM00PDbjUvkv3T80BwnuyTvJ0Z/JZ0ABQOGPc+YgerqX8qD9?=
 =?us-ascii?Q?6JQU5fzc4GAeqnxtmXFvgaL62cXEVDOkbNxnFnBacN8MEQQnd8Kdj4Iri7Es?=
 =?us-ascii?Q?xSvCGQkdCMVJFT1cl4ehu8NJS1MToFMV2EqaP3nnE4VXltVNN0qaPWUka1Fw?=
 =?us-ascii?Q?T0egxvUqjzZWI3W0LkbBWUKyeHYZCTUwZqcFH+8eA02fbgFoeJ+mAJ+O4SpL?=
 =?us-ascii?Q?Cl61y3N9jyiG55HckliJMEwrQOBD01rUhwKXn6TICtra8kTkvpQ7WyIdDI51?=
 =?us-ascii?Q?CvHbs3vunNX1X7U2dc9och0RVwqohyNVYSfQj+8/N2EAMDLg8tJzjWaPMGyl?=
 =?us-ascii?Q?bWrT/IQ2wPTvrpGy1iR5oEeldqO0DuSFQ630Eq8k8DZd3imhkFrOaO3wu4ER?=
 =?us-ascii?Q?Nidp4H+Uf1D9TqMkMHT6W90v7M5IRafrMLOiVLA0x2gybxJQrPNvdKip4Vtk?=
 =?us-ascii?Q?RXkSvDpz0vSHwWOB4gZSBgK1zlqibB2VUX2ieBWqTbFVeG6tYbXp0Y3mPsSB?=
 =?us-ascii?Q?MiH3oNzw3o7NQR7m1+Nn2L3kO1aouDDfDkbVXAL6SKJB6M/VG1Ijh3y11vZ/?=
 =?us-ascii?Q?wyg3s3eQpVSehAYXQKDWXEm2Z4dhYk0EUJq7os/7sTs4xyfpVvgfc5ze0kB6?=
 =?us-ascii?Q?pca9m8A1Cn+YlqsHzpysc/hkd5dMPCoEg69fiUnumUBZUX3dt2033dnfMudB?=
 =?us-ascii?Q?T4EkCJMWIKbXJkD2ceiZMEnHjLla+VYBgG5JhgG/UAibQPC02MyP1jvX1ly5?=
 =?us-ascii?Q?XPwTwQt1G8rviyWhILrWLcB0g4cp/PzchQA9y3FaBUwe1ePbByXHwfjAxmeR?=
 =?us-ascii?Q?I58bC6YDYfILZS5zlfT5OCoUFmsvhCkRwut5dLL1Sr9x7N1aMKCdZZ0WZuVA?=
 =?us-ascii?Q?65U8kelAEGbwhMQKsdUVjVzmb96Sxp1sNK6LfVnLoI9hRTqshsf+TR8WVArM?=
 =?us-ascii?Q?FiROS+bri7dzGNG68S0vyAHsZLlzEqhriDDxKBg2kQIylvIH4T65EAOnPzix?=
 =?us-ascii?Q?fxnICggPmqQIdFosr0pSipU3lntQFyMUGgtCFIuug5vsBwe7dKzU2TYbIjWQ?=
 =?us-ascii?Q?Q2BWfPmvL/W1LBlHlgw1fG8K+gUcnSjM08edx9Dp62pU1wLVy5S777NWvWZ4?=
 =?us-ascii?Q?cRYOAGy5DaTKZgekgwnk79HENOrBN8Zy3curyjO2OU1ifaaQZoQVnMtUtuGk?=
X-MS-Exchange-AntiSpam-MessageData-1: fUTSOLr39Vxomw==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 735c550e-6d60-42c7-edc7-08df5ab32cdd
X-MS-Exchange-CrossTenant-AuthSource: OS3P286MB2011.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:56:10.9518
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W0OXL/hqmtXZLCL3Hk2Z3Juz5XldMNBN0+5XfVTLl6fzn+t7C3D5G91PmeftupkLANntO0rXpdstmG5Vm/LX+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7P286MB5392
X-purgate-ID: tlsNG-d25034/1797342977-77AD4A5B-D0528047/0/0
X-purgate-type: clean
X-purgate-size: 4238
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>

Current vchan implementation, while dealing with XenStore paths,
allocates 64 bytes buffer on the stack which may not be enough for
some use-cases. Make the buffer longer to respect maximum allowed
XenStore path of XENSTORE_ABS_PATH_MAX.

Signed-off-by: Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>
Signed-off-by: Daisuke Nishimura <nishimura@valinux.co.jp>
---
(cherry picked from commit a910c41132 xen-troops, originally)

This patch was also previously posted as part of the PCID series
("PCI device ID (DOMID) passthrough"):
- v3: https://lore.kernel.org/r/20230115113111.1207605-2-dmitry.semenets@gmail.com
- v4: https://lore.kernel.org/r/20230209155604.2753219-2-dmitry.semenets@gmail.com

The series went idle, but the fix is valid on its own merits:
libvchan builds XenStore paths in a fixed 64-byte buffer while the
protocol allows absolute paths up to XENSTORE_ABS_PATH_MAX (3072),
so any caller with a longer base path (e.g. vchan-socket-proxy takes
the path from the command line) gets silently truncated paths.

Resent with the author's permission.

 tools/libs/vchan/init.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/tools/libs/vchan/init.c b/tools/libs/vchan/init.c
index a081dd4c9a..0e5b646eeb 100644
--- a/tools/libs/vchan/init.c
+++ b/tools/libs/vchan/init.c
@@ -245,7 +245,7 @@ static int init_xs_srv(struct libxenvchan *ctrl, int domain, const char* xs_base
 	int ret = -1;
 	struct xs_handle *xs;
 	struct xs_permissions perms[2];
-	char buf[64];
+	char *buf;
 	char ref[16];
 	char* domid_str = NULL;
 	xs_transaction_t xs_trans = XBT_NULL;
@@ -255,6 +255,12 @@ static int init_xs_srv(struct libxenvchan *ctrl, int domain, const char* xs_base
 	if (!ctrl->xs_path)
 		return -1; 
 
+	buf = malloc(XENSTORE_ABS_PATH_MAX);
+	if (!buf) {
+		free(ctrl);
+		return -1;
+	}
+
 	xs = xs_open(0);
 	if (!xs)
 		goto fail;
@@ -276,14 +282,14 @@ retry_transaction:
 		goto fail_xs_open;
 
 	snprintf(ref, sizeof ref, "%d", ring_ref);
-	snprintf(buf, sizeof buf, "%s/ring-ref", xs_base);
+	snprintf(buf, XENSTORE_ABS_PATH_MAX, "%s/ring-ref", xs_base);
 	if (!xs_write(xs, xs_trans, buf, ref, strlen(ref)))
 		goto fail_xs_open;
 	if (!xs_set_permissions(xs, xs_trans, buf, perms, 2))
 		goto fail_xs_open;
 
 	snprintf(ref, sizeof ref, "%d", ctrl->event_port);
-	snprintf(buf, sizeof buf, "%s/event-channel", xs_base);
+	snprintf(buf, XENSTORE_ABS_PATH_MAX, "%s/event-channel", xs_base);
 	if (!xs_write(xs, xs_trans, buf, ref, strlen(ref)))
 		goto fail_xs_open;
 	if (!xs_set_permissions(xs, xs_trans, buf, perms, 2))
@@ -299,6 +305,7 @@ retry_transaction:
 	free(domid_str);
 	xs_close(xs);
  fail:
+	free(buf);
 	return ret;
 }
 
@@ -415,13 +422,20 @@ struct libxenvchan *libxenvchan_client_init(struct xentoollog_logger *logger,
 {
 	struct libxenvchan *ctrl = malloc(sizeof(struct libxenvchan));
 	struct xs_handle *xs = NULL;
-	char buf[64];
+	char *buf;
 	char *ref;
 	int ring_ref;
 	unsigned int len;
 
 	if (!ctrl)
 		return 0;
+
+	buf = malloc(XENSTORE_ABS_PATH_MAX);
+	if (!buf) {
+		free(ctrl);
+		return 0;
+	}
+
 	ctrl->ring = NULL;
 	ctrl->event = NULL;
 	ctrl->gnttab = NULL;
@@ -432,8 +446,9 @@ struct libxenvchan *libxenvchan_client_init(struct xentoollog_logger *logger,
 	if (!xs)
 		goto fail;
 
+
 // find xenstore entry
-	snprintf(buf, sizeof buf, "%s/ring-ref", xs_path);
+	snprintf(buf, XENSTORE_ABS_PATH_MAX, "%s/ring-ref", xs_path);
 	ref = xs_read(xs, 0, buf, &len);
 	if (!ref)
 		goto fail;
@@ -441,7 +456,7 @@ struct libxenvchan *libxenvchan_client_init(struct xentoollog_logger *logger,
 	free(ref);
 	if (!ring_ref)
 		goto fail;
-	snprintf(buf, sizeof buf, "%s/event-channel", xs_path);
+	snprintf(buf, XENSTORE_ABS_PATH_MAX, "%s/event-channel", xs_path);
 	ref = xs_read(xs, 0, buf, &len);
 	if (!ref)
 		goto fail;
@@ -471,6 +486,7 @@ struct libxenvchan *libxenvchan_client_init(struct xentoollog_logger *logger,
  out:
 	if (xs)
 		xs_close(xs);
+	free(buf);
 	return ctrl;
  fail:
 	libxenvchan_close(ctrl);
-- 
2.43.0


