Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77479606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dXTHUGCt
Received: from list by lists.xenproject.org with outflank-mailman.1540846.1718227 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeecz-0000LD-BG; Fri, 18 Dec 2026 20:32:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540846.1718227; Fri, 18 Dec 2026 20:32:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeecz-0000L6-7r; Fri, 18 Dec 2026 20:32:33 +0000
Received: by outflank-mailman (input) for mailman id 1540846;
 Fri, 18 Dec 2026 20:32:32 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeecy-0000FQ-53
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 20:32:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeecx-001PqL-4C
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 21:32:31 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b259837-8faa-0a2a0a5109dd-0a2a45059582-46
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 21:32:30 +0100
Received: from [52.101.201.4]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b25985c-4cb1-0a2a45050019-3465c90449eb-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 21:32:30 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by IA0PR12MB7697.namprd12.prod.outlook.com
 (2603:10b6:208:433::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 20:32:25 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 20:32:25 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VJ4oUq0yr2k3vFVrzzb4NOrCR+5BLGkT1Non+R4iuw707PP755aCn6A1MIg+ok3SdstirkuiZLBGInNrw7QbFKwlZUsty6AgektTHJ9QWEeQjYs1WF4EMzaLzxSNWPDyFI2piP4GrYoLzRKzxFM2p2HrRh52pPMpGz3EnquJ95qKNKdCXoUi/kIP4p4Jej/D7jgtUIXwxHE18+O+oVc0Epa9kzUhRdhNR5fuSgRcPkVGCLIEZRCWtNRRS2HwwO3CNb6vsKrb5avCXM/A+fvacofnKJiuGsu4zeM7z4JOqz8aVzKTkZXphVWXdkIf3qK1VKL0IqBmxqt9LHxjj+lv0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZUPCj77BxJjOwjSWMqLox6B5hzdi/LFow1uBnQroduI=;
 b=LhtQrD4z/gafx4G/nA+7J86MU5nSpKu7vnxcAMXn1mvOra/xMyi8FDbMz7P8AR5G09JZ/k9Sqf0KABaZx0mNneIqYhpL49WlcH/LdthnkibBPNB7uJKeo4ltXbsMN3oVfXxwDzI7EjkEdq6XxnYqldUe5zN3OpMWpzT8SuOTbhgo49vmsVk4biJhK29efpwudfvmkYsXuQ2gfSOD+RwHs6guOB1HggkHKFni+ECFGXGQYpFVZYpUU1kQ40H5KYqJAd20vdXusO/q+400BA3jYGN8rvvjoHYhcEcmTS+kgU6ypGbtzMwr+Alb9XW4RSo0ze6j8kPbkoWd58yXYRWCYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZUPCj77BxJjOwjSWMqLox6B5hzdi/LFow1uBnQroduI=;
 b=dXTHUGCtfzrqfdnGML+gD+hvle/76Sa5HWoPcQieY3yr2AdTS6FpdD8LffaBdSrwZE/6H0TMLEncVZYAIHVQ0itMb8sFbhy+qBpwOzbeTuddgLLa/CHYr6gq891fOYehhIacpKZ+A4JGaz5KmTc/6pw/DiuwCQR6mrIrJlxCt48=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: alejandro.garciavallejo@amd.com,
	Roger Pau Monne <roger.pau@amd.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v3 1/3] xen/rcu: introduce the concept of RCU epoch
