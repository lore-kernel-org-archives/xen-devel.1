Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D24606A31F
	for <xen-devel@archiver.kernel.org>; Sun,  6 Dec 2026 20:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=a538j+Kc
Received: from list by lists.xenproject.org with outflank-mailman.1516891.1705780 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaIw2-0005ru-Pr; Sun, 06 Dec 2026 20:34:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1516891.1705780; Sun, 06 Dec 2026 20:34:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaIw2-0005rj-LE; Sun, 06 Dec 2026 20:34:14 +0000
Received: by outflank-mailman (input) for mailman id 1516891;
 Sun, 06 Dec 2026 20:34:12 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xaIvy-0005rd-Ui
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 20:34:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaIvy-006a2P-0g
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 21:34:10 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b15c685-2eae-0a2a0a5409dd-0a2a45029474-32
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 21:34:08 +0100
Received: from [52.101.228.116]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b15c6bd-4900-0a2a45020019-3465e4748020-3
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 21:34:07 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB3637.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:3df::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 20:34:02 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 20:34:01 +0000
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
 b=Up9cJUm+uhDaE6sDxPUleWBcA940sZwEweauFLRCl15vfUKY3P1ek7ZQFyrRvbwoq7XR2CoLjLEAU/ky71Oof0s9Xgm5CzCuqWwKMy3OJjppMG/L0Qvso8aRu0tmvr5OxTcgZAlU4cSpVDlVC2bY0SyKcxhM1IrQbhHSIQpIiD5RW+P+FksrkdrMksAqRpmCINFthzEeEjPASlB6IFIUu4dfzHk/T3J25xyQxvtQDw+QIoa9lAadCIrLhkisnDSU98E1EMGi94WFsIvV9stBYBCnltjmhEKTS8gRDtL5xUqXGIhgEYPTI7ISaYXSnyVETHXL+XGGMMY20HGu+eKWzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wOYqKz667es9WNkLUJndKQu0lnPkBUiSjPyBneVHgs8=;
 b=NhVyYznT4KZw09uv+0/io1Da6U6MCf0tGhf/gast/OlsBAdvXMqyS66y5lhVODQLKMWOzZoW1EMoh+o/OWZ8z5H0/R4MVGOhMRtepIX550Ylmzqz7E0dui3Xrf7+BcVnlKbfdE27Z1roN2VM+Eit8y2psvCmDD9jG9SG3ftNvWHGSY7kp/48Q5O5T/LQLcDQaBarWHK5UhUQPDUdXwbAswnFW/wmPnAKTIWEMGZKgP29BRIk7tmA9CDznk3gaj59o5GHcoo6i4yZmRNuup6yJaKSxgnGG6v7fzNQ/qByRiAoReXyBK3hd4T2ZDaqGGxPPFqN1zflftzYCW+NnL6wGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wOYqKz667es9WNkLUJndKQu0lnPkBUiSjPyBneVHgs8=;
 b=a538j+KcXJAQhI/+HGCwSQMp8GhfX3T2QbOk4DdggW9qtT7woWaIxj2FUn3IOafV0J5W7fIBfnbnDKrdU8EkzYojIJP7mjoMy8j+KrD41X+HRHDX7d0jwVRb8/UC4bMYxLuY0PHCLGbXiysUlY2bSarh0pMcDlyXI+GGY9SPAgE=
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
Subject: [PATCH v2] xen/arm: acpi: Fix off-by-one in __acpi_unmap_table() ASSERT
Date: Mon,  7 Dec 2026 05:33:43 +0900
Message-ID: <20261206203343.266354-1-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYZPR06CA0001.apcprd06.prod.outlook.com
 (2603:1096:405:19d::11) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB3637:EE_
