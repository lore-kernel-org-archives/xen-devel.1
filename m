Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD0E606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m5Ud0uIR
Received: from list by lists.xenproject.org with outflank-mailman.1540845.1718218 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeecx-00007x-4v; Fri, 18 Dec 2026 20:32:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540845.1718218; Fri, 18 Dec 2026 20:32:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeecx-00007q-20; Fri, 18 Dec 2026 20:32:31 +0000
Received: by outflank-mailman (input) for mailman id 1540845;
 Fri, 18 Dec 2026 20:32:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeecv-00007k-Oq
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 20:32:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeecv-009r4k-5c
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 21:32:29 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b259854-2eae-0a2a0a5409dd-0a2a45048040-8
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 21:32:28 +0100
Received: from [52.101.85.14]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b25985b-b57f-0a2a45040019-3465550e8e52-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 21:32:28 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by SA1PR12MB6726.namprd12.prod.outlook.com
 (2603:10b6:806:255::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 20:32:23 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 20:32:23 +0000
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
 b=N9vyzHI14lsvVNmANF/MfRGJH91sSm6l62MXL2Ja/XjBPVsz6wg4JRAbx/TlpHNU0gAdgL5rsHQmWjc4S8h8IV5V9YnM9UN2WkedM7JX6NhC62y0jhE92T5RR0MlBfmCqxXV8fWDMooXm7Bfu8hzDOYhoUY3cZAyS2Aa5imd5aH43kTorN/aMwR6JSuii9tlVrou4tKdVQarTynV/rL52hbBr13TAl7Sc+wOtnA56LvWCQL7w3XhUWvVH2HINvJJfTmt6TxGVvjSXHYg1Iv1xxCxqfIV7hnzU4wq6YYC20ucJggfEkB5CSPACQk3cSxcVWdqZoIlXqfvlnek8mnhaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sw1jRTpQkB3XN7IlK+MRBCqHhkqLG67QAj8/nro1/Tw=;
 b=RNcoK/e510PWhJYLXu3EyxVxw5e1GpNgxmSVEEG/614BfDr9unAe2BYW2dPH5qg+Gvs0n0blCnapqQ8iQ9+PbeV71I5ptsY6XbmQIf7NtN6Ha/E4YmXG0Gmr3LlsfXT27bA6Na+LQAVkcaUM1azY6gmVQtsN0HR9L75fWxtngmKoLGfQF+zizKyibwwXKxvZ8U0RdU4hzZO9aW+FAWF8nfi12d63ukx8DOb6100BLRATZmH8JDz7KK9LkcET/rdTWxDOqIjl/Y3rsvIdagSfIdKFk2sAYQvFQ+aAJP+GVHld6NPiT7aWvEP3U1DVjpYcYYPW4w6zr2Odwx+AXuG+VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sw1jRTpQkB3XN7IlK+MRBCqHhkqLG67QAj8/nro1/Tw=;
 b=m5Ud0uIRsFiHH6Yqqhdx4mGLtIUUTzgyi0Bz6rVjkr0gSMaHwYQCZgDoXo8LrKRs/SLf8jmL5Nab/5wjaOfj3fYHvvGUEE568KVkl7UWtKkxPE2KndFUhwzp7pjWGOJTGK61IvaZXdYTdRnugyweLcpRnRlrFDY49OTsruEeJH0=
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
Subject: [PATCH v3 0/3] xen/rcu: rework the RCU logic
Date: Fri, 18 Dec 2026 21:31:19 +0100
Message-ID: <cover.1797620983.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0030.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::13) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|SA1PR12MB6726:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a3b3531-ac34-428b-f64c-08df5d460537
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	RvXCKsDB4K+mwtYUOR5F1mRoEutOqvsCkUJ5cOZZK91QV/q2rqkOBu4jKkCdJERzOASnv5951k08e+S0ORCoHOTdWk2wkvb+YanlZU7Ia7IwYuiOvWkFq2Z1D3C0y54M3/p9AIY4rrn9Md7Jrcd0lmziQXX6IOmwNge8A1X/g8ljrU1ST9PM3/ihUnzP1V2Xwbdv7cV6vsb9wtbCtIE86M72BF9dD6INQDmm0/uQbmDW6ILm2zsrDojvu0yT3cSZjrFoWzgDDgUoOQck0QxIz1c92CoMhFXIZz2r7rMXcjgeBMkcSzSToNuKa/lP5Ve70l9M7zzBcp7xiRDwerUXb+qzM5bz2lo/IKewY3WpJEaf0mnIiTVVpf+hhAI45HgahWOTp/UvYCbHLsTg/Rj7LFr2kWCAGr0DKvWeSOOP5RIH9yAAyrnBKe/4/TScsBEWbGu0QV0f+T6UtcsNN+6hsG8n69PKTsnqa7PObwhzgXm2GCrQ2eQsa+P8uclSwhLKnHivSo3TLQp931rjRAwzx1PRG1N8YPoA1Tgx8he6Axb1DatR8RmvSlj6jcFScv/9CWbzCcMdadeZqiav+aQHLziSszviRbCraDcl7APqITDNdiIuIdkglummcItpg3sM
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eHVJUkpvWmFxVEl4QVN2NjN2NXcrZkY5bTlhVEMydWdFbU5vRW5zOUs0U0Zr?=
 =?utf-8?B?bVhQeVZSZnpIS1U3TFZabWpncmRxeEdPb0NBa0pYZnBYdHg5REpKOE1OQ1NP?=
 =?utf-8?B?SGV4TkJIUHVMT0YxN1R5enVCOTJqWFl0MVNuaVNFRklTWHVZVS82QkpKbkNy?=
 =?utf-8?B?L242cm96OUg2YmpTQkFmNnk1Q21SYy9DdU9JeGFha1A2MlVmTFB6NFczV05K?=
 =?utf-8?B?ZlFCZjhCVW1vcnl4cVVwWFdtTzllZHpPN2RKWVkxNHdIakRIbVlnMEp1aGRP?=
 =?utf-8?B?V29GZzJTRVNkNmhaRkE0VzVsOTZQVitpZVQ4N0pUNDh0UFg1dGtmY1V2Yit2?=
 =?utf-8?B?cTh6enJoQVV2RjFIZXFMdU9zOHZ2ZHdWcHNKemtkU3VIclpWYVVDK0t4V0Za?=
 =?utf-8?B?TWRsWUFRcmlreStIcyt2dkE3RTl2cUVSM1RaSVBVR2NDWnNFcWM5aitzTTVX?=
 =?utf-8?B?aHRFY25WUHVDNlo0bStSendkY00xNWVLQXplVzRFS2lqWWFxUCtUQUwzRCsx?=
 =?utf-8?B?UXo5MW1VSzJnbzMzdWZjdno4Vmh2V25ZTzQzQ2lqUFYyaXNnWjA5YlNmYXJV?=
 =?utf-8?B?VlB2VVAwM0haZGdTUFdJaDA0bzZ0V1ZESVN5R3p0M1Q0TzU1c3RUa0J5ZmZt?=
 =?utf-8?B?dkllRGMyREQwRklGc1hEWXF6bm9zS1ZKdG9pS0NyZW9SdzRINnQ0dWJlZkdq?=
 =?utf-8?B?STJwN1g0NFp1L2pYeHltZVRNVmpSS1loc1ZLRkR0Y0hrSUJ3ZTNtY0ZTQVB1?=
 =?utf-8?B?cnZPNnFuTmZhUWljWStPeG4yTzhlYms5Y3RVWXlOR2Y5R1dxcFU0ckhsQThk?=
 =?utf-8?B?SFI1dTNBN2l6T0xGYi8zRnRuOVRweVhFVzhVUnVCNzEzekdHaUtMK29saUVt?=
 =?utf-8?B?ZTVYL3lVRlZHbzIwWUk0R3VUbXVWL1hpR3VLQUdtak0yRVBSazRNck9jWGhU?=
 =?utf-8?B?djFkZE5pTmwyQlZBdDhrbzh5Z2pVeUl0Mnl4cGttaU9DTVBkOW1MbkhjVVFx?=
 =?utf-8?B?OVlrN2RRS0cxS25XenpOYTE4b2VNcERmWU9kVitENU52RkM2bTRKZ2FVZzFQ?=
 =?utf-8?B?amM0ZEl1VmFwWm9BalFZd012WnF1VWNQTndzRDh4V1pMK1ZPWDFKem1Cck9j?=
 =?utf-8?B?MWNVSDhGYlJMR21SY2FNenk1cHMvcXg3YU5ubEd5NU5JYUhJNzc2NjhuS3pH?=
 =?utf-8?B?YUVTeVMvVVN3a3RuTk1Qa3N5N1ZIU1RpbXJKNExCd3B5Zno5clNFWlptbm00?=
 =?utf-8?B?eWhtM3VtM1ZqTXhYU1AyRnNleHM3WEZGNkwwKzdTMWVkYmdwWEVENFlNSGVz?=
 =?utf-8?B?cDFoU0xDTmZFWjZYZ1JWUklya2xMV2VvUmNWcjFOWlpuTUN2Yk9ocE1OZndm?=
 =?utf-8?B?UHRhNndTRWlXNmRhWllOaVorZnJ5UVVCZTFUUUJNREJlSkh5Zm1uZXRRWEh1?=
 =?utf-8?B?eDRSVERHMy8zQWRQRDc5d04vWW5ja1FlZHRiQ2dIeWRtTi92QU1oYWdEOHFk?=
 =?utf-8?B?TkM4aThERTNwY1c2SjZjUG4xWmc1WkdYLy80YzJYd0N1eEpOQitOb3htdWJa?=
 =?utf-8?B?MHFGSStQYVppbFhGY0VhTFlwU3NJMjZERTRwd1V0cFl6TmQzdUk3dzI1YTBC?=
 =?utf-8?B?TlJLaVY2WDNTUFBTcUlzbmVwSU5HWlE2TEV6WEg2SnlMTnJyaU52R0dHRk1J?=
 =?utf-8?B?U1ppaW9XMnhCNW01cVFCLzBXMHZEWlZpWWI3aHV0d3NxR2JvbWlMSzNwS0h6?=
 =?utf-8?B?WHUxUm1iSnFGclBSZG9KWGp2U1pZaFhIR21TY3hKS2tWTnVLc0Q0eU5zVVVm?=
 =?utf-8?B?RStDUjZLNUF3RHV0SW45clNLWHYzOGNkaGY5TmI5cGwwS1lMcGNLdGxYQ1lu?=
 =?utf-8?B?cGRjMlZGUDA0QkFMZ1dSR1U2Z2NxWTZ2MVduNUtvV1lSNFRuR3BmL1NnbXZn?=
 =?utf-8?B?cmppNjhhYXdIZ2dacXVvT1MrNG5jUUVlOW9PU2MxVUg0by9jWlV3WDlJRTZr?=
 =?utf-8?B?RmlPMnZZeWpacGxZSzBHMTFnVzNpTWV6RHBMaE1aR0dJbEZQcG8xOGttNkZ1?=
 =?utf-8?B?a2ZaenpoWUdzelRVN0pmdHhJOEx6Tm9vZVVEOWxCN3JzRmlsWFZOajlnQWtk?=
 =?utf-8?B?dUFOOXdhUUlrTUUvK01mT0RIMThqSDQ3bTFpdnRqUEtxMHNlYlptOExjK3g1?=
 =?utf-8?B?MFV4ckV4Z1BmZkZXb3FhdmpnY25IUExZblJuanNiTjhLbmdzeStpRzREWHMx?=
 =?utf-8?B?LzZnT24wVkx0YmVFMTJHTjJud09YeURxM2Q4WVRhMWdpWWhTa3YzeXZ3UEJp?=
 =?utf-8?Q?F9MhyKsV0vj+h6wyrK?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a3b3531-ac34-428b-f64c-08df5d460537
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:32:22.8883
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kSs5QUg+3k/THQrY7OOAzq6Kv17o8LONpt1pTk8LKNDNZtYLzBwLV3floeFuC4gBMagMYvLj+4XxQdfltSW5nA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6726
X-purgate-ID: tlsNG-ebf023/1797625948-C24CBB50-A1B2472B/0/0
X-purgate-type: clean
X-purgate-size: 1100
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Following series aims to solve two problems we have observed with the
RCU subsystem, complete details on patch 2.

The series is basically a re-write (and IMO simplification) of the RCU
logic, patch 2 containing most of the newly introduced logic.  Patch 3
moves the code of rcu_quiesce_{disable,enable}() unchanged into
rcu_read_{lock,unlock}().

This "simplification" is only possible after the introduction of
rcu_read_{lock,unlock}() helpers that identify RCU critical sections.

The changes since v2 are listed in each patch.

v2: https://lore.kernel.org/xen-devel/20260925163025.65217-1-roger@xenproject.org/

Thanks, Roger.

Roger Pau Monne (3):
  xen/rcu: introduce the concept of RCU epoch
  xen/rcu: simplify RCU implementation
  xen/rcu: remove rcu_quiesce_{disable,enable}()

 xen/common/rcupdate.c      | 509 +++++++++++--------------------------
 xen/common/softirq.c       |   4 +-
 xen/include/xen/rcupdate.h |  45 ++--
 3 files changed, 178 insertions(+), 380 deletions(-)


base-commit: abfac67ceddcd55ea2c6080e40fbdc77941f4fae
-- 
2.47.3


