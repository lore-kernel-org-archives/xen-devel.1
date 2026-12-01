Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95054606A32E
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=NH2F3nvF
Received: from list by lists.xenproject.org with outflank-mailman.1508929.1701750 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRg8-00035X-Ud; Tue, 01 Dec 2026 17:30:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508929.1701750; Tue, 01 Dec 2026 17:30:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRg8-000356-Qw; Tue, 01 Dec 2026 17:30:08 +0000
Received: by outflank-mailman (input) for mailman id 1508929;
 Tue, 01 Dec 2026 17:30:08 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bernhard.kaindl@citrix.com>) id 1xYRg8-00032w-1C
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:30:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRg7-008cl3-AN
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:30:07 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0405-2eae-0a2a0a5409dd-0a2a4505ddde-42
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:07 +0100
Received: from [52.101.48.57]
 (helo=MW6PR02CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f041d-4cb1-0a2a45050019-346530392ac9-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:07 +0100
Received: from LV3PR03MB7707.namprd03.prod.outlook.com (2603:10b6:408:28b::21)
 by DS0PPF05D0BD7C3.namprd03.prod.outlook.com (2603:10b6:f:fc02::385)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:30:04 +0000
Received: from LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf]) by LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:30:04 +0000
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
 b=WuesP/RdeqpFxQJw8Zh5tF8qsA3WVnxgvYtpGvbtzgXEHQgYwgbhvmTfHHRlOeKO4xABtQlSSgsWiJfT86Ym4m+nNLB8diJIIPaAv6CzgG5eCxwWEj+IcL+/Y74Ol2k0J/xDbs5wjKXtZ+r09Fl5DqnLliDrat6bjH5MsmwuO9U8619rA4OsNZjin1EFCVh8hKWuFdhRc5VJ17tquTdNCZhOv8gMA7jYAkY3E8jXjbaObEbAnmHJXMcLTVsv5PFxupYUH9qNrpvHq2fQmY1DSwEliiGf0y0p5M77hZYXtmovi/+xD+OZmbhkZvj1Zv3tSC0BF0VyOsxPGQa5ugF/lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C6SjSYjDuuq+jUSVUdtPv7Sw7eEXCwpDFm1+or1uUgQ=;
 b=i43ZZ0fK1xHnrL90F1dVOXfL6v5B1kjZczNZug4rv3koYpryXf05IITZYOGxqfOHBvVIyCDId5U3vXHBPWNeh9zcXBxfBHtXF5SaAzVz6wF5adq1nYkpGd8OYi5Uxbrvdo1eGPNeJeMpt6VnT72uQZcNG1XObnxROGTQGIjiTO4FcXLDKut7ayT7v7r3SDtTzNcJ6G3shJiuhTRXhN4Pa5YN3eyZtbR5jYXk2l/JfhBXT73wVmWSlLsch3OLG1Dcu9UKl1/VZTG4oS3Y5MLEubc4NHFmf324QY2YZhgDShJ2Xn9y2ubIR8eOV6W2O60OnfgP9ZmmhpgMMssja21vdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C6SjSYjDuuq+jUSVUdtPv7Sw7eEXCwpDFm1+or1uUgQ=;
 b=NH2F3nvFliGA8154RqJfvenN0QzwrXoqh/3D12S8k47AXe7RKAFHisbx1a6hHhIuitZ88GPz9LkKrgN6SHS4kaqcydVYVHhuzsREC/rvYycGzjdgRj40ZYuIO+9KBa/ZzmvpsYJ7NomYkr1rgB4ydb7fPCtabz2WDdHxAAbWtOw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
Subject: [PATCH v8 0/8] xen/mm: introduce per-node NUMA memory claims
Date: Tue, 01 Dec 2026 18:29:40 +0100
Message-Id: <20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAYED2sC/yXMQQqDMBBA0avIrB1wLITgVaSLmE7aEU1LpgZBv
 LtRl2/x/wbKSVihqzZInEXlGwtsXYH/uPhmlFcxtE1riB4N+snJrDg7iZgtkuFAnsnaYKBEv8R
 B1mvYP2/rMozs/+cF9v0A40/7mHIAAAA=
X-Change-ID: 20261130-claims-main-v8-16ef1ce188f6
To: xen-devel@lists.xenproject.org, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 "Daniel P. Smith" <dpsmith@apertussolutions.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Community Manager <community.manager@xenproject.org>, 
 Juergen Gross <jgross@suse.com>, 
 Bernhard Kaindl <contact@bernhard.kaindl.dev>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>, 
 Bernhard Kaindl <bernhard.kaindl@citrix.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796146196; l=4129;
 i=bernhard.kaindl@citrix.com; s=20261024; h=from:subject:message-id;
 bh=rk5Wqr10p/R/SIWnhfgJU12njMCVHz4M+wHa1EcGfFk=;
 b=c12qWXnEyUcmyoR3zpb0EPyh00hJHJNv2dsJWtwqjY6wE/0dDkGCV83HI5tHON6ABPkJhu4Lh
 7hjUUCnoVuMBXiTOTYX7fRQQFy1ZBBPWHCjupp3jRdIKfcYZopjdov7
