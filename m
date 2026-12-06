Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7765C606A322
	for <xen-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=k6ribxZt
Received: from list by lists.xenproject.org with outflank-mailman.1516739.1705770 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaDNF-0005KL-BB; Sun, 06 Dec 2026 14:37:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1516739.1705770; Sun, 06 Dec 2026 14:37:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaDNF-0005KE-89; Sun, 06 Dec 2026 14:37:57 +0000
Received: by outflank-mailman (input) for mailman id 1516739;
 Sun, 06 Dec 2026 14:37:55 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xaDNC-0005K2-Hd
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 14:37:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaDNB-00Cv0j-Gb
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 15:37:53 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b1572f3-e002-0a2a0a5209dd-0a2a4508c37c-40
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 15:37:52 +0100
Received: from [40.107.74.89]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b15733d-f659-0a2a45080019-286b4a5985b0-3
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 15:37:51 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by TYYP286MB1689.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:112::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 14:37:47 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%5]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 14:37:46 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qACct9xrDUhRDNoF7q7CalbbIh+botIbfayQREqDTk72O4DcUc24c1r9u8POcQyIkwxpwqgUJfhXMMWtQZijm6TL+7hGtpL9DXFt9pHIQLVSVf9ZNfRA8T+99Y94lQCYJoJf70iCXGpTG+dx/xyiqkhGyG27FFVf7mbHTodCAVt6ZlBXQgHbzVf3dLs9tnS980pISVWRCxX1CuXEvHwatUvRaA68j5Y9mot/pT2Zc/mbZJJMVIQgpaIR1UBYTiZTnOZY0AVaE3Ce+JGuzsqg+ahGCeutftEzHLOPtllilK817s6j4ISeObg8u7Rq1hmAlj/KW8K/slGCV+I3uQG+6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kq6iYGvfK2yX99Dj0rhnXB9LPQJBk2d3/oSUgTCiymI=;
 b=WxqAmQBjCS4M9vYQ4xh9ejKDPB+xcG59pOTp8+bbBY/qKyLh1/YrQCRBS3oDrqHGhJuPswMS5V1ybQ3YGFKzVyFNYY4RHyRnjDBzZ1OL/jpWlelnub4J5974+AD9p0hNwpeTqWyj+xHqv/I71SFWJYCTIqDFRNXDIu7UACed0WmHWmJjXerkXdi2w37lLBmBEAJgPmNA3uYYTfd1sDP+UlMjNbDqT9Zt0oppY9fXlP4iebOcvoGUm3/qSE4JmFcikYJ37pwX9CL8TT8fOujJn0r2m9B6FMJrF7rh4lCull577MUw+C6rK+YSsav3XxgrnlAph1mFXBneW8jH0J0EcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kq6iYGvfK2yX99Dj0rhnXB9LPQJBk2d3/oSUgTCiymI=;
 b=k6ribxZtWKN26uSoMeILu2DiX3voTDQ1g/CJVPve/lDbVroMiIcjz3nJUqzI5g3uiJBxYazZWN1/P25voAtbO9XREH8mWrq3oz2Shd0iJoINmzWFxgOo5eFtORJVVJLIgwKhBhg4fJItugu0YvWxidIRxppTbqizFBOE+E477Fs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Ross Lagerwall <ross.lagerwall@citrix.com>,
	Ryo Takakura <takakura@valinux.co.jp>
