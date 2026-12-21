Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C3F606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=aMd0SZWh
Received: from list by lists.xenproject.org with outflank-mailman.1543856.1719196 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSp-000159-M7; Mon, 21 Dec 2026 11:21:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543856.1719196; Mon, 21 Dec 2026 11:21:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSp-00012U-9a; Mon, 21 Dec 2026 11:21:59 +0000
Received: by outflank-mailman (input) for mailman id 1543856;
 Mon, 21 Dec 2026 11:21:58 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSn-0000aY-Vj
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSn-0057vu-CG
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:57 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bc9-bab6-0a2a0a5309dd-0a2a4509e2e0-32
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:57 +0100
Received: from [52.101.229.120]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bce-be1a-0a2a45090019-3465e578ce35-7
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:57 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:49 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:49 +0000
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
 b=PO+lD5z4H2vvER0nwrRDk1HKld+wjl03pOt/kgkhKA8vrbpJBC/gxJ80k6HDY03dvRj4G0+cM+xUphfEthBFTin2fYwlsqItsj/vReKaSd6m2GVy3aY6zk+Y4JNeUtcdN6kljOLGdhy+yufXWUoPuS/4K7rwlF4NwjTdOrjc/zP6XqfVGi/aD47Cngic70s/x58uJXNa4QLAD7/ieJ8OZ/M6FKMU7qIItX9z0mBZS+z1NAVx9/eEZTH1rsg+7uy6Gq0938b20cYZRB5YaInW0LfiwMpVgl2yFi3SCBYFAW8a7HOUbGQ/j6qZqUtjmRflPDMWtPJf4afnkvl2lIEpXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HIbuTWkG0e+1EswnfTENs0vMgli2uRXvTNjQFHQ6vhc=;
 b=fh/oRDQsChi2dVrVgVUShg1AKEbAVpEtZZbRMtlJP0/CBISOpUsXjcUH1OQEpcybnROcYhTBzvMm5iLkpM/bf/pxLpxBHSWU0ChzjPOqpZymPww5ebojsd00vblJRxzRMb/Vh5MGFr91Se/9ssvZhBV6ldH2vgKq/3kc11bEZFZP47bopbyQ++oaejjQB1JlaX9nCR7Aiq4qFsIn+tevUOcgr5JRS0z+X0AaCaFeQ4uTCoNkxae1SXPflhcdN2JKcYCGl14sqb2zVdE0vZShBpOtJGKBVaF52w3fYP02uQ7R0pXPdCW4quvz+vu64cN67cZ5HEYyKYk0lIYi5v6yJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HIbuTWkG0e+1EswnfTENs0vMgli2uRXvTNjQFHQ6vhc=;
 b=aMd0SZWh4s6K8m0yfICt9eN+lAgT2m0DgBThQX+6zWwBWNmn95viOy8sp8ZdOhO/JBSrQ9P7CGULBuHekuATl2vqkPkfzYlKkJFVyYThTgEnih5NatSUnz9lVZ3zDhGD4serq28YsJHUC/8N+frcUmonGJl0cS7+panhDVy8Mik=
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
Subject: [PATCH v4 09/30] xen/arm: acpi: Allow __acpi_map_table() to overwrite existing mappings
Date: Mon, 21 Dec 2026 20:20:45 +0900
Message-ID: <20261221112107.338468-10-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYWP286CA0026.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:262::15) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 75091628-796a-4957-4a47-08df5f549a9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	ekQggve4XbIzcox0hoS4QZDh/2vNSQpki7rklEIMGz7Sq9e1TtmLvJB8PiQEDal6E9XUMnJ6TG3UrZx7VGhjZ9W/ewdPLuzeyMAEpyt4mBftlU3S6j6Z6AUheNIG2wiAsPNj2KUnNxygm5BHCRkxkeU3i1/FX3I58IplyYn3aRPOz7OG8PncecNJw3/KOy1H1ryH6Cvb91NrVD+JjUcihjx2xAFiMyNngSSZe9T4J0hGaFvKj1t8xAHesoD/43JNNZmgkKtg9OVaKGmuQxDjye46DzyAJE6XDs/6IyPS47hkhQSuJ856823kvopC/hK3l9VWPWQjT/r1iWzCEXBQhih9HGR7Tjavnz0Gscx6FuOfPyCxACNfw8j+K+1oLXeiwmugZUocbVUt83vKl14As4mPg47WwmFOqB9VuIW9P/0HXCmjpmB/pBB2NA6Mn/uZRCFWcXIgiwLr83a0GhFXEPNhuXLuvCXMN3mnwTAZkMEv1YCDky+/JGop+KaXrtF1ZOOWsjfXc08CUPL/2flAslRcedZmte7SetxOH+UbVHyUJzov0rS8UGHUIWzlETsfwHZhJpN+SrEbIt59fzUlltDlD+8Yop0YAdXFSHo0YOU2YTTKbQBzozYUXHmn0UUpA0PCKq6MeD5cZzEGoz+NNhtS98qnl0jeELEURAHJAhc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3f2WZrqP6eLvIazzbNBVPo7Q9laII6YhSIw44BU/77hi8VQRbsz4lVTV5TS0?=
 =?us-ascii?Q?HyvYtBsppDMqHDELrJTvCtticD+aTvGWbQti1ayqGjkw/o/G1crLTspyFuL/?=
 =?us-ascii?Q?Q9KZvFE8s4T+vY3S4D02ntcHxmN72+FVdDFK5BydFUA1ZCadQL4inz8bWHep?=
 =?us-ascii?Q?fYAWfo56RiGjazSnGYm1eEKUioN96XCTKGDsOk8Vj/VHSeUjx6NNDERM8Fgb?=
 =?us-ascii?Q?pm0Ehc2UusJ3uS3Je/TN5lPHut/PDqQspE9se+XbwSZhlFt1IcH3TdYZxgLD?=
 =?us-ascii?Q?359b7E4/yi9Tdmbvgdpq8Wf6wiFMOhzKxPk3X+IfM/AWPMEvDKJzsyyXA4on?=
 =?us-ascii?Q?QypCRWlG1lH3Q/qgex+CmuwEnIF5ANX2I4EW8ErnkoHc5Ci2Gz4+GeqHj2mH?=
 =?us-ascii?Q?TpcOWHeDUzqkLENJZQ6lNhbnAXuiJFt2GlOCG/PrJ9hWTPzhMi6nm6PXUSOz?=
 =?us-ascii?Q?iNltEw16n332CV7XtzjoVS+wogTMcY/IvQtOnqDKxCelTkBXXAb66QDPaP6w?=
 =?us-ascii?Q?h4/8YQ2ZhVLif7Ts16nPmdvZ0bQ8OSZxj7V9gDzisyp7QyNe9CKOuP+OIb47?=
 =?us-ascii?Q?4u7dABwuo0L2NPLDFRWG0kENdrJZDgYM4kiQ9A4bd3Vcx/qlz1TIi/CVeQGo?=
 =?us-ascii?Q?MusPRHVjiveMutfRtZUjV9SFDh40BahmErRM0019k0XSbBpAyJ9gWvNMu9KD?=
 =?us-ascii?Q?9JZ444JzFaWw/htyjs7Dy8RfiwlI37oYD8vFl9K3FuoG5Y51elj94nJhp9C0?=
 =?us-ascii?Q?etU7kFhVZg4cVxMR+zY0Xvh15AKHvWQZzv1s9GNxJ70VGsbAelngxJq/gZwD?=
 =?us-ascii?Q?r5XtvuTpmwX1jZR9Zof7X0iGkotUENJdLp2VZp4cUx6GbhqRand9PFMl2lJl?=
 =?us-ascii?Q?mVjwWgO1gloytItv2hehynkoJclnELRkA8e9jYvk+Mla+eEkzsTJVwDTLfRY?=
 =?us-ascii?Q?Po5mOvUWiuB3LI7jEXOazsoHIOoGPHny3pDbWnahxzJFS9sBDVb5c29DsNZh?=
 =?us-ascii?Q?Kvj6In0ZeVJ+AZj++RF3ZyzdAp8scVQWj2buUdlg3n7CcWrI0Tny9okKEco3?=
 =?us-ascii?Q?akn9dJABV26vBXzhfMBiBIJ1vRhH3HgmnU7g1sBxmPGHppYI36JShJDDf3OU?=
 =?us-ascii?Q?5KPrMeLrK5XGPEp+VEeH/nDEFZI6ph+9AsOQVgo/zQroq7uSoWqgZlgKUe/z?=
 =?us-ascii?Q?C6avQ2OJjz6cuJQVR2CuWlrZBJ/kUjdAhZ4PfY5W+vBAUbWkaMcQNx2tWWPN?=
 =?us-ascii?Q?4N3eBjkJrzhNCG57bnYRCB0N04/Tg6VcacxCiDMs8HPOlU1KllN9F8FIkWTl?=
 =?us-ascii?Q?hBVZNAcr7b5rb483socbcGdFdLi58U9XSYyobdWn/QEIhUky/dJ9i3RKeDCy?=
 =?us-ascii?Q?mkikdcBQPY7+3dd1IGJMPK70mORPv/rAmR348PZOnt5adS/+QLjN0AMVWJZu?=
 =?us-ascii?Q?V7ph/GtOQiXp9xDIrWAdSkMfnE121gCO7H1QnUK6rRh8tJHKde2KiPRvLqyS?=
 =?us-ascii?Q?gOLvvvy9NIdxBBKXfRKU8Twma6f6vF6wGAiGlwuNEwFAXYnKVg9H12Xz14D7?=
 =?us-ascii?Q?0CuzEQDaIlpI/SU1XqgjyMRNCrKanxBZ/LWq3lMe0ir7BrJlctFVdozqVkxi?=
 =?us-ascii?Q?ITLZ08joTHfbRrmegHNjzmdFQcEGs3nztR0rwD3fssFLXSHBtdfhgNUO/CS9?=
 =?us-ascii?Q?saUdyD4YHf+TXNS3zq1GYUbqRDKfMJeaBteT8u5yL8dBQxAjyhPFs5cpviv/?=
 =?us-ascii?Q?7wWlwFx/n/aqvJaOVE21z98xpOw+iPjHOVG/CexE3OOlj0RITAvUa/VDtf/4?=
