Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D159606A321
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=kdd4FufO
Received: from list by lists.xenproject.org with outflank-mailman.1517503.1706352 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaZKR-0001Ba-Ge; Mon, 07 Dec 2026 14:04:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517503.1706352; Mon, 07 Dec 2026 14:04:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaZKR-0001BT-Do; Mon, 07 Dec 2026 14:04:31 +0000
Received: by outflank-mailman (input) for mailman id 1517503;
 Mon, 07 Dec 2026 14:04:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xaZKP-0001BN-Ma
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 14:04:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaZKO-00AbZm-6F
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 15:04:28 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b16bcb8-e002-0a2a0a5209dd-0a2a45058056-44
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 15:04:26 +0100
Received: from [52.101.228.106]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b16bce8-4cb1-0a2a45050019-3465e46ada32-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 15:04:26 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB935906.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:537::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:04:21 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:04:21 +0000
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
 b=KAGB5GQT6JjzHMX8t90iws8z/n/qx7hxmgy9kHsi+Bs7CK/kWliIgpvlTkghFY7vwGcaFdmVGNSfn/ds1cyT4LIjIRta3dGB+Bg3oUJ69M2CxPDYRSTGZ+LK0GHK/csIqD/BAOJLu70LZVDEPy6yoA7sImUqloR1gTPYGQa2okQNzjlkHDmPRCzryaZd2bAM7xNaU29NSekyfzZ6hkZKf3iPUaq/nXxrcfu/K1KC47CFTW7iQTLHNByBGgP8UY5L6d/2V/KsZnjjRI5B8KYHH+u5QtsPIATPwn8BI0CQQYo1W73xCv0J1umy2fZQxpVVh5svoq054/W/USeNWcbRmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uX8i4qC/4EbRIqA8YznioRR1vyJKvy+KaSTWIu++IEo=;
 b=Y/VzS/EyVYo9QrEN4k2nCr8WglYfXsF9y0eITTlpHgZQo5iZIdcjSsq1LbFAmQcfYRb+SNThvK65YIC60vxOHRnbxcYwk66LK8eAvk7lpRMrz6HWAjuLZiAWK9gZSb1r1y1i9hYcTaHObxcWrVwaRLBMk81p05xDJHhxFdDbWkJspWcAT8jiEU1g4341jxbtA2s5y65AShDnFhXNRyBKp/4dw3Sf0NRACkRZRq+VfB4KHoVmsrQFOJW6DX7wstiIWDmTjuHgqRIoscJ8Yeens2Ef+J4S7oJiyDUyleyyvVCs/gUPrB9ppj7WFGUM2x/leeSaKdmT5ntpIO8JCSq+0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uX8i4qC/4EbRIqA8YznioRR1vyJKvy+KaSTWIu++IEo=;
 b=kdd4FufO5MIrTqiiU6rCeX3ryWEp5lazxwq4QFTgLgHonMdB7o0WELbB1Y/2g9xFynkjgqlTebO8BuqfnZzZpCnOgQvEvCVrfAvraqMDTbrJKzVJWAWYZ76ZcBlk3WSpthXQ/BI06lLLEBXkZv49EMZ30oBWMk9cura0OCtPRoI=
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
Subject: [PATCH v3] xen/arm: acpi: Fix off-by-one in __acpi_unmap_table() ASSERT
Date: Mon,  7 Dec 2026 23:04:17 +0900
Message-ID: <20261207140418.277124-1-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0111.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::16) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB935906:EE_
X-MS-Office365-Filtering-Correlation-Id: 59089845-b948-4a26-d587-08df546afdba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|10070799003|6133799003|261021121427099003|261021123027099003|18002099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	D9h7aNmJUJurYEBwpXDpVVYq0qxcVWTqOanhMIsoI4a3YN7zSHkemzA1sQeP6npcsPW4RXR5GzY7fEnfOkpyeCS+Ru1AtFk3hOs+pB1A6QzE5JiSNLjWUlSxLZPGKyFfhF4NXVURx0JANciQI8XXSDQ8JH8lj0Wlk0rXRvuNkRxEyLywyOMR7lCl6NnptayIysugnBuFr+4zEybV9o8rxN+DNrl0HMIy3FBwdL6y7hmY852yYlc3LiBssWrBCAPcxFLxMKHHu1S3BAq2xoxMekmsPu/e1eVllVuE1u/FmpsLBv2nhIwvyCsFj1eIQRXjGxkiSslmY9fbR+NCzTxCHbsSiybj//g7rItqHSddvcLTaVakpOb6xHaP4rJ92jHy00bzRj4cuuYKbQzUp8S4gTPSoBbdyxCRQbr4K5oZ+kh9dRDJg89EhF5yHEBjoG+6WB2scGjNiDdMls8valR5a5Q95HYDgbDAZz9PmWkKm8sKWAXn55NgZv03hOFQUqc+/IPOJCpLQcb+nJkeycIjTnm7K/g8K/7X8FMyHz7XeylfKbrJ07lQtW0j95DJdXV7DBpkgFxrSIrpni4edNRcNTx5SJ1oqNJa68ea2evSWffnclqBhhzFF7Th2ZUbn8NaucRGuuBAhkqTqA79oFCFt7SQcgw3vP1aKJ71DjJDWZ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(10070799003)(6133799003)(261021121427099003)(261021123027099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tbNx9HE7UaiVF4JPaPbSS+mfD1tjixSYqxoua17iGrBqsFtBx1YsFBViYcDm?=
 =?us-ascii?Q?yoOxaCuCu7tg9harpvBu0LV9scI925IKZorJpceQqImaGk+msfQIhpKtWW4L?=
 =?us-ascii?Q?rJfiBKHBI3ICed8y1+8aMhX5uemOdtSBjzJ6XXLwsiFwz4BtrSGrc2GCFh7a?=
 =?us-ascii?Q?V7TspdJbCuiB3Hz5f6/bFVV4iiaYeQAkIWF4dBBhQzLxbj+IYWjKaRDI9w6j?=
 =?us-ascii?Q?moHR2zCA7zNoeBGguXuUQHaaSvKZoc71cjil5uEPoz1EFO0pdpMCc42sFIz5?=
 =?us-ascii?Q?RLzj43b3cYdvwfsGxJTh5uuD/JO8QF/G3qnZU1Nzxqps+osJNvYqCSyL6CB8?=
 =?us-ascii?Q?L6Qvb0qiojPC9ShZ+wDi9isZGlkM3DufXVwQhlA/aoIapxKnNwi3vnJhaKrT?=
 =?us-ascii?Q?fStLS01KPwqpQXrU8zCBW03ztFT8ragfsbqCAFaJBdDHTovq7/mxrilY/GgM?=
 =?us-ascii?Q?CrrUdNtzHfVNYcl9ixah8zf5ywGYwq4zcP4gZIk/GJZJQHOSJDIHjLngzFmw?=
 =?us-ascii?Q?ZxgUY2+Wu+g+s7d11iaoAMQYC61E6L1fqsqT2snOPKpYWg6WTf0Xp371ELAu?=
 =?us-ascii?Q?rCgq/yClnmgpEdxrfR2GSdo3HoKSMrApOXaZJQAaISS3Md41VzCgWTsoMuOp?=
 =?us-ascii?Q?KCj+gR4F7qCNr/O5+TDyp/nrmWIUu5UDBP8grSklERFT8XHk5T+/SARznGlY?=
 =?us-ascii?Q?GimRECaMcmNfgRX0wwdHZXdW8HbS8+tjCyW2ELizftNIE9FWUi69ZQL9EFt1?=
 =?us-ascii?Q?1WJxWl/eC43w73bgvHUnitRNM1uCc6LwbbiagIRjsDfj/R3co7T+pLLe5y1K?=
 =?us-ascii?Q?VLl+OYAIhIaZm+P+DxYO6NGUOsBUsVU5aWRPd2I3v/il4q1ZNOaoxQigZiEO?=
 =?us-ascii?Q?cEeRqfhppEFvgqqbcgi0bHy9XSDVxtpMovd27ThRSIs9myUpt76TmyErpVWM?=
 =?us-ascii?Q?NTYJRAZcw7yAx59KdKrpwxNHfHvUHGDaTqMeI5gllurupxru7a7sB6POPbVp?=
 =?us-ascii?Q?puk9qXkP3MrUZj46uPcA4OMeP6tghRS/4C7V8NmxIoAtMj3iFj+U1oq84zZR?=
 =?us-ascii?Q?ifuDaWguSgSW3BLkUp2LrRhV7B9ek16hxzfeaOxG8IdTqK9TnLN7DFdQbg35?=
 =?us-ascii?Q?+Ukr1UUFUTI7Yg8wx+uh6RxEf7PJ8NfLdDuAxQ8Vezk+CQ5E8vieiIpvC9sR?=
 =?us-ascii?Q?h5mwp5BHz9SC9Z4tppjZmyURppQN4agOwQ13HtPSqKIK/TZNtqfMev2xOJJ1?=
 =?us-ascii?Q?dFQmojbSA65/RUlVp9wdsMHPZY+WRTbZ6lqL2kSI4Cyx3p3G0RKRK0Frbna1?=
 =?us-ascii?Q?owP9cOBrtkvMVwmnUpwYI91Lui2kgIJwvw2kABbL63yguujYu1MU8Cv7jIS7?=
 =?us-ascii?Q?sP24aBe0RBHf9j7XmwW4hb32zTLRGG10xWmjk528lb3OdCuG0OG6RYZrRr96?=
 =?us-ascii?Q?ABbBVBpcqlEW9sZYSP6zu2L9t5M0xMOj9dG91zg/IONtKQOiVq9jGfsKQ6+P?=
 =?us-ascii?Q?CwHrwfiQNjOOfSVhlkU8/qUDBWfhB8+peTqqs5ylwfQSYvH/FRDEfmCk0FHp?=
 =?us-ascii?Q?ksquofBUIgC9te5T4MzM7GLK079xsKXMrPGD+W6VVGorWiK3ytPmebkmXxL0?=
 =?us-ascii?Q?kdFbwXggj0+S9flPQIQmhgkYYxHqCiu/+ivK8fZ/EqC/5XqH/mpnuQJmMhjj?=
 =?us-ascii?Q?chwNt56Ib0UVcuqSnEMPlO9hWChDswQCZ2Y3MNS9c/d6un46Pw9KENXH1yIB?=
 =?us-ascii?Q?6Pv3he9r3EOX1Zapp+j5lnWssNDL53xhOBB1NDnnK3tNlDdtgU5BS0EQw7VE?=
X-MS-Exchange-AntiSpam-MessageData-1: eKnxWa9OlaN8BQ==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 59089845-b948-4a26-d587-08df546afdba
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:04:21.1254
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F3lZdMt6J7/fuSAft4qoL2Q986CSH+Rrfqu+K2hSoL2AFZ7ShabbB01zVNUn+rNGQkOBVfZHSequWY0EdQ7UBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB935906
X-purgate-ID: tlsNG-c201ff/1796652266-71EA92A1-D6FD6184/0/0
X-purgate-type: clean
X-purgate-size: 997
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An ASSERT is triggered when mapping and unmapping a table large enough
to reach the very end of the ACPI fixmap area.

Fixes: 4d625ff3c3a9 ("xen/arm: acpi: The fixmap area should always be cleared during failure/unmap")
Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v3:
 - Add Fixes line.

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


