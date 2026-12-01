Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9962606A32C
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=E16SHRF8
Received: from list by lists.xenproject.org with outflank-mailman.1508933.1701777 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgM-0003wa-Qj; Tue, 01 Dec 2026 17:30:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508933.1701777; Tue, 01 Dec 2026 17:30:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgM-0003wP-MG; Tue, 01 Dec 2026 17:30:22 +0000
Received: by outflank-mailman (input) for mailman id 1508933;
 Tue, 01 Dec 2026 17:30:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bernhard.kaindl@citrix.com>) id 1xYRgL-0003tO-0W
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:30:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRgK-007LMU-D6
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:30:20 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f041c-e002-0a2a0a5209dd-0a2a450b9db6-38
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:20 +0100
Received: from [40.107.200.68]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f042b-b7e8-0a2a450b0019-286bc844042f-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:20 +0100
Received: from LV3PR03MB7707.namprd03.prod.outlook.com (2603:10b6:408:28b::21)
 by DS0PPF05D0BD7C3.namprd03.prod.outlook.com (2603:10b6:f:fc02::385)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:30:16 +0000
Received: from LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf]) by LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:30:16 +0000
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
 b=Vanwj2jG17F+BQmLnv3nofKe/eodclqH5EMqzUYzTxoUicIt/PANfoKm3paKPVTHAZSSSvddyhdEbFaJl9I7Xw9Zd1NnHonuGKCn0TAWNHb4/i/4SF2IRyiq0DhR6wVpuh/1b+osfMG/czyreH+SBR7vw9xqBqNah0SY9bZGE7qevGNMr4nNINUsDgt2a7+TJcTGzyyLqKNz6dgfMu3c/RFqFRRgjNWQ0cEQfE+Zd9opqHT/nsFi6TlTk2oLm4SMP7n3vEH8EzC85rtTPsAHuUl0bc8OkJZ8uq+SxnNYLzvBak74Utdh/QzI+6sttCADlz+3zKHnq5ZsOBLYAymdcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IOq/uMhhChZSQkDQt5zQhUl9y3R1Bs8FLupl3eqkXdI=;
 b=yS2lRm1Bq++hKY1XNc+9je/IGM6hyzryZ5nTanAyR6V216XwZlEhvt95VPr+S0YzBuDw98oxFN41hhubkvoTC09dlxZfQGPwKp3FRNH/6nAsGH6W46066LvioUjRePLNrWVaELZRJHvNhvfAlcC428xJF9ftuis4NhIurseUj3d2GJWcs9v45imTEvOV1DO9+MMyFr891SpwvjtD5nKCKcn7rQHHnHcUT299n5zrG0C0Lu2qEVfZEND0EpzJsb+ozDQ98m2sDNoqKyUtzQ6byQB/QEY164Gzy8ktbkm7nyAOEX9aluuVm36tByshhHLV320D/IGyYebSi6Q/QmBTfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IOq/uMhhChZSQkDQt5zQhUl9y3R1Bs8FLupl3eqkXdI=;
 b=E16SHRF8+WbvM0ia0mKZofvpIkyKns0/Q3O7RPzU54m8kxV9GitxfKnHuxqXu7qr2ewsyhoAXBtNqwCpYTSALZVqnqHsfF0AvW+P2OqxseGmcVSb+yfHavRzej8bRmOLbzqvSYvRtNz5+WtJz/gK48nTWsAbAdRkBtQSS8VJndQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
Date: Tue, 01 Dec 2026 18:29:43 +0100
Subject: [PATCH v8 3/8] xen/mm: redeem per-node claims for allocations
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-claims-main-v8-v8-3-d0e0d1630cc1@citrix.com>
References: <20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.com>
In-Reply-To: <20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.com>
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
 Bernhard Kaindl <bernhard.kaindl@citrix.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796146196; l=4980;
 i=bernhard.kaindl@citrix.com; s=20261024; h=from:subject:message-id;
 bh=Zt5/lvk6Qqgt7zlYhfuUA0Vb4YnPIo/krSjQ6ScwDcA=;
 b=t5L6eLD/zLNL+fc/exfs1M8pHlZ2PmfdnBoIxQsQaLD/5b6odo/lbPPnSVihVXh+6rfADiVTR
 gbo4sLra2LfDA35Sg8ADK+KtSUptCxbtZcKm6M0m2uwcmSiC/M1XP2W