X-MS-Exchange-AntiSpam-MessageData-1: 37wTATPqY0LtZQ==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 75091628-796a-4957-4a47-08df5f549a9c
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:48.6651
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mWmcFxTCJ59FImc1MFQWD59ZC3pAW/e+XjGDFSlkfK+Q7/+6BcuW6Gi1kywJa7EDzHIa6v/dZrJpcBMK+6MTxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-bad1c0/1797852117-BD4C3034-D6A2645F/0/0
X-purgate-type: clean
X-purgate-size: 2275
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During early boot, Xen maps ACPI tables into the fixmap area using
__acpi_map_table() and __acpi_unmap_table(). Only a single table
can be mapped in the fixmap area at a time.

When CONFIG_ACPI_NUMA is enabled, __acpi_map_table() may be called
multiple times consecutively without unmapping the previous table.
On x86, subsequent calls overwrite the existing mapping, whereas
on Arm, any call after the first fails.

Update the Arm implementation of __acpi_map_table() and
__acpi_unmap_table() to match the x86 behavior so that existing
mappings can be overwritten.

Fixes: "4d625ff3c3a939dc270b03654337568c30c5ab6e" (xen/arm: acpi: The fixmap area should always be cleared during failure/unmap)
Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Support passing NUMA information to Xen when booting via ACPI as well.

 xen/arch/arm/acpi/lib.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/xen/arch/arm/acpi/lib.c b/xen/arch/arm/acpi/lib.c