Subject: [PATCH] xen/livepatch: Update data->rc on schedule_work() failure
Date: Sun,  6 Dec 2026 23:36:35 +0900
Message-Id: <20261206143635.240280-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0289.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::14) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|TYYP286MB1689:EE_
X-MS-Office365-Filtering-Correlation-Id: d7bdca40-8fcd-4a75-973b-08df53a67eea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	jeOdGIcfc+ZmIP0fBFbsGNAXW59zEO97pW1cpYp9sYyZ7x9Hp8yfEqVq2grGGd9ZZhE10sAk4PF/orcgOIspd0dD5g4qCZXFrjg7dxrQGpksPYKvqMarQkSmeR2r4Veo/UvUT32Ltp7KdxT5Z/Q3EHPyElfzck3N8mZ5mJ3yx+aGjGPH70BrVgquuQJ5Qz2AHbiAw4GWwBExOO504jSzvGJCXD1IqwUQPKat7BBelNs2UlqLB9es6blQ7hjzP6XwQrFwCZDczWJIlMJPHVbJKAmwB3N6zOr6v2YKIFLdhT+lKQTqhUW7nb9AS0qpIUtZXvnBEU8femTg0OwxQXlz70Fywbk/lHHw4i3+S5nNDd6ORiZTxOeQ93I+NBfUWDzKOPq6TY3p8o5LW3z59hal7Se6TpR17KgruGu5zp3tJwfhFg8BhwrIhE8+2CW9btzse2EBPDVdgd6XMxytbEv4rCCpv1IalFFSAn+cNSt+dJXlW1tdMZTBVTwAYOkhi6EF6h8oQq/OAvK9wtPmKU8gcCuEBr+Acn1/ACoKB7FFUdYMhWAPn5AFl+fJtIN3oR7cx3VV1e2MYw0KgYpWBzIyjgb+8LdhgfAR9mvJ3+qWqIzXuvpO2dyJIqH25+cJAKsaLBZk0qDxmLFu+BSa895EdJexGmJ8RET/slW9Qhwh7Mo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f8j7QRmyy359SByjfQ2dHmjcU5IGsySVzOQj4sI5tmnw+5q93wnI0yOS1NHH?=
 =?us-ascii?Q?uMmm8r0OMaQLfFbi6DCTJCgo33Y2+/64M7DCa7KrhPkb+JMz/W5hkg5V8iYN?=
 =?us-ascii?Q?xmq26lJlF8fTRx0vPsvjSzUSgjrsRpoX6ZaKIJ3kX+/MaL94K/3SVZdBDsj8?=
 =?us-ascii?Q?IVlMtr6Wwu6zqqvS6rkPpqwerUr9JYQkgTJt9fgolbXlcHOxkaNhBfJun6sg?=
 =?us-ascii?Q?5weaa5JfhzqD0LQOD8T2mUUSZgXjVGnCJNovNtKDpLAti/fim49VF9Qjv3Kj?=
 =?us-ascii?Q?hB5An4oCYcw69SARiq6sRYOn+n+NcBIzeGG8SmKVWDNqsTgtfivLTuO4r6GO?=
 =?us-ascii?Q?HqeVas3IUnIgow6BZVcmA1tnSN0k2LbLBSUuMzT+/7tnBqMlT8Jcc5YKc1HD?=
 =?us-ascii?Q?FIlu0y6aWevAv5EuZe4Hi3JJJms3dwnByeWiAbWr+M0gnH5iplehYV6OEfxu?=
 =?us-ascii?Q?W0l8HbzkIkFH53EjWeTQDJeb1JLAq0fKwBLVR4kmzR5oimlWiRPV7TFq0u6Y?=
 =?us-ascii?Q?22d8JBLQHQpX3zYLTiuD7t2p4DpdG7yTSiMr/d+pZi1i8vmBYSufjZ6Xv5fC?=
 =?us-ascii?Q?IAZmVOIy8KV/c4M4qMrqrDiWRfDz+Mx+pw1VJCBX0XOjy9Xuw6561ZNkqcsc?=
 =?us-ascii?Q?WVKOSowWzvOINJ0waBlm/CYsckMonHxdXrE9vXM64CtKtwe5I6qAFmqUjBt0?=
 =?us-ascii?Q?n2ERTZIOAVKiOTtgBudv7BBu11yZQZZ16VeTZq/MobiQHTHed5iZ/dJs8RqN?=
 =?us-ascii?Q?zMf01sEQUJIIhbZKFrNRWIhEF2/Ue7bvBhBsBGTxd9OZ9cT/DZ931BJpyiCA?=
 =?us-ascii?Q?CtkSOdb/ywfP+QnSqDJMYKCDfu5hnvfmxCxhC/BkxKLWTxGc0G9eYhtfKf6m?=
 =?us-ascii?Q?gsBdwizfZEwTkTeEQpWtqWNHaQgdOEkkHDzQWEBdrDn1Oe/zXSPwGYBerjaJ?=
 =?us-ascii?Q?Xk0/qh2hq2wAM9BSAOkLHz/6NPy3b5+L6f3GtNOx16qximUhr08YASsD7Rvl?=
 =?us-ascii?Q?PAiGFoXIggCq1ix49nj7RjySZhfZ+BFsc0xZtIGKv7kgCBx5pjY+WUir0Qj+?=
 =?us-ascii?Q?9ps+5yYOEv0TmwOl6m9xKl5brh8oX9mE+ShNg76gT7sO/Az2L/3eWTWJOCdT?=
 =?us-ascii?Q?nOBYF1msIrp2uU/Po4Z3fW9i7j8nZMU38MLK9kyiAgtN2pdvFp+fIXC+HdIM?=
 =?us-ascii?Q?7dvMnYP0aD3/E6lvF3qlTVSDgStT8nTrx6UhrCSYQAQ02oTwXVKXoqPKmdvZ?=
 =?us-ascii?Q?Y3s+8hpF9F3erPPWlzxzHsyS7MBpAiB+dV+6x2rnYPOYXX7rlqv3+lKeYw72?=
 =?us-ascii?Q?sNGYVdHO8/DMFUsOi5symfPLZ01HDLfFZQ8/QZTio1hSf+M/KJ3c4hAJLZoH?=
 =?us-ascii?Q?nzLH5nyf1n25ZdVZZlGj+6T0eBdyX2i2KtzG1xRmz5oxzJOhsaR2lxCiQH87?=
 =?us-ascii?Q?tUFOWMRr95wePQm+t3BVpt3dH4iTKZbKd34QOPim2T9sBV5KsccOfG1FaTzw?=
 =?us-ascii?Q?d80MY/nLiE9tnqbE8KKnlSnCBJskr9pIvDUzYK+oZX01WpOo6bZVekggWCV6?=
 =?us-ascii?Q?2LNrZgzTHJM21mKrXCtJ8Z8ZGKlCr2fSp/D3LM81f3ntbDPdo4Emp9ABrb4t?=
 =?us-ascii?Q?Pj2QRzeD5n2q3PrUclVh+aBayaY6D9/FEE9Cg8kdSw9bnhnVTRjcMiwdD8j9?=
 =?us-ascii?Q?PmJ7oTwGQi0y9u8Sr/uHfrB9M1QfOMLD4XZezsNzuZOlXHTg4h/qYbIDECfi?=
 =?us-ascii?Q?deLHx1R5yQ=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: d7bdca40-8fcd-4a75-973b-08df53a67eea
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 14:37:46.9322
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3fYi0XzofZKfLpFW4QRV+BV76abVjfqx8wSgKa4k3JK9qoaYYQ2Ix+/WxhNMExRS3O0GbWhBm2BwUaTw6anOxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB1689
X-purgate-ID: tlsNG-c1860d/1796567872-D755C87B-C1C011CD/0/0
X-purgate-type: clean
X-purgate-size: 1767
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Livepatch sets data->rc to -EAGAIN right before scheduling
livepatch to indicate users that the work is in progress.

