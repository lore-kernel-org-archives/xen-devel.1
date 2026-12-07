Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3BC606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=AbVMwlcq
Received: from list by lists.xenproject.org with outflank-mailman.1517017.1705842 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaRkv-0000eY-43; Mon, 07 Dec 2026 05:59:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517017.1705842; Mon, 07 Dec 2026 05:59:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaRkv-0000eR-1H; Mon, 07 Dec 2026 05:59:21 +0000
Received: by outflank-mailman (input) for mailman id 1517017;
 Mon, 07 Dec 2026 03:13:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Changlei.Li@citrix.com>) id 1xaPAg-00066V-KN
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 03:13:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaPAf-008hLe-Tg
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 04:13:45 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Changlei.Li@citrix.com>)
 id 6b1623db-8faa-0a2a0a5109dd-0a2a4502bed4-46
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 04:13:45 +0100
Received: from [40.107.209.24]
 (helo=PH8PR06CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Changlei.Li@citrix.com>)
 id 6b162468-4900-0a2a45020019-286bd118d766-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 04:13:45 +0100
Received: from LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 (2603:10b6:40f:fc02::20d) by CH2PR03MB5223.namprd03.prod.outlook.com
 (2603:10b6:610:9c::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 03:13:41 +0000
Received: from LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 ([fe80::7166:4b26:da40:2eb4]) by LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 ([fe80::7166:4b26:da40:2eb4%3]) with mapi id 15.21.0662.007; Mon, 7 Dec 2026
 03:13:41 +0000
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
 b=ICforfOn+RS/o2l6IZ6QkVtgo1f4FUy9yuPa9wdszn6KEmLYTIG3eJqhts4c8TXvW7gaLEKbho46UbCwHXiD2KSt3XmvSLmzd4lSx7FgzB+pDcnA402HQk+T9N6unIn56SPif1p/0QwxI9RhvNAwsSyaFbSYhCtdMC2XPbBbSwHKdp3O2LkTGQlrfnmWHm+D/srVyLKrSnI+i0Ep81JtTAZghpZGYQ9anftOmhbfF9EtvPOLlhcduuVJxLs/185QETq8wtpc+qhNmnAVIK3dsgzmzgnCVHNgUTW1/dWnFG5Fr9kkGBkTaI+B6YzZvf4CXKWSAJRF1Nfpo/6CvLlrIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aE14vHIlvG6G6t7KRpqWMQV+Oq6hldJTFckTP/P+OZc=;
 b=WMJxg/pNQ2iRKfKe8KVFc5iQZOGnkV3pEjHVAeoltZOpDzQGgGgOnnKWb8RqCaIChMA7Qj64a9trZ6tGrk6sozv9mD7dHK6EKWbVhLjFQ7ptT1IaiMvE6wrZ//2EgJefsRLYYo5p86uDqv/pqJMD2IuhukJwF+3cwfgsm+DMmJVOjdAewSLFHvjsknFK5+Y+aDBuGRkfzF0fETA0td/A+43voMxu+T5iJd518YzkGBRVvLwneIf7CY1MgK3C4Mx8NIv5r6TqyZRP5hGETiSx6s7suZrUgow142Cu8WBh3Qj5PvHu17h3Dsb52qiwgUNJl1I6XenCJOyBtZIFrXuMjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aE14vHIlvG6G6t7KRpqWMQV+Oq6hldJTFckTP/P+OZc=;
 b=AbVMwlcqNP2AZZHeE1w6m6mIKQb8y1OJ7fjjx6sdIuequA16OMzgRsPfGXbFJ7RXkU1RYle2eoxhECDD2fIICu6EWu06dAUIxgYqsoAVXunFObKHOSYmHhx0ZbgibWvaTjJnP9d7AJdIWujZhd0G8EZWw3Rbs+4h6URHwnxCvnU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Changlei Li <changlei.li@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: anthony.perard@vates.tech,
	andrew.cooper3@citrix.com,
	ross.lagerwall@citrix.com,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	stephen.cheng@citrix.com,
	lin.liu01@citrix.com,
	chunjie.zhu@citrix.com
Subject: Re: [XEN PATCH] tools/xenconsoled: add --syslog option
Date: Mon,  7 Dec 2026 11:11:49 +0800
Message-ID: <20261207031149.24582-1-changlei.li@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <0242bd9b817ac4d56f68bf6381167d1e6410b1ff.1795681198.git.changlei.li@citrix.com>
References: <0242bd9b817ac4d56f68bf6381167d1e6410b1ff.1795681198.git.changlei.li@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0199.apcprd04.prod.outlook.com
 (2603:1096:4:187::13) To LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 (2603:10b6:40f:fc02::20d)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV4PPF5EFB6ADBA:EE_|CH2PR03MB5223:EE_
X-MS-Office365-Filtering-Correlation-Id: 760622a1-1067-471f-488e-08df54101847
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|10067099003|56012099006|261021121427099003|261022113327099003|261102123227099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	SVxLCxqyrxEjXMY50bS+wIYM8htbyM5c6ISI1qSVZ8zY6NGyo3F7WPK6QDb9JESr26MNMfQMX2UvGQ9YkkjnuHAKO4FuDmnyukfaWagp8berSjoq2VQQWMLvxV0sbc0+chHbIxap4qYXYfOTRNUjqCz+i0HRXcK0JVzTjS0Rv/FpFsZUYKLfiP4LSctVGSTPHSLSF/5uhpM7sujikLfQZbMOQkC99mpnL4ZuNdgA3NgnoVPbG1dEx3RyUki8HIYiZm8M7GYZAnEMs9pz9vgcZpQaKMsIbvlnCOS4N9R0nGkGMXusNg9PcFmfwGcsg3MSmfKnzoBPlUaGo+IqIGvGAFhzkjWgpeFjuUOIU8Qlh+CE/f1HJZHhVrXYNvu7L3PXmnPkcoah+GR6VkfxmDaRBe3Is9/CNZI0bOeH2jbGF/1FQW1w+0rQCb4oDLAVtdGRGaf1JN7P1ac28xVWrtg3VuOU6AZsfJ0aKZmUGtn5eAG3BXtoMPGuJ2OWECgRe/FyAXjWvJmdtCrewoXNo3mUle1i3nxTd9b3xmTJxHkRxaAxdt/cDgRIHT63LQdRiN72/mGQfBo/psJ80bt45tqro3a7WxeSJGR2ABOkCqPG64nxaw48osToEGR9M8/VA5+9M+HnKIMjvZye0mwu8Cvz6U+j7YiZq9JOQ0uy6FUiuUs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV4PPF5EFB6ADBA.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(10067099003)(56012099006)(261021121427099003)(261022113327099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NBVjZaWvtskQy2Y7uPo8BcDFAfwKfcsUjY0X0z2qE5If5G8vPU8tt8eOYcrX?=
 =?us-ascii?Q?Urys2x4FoBU4ckEtbgAYa1j8r4BpBuldC0D9k/IkhehGGFaKQ+NKG+b5BL3D?=
 =?us-ascii?Q?nn2xSM2whJjFqTOAApRlgy8jv3Smrsh+7fJ6cBKGZ8SXGCvGDxFkdu2a77H1?=
 =?us-ascii?Q?WPGr2R87WA9I0xtjr6QeWXZUK1gkjas0AwbWufx5KZWqkppqMZhPRH/bMiPd?=
 =?us-ascii?Q?JG1GSnEJHcTgD9Xe/0SnzfDOzqognr4mRsRqfuFwKt2hZYSjoFWIHWjF1SQN?=
 =?us-ascii?Q?RF1ccY7QSgj1vf5tuaaiGCURPC4nPIuziT58c7RKbvb5vRMAKiHGPZm3tnNn?=
 =?us-ascii?Q?Ki1gxUszKCooMOTUR8LxQDCrqlKwlQKQOCQe9FPsdgKOJlKJlXj9G1YItoyg?=
 =?us-ascii?Q?iv8bXqyeWNrBkSAWiI9wfrNtbOwFfuMB2zwy9EPk5M7ExDxhVeXYbX6cMTXr?=
 =?us-ascii?Q?ArPHcMbDv7S0Z3IHzhN+5K7fY2GeIPmMZvIV2Ijvt6ok8pOqNm5BmOeoVCiy?=
 =?us-ascii?Q?4hSOo6NnNiNVX3u+dDMr1GfkqtmagHk7D0u8HKfhFPV3oG+HPEttQ9apofli?=
 =?us-ascii?Q?o8+eG9Re2YEa7G703fwa9siRLi/k4CyRbZS/8llI6g7AhXdiuAfpu9fh0Ibl?=
 =?us-ascii?Q?sOZmlcQlKAkSEJjPHSNhbTLys15c8nTSq7I27YLyW3um7kynQHpXVb/Gb6r7?=
 =?us-ascii?Q?2ryOisUVD50mf6wpUDQtz4p0Y9x8twBo/UN6mrJGSSQRLQPs46t1gSLUasFT?=
 =?us-ascii?Q?wizEjB5/RLz7cbAQBJNe7YCBCCl1F+T6rDWYJrT8O8Glu3LnUpXZ2AXWfk4G?=
 =?us-ascii?Q?Mf7UY2xorV7pHVif1DVgKwEhBfnLIYui9MukzLFla7fvFw0Qs/B61BRQOYbl?=
 =?us-ascii?Q?iQ1maTJuOEWWdU+p/p0hunct1s27YELmjLZ2NS+F6ajvjzz9hTycjZpdcpYQ?=
 =?us-ascii?Q?9xYmMRZo9Yg5ihhcDhT9WVp5bN979TkiwPbGlnt0nQJDreTRpxZ0ui4kZRhg?=
 =?us-ascii?Q?3l8MKZxnQxpt/CAsMEqAy+9H58ZZc3xsjqw++SnBgWVTLSM8A3eg1/a9LYW+?=
 =?us-ascii?Q?6mhmkEvAgOq8cJ/t6ZjJQLYKP3VzrUSqu++mj6HHaZKVrz5GKGKFkCvEU+uk?=
 =?us-ascii?Q?9f6FOwzUjEGsMFVxmYWIUwZpsN/UDmXXr8emSc2j7unBdBmS9l1uWg6opJ31?=
 =?us-ascii?Q?6GzEGUy91rLI3y6FJSHJ2T0NGWxSR6dCz/JVxDkxLsmYXoQpxlLVaXHv2hE9?=
 =?us-ascii?Q?kdGweDDKKh0kQZqMZozcp7UEL/LlqOVA1MfZVrIjml5jEilpdWsp4EQS8ZQ5?=
 =?us-ascii?Q?A6bhZL+XRP/0S8OlGmTsAod9BjCe/jRogyBC58KBXkypt5th0FfobX3ALaUf?=
 =?us-ascii?Q?0KbKPLSGKSi92if4gnGcYAdfSIpgD09LwaMDTJevnBFEHhGR1Rf2V11wdiOd?=
 =?us-ascii?Q?GtBkNhSJxK3yGYavS418IDcdR1PKSTCcwQp6MXjimJAOZkSV4zeK8ypX04CY?=
 =?us-ascii?Q?RappO+MP2YKgN2Hj0+xnn3B55k1KnG2H5UE8LzmoOBSQeR97eyssFShu1/mq?=
 =?us-ascii?Q?veZ0BRW9MHzr8KvaqwGscQThUUzYKDhJyy6mUs3293MQbf4Ig90QCdKQ4uGn?=
 =?us-ascii?Q?rlTCBzl5RDl6ghOEyGKCRi+QbiVbQvXj+kWIYc+1xjadAxNRyDf7HuazMq6l?=
 =?us-ascii?Q?WaJ2Kcxh7Vmmv2bUowxU+Z1oriEPFn6B9u03QV2zJSg7aEF6o3w+INJfSd0U?=
 =?us-ascii?Q?MzzKlO2OVQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 760622a1-1067-471f-488e-08df54101847
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 03:13:41.6965
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8cr6WnWg3QkjsYybCIeppbKW5lwBa818KsSZ9AnkFRgL/We+WeBd8HgeggKBKBkPXXfUKb1EsdGvN2+vSE+CEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR03MB5223
X-purgate-ID: tlsNG-720697/1796613225-F178D6C6-3B57D0FC/0/0
X-purgate-type: clean
X-purgate-size: 362
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch escalation: no response for 11 days

Hi Anthony,

Gentle ping on this patch. It adds a --syslog option to xenconsoled,
so the hypervisor log (and optionally guest console output) can be
sent to syslog instead of, or as well as, a file.

Could you take a look when you have time? Any comments on the
approach are welcome too.

Thanks,
Changlei

