Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5069F606A322
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=fV/pjksI
Received: from list by lists.xenproject.org with outflank-mailman.1547590.1722216 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdGX-0004PY-7x; Thu, 24 Dec 2026 07:29:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547590.1722216; Thu, 24 Dec 2026 07:29:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdGX-0004PR-5D; Thu, 24 Dec 2026 07:29:33 +0000
Received: by outflank-mailman (input) for mailman id 1547590;
 Thu, 24 Dec 2026 07:29:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xgdGW-0004PL-Ex
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 07:29:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgdGV-004TgA-Me
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 08:29:31 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b2cc9ca-2eae-0a2a0a5409dd-0a2a45079efe-14
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:29:31 +0100
Received: from [40.93.196.65]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b2cc9da-b4ea-0a2a45070019-285dc44191db-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:29:31 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by SJ0PR03MB6343.namprd03.prod.outlook.com
 (2603:10b6:a03:399::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 07:29:27 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 07:29:27 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M/QZQR53n0HunUHKV5hovesevVtp+GNDYXDZLmpiofO/qnugR1aYSqOuQttQBVlx7+IIG0T1AiNb6J3UymbYzTlDEamWCgWQec5H8tP/i4A3+5FCgOrvt/a1qVs7U3uMk8i4fh/DUHi21lMjVPY8PNH/48draQQKsbMkSe/m6tkT1IF/AXrpJ3osxDplYULaWQGmh8CgKV5NczYUYGEoJLkZMQtGXi19N4QYBWngbkpcylB3fpe1kRsl2ars5SenPjzkXNF0RrvNv5cF5SWlQue4RWTiB8XCwcmOMjhuArTk6FIkQD7YJfNrLEimxTz0/kT9pIzyQOJH53X1z33BLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fvNDUF/E4pspLBvCPXaUrXcOpz/FseMTZpNr1l7HzmQ=;
 b=bMSSw4tI9jxNmRYUO5Gw4zzZ59yInH7gbEzgqFIl+oBi3x13EaWFwTTdbzS2saZndhm4twLjKjjvlcXexaIWDmLAPqlkYNE8JTDWZFRZSYCAEeOe9Ik1+gKEMwNH21cRIc3W1JbSB028mEpa1JYfZzeRFlLncD/RBxptuCsBphn43y1q9sSND7YVxkolWBjSIgsskbStYyBQnUNJ4DrJMEAHXarmfRB69iZhRUDJiuGodB/RUspLCwhvvzpcvnfj0geRZpRuXhtV3UpM5kqPMAAjxYkDU75JcZNAHmJ1tD44scfgzVa+eESxCZSg7mYJjrKpe7+uliKxBvBUyP8MIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fvNDUF/E4pspLBvCPXaUrXcOpz/FseMTZpNr1l7HzmQ=;
 b=fV/pjksICUATUK0O/Fhn1dQDC58mERQ7O6SmYXGlQt+WFxlC95gV1mLv5UXJBppaWBxMSpomDZE9hU7w1Z5DrtIp8IMnbrvEfq2iDvskyFaLQma5p2MwgsFpkuqzRoueNqbLWAejhT9H4m3ptzYlAOvCcUKo3VJS3Lk/VgR4bbY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: xen-devel@lists.xenproject.org,
	jgross@suse.com,
	jbeulich@aol.com,
	sstabellini@kernel.org,
	wei.liu@kernel.org,
	paul@xen.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
Date: Thu, 24 Dec 2026 15:29:18 +0800
Message-Id: <20261224072918.146125-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0009.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::6) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|SJ0PR03MB6343:EE_
X-MS-Office365-Filtering-Correlation-Id: f979cfc9-bca8-4463-f322-08df618fa3fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|7416014|376014|1800799024|23010399003|366016|18002099003|10067099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261009223027099003|261102123227099003|261021123027099003|261022075727099003|261022105027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	wosJcIRxhPkU3xMDfqpLaCJw5bXcRoKWfN/LLscY+6dWITR9bK2M3wyDr5jX9BcOlZV6QQ+Q6SzMMaWT1qd9CQ090YDjvHwHk+ywYd6Mrd1EsPegSv/ulermauqQHvql2pJRoYXvVFJNLMs7S6bGAOi1PQ1pIXkUTkQ7uQEGuwaxiD0hQ0OHG0v3OgVXFTkkXR3dOFHXqrnMyJDmV1kTvnC+lch9hnNM7q2Atj+gOiQimMB23mknvw0hxKv8WnQ/+ORPCAgQ7/JQEL3Lr+D052mj3FDoQJIZ3k4sqX6KYYpuGoDvqCqiQrVaLepfPDgYTmruIaojSEc88FtW23KicvObfhreHMoSGrFOcs0k/3qVCNFBCZCcom6eaphEf5nbdcht1G/dyHKz4cUfCk3kAMY6DD+cn70cuDdAkIHy5sNsEEQfjC4Nf5TQcNNfPXffsKlM33VExPEFHwZ29OWfLZV4aajENdfQYUNeV6HoYrR4UriXDALAjqPFjGnME3gfp0PKBcKEBS9RkPpPKserJHX2qgTSQUZgQZWYaH6VtMLD0JRN4hZOaGH9y6BfnPQwvZJHlbkFdn/iEswdXNWqh0yUhE4PiW2Kr8u++BiCJpBKkKS8PtwKRBrUeFVO/Xtj
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(7416014)(376014)(1800799024)(23010399003)(366016)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261009223027099003)(261102123227099003)(261021123027099003)(261022075727099003)(261022105027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?V1qLeD8mwl/nseVLN5S9EWuHsA9i4H5OBLF0RtkcJVI6aMhdGCvy/FgfkG9L?=
 =?us-ascii?Q?Oz2cZKDDw2xgiW52vkpZsS6g54rRviHZcA/jZU5gucxFCfdXCUL5Ds7G+omp?=
 =?us-ascii?Q?YDokE0bpHIE1xYXDgy6JoheNrJx4ooTxBk0utQL0BUWcc/OcIlW7FqUJYkSk?=
 =?us-ascii?Q?9PlhHql3h1W0YPYtMly9ZReDRbkahzqcE+PL+sU9elgCLQ9deaFakuJdkNQs?=
 =?us-ascii?Q?8ENaPSaXd/Jtn07zx6QarFyYwtdd02J6Lo2x2jNYBmH3h+X+vt9+PI3i80dh?=
 =?us-ascii?Q?qiKaKa1IyLe+fvYypnBZ8Ronk+aemB85Xt69ufJB00TFkJN3qkCRkuHjZCKM?=
 =?us-ascii?Q?79h/TWU4FW5X0AurjpUEmK67K42vAaRh22RYSq2mNlTkF3/QrOhPjdWTm2XC?=
 =?us-ascii?Q?iSkoMwGDbEbfAY91k5qXfmxQb5l67z39M0JTWhMfEJgk4uN0xh+80RNR/U+d?=
 =?us-ascii?Q?0hqcrHbxDGBwSYCYn2VWQ0wAk2XBFX5m0wKltaGvT+Amo0XyyHqUeaAOW/oN?=
 =?us-ascii?Q?HJcmjQDsQti3pV7fVh7Mp8tH6WBge6Gc26KeX4uv45wNC214Ql5dsvBRBvS3?=
 =?us-ascii?Q?iKUua6Qzt3iGyR58BwxrMAwcGEPVQXdA8HWhMs+gXPoGRm+DOjeFPqAkju90?=
 =?us-ascii?Q?XE7dFQe7ykmBu98F3dxfBCnmHw0p0vLGJ1eu5sOPGFrTSTHzLCPUhB+Tnk7d?=
 =?us-ascii?Q?piDFVi87vNZYDu95jQCBvWulWW8tdp9MSddlmX8NjuaRYHvJpbj2sNqJ60C7?=
 =?us-ascii?Q?StQIGgqemTlNaltL+4EZdfuVWq8tT8c8Rll5NWuFI0tjiT8gxobuqRRku4vJ?=
 =?us-ascii?Q?DwLnCIxoqohqJEvIgHQOhk9/R+M924YGP7cpoS/7Mg9aVFLhJLkQ05MIRBJB?=
 =?us-ascii?Q?9vENylngqk0uhPzDXGud/NHKcaAGkZ9rv2AWji1HAF6d5O5IffPucU9IWesE?=
 =?us-ascii?Q?gwV5UJvLY/4gbp2TUVyV0/RS7QkkY3fKnjH4QRk9WJMWdOQr/+srj4/w3qKQ?=
 =?us-ascii?Q?2mdTOBtJQDu6rbEErtIB64BNFD8Xlp4T9OW40yQnLG5yJnQhZD2NMpTYJyGP?=
 =?us-ascii?Q?hY7EOaNZrGiBOwA/ZTFPlTua1RM78L7bSOWVMJiySlA/TTiQs+xTad6cH8QY?=
 =?us-ascii?Q?eRPiv5c2QR1VOfy3tCtCYEoBANolPFQ10C3MX9aRDFnNt6kyjTVnYe4QHtSH?=
 =?us-ascii?Q?WUHqa3u1UrAvFCL+R6lzJsb4n/qQZeE4ljCrtAmI7qYyp2vrn1291t3mt3df?=
 =?us-ascii?Q?9hsGQYv5ILTMgOGNR63EKEiv3G2khHVUmorQhMKNyu7XLloXdhYsFEhWCsyn?=
 =?us-ascii?Q?GaDyBCe90CAuvrKHfw2R3j7mbTvy739A1R6KxGVJG4JffuSrbAixCU9TVP6O?=
 =?us-ascii?Q?ytgmFYO54xcL4jZ1RjjtAgGdcalfJhFVY9WDEoZSpmP1XjhQ4JoFy8dSnF/b?=
 =?us-ascii?Q?xOJmmHe4XFv14xIy18hGIoPGftJVPJXgpy3ShV+GpsDgwlGbCS6OxLybM4eu?=
 =?us-ascii?Q?1v4NbvCx1NHhWPUpVVCou0gL4YtuUD2pdS/OWgVOoLWL5q9rMwcmMMD0tDqg?=
 =?us-ascii?Q?QN/ZZFZ7ILvCD1mbHkP3k7b9KhXWcRcXs//Ku429s9R4+JqOr/aNzEoIKThP?=
 =?us-ascii?Q?dJ3R5IQBqx4/KXAnm0HzrZ6rXrVZx0G/q3mKATXNvMvMjcvYJvx3neriMmZB?=
 =?us-ascii?Q?snOHWM/BpHn+powLmOq/Mkl4pYo4NvaZyXlpnfCOFqtZx3SMnvTtILNJOfTE?=
 =?us-ascii?Q?1agel1/kEA=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f979cfc9-bca8-4463-f322-08df618fa3fc
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 07:29:27.2523
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jlVa5cBPTK3f16EgjzNCUHC8bx9QqKgfq0IKD/0K2NFYi9BhpQ/xa7gz7fGGoOWQ9gAJ87wo5eyXbZDbc5a4Wg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6343
X-purgate-ID: tlsNG-ef75cf/1798097371-A78D1AE4-DBA84C1F/10/79456720319
X-purgate-type: spam
X-purgate-size: 2533
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

Wei Liu and Paul Durrant are listed as maintainers of the Xen network
backend driver, but neither of them is active on it any more:

- Wei Liu confirmed by private email that he no longer works on
  xen-netback and agreed to be removed.

- Paul Durrant stated in his QEMU MAINTAINERS patch that he is no
  longer actively involved in the Xen Project:
  https://patchew.org/QEMU/20260224112215.83355-1-paul@xen.org/

Remove both from the XEN NETWORK BACKEND DRIVER entry and add them to
CREDITS for their work on the driver.

Thank you both for maintaining xen-netback for so many years.

Juergen Gross, who has reviewed and fixed xen-netback patches for a
long time, agreed to take over as maintainer. Add myself as reviewer.

Link: https://lore.kernel.org/qemu-devel/20260224112215.83355-1-paul@xen.org/
Link: https://lore.kernel.org/xen-devel/73655b31-46ef-4492-aad0-11302e3c30d8@suse.com/
Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
v2:
- Do not mark the entry Orphan; keep S: Supported (Jan).
- Add Juergen Gross as M: and myself as R: (Juergen).

v1: https://lore.kernel.org/netdev/20261223020640.119272-1-chunjie.zhu@citrix.com/

 CREDITS     | 8 ++++++++
 MAINTAINERS | 4 ++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/CREDITS b/CREDITS
index 226a71e45edc..e7b4a740c0f2 100644
--- a/CREDITS
+++ b/CREDITS
@@ -1116,6 +1116,10 @@ E: cider@speakeasy.org
 W: http://www.speakeasy.org/~cider/
 D: implemented kmod
 
+N: Paul Durrant
+E: paul@xen.org
+D: Xen network backend driver (xen-netback) maintainer
+
 N: Torsten Duwe
 E: Torsten.Duwe@informatik.uni-erlangen.de
 D: Part-time kernel hacker
@@ -2496,6 +2500,10 @@ D: PCILynx patch to work with 1394a PHY and without local RAM
 S: (ask for current address)
 S: Germany
 
+N: Wei Liu
+E: wei.liu@kernel.org
+D: Xen network backend driver (xen-netback) maintainer
+
 N: Christophe Lizzi
 E: lizzi@cnam.fr
 W: http://cedric.cnam.fr/personne/lizzi
diff --git a/MAINTAINERS b/MAINTAINERS
index 479a7247f94b..87b516f6c438 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30636,8 +30636,8 @@ F:	arch/x86/platform/pvh/
 F:	arch/x86/xen/
 
 XEN NETWORK BACKEND DRIVER
-M:	Wei Liu <wei.liu@kernel.org>
-M:	Paul Durrant <paul@xen.org>
+M:	Juergen Gross <jgross@suse.com>
+R:	Chunjie Zhu <chunjie.zhu@citrix.com>
 L:	xen-devel@lists.xenproject.org (moderated for non-subscribers)
 L:	netdev@vger.kernel.org
 S:	Supported
-- 
2.34.1