X-Developer-Key: i=bernhard.kaindl@citrix.com; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-ClientProxiedBy: VI1PR07CA0143.eurprd07.prod.outlook.com
 (2603:10a6:802:16::30) To LV3PR03MB7707.namprd03.prod.outlook.com
 (2603:10b6:408:28b::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR03MB7707:EE_|DS0PPF05D0BD7C3:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d3a26a8-5076-40cf-bd22-08df4fd0c3a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	p06ypHzjOnXTCtrFDLf2xr4bGTFWOXJr683+A9MnsiXje5Thr2LlA6L9w2EvjtpWNr9miD9UJ5bAtjFgwHp8xalwv0bzfBGM7+ChMQMuOdlRlTwgvtl7nFaONLF2wZhiRuNCQs90Vi+g/LLF/gbeD/N1OLCDzMfh4uWREyaWPw3Eg5q8YIWNZS3dqqM3Yo8AHMlo90Nr9yzYd9iC3uvLd2Fm9DmyFcyVKP5gGycLkEgkwik8RQsSiit3SO8frSQd3snO7bk66EhAkumjXXC9J1ZLtnUpqIni8vHlOtPYwTMnY/Xe5OXbq3rw2bcYQ5JlGaMiMOE5ijpx0ZhEQC4koBfv4kq1SCnD+QMU//AdW33bTLZz4VQxd5a7nFcrTBxrQ8kUqph/f+hzLgAQAaC4hxnuOUsxiDpP4N9Mxffv3hG1s5MkB3Plb1oFr5ytZ1OAJuSQOckjszVFoWVS28gUmfq+Tf63paLI16/xqyOAv/DO+YAu3yjReSqla9tZ54vyYeCKzSPevM0PPlTIrWF6sYigQNAnN47jxZai/CyiNQ8rYB63stXN4MiRmCrrBhO9b7p1DHARfY+hfThE5c+nmweaO/kKHQhlAunvG3a3771RPp6uWvXOGrE2MPmqKee2iGaY67fI20xlLaEPb62LcdW6kM0OzwzzH1YyFgd/KUE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR03MB7707.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NWxSWXZLZ0RKeERtT2Nuc2dEMFhzNmJYN0Y2QmNUM3RvS2Q3UTZBQXJpdkwy?=
 =?utf-8?B?emVPWHBqakcyMDhpdDFTa1FBOWVPaDUycG5VTTJONC9pZ1ZueDVRMm5vWEMw?=
 =?utf-8?B?b2NCckl1bDBWWEpWTEhmK1Q2NXFCVXpSbExtZG4xeDJ2QWNSSFk5cVcwWmVo?=
 =?utf-8?B?cWtwcjYyRlR6RFRXNExUcXhCMk1Rd0tVZ0JEK2EvSmMvMFVEWE5ST21qZFN4?=
 =?utf-8?B?dzR1RFQzRGdrOXB6NHhvNjFRZ1VtRm1zSlYvZ2JjODVjcGJvU2lDa1Q4MDdW?=
 =?utf-8?B?SVBZZ2M1MW8zQVJFOEU2QXVnQnE4aEJtM2ZlWWFTdDhpbkN5emFaSVZOMEtS?=
 =?utf-8?B?UmFPRWxWM0dST0pBSy9Mc1JWcytjR3J2L3pudE1qZmxLQmZOdHlSNnByYWhH?=
 =?utf-8?B?bEtXa0FVMGFUazkyZi85S1dVek0rdXc1Y1ZQZU1xT0RIU0ZJYlJERENtdU94?=
 =?utf-8?B?Zi94eG9rVis4Z0hPRHB4TVFDOXhXV2lxWTJETDYzUUNuZzI4OVNscGpxcGFn?=
 =?utf-8?B?VGxqaDdHUm42VFBDVFphR3hWZFBGYWhiOEx2RU50b1JLQW4vWjVIM25od2Fn?=
 =?utf-8?B?VVEranJvWlhhRmhoZFFsYmZsdUU1R0ZtRWN3ZmFYSmxJb1FFS2tnNmlUdkIx?=
 =?utf-8?B?aWtjZk9PWmc0d0VIWHdQK3ZVY2xYcFR5REV6TFFtc2dNN082bkMrenBZcHBh?=
 =?utf-8?B?U3k3THY0K2VUS2NnV09jVTBxMEZWeDIxL3k3eHF0VTc3WGxsVGs5QzE5UlhJ?=
 =?utf-8?B?NndhSGdMRWl5RFU4YU9vVXMxb0hqUEszQTdoTmpKL01JVm1PbE1jVVBFeVNU?=
 =?utf-8?B?ODMrMnEwVmtYUS9iMTNXQ0FiWXVsVi9LTGpWS283dDdKUWQrdVJ2RHpvS2xL?=
 =?utf-8?B?RWhtVEVRMEJ3VnllWXFTRVkyRXNSWjlPcmpjWXI4VVJwMWFZcVdhcXJsUU9u?=
 =?utf-8?B?MXV3eXNCRUYyMXEzSytVa21EcWJUSXE0MUdBSlpPWmRlcnJ4NGRTSWFuajdt?=
 =?utf-8?B?Sk1pRUpOc2c2T2NzalBuMlJGT3NQSTlpNkZ3K0swaHhtVnZEQW9VcDJ1VCtH?=
 =?utf-8?B?ODB1VTQ2U1VyK1RkbGQ3NnF2NlZJZGE1UGE1NEFZTE0zQjJqbDJQV3ZCTHdt?=
 =?utf-8?B?bThjWVJsZXQ3Z2NzMHpET0RmS0IrMXdXRXJ5RFIzTXpEMVhpSnk3aUhRVUFJ?=
 =?utf-8?B?Z0tJNmZ2OUdsR3p6aDRtaEl4aldDTksrcUlWRXV4UjF2elRNWCs4azRiWFc0?=
 =?utf-8?B?OUZmTU5jbGNTN2JhMTliZ0t3dlRVL3ErTUYvQmZWNEJUVjdMdDRUQU4zQTZL?=
 =?utf-8?B?V3ZrS1hFR2g3WUUrS2tkM2xNOW9CZVl6RExBOGp0WFNMREwvUlJZM0l6ZUln?=
 =?utf-8?B?TFg5UEVEWGRXSVp1SzN4dGxxSzZERjd5Vmp3K1BuRFExRkVEN2hUWFMrZHpE?=
 =?utf-8?B?OUJERzQrSWpUVW1tK1ZqMDlWeXZvc21lb3Y3UmwrV1M3cHVCWWNHQlA1NGM3?=
 =?utf-8?B?b0szOHRJalhXY2wxeXFTYVRkSzB3amZNMmhYaEc2bitJQmRuT29tZFRwVVpS?=
 =?utf-8?B?UU9makt2TkY1a251b2dzVWh3dmlGOUtHaHV5SFlteFNFNXZqUm9EaFYzdm43?=
 =?utf-8?B?Y0V3WTZGUnlxZDZEMmE5dVRkTEFUL0ZjSTAwaG9ndEJBMHVmbk1xUFRsUTJG?=
 =?utf-8?B?VGVmcS9Lcys0U2VoZGRNalJMVVZuUEdDNXlwN1hhSFdGK2ZsRyt3SzdoNFE5?=
 =?utf-8?B?L1QyVkxyNUpUZDdlVi9uSWppMEZVK3RzRzB6eU5tQjdJOUFKUGdHZHpMVTJ4?=
 =?utf-8?B?VzJqa0NiYWJEazdxK2JvOVVFbHJJQndFTVVicVY3Z0luSFp1L2pIOE9NTkUw?=
 =?utf-8?B?cVJEM3NmK05zQmZibW84cHBpUUJtUWZkb3BBT1Nwb3ZXMFBMbU1Qb3Z2YzRE?=
 =?utf-8?B?V0VPelV0S3RJVlNzbG5OaVljREhHY1FxeHYyUmFHK1lxUXpzNUVjWUpmTm5N?=
 =?utf-8?B?Z3pLVW1vSlU0L2RCZ0E0WXM2R0hzUVVqNi9COGg1LzNVSThISk40TWhEdTFt?=
 =?utf-8?B?b0JYYk03L3hhNGxvSGdVUENscXB4bUdKVlFKcUNPQVI5NDJSWmVnZHhKZDJ2?=
 =?utf-8?B?Q0dEVnRyNTkxbUc2WnhRaFdSR1FXMzZ3ZjJUM2pISVkvczNjbUJjWmNXRXpW?=
 =?utf-8?B?cHA4VWtlNWJ3SjZ0UXk1MllRY1VVZWNFcnFpcE1LRjZQSGFkZnl0MlpDWlY0?=
 =?utf-8?B?LzY3UHV4SHR5YVRsL0t2VTJmV0NFQUk2V2RNcWtjc1JOYnRxYVViblZ6TTd3?=
 =?utf-8?B?NTFuQ0djU01ZQzhaYzh0RFBCUjJzSmNleXRQc1pNb1d5SjFqRDJkWjJpMXhP?=
 =?utf-8?Q?x+sqi/GLnOuEN6yg=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d3a26a8-5076-40cf-bd22-08df4fd0c3a2
X-MS-Exchange-CrossTenant-AuthSource: LV3PR03MB7707.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:30:16.5624
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +eOaW57DUHv27qmwo84v9dmTrSXSRuL7Oh77snnEn2TlVYaYXfTXIWbXVh2CeSIvczSCnZwwWxVSvOv4fjLAjUR67TQbdIo0+Ph8zXv8/mY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF05D0BD7C3
X-purgate-ID: tlsNG-42698a/1796146220-1ACDF9EA-FE711453/0/0
X-purgate-type: clean
X-purgate-size: 4982
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Redeeming a claim means consuming it through allocation:
each page allocated to the domain decreases its claim.

As part of the allocation, alloc_heap_pages() reduces the
domain's outstanding_pages and the global outstanding_claims.

To redeem per-node claims, reduce both the node’s outstanding
claim total and the domain’s claim on that node.

If the allocation exceeds the domain's claims on that node, to
keep the sum of assigned and claimed pages within the domain's
limit, redeem the remainder from the host-wide claims of the domain,
and if needed, from other per-node claim pools of the domain.

Redemption still precedes assign_pages(). When assignment fails,
the pages are freed without restoring the redeemed claims. This
still relies on the domain builder abandoning the failed domain
build as documented in the existing comment above the code.

With no per-node claims, redemption of claims is unchanged.

Assisted-by: Vibe:Mistral-Medium-3.5, Copilot:claude-opus-5-5 # review
Assisted-by: Copilot:gpt-6.2-astra, Copilot:gpt-6.2-sol # review
Signed-off-by: Bernhard Kaindl <bernhard.kaindl@citrix.com>
---
Changes in v8:
- Refactor the submission into smaller topic-focused patches.
- Name the new helpers after the redemption steps and clarify
  their comments, variable names and argument names.
- Keep availability-counter updates before claim redemption;
  both remain protected by heap_lock.
- Add missing blank lines.
---
 xen/common/page_alloc.c | 81 +++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 79 insertions(+), 2 deletions(-)

diff --git a/xen/common/page_alloc.c b/xen/common/page_alloc.c
index ceb074a249..df23c31d85 100644
--- a/xen/common/page_alloc.c
+++ b/xen/common/page_alloc.c
@@ -523,6 +523,75 @@ unsigned long domain_adjust_tot_pages(struct domain *d, long pages)
     return d->tot_pages;
 }
 