Date: Fri, 18 Dec 2026 21:31:20 +0100
Message-ID: <f7a050b98cc52699b77d3c4a89fd7f8ecc85c4a6.1797620983.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797620983.git.roger.pau@amd.com>
References: <cover.1797620983.git.roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0027.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::13) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|IA0PR12MB7697:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b75e062-4c66-43f8-984b-08df5d4606cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	VzZtKtLz2i4VPJ2KtgyW+DLpaGlGVwoLU+80cL4u9T89ejFzantphSkf7HDxPnS9mD5EoDWJlm+dgt4f0LRvmnh7gDIdzn25or0k4ltBa3yCgqCm4c/IAZkfZ8j29FnDaBpxh3br/ZAT+c+wyiRUO7PdNe6RsX1oRnfGVN/uVCbigPRXS+HtD4c0HOTuzqkYCSxXKw5q/WcWOG2ri5o4WBPIwIrB6bnn6/Wpln2mA43b5tKZ/w/WZSbUGhqBbQkvBy/wN8WdcM+gz77fhNJodQlobS+SjFiy2HfXwspbSFWFlAw/dEdMh2PXR3JklojgbInIrjrn1mJq8vkG03ZD4pzyL1kGs1eYEdcOh+hz02yKgtb5DMFhRRuaqJf0vWl3lilVgFOMXJnCiWWw9ipRnqmWV93Wm8xbmLEteXYF1KF3dNP/aq2OpidC+wm797dDKIu5B04BbDbIgwceC6YQRVEy/60hUbqYz/MlgGYo3+CZREubh1+VEFVf8I8mvc+75ChI0PQBgArHklgXkY96zQiASmQpVGfAA7u/Dhbc+xX2mECHegy43q9qoIo2u75HLrYYr7bI/1nJtFKGDPsU1wfXxNvW7aPIwry9qXA2guex8/bmBvuC1P9ko5c9NJP9Kxvc/2fJ0SkgZXZcYwlnB5tWyHRDn4X2jVkq/2RbaHY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?elVDNVRjVkNuN1p0bHUzTktxYUIrWlQ2NVVRMmVIZUhrZnZtNm5tc0VJMUxv?=
 =?utf-8?B?dlZ3ZGF5YWF3UmprUmU0N05nUjVvOXp4L1pMZGMvNm9Ra2xpbjFPNjh3aHhM?=
 =?utf-8?B?MlZyTFBtTUU3RTBUNmlmY3FZb3JhcUNqU3RtaXV0ZHVNeUtCM0xMcGtRaExy?=
 =?utf-8?B?eks1NzF4SGU1TDRWWTlNV08yVnhMWHVOZHREUktVOXMrWDhpbGpCMUNPUnVC?=
 =?utf-8?B?N2ptS2J3Wm1uczRPeEkvOUtHQ3RTTlJ3VFNENEVzakc2RE5saU5PR0M2WlZK?=
 =?utf-8?B?SEl4T2JsM01XSnZ6ZTI2cnNIMTdKQXFTS2hWQ3ByMnlCVGs2elgxamRDR1ps?=
 =?utf-8?B?Y2tPVWZaS28ybVdLQWNIZithMlMzbVluekhKaXJLSkpZQkJKKzVtOFJhRmtB?=
 =?utf-8?B?L1RscGNiRTNWRm93VWRUdXFRRDBDWDczTE9xcUhpekIraUNIOHV0eng0WjFx?=
 =?utf-8?B?TWtHcmJBVmkyU2sxSkRpYnFiN1F6aW1oRjFXZjJOL3QxdUpFUmRlTktxcHBh?=
 =?utf-8?B?MzJFalFVdGVIV2JRL0N4WW4ybCthUWhDZlNCcDhCYjE4ZmhXQXFOcDBPSjRC?=
 =?utf-8?B?ZGw5TlQwc2lOSjBJSk9FNGF6S1lUV1dQVEFKSm1hRzk0ci9WaVczV0prS0dD?=
 =?utf-8?B?RDFqMkN3Yi9QdDNEODdKR1Q1b2JQMEQrSlQ1WUlibGNZc2tha2dBdE9LcENY?=
 =?utf-8?B?aVBabXNRUjREYVBwUjM4elVuYWNoS3A3VlBObE10amlFWjZXY1JDMmZmcU5O?=
 =?utf-8?B?RWJvQXZZNUF5QzFRbjBja2g4N054TzQ5Mmc5NVc5aE1QYmE5ampRa0o3M0RZ?=
 =?utf-8?B?T1c0dFVlN2JpckpoZkFwbDd2RkxrWmNsckc4Y0RrSzg3c3BoeFpRWDhFR29n?=
 =?utf-8?B?bVpNZVBJYWh6ZWNtanFEYmVGWDczRGJkRE9nNVhjS3djeGF4YTFWclpnaUJB?=
 =?utf-8?B?a2NNbFhZSjdoN0FncUFCOWs5aTBqaGo0NktMVm0xei9objlCMHo0ZHVHcm01?=
 =?utf-8?B?ckpBN09seGs1aUkzSVorT0NxUXluNjJZZmVtRHpGTEFhaEVtZ0NFdW8vK0la?=
 =?utf-8?B?MmNwOGZFRjh3dE9Va3dLZmsrRlo0dzArb2sweTdhOFhZOEFmMWU2elAvMVpi?=
 =?utf-8?B?eW9YbEg2d2JPU1NQcEdvb1dkT2FZWVQrNC9oVWJzZTZNN3lnQjlrUjBPZGdu?=
 =?utf-8?B?Zkx1Nk1ISk1uV1hpSHNNeWd3RnB3NENaOEYrQUFhUEhIQUhEWTRCd2VVYWN6?=
 =?utf-8?B?emZ4RFJwc1hkRC85c2c3a3hUS2N2VVQwMnhTcDlzaDVyLzd5UjBEUDRqQmpM?=
 =?utf-8?B?TDYwdm9YOVY3dHdqTytSMklRUWxDcncrOTNHRDZEYkROM1dDUllRQmVXajZx?=
 =?utf-8?B?Y014M1g2Nnc3UjJWYlpTdjZLV2FUVThmQ1NEdko0QnJCNDNvb1piRVJudXFh?=
 =?utf-8?B?dVhZTW1hRGdoN2VkaXNFM3AvbFVsR2hDdGhNMTIyTFYreHhKN3EzSm5YREd1?=
 =?utf-8?B?WFNvZ3NWODBWdmpwY3dSbHp5djdhTXQ2NXJIWXVMb1VHZjRjMytwNVgwVGhK?=
 =?utf-8?B?YVRoaXYrNHg5TGF3M3F6ODBmL0FSSzZBZXE4akRUTWNKU0xWZ2tnN0lUSzQv?=
 =?utf-8?B?KzJrU2ZrcDVNZC9CSkEvcEE2NzAwaGZYM2FvcDlBVDNwRjJhRUdFbGlybE5v?=
 =?utf-8?B?bElXZlNzQzRDaDA3VlBrME1hcGFkTE52RFFlVHNERkxsaEFWMzVENzFmVHU3?=
 =?utf-8?B?ckV2UHZETXhxL0YrMEVOSmphUnJZWU1YUTJRd3BPajFDY2c5eVVkTVB3Y1BG?=
 =?utf-8?B?NnpyUUlLMUd0ak14K1VWc0J3SDA2U0Q1MXhGdmVzdXMyLzkrcHlzQW04bGpU?=
 =?utf-8?B?ZVBaMzNZa0NJOGhXaklmUlh4Uk1PMm9mL2xuT2p6OHFBNE40am5wMEgxMUxi?=
 =?utf-8?B?WkpkemxKb25BdUVRa0djbFR2OHpIc1RYSFZST3VlUkk0alRVazBvdllsM1kv?=
 =?utf-8?B?ODlzK2xMTzFlcVJ0dEpkblN3UVUwQmVtTGtKQisxdGdVUEdQR2NvOVo5bjdR?=
 =?utf-8?B?U2d0bTUwZmNZeGpFZER1OWtVRjJIOUxjaVNhMWp0UWFBS2NxWWhjeDQvSlpV?=
 =?utf-8?B?cU45UkVFdkxzSTZRdXhOaHJ2YlVWS29IRG1YL2tFZGR3TFlyRzgyd1lCUXlI?=
 =?utf-8?B?WTkycklwN0YrU2dBcVpuR1FxYlBFcDdBZ081Z0hwYll1V0Y3WnRNNndubDBG?=
 =?utf-8?B?T0hpeDRhcmNmeVIxbUZvRTdBU2Zha1AvWVZMaSs5Y0duMmI1TTV5cTE2VVRG?=
 =?utf-8?Q?KUY82zeZCzJnXU9DjL?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b75e062-4c66-43f8-984b-08df5d4606cd
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:32:25.4595
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lRJDjrItn80dW38vi6QGIOHoSI6fHtyLfqcrVpP8uIQQSM5LJwY1jqa+bBzw0y/1EhVfRWuBin1yGvI29sGCow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7697
X-purgate-ID: tlsNG-c201ff/1797625950-F4AA72A1-9FCB1118/0/0
X-purgate-type: clean
X-purgate-size: 3793
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An RCU epoch signals the lifetime of RCU references.  Each CPU records the
epoch in force when it enters an RCU critical section.  When a callback is
queued the current epoch is stored in the callback and the global epoch is
then bumped, as a way to know when all CPUs have moved past a specific
epoch.  At that point there can be no remaining references to objects
fetched during the callback's epoch.