X-MS-Office365-Filtering-Correlation-Id: 178eed8f-bce5-4f9d-f85f-08df53d8435a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|366016|376014|23010399003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	CWCxkkA1J/UZKkVTF1cKHTsV4Tqr2I3SIW8+Jj3i398UYwpZOCm8oVdFSP8L6NwLjmenHYVIQN5ngQmveg+1RX6fg9EPdUF9qGMvRxXBFEU/OMyn6eKCOqRA4K0qCamtOygHyzhKk0FW2SSC4U+HW51BsxJ9cwt8albc9ZSIGANJ9WIGfL1tL3NYLGOLVsdjEaRslzkPkCP6bcX1R+ZxFAvKqrbX0hNYLqZgAAc5wbN+MFlhffd0h4m0zBO87SB3jPcm6uPWB2erhzmehMRLbUWl675Mu1EDMRCJPt+BO5nAKZKhooR67rUQp28NuMjkiGtNKQtWusi4I3Atfu4FuAt4tz+C5tozeEQfsz162qhZRnRcTUej0x4H7lFx0AQ9eWbwc6v1PFSffYXGByMca+MpFFxyrHolAdEXlxMIUJpTpwa0khHmzv9N/fE2ndJB0mtf1jRuEvaXXM0lJKQ7pWV2jgLW1o5Hfrcfw9oNGBBtPi4/MKktSVn8ZD8PVjCnTG1NQ+kXDtsrL6GBUyY3l3s250fRqUebQQa2wj9gbRkjuPV2n+Hqt0X5sqXbxf3E0vxB988zwsj9F2MTl7mcwh0zcHt26OG8v4U9C8wk9ywAztGw316WYiYwOY9DUCp/LEJNj5wUxf0O30TMFMTk5n48AAU02a0urBsKoZx1ong=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(376014)(23010399003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(18002099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?y1rGX7Xs7btcmIwaKpKOFWyHaROV+EQElrJoKI2DKDFBiLTUZ1ijhqUQvQV4?=
 =?us-ascii?Q?hP5PkuvmSpFayB56wf1u9VoZYGbKTgAHoktQy+5H6B7oyvQuFDQEMUFReuMD?=
 =?us-ascii?Q?5ZVPRVEhWnz/xyZ7dx/tjbr4Z2ifNcgYM30BdmXnIh0vD1ztkm1XLFrm9P7W?=
 =?us-ascii?Q?QM+Q1f2+n3y1ZA1xyFZ++Wv4hNjulTk9wMooYcoXhFpnMppiXKZ/UPSLdsIv?=
 =?us-ascii?Q?PchUPLDDG0TzWgh9zMDX/KmQAckgJrL8rXLek6XU93JvLAEiQsFQXi45l+Z5?=
 =?us-ascii?Q?sKFI1ZCdidnj+T1iduVdrDpHY9rTVP7p5xvxFN0NufPTSxsNRKCRqsL3/3ce?=
 =?us-ascii?Q?33yx/G9hwIRvyDc3jy1WSO+J7ouOVyfpaki6NoDKI+P1dDyS8mmw0ilhwoya?=
 =?us-ascii?Q?/IXuI0STihzw3SRLKo3XHJYkem6DoYB2ZRDy6exWh97cRlvGZt6Cb2x/ytPm?=
 =?us-ascii?Q?JSshrINbE1PfssqOvrMFCVGgXQxRpsMPEQsg7N7Q2KL3TtZ3z++DBpf8CWEr?=
 =?us-ascii?Q?w/lhpPoE3j+wrM+FdoBEW3cIMzjy2UmAcgM9zuoW7lVboLlu5J61CY5ltzx2?=
 =?us-ascii?Q?knFLWxChtZlKnGVhHXiJ4Qn6wukMNzVWUKMiuRt7z0mQ1YoC1akI5BNaOTNG?=
 =?us-ascii?Q?IGWA+Iyu8ipPdWukcMkFChYhX4VxviPuQAOPrurSa/kTOVO3Ut9GkQwjTRif?=
 =?us-ascii?Q?Q4ju2zncghn8ImTBjDUe5PTazyqqBHtADVRVeRifQyEpDGFJFQIc5DzWhIGD?=
 =?us-ascii?Q?7YHRjSRLO43eWyKCDHTpsktQAkgq7NJDP8MPAyN4hfRLHdhy7ypLd4TYWapq?=
 =?us-ascii?Q?KL/8Dn6NIP/rReBR7/Mm2e4ziBVwYNbqXkyYkYTSvyT9W4W+mmG9CbsfSjb3?=
 =?us-ascii?Q?sfKCRpfbi/s/1bVWG4MFMkQb9Ywra9sG7JHQ2be3mwOl5Z9IemQtU4MQSIxv?=
 =?us-ascii?Q?Fg4ZSLob0Zi/j9/IZihD170s0uULOllUJphOHdAsccD93B/nP2xjpBm/7EP+?=
 =?us-ascii?Q?fbImBKqIzbpcdTMK0/WQjIVQBdCyZ9Y5IzmdM0wfyAPkgBLrhB17EhG856rB?=
 =?us-ascii?Q?tQ/Kc6fSczrAWixTCUIN/IE+qLfGB7CRXXYUbCC5cVZalvuNBFOOt0PpVpRo?=
 =?us-ascii?Q?dJM5b8dZGF4AlousepkjEjYtZXzBlprHCKJEGyi6t7uM1nDQMnWyirvjRKHm?=
 =?us-ascii?Q?S42x4SqmlcVv1TsjL7tTAdbrgJMHm4RPiqshkQ9ZLPQspDj/9/ZSUN0XVM1P?=
 =?us-ascii?Q?iPBWQ/PBwnirCsE5mw3JCWuI4KKE6G9T0tlrFu/lQ3s6R2b/rPpHjXnVViuG?=
 =?us-ascii?Q?OAYSh02JTmUGVW57nyhL1JzSHZkkLUycEixoRuAwVstgqb9dJoHR1AxDBBDl?=
 =?us-ascii?Q?Il6fTnhyzdlgne0EmDEnvlfRdJlUGI9S/Tlk/gKnk/xYE5l2L5a81h4zRw3I?=
 =?us-ascii?Q?GfY0O65uXV5PobsGebqOans41stdiDc4b5iuREPuNSlj+ad1nu03Xr0RQw6a?=
 =?us-ascii?Q?NSsRfXvdJhSGwdnqSfhOHyw5glZgqpSVQrkkPs4Td1zU7m4PF0AJ03SFJMyf?=
 =?us-ascii?Q?r88CRmqh72ICDN85qREilC9PiTKLDGDuT1kF/fVBOddc9wsqbvvGdXlRfjVM?=
 =?us-ascii?Q?P+BdDNDsvyBMvUvk4QPJjhUGVmYfuTBFN9kHhleyiCXlnOon/IcwNReptnVe?=
 =?us-ascii?Q?LfQDarOu3sazNhniYhSdQkvBWT15s6tnMoWNePcz86G11bny7bXaE5Ro81P3?=
 =?us-ascii?Q?7YqMBI9fT1KoF7SI6VaXwxtyl7JeaumSNrY0fZhoasUHnNvOl4V73rzV7Q/K?=
X-MS-Exchange-AntiSpam-MessageData-1: quSs+Rh9TLxWhA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 178eed8f-bce5-4f9d-f85f-08df53d8435a
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 20:34:01.9148
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9Ndl4toMmvUOAFlsa13f6zNDQejo8X0QEv8dUxscBf8o8ppzljE2onV3zEZJaYFPrq/Kh/lW5ycjAELmliBSGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB3637
X-purgate-ID: tlsNG-720697/1796589248-331926C6-5965C476/0/0
X-purgate-type: clean
X-purgate-size: 914
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An ASSERT is triggered when mapping and unmapping a table large enough
to reach the very end of the ACPI fixmap area.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v2:
 - Updated the title and description.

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