+/* Redeem up to @pages of the claim on @node; return the pages redeemed. */
+static unsigned long domain_redeem_node_claim(struct domain *d,
+                                              unsigned int node,
+                                              unsigned long pages)
+{
+    ASSERT(spin_is_locked(&heap_lock));
+
+    if ( !d->node_claims )
+        return 0;
+    if ( pages > d->claims[node] )
+        pages = d->claims[node];
+
+    ASSERT(node_claimed_pages[node] >= pages);
+    ASSERT(d->node_claims >= pages);
+    ASSERT(d->outstanding_pages >= pages);
+    ASSERT(outstanding_claims >= pages);
+
+    node_claimed_pages[node] -= pages;
+    d->claims[node] -= pages;
+    d->node_claims -= pages;
+    d->outstanding_pages -= pages;
+    outstanding_claims -= pages;
+
+    return pages;
+}
+
+/* Redeem up to @pages of the host-wide claim; return the pages redeemed. */
+static unsigned long domain_redeem_host_claim(struct domain *d,
+                                              unsigned long pages)
+{
+    unsigned long host_claim;
+
+    ASSERT(spin_is_locked(&heap_lock));
+    ASSERT(d->outstanding_pages >= d->node_claims);
+
+    host_claim = d->outstanding_pages - d->node_claims;
+    if ( pages > host_claim )
+        pages = host_claim;
+
+    ASSERT(d->outstanding_pages >= pages);
+    ASSERT(outstanding_claims >= pages);
+
+    d->outstanding_pages -= pages;
+    outstanding_claims -= pages;
+
+    return pages;
+}
+
+/* Redeem exactly @pages from the claims on nodes other than @node. */
+static void domain_redeem_other_node_claims(struct domain *d,
+                                            unsigned int node,
+                                            unsigned long pages)
+{
+    unsigned int other;
+
+    ASSERT(spin_is_locked(&heap_lock));
+
+    for_each_online_node ( other )
+    {
+        if ( !pages )
+            break;
+
+        if ( other != node )
+            pages -= domain_redeem_node_claim(d, other, pages);
+    }
+
+    ASSERT(!pages);
+}
+
 int domain_set_outstanding_pages(struct domain *d, unsigned long pages)
 {
     int ret = -ENOMEM;
@@ -1114,8 +1183,16 @@ static struct page_info *alloc_heap_pages(
         unsigned long outstanding = min(d->outstanding_pages + 0UL, request);
 
         BUG_ON(outstanding > outstanding_claims);
-        outstanding_claims -= outstanding;
-        d->outstanding_pages -= outstanding;
+
+        /* Redeem the allocation from the domain's claim on the node first. */
+        outstanding -= domain_redeem_node_claim(d, node, outstanding);
+        /*
+         * To keep the sum of assigned pages and claims within the domain's
+         * limit, redeem the remainder from host-wide claims of the domain,
+         * and if needed, from other per-node claim pools of the domain.
+         */
+        outstanding -= domain_redeem_host_claim(d, outstanding);
+        domain_redeem_other_node_claims(d, node, outstanding);
     }
 
     check_low_mem_virq();

-- 
2.43.0