The compiler barrier is switched to a full memory barrier, as future uses
of rcu_lock_cnt must ensure the count is increased before taking a
reference to any RCU protected object.

Access rcu_lock_cnt, rcu_lock_epoch and rcu_epoch through ACCESS_ONCE()
to stop the compiler shattering the loads and stores.  The reordering
prevention aspect of ACCESS_ONCE() is not what we rely on here (the memory
barriers cover that); what matters is that these variables now have remote
consumers, so each access must be a single, non-torn memory operation.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
Can possibly be folded into the next patch, as it's lacking context on its
own to understand the need to introduce the logic.
---
Changes since v2:
 - Rename the rcu_head field from added to epoch.
 - Remove stray newline in rcu_quiesce_enable().

Changes since v1:
 - Do the setting of head->added in the interrupt disabled section.
 - Unconditionally do a memory barrier when enter/exit RCU critical
   regions.  Attempting to do selectively is too complex.

 xen/common/rcupdate.c      |  6 ++++++
 xen/include/xen/rcupdate.h | 16 ++++++++++++----
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/xen/common/rcupdate.c b/xen/common/rcupdate.c
index c1b6b2ae768b..ebd6df756c87 100644
--- a/xen/common/rcupdate.c
+++ b/xen/common/rcupdate.c
@@ -49,6 +49,11 @@
 #include <asm/atomic.h>
 
 DEFINE_PER_CPU(unsigned int, rcu_lock_cnt);