Currently, the status gets updated depending on the final result
of the livepatch at livepatch_do_action(). However, it could fail
before reaching livepatch_do_action(), namely when scheduling the
payload at schedule_work().

Without reporting the failure, user will be left with the incorrect
status showing that the livepatch is still in progress even though
it has actually failed. Update the data->rc in case if schedule_work()
has a failure to report.

Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
---
 xen/common/livepatch.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/xen/common/livepatch.c b/xen/common/livepatch.c
index 38d0cf8635..3d0e3bcf09 100644
--- a/xen/common/livepatch.c
+++ b/xen/common/livepatch.c
@@ -2090,6 +2090,8 @@ static int livepatch_action(struct xen_sysctl_livepatch_action *action)
 
             data->rc = -EAGAIN;
             rc = schedule_work(data, action->cmd, action->timeout);
+            if ( rc )
+                data->rc = rc;
         }
         break;
 
@@ -2142,6 +2144,8 @@ static int livepatch_action(struct xen_sysctl_livepatch_action *action)
 
             data->rc = -EAGAIN;
             rc = schedule_work(data, action->cmd, action->timeout);
+            if ( rc )
+                data->rc = rc;
         }
         break;
 
@@ -2177,6 +2181,8 @@ static int livepatch_action(struct xen_sysctl_livepatch_action *action)
 
             data->rc = -EAGAIN;
             rc = schedule_work(data, action->cmd, action->timeout);
+            if ( rc )
+                data->rc = rc;
         }
         break;
 
-- 
2.34.1