index 026bce9b73..cb114870ae 100644
--- a/xen/arch/arm/acpi/lib.c
+++ b/xen/arch/arm/acpi/lib.c
@@ -24,10 +24,11 @@
 #include <xen/acpi.h>
 #include <xen/init.h>
 #include <xen/mm.h>
+#include <xen/pfn.h>
 
 #include <asm/fixmap.h>
 
-static bool fixmap_inuse;
+static unsigned long fixmap_inuse;
 
 char *__acpi_map_table(paddr_t phys, unsigned long size)
 {
@@ -48,13 +49,15 @@ char *__acpi_map_table(paddr_t phys, unsigned long size)
 
     /* With the fixmap, we can only map one region at the time */
     if ( fixmap_inuse )
-        return NULL;
-
-    fixmap_inuse = true;
+    {
+        /* Unmap the previsous mapping */
+        __acpi_unmap_table((void *)FIXMAP_ADDR(FIX_ACPI_BEGIN), fixmap_inuse);
+    }
 
     size += offset;
     mfn = maddr_to_mfn(phys);
     idx = FIX_ACPI_BEGIN;
+    fixmap_inuse = size;
 
     do {
         set_fixmap(idx, mfn, PAGE_HYPERVISOR);
@@ -87,7 +90,7 @@ bool __acpi_unmap_table(const void *ptr, unsigned long size)
     ASSERT(size <= (FIXMAP_ADDR(FIX_ACPI_END) + PAGE_SIZE - vaddr));
     ASSERT(fixmap_inuse);
 
-    fixmap_inuse = false;
+    fixmap_inuse = 0;
 
     size += vaddr - FIXMAP_ADDR(FIX_ACPI_BEGIN);
     idx = FIX_ACPI_BEGIN;
-- 
2.43.0