+/* Store epoch when CPU entered the RCU critical section. */
+DEFINE_PER_CPU(unsigned int, rcu_lock_epoch);
+
+/* Current RCU epoch, bumped every time a new callback is queued. */
+unsigned int rcu_epoch;
 
 /* Global control variables for rcupdate callback mechanism. */
 static struct rcu_ctrlblk {
@@ -283,6 +288,7 @@ void call_rcu(struct rcu_head *head,
     head->func = func;
     head->next = NULL;
     local_irq_save(flags);
+    head->epoch = arch_fetch_and_add(&rcu_epoch, 1);
     rdp = &this_cpu(rcu_data);
     *rdp->nxttail = head;
     rdp->nxttail = &head->next;
diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
index c57f628107cf..7cb950eb27ae 100644
--- a/xen/include/xen/rcupdate.h
+++ b/xen/include/xen/rcupdate.h
@@ -34,24 +34,31 @@
 #include <xen/compiler.h>
 #include <xen/spinlock.h>
 #include <xen/cpumask.h>
+#include <xen/lib.h>
 #include <xen/percpu.h>
 #include <xen/preempt.h>
 
 #define __rcu
 
 DECLARE_PER_CPU(unsigned int, rcu_lock_cnt);
+DECLARE_PER_CPU(unsigned int, rcu_lock_epoch);
+
+extern unsigned int rcu_epoch;
 
 static inline void rcu_quiesce_disable(void)
 {
+    unsigned int cpu = smp_processor_id();
+
     preempt_disable();
-    this_cpu(rcu_lock_cnt)++;
-    barrier();
+    if ( !ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu))++ )
+        ACCESS_ONCE(per_cpu(rcu_lock_epoch, cpu)) = ACCESS_ONCE(rcu_epoch);
+    smp_mb();
 }
 
 static inline void rcu_quiesce_enable(void)
 {
-    barrier();
-    this_cpu(rcu_lock_cnt)--;
+    smp_mb();
+    ACCESS_ONCE(this_cpu(rcu_lock_cnt))--;
     preempt_enable();
 }
 
@@ -68,6 +75,7 @@ static inline bool rcu_quiesce_allowed(void)
 struct rcu_head {
     struct rcu_head *next;
     void (*func)(struct rcu_head *head);
+    unsigned int epoch;
 };
 
 #define RCU_HEAD_INIT   { .next = NULL, .func = NULL }
-- 
2.47.3


