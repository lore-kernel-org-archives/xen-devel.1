Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D57606A337
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=Q7CmR2dJ
Received: from list by lists.xenproject.org with outflank-mailman.1507384.1700390 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvyb-0001PG-PK; Mon, 30 Nov 2026 07:39:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507384.1700390; Mon, 30 Nov 2026 07:39:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvyb-0001P9-Mh; Mon, 30 Nov 2026 07:39:05 +0000
Received: by outflank-mailman (input) for mailman id 1507384;
 Mon, 30 Nov 2026 07:39:05 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xXvya-0001P3-S4
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 07:39:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXvya-00HJAV-1f
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 08:39:04 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d2814-2eae-0a2a0a5409dd-0a2a4509b00e-16
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 08:39:03 +0100
Received: from [52.101.201.53]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d2816-be1a-0a2a45090019-3465c9354f68-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 08:39:03 +0100
Received: from DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
 by LV1PR03MB989657.namprd03.prod.outlook.com (2603:10b6:408:3f4::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:39:00 +0000
Received: from DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81]) by DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:39:00 +0000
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
 b=TQHI5Z5LYceKlJRfSwLB6IyJ2zHVDtpHSN5O5s6FMndxJM3T5DyfUNsVZW8jLn/b7AvviimHijsaLH0XRS6Q3KLwixenT4VeGuGCtqUSF5hHOQ6kWiFaoA1Ixr8d1geo8aRBmK8VlM62NT7ES4m2Z9eSFP+Mf3Lt/QW0PKm0EbtKpEEVY6GMjr/psqEKhh7e6fm+eSNOTvD9ZhUXrsGuvgolvDUBSHTLnZXqaiIwY0tFIY51m75czJPlajWOavZWwplRnnTuwtndtYC7Ns7ifQXOfNJUuERyQ0NCZeKupXT2/aVRgStkHveYTudAEwbFK5vvyeWuj0nihp7QJGGW6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RV5LmfLELgWVuEnKQUrbaB3I847bIllabNdzZFC4/bk=;
 b=FKRidJfvVpprw6P3LvIAg46vjc79aLTrdETqXKtOn3DarVyBMV04buTWHRGxiUVgisBBjIqCegdARknEZflHyGmFddgUEIATimbQvtx6Ssc/LtR9NH/6Rn8xCN77iiyPYCZuCXrQfQpVKDdOoGoxq6FEZzjOj41gB1wKFxvMFqGtVIrUkjOeRlsRxwoqfUNXnSBbtLFW1S7KvTaHChElLG2nrMbsyABB05V6shQ122pxm/+8pPrshD3WbYONuY14MMkceK5sc2DlLntV8lmjpReR317aRv2m0tsAIWEwleAAKX+bt6YcPjYe1JYqRJHIbpAs76LYD5CojuimhHfY7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RV5LmfLELgWVuEnKQUrbaB3I847bIllabNdzZFC4/bk=;
 b=Q7CmR2dJPVK5dcSvjP5CpoL+UkmJdvQnWgOwOq2+cvUH7ViVm5+t6FStnsy9PnpEm9M1qeBZWkFajkRE3z/G8CaF9oZ2JPAHPJWXY30alQkIkRER7QS8tfGw0+ztqTrDURpY3QYFjvdta6hWWPEurpZ/0VpJCt6bu4QyzE4xqsw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH v1 0/2] x86/cpuid: Hide XSAVES/RDRAND/RDSEED from nested VMX guests