X-Developer-Key: i=bernhard.kaindl@citrix.com; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-ClientProxiedBy: VI1PR09CA0100.eurprd09.prod.outlook.com
 (2603:10a6:803:78::23) To LV3PR03MB7707.namprd03.prod.outlook.com
 (2603:10b6:408:28b::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR03MB7707:EE_|DS0PPF05D0BD7C3:EE_
X-MS-Office365-Filtering-Correlation-Id: b762b6c0-3c08-48f4-1947-08df4fd0bc16
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|6133799003|261009223027099003|18002099003|56012099006|10067099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	KEtyhD3pwzVURWJl1sstX2ZNyF6P0rJtTf2jrwD1nRFpmle+QSirS3rDqdoxKRwZAFWNgnn5JIiK6MWH7acM+OYrboukvNtnFstA63ljtBF5JwfTQfCZ3o6HVcfm8pcKL6Fmyqhd0FsfDdCRDcO4R02kvQK+2DBNzMff/l6bLngAnAJNx8sPXcztNYJ3WTzrJ/+Zq9klTeele6i4LeNI8WQmgJ8SUB8kw1rAhzZrqACWUhcms+ybe6McC3vQYRHoW/NZ+K094W2Ua6mTqJJyERhDi1wrGCK2hedj3i/yT3gf65Wozy4D+/sCIDj/qA52WQA/iNmslJ7xu7LSedKfEvWlfXPOIGwS43/R4lnJvwGyK5el6ODh5WEYLhhE8p8oBHtZh/pYVnWE7nRy0U9qPqMhyq/p2owa3cFEQ+PS7cduAJnfwmIOiD4Yo1kadUAA/LQyl81qaHiA56+ZQbn+WZbnp/vAAtix0tdDBZhXy0OLYDGgxcMGnVPz69U7mOCvl+Q9GRE+rQ4dbTZheHGA/4UUKF3jRVA8PuoxtNWh3A/w5nkyFearyYWI9eUF18+/LJunvF5XEEsfX8DfTntJwXLBmGrw9XaVWRZoUL7yk6GZZVHXvy34QpxMIrfzNn+B
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR03MB7707.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V0RMQXpyazFxdTgvR1k5N0RXVWpSaFVyY0pkYklmaldhaDZoZWFxb1c0MU9Y?=
 =?utf-8?B?enVmMnBvYWYxV2FCKzZlODIrcFFUNnNqN3lsY3E3MTJBeXV4dWYrZS9peEl0?=
 =?utf-8?B?am9YczFHUHppeXBiaU5DQ1piYVVZNzN6dU1pL1cyUGhnYWcybXhVL0wzY255?=
 =?utf-8?B?YjAxS1RIQmdadVpCRFVGQWovQUhzbXZQcXZnM2E5UStvbnZpaTJ4QW03QUdG?=
 =?utf-8?B?Sy9DSFNPQWJST2xVdysyTU9oUERXdnAyUXBYdms5VFYySGQ1blpEYWE4V3pZ?=
 =?utf-8?B?K1JuNGFhNHBPeVA5MDRxN01HbnprTGF5MHBjU0pLR0grd1MxWWF4aDl4Qk1k?=
 =?utf-8?B?aDJoNkU4cDV5Q3cyRFk1M3Z6VEU5RWphVVQ4bFVqK0RhdVF1TjlUYWZtSHVQ?=
 =?utf-8?B?dVRFayswZzY2Uk54YllRRHJSWFMzVllWMnBxTzRDaWVydEUwL2hWamgvbjNU?=
 =?utf-8?B?TGVBci92eU9WRy92aTBVVzVkUUY3OHhTNUZFVms1enU5aExrUkN0RVNRazRR?=
 =?utf-8?B?Mno4Y01od0xxcEU4NG5TcXE1bjZIRC9zWEZia1MzaHBDTG85VDJzRlNEN2NG?=
 =?utf-8?B?Nm9lK3p5KzlQSkVvUDRUQlRCY2lraVJoaXVSWHZJaXlPa0lOY2JaQ0ZUZjJZ?=
 =?utf-8?B?c0NtK1lkMUYyN0JmZmRMajZRTEkycFN6cWhmWnlHZ2FHZlV6UzIvTmtxYXhJ?=
 =?utf-8?B?bWhBeENkSUxPWlhOQnVoSVlSbXZGZlc5SW55V2hYSUx5eGtVSGdZME82Y2Nu?=
 =?utf-8?B?ckIyOVAzcmdINGwwZFJPc0lxQ1ltV3doVjlqS2NMZWFwZXVyNUNiRllWTGJ6?=
 =?utf-8?B?TVMyRWN4WUM5NzF5OGJheFBGSGF3NEZYcWY0aEs3dHd1T2NCRENlTFN1ZS82?=
 =?utf-8?B?V2N4WWdSSFYvMmEzSlBpWWxsZ2FtYVFzL1JMN004QjF6enpVVWpaalErSmx3?=
 =?utf-8?B?K2phQ1BHYm5Ia2JIbEFzcUNxRy9KOFBOc3E4TDNJUHNyYzNvVDhnL2dFV3hk?=
 =?utf-8?B?QXB6QXgxSjRVTm14TzlIN2lHRmdyRDdZeHJKdEN4R0x4UnprZXZPeTdLTi9C?=
 =?utf-8?B?alBDRlN2a1N3NnRXR0R6OFFNeUx0SHJ1QWZJTk5ON3FLMDgrSjJtU3BMY04x?=
 =?utf-8?B?RFhka21rOE42d1RXWmp0SEtnOE1weElETVFxRHZGS2ZRS2laZURlNlBSc3hv?=
 =?utf-8?B?Zzd1MHEwNjlua1NYMGEwYjFid3BYL0ZUNmUwbjBheUljLzRVbmVXTTlNNklF?=
 =?utf-8?B?bzVDNVB2NTl2YXFjTjg0a1A4ZnlMS2NaSVV0eEhJUUpZU05mSlJUZmN3NWIr?=
 =?utf-8?B?RGIzeGJFdnZsam5sS28rM2ZJaXc0ekdSc2E3Z2lPVVlPYkorYlFvbFFmYVl4?=
 =?utf-8?B?WmN1QnRoNmhtaW8rY3ZOenBod3lvaTU0TFZzOFE5bE42UWxkclJPU016bGlN?=
 =?utf-8?B?QXJqcC9yR3hsRzVOTVNiMkFjZFZJRCtBOWtESWZNUHZ6VjdobGEyOVFUR0p1?=
 =?utf-8?B?akpDY1l3ck1QOU1UeW9LdjgvY01LVmFoRGlhUmdpZkxxUnBjSTFtNnNZUUFz?=
 =?utf-8?B?ZlpLVXRaN3ZqeHlMVVJXR1d0N2F2VXJ1RkU5d3FKSGNabTQ4RmhQeVFPR3B0?=
 =?utf-8?B?Nzl4N3ZQRmhUbnlvWTNJRGcrNThqRmFsRzJ4NmkyOEp4MDhPMGJUTkJQaUZy?=
 =?utf-8?B?KzZ3dkRja1NHa0RWWlNZc3JoYzRWcUtZRGZYSTZqNGJtVC80ZUZ5aC9WNDRu?=
 =?utf-8?B?Y3BNZDB3RU5ZMXRKeXRkMjJOeWR2TEVrY0sydUZVb1ZKZFV5UFN1Y3gwbXI0?=
 =?utf-8?B?K1RBalE2QkNKZXhXaURFTmZGSUpJenZhMllINUxGellpWkV2UUoyWGpnSjk2?=
 =?utf-8?B?TnlHcGJaS2FKTDNXcFhHU0dldEl2Tk8wS0pVWGVzMjRKSm1JZjlGRG5JcTlw?=
 =?utf-8?B?UVFHWkVHaFVJYUFxN1QweGZrMnMxMXlSclcxUXJmbG44MDRPSjU2WFFzTXJX?=
 =?utf-8?B?c1BTTnFsazJtRUpxZXZxaThZSW5CZlBXWjltTS95SWtVOElFVFVPZUVrY2FC?=
 =?utf-8?B?UkpPU1kvNnBLdGFCNTdyZ0UxTnRHTDJ0KzhTbjhLRnV3a2R3bmF4L1ViV3dU?=
 =?utf-8?B?Tjh4anQzckE2TFV1Z0FLY0NUbTlVWjRHcVU0RVdiYnpnMnBLZ0JQbFNIQjFY?=
 =?utf-8?B?bjEyQzNQRFhDYlp2T1dMYnJSTVpXWkt4UkJyZVpjZzlNR0RwNUk5SG1rYW5E?=
 =?utf-8?B?OEErNEN0WW1FZTNRQTJQdzJuOEZXVlkrZjZ4bUg2VWs2WjRSbzBSTHRFU1RO?=
 =?utf-8?B?QXJOeDRFRHVJaW55M0xpaUsyTFpzQjU0L21nTG55bzRCb2JyelZaNWhVbVVP?=
 =?utf-8?Q?QZqtdFKXJSQTpT/E=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b762b6c0-3c08-48f4-1947-08df4fd0bc16
X-MS-Exchange-CrossTenant-AuthSource: LV3PR03MB7707.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:30:03.9628
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6BBlGk4kpHX7vgJuOJie5Hm+UDYtgwo82e3F+x7+vgTpDYuCNih6aCA6uPq9unkE3qVglwANmOeOCquotxpWwFpGdMO1kGPSp+lUUAnf3Vo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF05D0BD7C3
X-purgate-ID: tlsNG-c201ff/1796146207-F68B62A1-A7096E2F/0/0
X-purgate-type: clean
X-purgate-size: 4131
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The page allocator supports domain-scoped claims that allow toolstacks
to reserve a quantity of available memory before populating the guest
physical memory of new domains they are building.

Claims let a domain builder fail early if there is not enough memory,
even when several domain builds run in parallel. A host-wide claim can
still succeed when too little memory is free on a required NUMA node.
Per-node claims let the builder reserve capacity where it is needed.

In the future, also claiming contiguous extents such as superpages
may be desirable, so a new, extensible claims API is needed.

Based on current needs, add domain-scoped, per-node claims to claim
memory capacity on selected nodes with domctls and libxc wrappers:

1. XEN_DOMCTL_set_memory_claims with xc_domain_set_memory_claims()
   - A zero claim count releases the outstanding claims for the domain.

2. XEN_DOMCTL_get_memory_claims with xc_domain_get_memory_claims()
   - Report the domain's outstanding claims by NUMA node and separately
     report any host-wide claim.

Install claims before domain creation completes. The domain builder
should explicitly release any outstanding claims it no longer needs.
Automatic release when domain creation finishes is follow-up work.

The per-patch notes explain the design decisions and address likely
reviewer concerns:
https://xen.kaindl.dev/claims-docs-v8/designs/claims/code-review

The v7 submission:
https://lists.xen.org/archives/html/xen-devel/2026-05/msg00363.html

Summary of changes in v8:

- Split the submission into two groups of 4 patches each:
  - Group 1: Protection, release, redemption and request installation.
    1. xen/mm: protect per-node claims in get_free_buddy()
    2. xen/mm: release per-node claims in domain_set_outstanding_pages()
    3. xen/mm: redeem per-node claims for allocations
    4. xen/mm: add domain_set_claims() for new claim requests
  - Group 2: Handlers and xenctrl wrappers for the set and get paths.
    5. xen/domctl: add XEN_DOMCTL_set_memory_claims
    6. libxc: add xc_domain_set_memory_claims()
    7. xen/domctl: add XEN_DOMCTL_get_memory_claims
    8. libxc: add xc_domain_get_memory_claims()

- Split the domctl into separate set and get domctl paths.
- Convert d->claims[node] to be allocated dynamically when needed.
- Refactor claims installation into small, focused functions.
- Drop support for replacing existing claims; it is not required.
- Omit the change to reserve_offlined_page() in v8:
  The least intrusive guard is to clamp unclaimed pages to be >= 0.
- Use 'per-node claims' instead of 'node-specific claims':
  ('node-specific claims' is outdated terminology from when
   the series only supported a single NUMA node claim.)
- Rename the feature "per-node NUMA memory claims" to match.
- See the individual patches for their change histories.

---
Bernhard Kaindl (8):
      xen/mm: protect per-node claims in get_free_buddy()
      xen/mm: release per-node claims in domain_set_outstanding_pages()
      xen/mm: redeem per-node claims for allocations
      xen/mm: add domain_set_claims() for new claim requests
      xen/domctl: add XEN_DOMCTL_set_memory_claims
      libxc: add xc_domain_set_memory_claims()
      xen/domctl: add XEN_DOMCTL_get_memory_claims
      libxc: add xc_domain_get_memory_claims()

 xen/include/public/domctl.h         |  90 ++++++++++
 xen/xsm/flask/policy/access_vectors |   5 +-
 xen/xsm/flask/hooks.c               |   6 +
 xen/include/xen/mm.h                |  17 ++
 xen/include/xen/sched.h             |   4 +
 xen/common/domctl.c                 |  80 +++++++++
 xen/common/page_alloc.c             | 348 +++++++++++++++++++++++++++++++++++-
 tools/include/xenctrl.h             |  22 +++
 tools/libs/ctrl/xc_domain.c         |  51 ++++++
 CHANGELOG.md                        |   5 +
 10 files changed, 620 insertions(+), 8 deletions(-)
---
base-commit: 2d05921accad21e44de5b68dab0c1606e3ff4872
change-id: 20261130-claims-main-v8-16ef1ce188f6

Best regards,
--  
Bernhard Kaindl <bernhard.kaindl@citrix.com>


