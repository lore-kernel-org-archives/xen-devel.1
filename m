Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B790C606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=XXBiHDO0
Received: from list by lists.xenproject.org with outflank-mailman.1509782.1702395 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhE6-0006e7-LH; Wed, 02 Dec 2026 10:06:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509782.1702395; Wed, 02 Dec 2026 10:06:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhE6-0006e0-IS; Wed, 02 Dec 2026 10:06:14 +0000
Received: by outflank-mailman (input) for mailman id 1509782;
 Wed, 02 Dec 2026 10:06:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYhE4-0006du-II
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:06:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYhE3-00HDMs-Ux
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:06:11 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fed83-2eae-0a2a0a5409dd-0a2a450a9ac8-38
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:06:10 +0100
Received: from [52.101.229.139]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fed8f-f2d2-0a2a450a0019-3465e58b1052-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:06:10 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:06:05 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:06:05 +0000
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
 b=ZXVx7UerjAn+FGvaevO6v2BuIEO7zuzrxVZvsZEddxSGXnVnmoAcTftblDkZ6iAA17VM1MqorM3rPfTfok88/RbtJUG+2BsoCE+2keOHJkYwrIF8EYnmP0kNChnJLlePqwJGceuBjmeCTs5gHHB8iDQ6NVq/k8+IaS/gv/oVa2xqmOeo0otyeoSSihAnCqu21TEGKkiSRo5Gir1VXiN7iXcox94m2/0DzPQAvUA36VMC/3i+zzwV0lHU0o/7baU5Na6cdZiWEWXppieGMsyUQjoIFcajuEVLIMSG11+h1vgeULyh8QzGCsZzc3M7dwrihTba4eF10xbH/pq6RDmzYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4YXaAk+AlDBKeYfv0uKdfLDU1EaXCrL6vBRk/JyOEx8=;
 b=yD7Ro0hp/r7PgmMFMKoci4FbxYPyrhXdjRNXpyF3Vm3G21/4i0ZoCYtrT6gV9bkD3vqxLRqsakKTKi4tWz2sQR5QMhcJYZzQqEPoRSbqu/mkx2vSkQjDpsmKgRgf5MCnAKivOrGl1nhkjNgYYIDZbgiJn5SBfZ/UPf2HYxtWk7jnSaSJWAcbD2wcRfdC97NHHwJGZOJFbURqy88JKPvMFDLt/UUEP9gfBpFeLV9QdlonxkLIV/UAaGqxsJiIJVHSyASEqq6UwuB3RBQ1OKSWCK74XEpI4WWjbE2+sS9XzjqYacySqDVyPtmo5jjkCDpX4Ib7/1dRyU1AbEu7w+ZP4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4YXaAk+AlDBKeYfv0uKdfLDU1EaXCrL6vBRk/JyOEx8=;
 b=XXBiHDO0m9J+bKUBES8+pfwtzsprkqkOyYhj7BbJk732hdo881x8Xu0wqhp1BuE30oEApI9DG3+79I6ROyQKVALTY/Ckp46hKj0YO7ckjALA41f6oq8qPsi0yF+B7SqRk8GrdV9fAxK+s6bZn/MFKDK/nOClbH2p63azwFrHYxA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm/acpi: Crash when unmapping from the ACPI fixmap area
