Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5774C606A323
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=di0Q4pil
Received: from list by lists.xenproject.org with outflank-mailman.1521003.1708535 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEk-0007ps-Kn; Thu, 10 Dec 2026 09:14:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521003.1708535; Thu, 10 Dec 2026 09:14:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEk-0007pk-HO; Thu, 10 Dec 2026 09:14:50 +0000
Received: by outflank-mailman (input) for mailman id 1521003;
 Thu, 10 Dec 2026 09:14:49 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ross.lagerwall@citrix.com>) id 1xbaEj-0007p1-CY
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:14:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbaEi-004xGi-PT
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:14:48 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d7d-2eae-0a2a0a5409dd-0a2a450ce59a-36
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:48 +0100
Received: from [40.107.200.19]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d87-f479-0a2a450c0019-286bc813a67a-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:48 +0100
Received: from DS0PR03MB8272.namprd03.prod.outlook.com (2603:10b6:8:28f::23)
 by PH0PR03MB7020.namprd03.prod.outlook.com (2603:10b6:510:160::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:14:44 +0000
Received: from DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654]) by DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:14:44 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bW8Xt5t/g4itLaLwscHmasSnrQ8A9Pm8qwLsmOOfPcQxnrp1UGbTdiNfiavsGFQ2tvsW4w4WrciObdzeiQsu2gLVy3GtDO4+JPmxW1iWnTX/lkMnoNywIVICC8+9jxrjm1SqTRW7FfNPgKD28jGOmKKjTB344MG2Yc8AWwkIq+KfOAJgUPzlklHKnljw8qu3wuO8NlwXP9QfOf3HkPOhMGrEy7cuS8vxT/8ERkGCU9X7oLzJHgaYObXzZd8cPPdLcTvo/lYzgyPmCwVjVOepji7tMZZ2KcR+mbGvuBEgUG+GcdSmz8bPSDmxoBuQ/90G/AAZi9kMwPzvmGuag5EDlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ebvq4cL5irdoUzp3RalDlDWmRRz3/SmvZnyO8CUAtiA=;
 b=nxy6bA8OLU2e3wjMyiieLMx3SYRA8nhxH5pxspA5xxxeKbwyKO+nUXVrX1zgpW3JFlyGNs4y2o/qr5udes/SrNEAkitZxTV1pnOgyR3EcQGvXehMMcGrxhV2NImrsEC1etOn9/UZzF9P/rb2RAyr44G8SSnHgZgXb9I9UXuSitSKGu0ey/2/1VICMxYEV4GfrQ3wHsPNKQNOSA0OaOiQSifMFctpKIam4OCC2D0fs3Sit0nzpev5L2s1/4fxGiggAwnIag9Ir94xp4jDLs+Q0t57rymV0M+YkxfCGqQup7zqDze+XRyocc5UbdXanSkoaNZnJiVgW6j2WJOIap4R3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ebvq4cL5irdoUzp3RalDlDWmRRz3/SmvZnyO8CUAtiA=;
 b=di0Q4pilA6kZuDopwVFP3bOlveSFbCxpZypkk+UudI0/9DT/FwkJTS5Kh1XW7UZbDpezzbWvdINowNTLF8HdIJjrHUUrgUoUOBtbZLCnPo87B959BOg7uSOH9K0OZUBqXWZF1XQeQZJ+fyGDmgVevXWXJMIEhtVDf0eEBMXgb0c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Ross Lagerwall <ross.lagerwall@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Jason Andryuk <jason.andryuk@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v2 2/6] x86/svm: Sync CR8 to APIC TPR even when hw disabled