Date: Mon, 30 Nov 2026 15:38:48 +0800
Message-Id: <20261130073850.22478-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KU0P306CA0031.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:29::14) To DSWPR03MB989140.namprd03.prod.outlook.com
 (2603:10b6:8:362::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSWPR03MB989140:EE_|LV1PR03MB989657:EE_
X-MS-Office365-Filtering-Correlation-Id: 87ead842-279b-4e69-9ff4-08df4eb4ffb5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	3X9zwOcwbbivpIz1W9Kpa8Roxwa8fb38VEBtWcoFz1UZSYzEQz/TbjqrgPNATsWDpbY4Toe//W1E6I85qThcg4NIYHqGh2Ay9dDey7wOAyddH34507FR/wa0Jb8pc6YrQ+ldYH47mz27lewI+22jY7db3oKtNDFxv/W9TASgzwmFdy22s61pTL8G4DJgtcqmVeMlM50v1oTz9OhkFXg1ma3Df2Q6oWRE1FeEhAiAJ4y5wJTvgnG41NxJpfyS6zwIbKmz1iXjABhLTgalTl/MrErxv5KEcmlsWWJQFzVuHEGW98rcJswcLAdS03Ea5uO9gqujHlH4Yh8d+7Jy3ZJGDNkUxXOUFZW4aOKpGxb4DjzJJ62KrVkvA5X3JsSgaQrz5Q89cXs2bOe8rbO4JcX+UYkERGhE90KxsideeuiFkViPbHTgtc1cCTPDQ/iRcUuvX6CYfX0IOjJMq0SAMCN/YPNMtGJs1Oy31t6zIJZn2H4URu1g6q+N9PDklVaOIrnxbJF0Hvp1+i/+ppBAqNmnURV9H0/5t5HyTEXrJrVZ99u/XlGymxgi4G58f7nBET100jYWQKfbmvWMQK5y66ON2mS8Pk/XqP9rgtougycor92SAykBvXZGDIDQ4fKcZgzP99Q4uhlkDTJGilhDl4YKfwE9rY0TXKiP8+PplvsUEwQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSWPR03MB989140.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ele42if3h8Qi0Gq3gV6pLCyvd/d99rm9PxSzmLTioLm/N25cDJUHmI4WYjRL?=
 =?us-ascii?Q?VJxbOlozWLY++/KIE7ZJzHnDQEFa9oN6MNUzNl90HFxUcvXsLT82sY9v5EUO?=
 =?us-ascii?Q?vEpOmmEpvBnlNgYy967pTsMQXo2N+3OZeMmKV3AGfXAiwSg+9dJ9TL6PcikE?=
 =?us-ascii?Q?jqEcVwpcM6RZ6DHghwUPMpwXFRlIhhEtl/zawI04A5IYgPJd8cosPp4ep0S6?=
 =?us-ascii?Q?Mx6pXNMXV55dTEnBhnwEbBZfnR/I0BFkKx4xj6zmuhB5Tpx31nb09/0INaFq?=
 =?us-ascii?Q?yqlf3WhNlsZqLn45Z2Vib3zMUMCkmV3UXBu1vDrSoC79dCqYYefZjoIw7/XF?=
 =?us-ascii?Q?YoS0edxZPLDkT4ybk9DpNna9N7RDJR04Q6Ei4Gxd23i95aCx4zIKiDSfe7j/?=
 =?us-ascii?Q?as18iwYoO+xmkhC4hCZDKCTTJVXqm6OBhxISDVfUzx5enkMBilqmSHhqaL9K?=
 =?us-ascii?Q?Mbhog6WZnOwcBx6/m52ZiyTtfNh1ny38BV7gHIsWVL4jUCQinI5PGAD3K7kb?=
 =?us-ascii?Q?BMBdli5XWuxlgRs7zSpY2a0iQ6mHO/qvzdgZ2q2d7ItavyhiR0JKoIGId3vZ?=
 =?us-ascii?Q?2N5DI0tu/ngqcoDopv/fFInN7zDcKILwT1FFNMiy28BfxaIUZgqs5rl1mq6e?=
 =?us-ascii?Q?MJ2VEfTwbdehu6qOl5TC6/88oB2Aqu2T72Vatd0lMR/wJ6MYy0hU3Byi0v3B?=
 =?us-ascii?Q?RHs4pEkaV96oK0SEUMdHm3iPo7yn5zYtLXGuXZVmlfXO4W03tCrvAQu/9Yd2?=
 =?us-ascii?Q?TLh0DrNA4p2CbahSR9q0MTdEVZaIylk+bQr5zFhSuUF0lX/E+A5M140cFYOA?=
 =?us-ascii?Q?i5rV+7hTWLwXA+bDtoByC6U9PDf3gxGSn984zcrzm4LvPmT1MYgZmKpifHnL?=
 =?us-ascii?Q?HGGNQ9UVnGAADRTN9tF+i5ltJahE4PJbDiPbHk2LZ22N9/TIPNsJX2ADctba?=
 =?us-ascii?Q?sv0cMPRcCJrh3hTckxWgZ8YupSU14LBLQHWzXxi8ISvBy49XYRi9Zkw/VDUw?=
 =?us-ascii?Q?Q79b97jdwuHNto+6Mr/8xzhcIDDuU/AJPXpfzkJkO3BBvMS2DMbgpMK4gd9m?=
 =?us-ascii?Q?mZZHNmHUeFKhcDddTpiej5ehOluvYhDdaOIOg2EVOXofbWVPblOTw18hPJxV?=
 =?us-ascii?Q?F3h0VzPsEo0t+JCGWEk84ybIDM+wu+6kEZoCYDaUWxBuhbvKUT++qphgbC+a?=
 =?us-ascii?Q?KNPm+7I408AXwdtNDOdXuDUAg1oludzfbsXe2gdpe/MBRNZIMB5qL21Su/xj?=
 =?us-ascii?Q?TiAjolMkSObJC9owyZ3S/TA0UPCFfQ8pPfnm6QQ56x5IJbBCOrCPH74h14N4?=
 =?us-ascii?Q?tI43txU1Z8zDQfp0vRIYi79sSWLdgOXo3Oc9WZX8axEFXLH/91q9I3ZR9jQ/?=
 =?us-ascii?Q?z18cBjkddzMbISadSVePRtet8XjaiOqpoO1F3ZFx5yo8C1xCxCHXUag/S87k?=
 =?us-ascii?Q?93nXmBzMqtx1qKqDMyV8K7Qxj+k4T0eDp/R4J5Pv6bri2FBN9Xw+grgHwOMG?=
 =?us-ascii?Q?gHPogHqO0V96pphzNb0VFCVqqqLsusefTJPGNlyxlwcG8XjSVMXPKBNUKSWg?=
 =?us-ascii?Q?aH56eT2QwOB4h/Kj3RkYZcmjaVFxtMFyX4MWbnV3ng/I4LzACzsUwcn2mBAj?=
 =?us-ascii?Q?XEhUDJur80//6HxqYAbrg8iii+uScZnIxMPKC98IBFkHJG+m98D1h0YuxcxO?=
 =?us-ascii?Q?U2DpSSPXyeBTEpovuWcLGqJRwhTllurvtnQmLWHTPhfyd1sfm1FyfZBcJiSy?=
 =?us-ascii?Q?GosnLN739Q=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87ead842-279b-4e69-9ff4-08df4eb4ffb5
X-MS-Exchange-CrossTenant-AuthSource: DSWPR03MB989140.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:39:00.1873
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AFRFOToDKrhBiNZUFvur/oa0SylUmRHdpcfP428FmT4xfczZMHuCLVsfnjyfdWFHH9YjZWh9C3N1cfH+dxsOvw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR03MB989657
X-purgate-ID: tlsNG-bad1c0/1796024343-BF6D2034-559BBF75/0/0
X-purgate-type: clean
X-purgate-size: 1028
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

Hyper-V (hvix64) as an L1 guest on Xen checks that every feature CPUID
reports has the matching secondary VM-execution control available in
IA32_VMX_PROCBASED_CTLS2, and fails early during boot otherwise.  Xen's
nested VMX does not offer the XSAVES, RDRAND-exiting or RDSEED-exiting
controls, so hide the features from L1 instead.

This is a pragmatic workaround rather than a complete answer.  Ideally the
CPUID policy would be derived from what nested VMX can actually offer, at
the toolstack level, and I'd welcome guidance on whether that is the
preferred direction before this goes any further.

Tested with a Hyper-V L1 guest, which gets past the VMX capability checks
with these applied.  Applies on top of current master.


Chunjie Zhu (2):
  x86/cpuid: Hide XSAVES from nested VMX guests
  x86/cpuid: Hide RDRAND and RDSEED from nested VMX guests

 xen/arch/x86/cpuid.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

-- 
2.34.1