Date: Wed,  2 Dec 2026 19:05:59 +0900
Message-ID: <20261202100559.164564-1-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0237.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c7::15) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_
X-MS-Office365-Filtering-Correlation-Id: 814b818e-51c0-406d-89d5-08df505be096
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|10070799003|23010399003|366016|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	yUm9iX5i1oVluX0v/bDSmvTaduapzmYGHB8vyT5lu/sL5Mi1eNpo48ibVevygx8B6HmcsY87AqnPluQCPFbFN+9GyNj8JaXyx8WcdezcLVxfnn2DwUSYyad5zmLz3SPQI+/QAERrUcV+7IUIHdkObdGCKFc/BU4T4BTLEOQdhjOZEgbShLSnxVXp1EmIHdsGa7Luj1gyUs3ohSNA0caAQdeNZlhRguy6gqF7z1XsGI7UCEh7mMK/KCWR6oCn6KXiJWqy/jx97ausqeVbORytiSLlZtwtcCH5fgkyLJ7SmlwItPeHczKi9kpdkBiyMdWh12p4+Y39fwsFGoN1ysAsvwwyozkV5NViy9pJUb+9I7g7bNQcluFt8Q2aCxzhXccg6Vd1lIN+ujvf+ctY5p8KYmUO0DXM1eS0Nkw07+b69MavXIKAlfJTBJ6leRj52BRPsbYPpa7nghZc0Mqfgcp/CiljpTtsHy+owZLsjO50zwtLE80R3hrwmkKx670NO4CnqpIQRCaeSlSRWqorvlwolDpKAAE2R8jwwQ/A38Q0q6pTzXTPtmOC8Iw8NNq/z94YX8CGvD/ugoeEt82AbZN/Rv79clR/SbtnvMUbGgywwoIhHaseQ/FWi/V4g4YEOXyL7AabFTYTsFe6+LifSoY3Ouh12nuJuH/5S5ZdVPNOZ+A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(10070799003)(23010399003)(366016)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(18002099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wFv+Ea+HH8d7YZM5NoQPXZsxg+oXqfNT48ofAQbBek9f6kW98oNs/1EcfTmR?=
 =?us-ascii?Q?pB55WeBkTxQHkE222yhaSnnxAFGPq2GDAmmSBLr0QMTOMr2dm3WPEo/TZ9UU?=
 =?us-ascii?Q?iIoXS9rKyEwz9GhgdsRZSYVQAa6oOjPvNVIxtx84OU/+jdBU1ouriKGRl0jt?=
 =?us-ascii?Q?l1nrUJ1nt1/UkizdA2LgccD7Sk9xA74kW8F0xP8TxTCUhljOtrxqgd29YnS1?=
 =?us-ascii?Q?o+TsH11wNmO9QaraJweiFQQKYNZ5ysHSggBiYw3vpxIniikNqSvACmoz9Wuk?=
 =?us-ascii?Q?mCAXzDXOXHcdq71FtSuXH2h9gsinZzQljAU0mTMlhBnS6AVPW7RTyTVZkmGg?=
 =?us-ascii?Q?eh/EOvs6KqkD6yMqW51Ay8I84dZQ/DlhfSXOnWlxZ+453vESmLo5PUCWMkP7?=
 =?us-ascii?Q?L8vVt3blK9ySYls4bCrXqYSm2ZJtz8CgJXp5p/KtrMVqvQfM7oybO3UrKgaD?=
 =?us-ascii?Q?vevSYATmd6R51cAxJgsqEI/TesyCHVgStzL415REK18TenFJxYr36caFSelG?=
 =?us-ascii?Q?TkH7f9+MoD40hXAV10aDa411ffljhsgHGKlwWHxPt33yXJgAhOzK1+T4IZ5V?=
 =?us-ascii?Q?d7MOn6EKqP9MXq3IJ6iVjS1DR9xcG/UJIrnEbbi21J3iBDiXGy0fjpLotYQt?=
 =?us-ascii?Q?r7Oj+OgeuRrAtj3RJ95qd/9qi9Rxi/b10mg8/WQ1DuboHMELbNdl/Ox6/QTB?=
 =?us-ascii?Q?u0zk6rxxiuRaJQF6ESoib9Sldf7GAMcs+B144/16VS3/yWYy0CNYrg1nNhrP?=
 =?us-ascii?Q?7s0XpO4YDfjkezzcYmkXRfWicBSrymNPSwh2IzKG9EgM/oF3SyboDgkHeLZG?=
 =?us-ascii?Q?WB3Vs7x7gv/aQ687g+Mf0qwKfGAYQDiYNJqYz1B4KECOlYHq6SDSw288OENg?=
 =?us-ascii?Q?zyW3HiGGg4sBc2yoHeJ+n2tXufMZF1hBrjfopq3PYjCwwDcrcO6BNA8tRR9r?=
 =?us-ascii?Q?740SY9IG6cVEAQoRgAFqinRgxHQ0H7fLwktaIsGMwQHLtNggzp5/VTRsqjNZ?=
 =?us-ascii?Q?ujDMfN9h/ymMeuhORq4z4iSheLpvWg/Ry+md5XnK5xXfDg6cURBzyUKLYB4e?=
 =?us-ascii?Q?Df4mElgb7St+UwZjKgeaMjhlwHVaGU4Md8TVDcPvdnIuyExu2dp3L1O0YDmN?=
 =?us-ascii?Q?F6gu7GEWfx0/EKC7pGXyhGR8ZyzfwB3iD5bIJuCjGTcmyA7Zf2N9UzlZOYRR?=
 =?us-ascii?Q?JmVhWJdETvh2kfhLpWeEdfXeRv4MYC/336tmh8iaybAZJ4v4aw0T2VJfnz6D?=
 =?us-ascii?Q?3NwPfu1O77G2bOArD0ZTDUx+k8bWlsbOXJrxq5KuPImWLqq4myJqKTQe9WOV?=
 =?us-ascii?Q?LFzEnO3ppUvA4Z35XxeHVDyNC/8fi0wtn0Ap+DlJUgtDIyiuK3RQU38Xiv+a?=
 =?us-ascii?Q?9CWEPSoCLWN2kp7s4JX6MhO51YsUoA6PO6oAmPdV/PNdF7O9L/ocKbh/TRn+?=
 =?us-ascii?Q?OqsyjG2qjpRzf6PEsRfgjcNzJRy2inRT71t0ooRcgZs46uwg5lD72hTDU6Cm?=
 =?us-ascii?Q?LKPovNloxmsB8mRCYRm0bdOhD00R5DDWSXLnQhgPsK7MRn7B+vurxKEDhZXc?=
 =?us-ascii?Q?kaqrf0CC4Rd6E1y1wkSNzD4+x0JZnr/kRov4gu31UUgBzjuYspYspo0tYf0A?=
 =?us-ascii?Q?uzJ5+7HeGdjrpvneyphe8lR66rwollwbNb+fxCblOiwqLaUrIN6Tui/dvpn/?=
 =?us-ascii?Q?RExk2qTgHv+UHo8IXaMPVHS4Blq49dx7ZR+cOwEN0/le4ArJ3MTukVp6WUrt?=
 =?us-ascii?Q?KyHBS3s3D/JY1H5wHJOT+nCtPLrEfLNJJKVc+dbSUKqL9jeI+exylJwmRMoG?=
X-MS-Exchange-AntiSpam-MessageData-1: is/Hi5ou2cTgBw==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 814b818e-51c0-406d-89d5-08df505be096
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:06:05.1476
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PjqkqH9udwd57sK4uA2AZUaKsPjtceI+twViusZMK3Si62oQUAIYr4vfZ3ScouFmxgNrgEQPad/+ds6ghj16XQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7222
X-purgate-ID: tlsNG-4011c0/1796205970-51CC3CFC-FD73F9D9/0/0
X-purgate-type: clean
X-purgate-size: 959
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mapping a very large ACPI table may trigger an ASSERT crash in
__acpi_unmap_table().
This happens because the boundary condition used to validate the
region to be unmapped from the ACPI fixmap area is off by one byte.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 xen/arch/arm/acpi/lib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/arm/acpi/lib.c b/xen/arch/arm/acpi/lib.c
index 736cf09eca..026bce9b73 100644
--- a/xen/arch/arm/acpi/lib.c
+++ b/xen/arch/arm/acpi/lib.c
@@ -84,7 +84,7 @@ bool __acpi_unmap_table(const void *ptr, unsigned long size)
     ASSERT((vaddr & PAGE_MASK) == FIXMAP_ADDR(FIX_ACPI_BEGIN));
 
     /* The region allocated fit in the ACPI fixmap region. */
-    ASSERT(size < (FIXMAP_ADDR(FIX_ACPI_END) + PAGE_SIZE - vaddr));
+    ASSERT(size <= (FIXMAP_ADDR(FIX_ACPI_END) + PAGE_SIZE - vaddr));
     ASSERT(fixmap_inuse);
 
     fixmap_inuse = false;
-- 
2.43.0