Date: Thu, 10 Dec 2026 09:14:23 +0000
Message-ID: <20261210091428.1754368-3-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0046.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:34a::11) To DS0PR03MB8272.namprd03.prod.outlook.com
 (2603:10b6:8:28f::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR03MB8272:EE_|PH0PR03MB7020:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f55c13f-7770-4e90-c336-08df569e07a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|56012099006|3023799007|22082099003|261021121427099003|261021123027099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	COA9jD2xpGhD1gicT45A0zj+ReaXjETHDaXnkWU6jwxD2bg9Ssw4K4hzpYiKw+lfW7eN3gbxHRVrDrm+E2rZ/XJVGk38x1fVbC2j8VoFj1VKgecbg74vHO3FHimnOS4ABQR9NBi720ecYjxKql/slXC/EjHyJhSyUDnpeRlKQ+QGRZQxjLbcm6Z5Xf/CQf9EaiCnka6rkk+xEXetNS3ifKYGqoTdqy+t2tPtG1CrR/0W3AmfXs+ErX+y+yQRbE1XlD2F8dNlDOoDH4DzUgLseIFxLomPZUs/FjS6R2goBPWey2c63xRTybbK2c3lghp1M3Qj1Z/0uqRmynWcmVZoD9w+5cO7FfLBXuc2ZhfO8dJcEd2sojBtBFd7gMlBYoLeclVMmZL8BC2fXunRDVdLAhzbIBVXIu/7jDipXs9mmy3NxJhExq7n966O6CEzXSeWM/yaJlKTW6r6OMioWaKbPlHCdpbmHfpftTJzxcA9RFdseMOpJMrC6eJloQ+45jdrbMklGlWMvVy7tXfTNDjRjDzyle8bYSAbyXRVg6n1WS0f53m6eOcY+w1531RiGetV3lHpJ8D3KLNOiRgK3Y7fB3m/4VHRKV4wUtX5ZwY2SBB33eEV4emE5isoKyNqwl8OpuizSye7UTkscQXXmVivZ+u2jU7R+u1PAGpHMaH9e90=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR03MB8272.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(56012099006)(3023799007)(22082099003)(261021121427099003)(261021123027099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?S/t2U4GlBdYakTz8r/3qpWCvV316RkkNS9vXKUAW+HSkmrCHsgc7+GD47eod?=
 =?us-ascii?Q?ITqoAbw99HufdSm/h6dOEjyXVoldCe7QDQ7ggcI4YQyXb/yFRiCqrdrd8NzC?=
 =?us-ascii?Q?Z/2mpfiLG/erbCsxj6O6YL8IYNdM4dW06hdAASJsX+Do/6B9m38yjLDsrAHW?=
 =?us-ascii?Q?YeOnuG/BJe7X6IGeNkKaFM1WtGZi9jDRW/px7tADWqkpKbeYpxqFNwswZVKo?=
 =?us-ascii?Q?GhqRpqUg1lr84yhADgwUHzL3l4ZQgCDxql262eMYY6DVyt2PQaHDD1OO3m4c?=
 =?us-ascii?Q?yz9JVeSJkcBx/oKYUyJXla6Fz8mRJRnyzf79B2WttCwxZ4X73rBof4vf1H9T?=
 =?us-ascii?Q?D2C/ZbGU+wRCuo0f6thsBnzkftW/CSQ15FjiVnlibIdZK0r37X5Twk8mjMBA?=
 =?us-ascii?Q?VtLhxuPszDuDMPLlU5z4PltTXlMIyCSCp0d35w+uUle4y8p/BA8EHAuMFLoK?=
 =?us-ascii?Q?9vIx62xpFfRyb2oJ6uRMNQd5x0jUYzy+orCbrsRHoK63Vh6+s8sQmOIZ1iyu?=
 =?us-ascii?Q?kf02XXQCj76J+H6klXexm2MPn05FJnPhMbhnX7WHBMnD/LUwHb8bOHkF4Stb?=
 =?us-ascii?Q?iDwvZ+2IXWzS8Hc5HufhpuKdBT8iDlEUqu3xFgF5BKzwutiC2eh1E4GNAfi2?=
 =?us-ascii?Q?SmciGUNk3Kyi8EiL1XyFFOVjm3GdiK36nR5PXRLkdOhjWl5CqammMC/gXqce?=
 =?us-ascii?Q?4H5jnsNNS32S6M06W11YBigjwdEpSVNui7G1EgqWNsd0NLJhYz5qRFTqJGD8?=
 =?us-ascii?Q?BgFRd99RjEkbwosEvAlA7TL61tYMfjIi2jgX0Y6TsDoV6rrMAeDos2qva2AP?=
 =?us-ascii?Q?o2Y8OljX0Rjpa2GXAXxf/3h7k7POktFNd3tTY0CNKKaainvXNjsnpdaoeTxG?=
 =?us-ascii?Q?yqyiglMmt72LUZeCA8zy2fcnLgAQkkflscHuhWKlGM/cjYo22MtiE3ISZEO6?=
 =?us-ascii?Q?83UPw8l59Q8ZG23ELcWGtVisFoTLPlZs7PSoscm9CnpWJItAEf7tcxlb9A4A?=
 =?us-ascii?Q?5ua2xpmP8Oycy+2JMpa8Nchr5Pgxb4m3ql2diOeL7TyVGDD/LdKsXW2NR2a3?=
 =?us-ascii?Q?uh6OPvD1JW7tMQ/AAPcDS+cMOk57cwGR3NXGbmzPOLqkIrSnoAM5do5iKJxz?=
 =?us-ascii?Q?RvmClskkIPEBs1Lh0yTV8hpHNlN87eGBCx5iWTAGPg4XG77eCMk5kakvZrJs?=
 =?us-ascii?Q?oURFDx1FivtZ7sL0G4ff/ItfLHEBrMjXhXx/jG9yMwrYFL1UsokwzurV8xaA?=
 =?us-ascii?Q?3rIdkWeOe1uS8HcsLWOpRrqPXtqfQUOyPu1IaS8nc6Asg71llRMER5t1VtjL?=
 =?us-ascii?Q?/n8N5o4u8D5P31dwE/xe7rnalid7/pUm3E65OOYMZfWOb94/T1qzkYOWiE4n?=
 =?us-ascii?Q?kr5hWG8GquP4/7Dp4G+1SGTukNQ0H80Hpsi5MENNF+xAZO8Yu+2lm81xomgI?=
 =?us-ascii?Q?dUHJBfQQcU/qD/2EN76Oo3XpEr5k7HI+xibosagPlr+UFkhmYSzbXRTH5xTz?=
 =?us-ascii?Q?p2Yy4L2lAa0rIaouG49ejC+8pT+NtoAJBZO/phMtL5hGAycryN6RdOIZhkNj?=
 =?us-ascii?Q?/HjbY3Zdu7RIvs2y5sTKOs9GeJUuDNOBvbRm+Wvccr1Yo1nONT399i4MZi7x?=
 =?us-ascii?Q?Vo2/AR+ftzEQVmssKPrO91QbrsAhIy7+lRlXDsAVEFbk2kHyRUgLzzaDL1Bc?=
 =?us-ascii?Q?DI3u+FRp2DOaDOHcnu4hnX6jahJ+YB/fI98Sxi0D/yN21uJhsbBTeUngXxsl?=
 =?us-ascii?Q?nGVYc6xqLn5q2dHWCeY+fCCJd1urbyg=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f55c13f-7770-4e90-c336-08df569e07a4
X-MS-Exchange-CrossTenant-AuthSource: DS0PR03MB8272.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:14:44.3509
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TyO6uUGRKqfqAS2yc3YwKR0RTe1X5OmhtXq54VL4JiO/RNe3EDnc7fPAsF7M+UcYOcZ3DTOGBePtAdtORvXaEGOOPU3hfLo5WNqbOBtF51Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB7020
X-purgate-ID: tlsNG-d25034/1796894088-004CFA5B-381AFE47/0/0
X-purgate-type: clean
X-purgate-size: 1630
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This simplifies the code and makes future changes to synchronization
easier.

Real AMD hardware does not do this and allows CR8 to differ from the
APIC TPR even when the APIC is subsequently enabled. However,
virtualizing this is difficult because V_TPR serves as both CR8 and the
TPR for VINTR so it is simpler and still compliant to always sync.

Signed-off-by: Ross Lagerwall <ross.lagerwall@citrix.com>
---
 xen/arch/x86/hvm/svm/svm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/xen/arch/x86/hvm/svm/svm.c b/xen/arch/x86/hvm/svm/svm.c
index b15de1b2d7a8..fdad33093672 100644
--- a/xen/arch/x86/hvm/svm/svm.c
+++ b/xen/arch/x86/hvm/svm/svm.c
@@ -1001,7 +1001,7 @@ static void noreturn cf_check svm_do_resume(void)
         vmcb->cleanbits.raw = 0;
     }
 
-    if ( !vcpu_guestmode && !vlapic_hw_disabled(vlapic) )
+    if ( !vcpu_guestmode )
     {
         vintr_t intr;
 
@@ -2602,7 +2602,7 @@ void asmlinkage svm_vmexit_handler(void)
      * NB. We need to preserve the low bits of the TPR to make checked builds
      * of Windows work, even though they don't actually do anything.
      */
-    if ( !vcpu_guestmode && !vlapic_hw_disabled(vlapic) )
+    if ( !vcpu_guestmode )
     {
         intr = vmcb_get_vintr(vmcb);
         vlapic_set_reg(vlapic, APIC_TASKPRI,
@@ -3131,7 +3131,7 @@ void asmlinkage svm_vmexit_handler(void)
     }
 
   out:
-    if ( vcpu_guestmode || vlapic_hw_disabled(vlapic) )
+    if ( vcpu_guestmode )
         return;
 
     /* The exit may have updated the TPR: reflect this in the hardware vtpr */
-- 
2.56.0


