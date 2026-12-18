Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84E8606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uRwz46fJ
Received: from list by lists.xenproject.org with outflank-mailman.1540848.1718245 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeed2-0000lP-2h; Fri, 18 Dec 2026 20:32:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540848.1718245; Fri, 18 Dec 2026 20:32:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeed1-0000lG-Ue; Fri, 18 Dec 2026 20:32:35 +0000
Received: by outflank-mailman (input) for mailman id 1540848;
 Fri, 18 Dec 2026 20:32:34 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeed0-0000Xn-L3
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 20:32:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeed0-00B8ca-1i
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 21:32:34 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b259861-e002-0a2a0a5209dd-0a2a4509c4b8-0
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 21:32:33 +0100
Received: from [40.107.201.67]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b259860-be1a-0a2a45090019-286bc9436a5a-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 21:32:33 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by SA1PR12MB6726.namprd12.prod.outlook.com
 (2603:10b6:806:255::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 20:32:30 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 20:32:30 +0000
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
 b=DjOE5vewd9ktKVOPVe0ABW8vEdgn3ixaOcCZTybc3xL0HilVUKudTEOZTqEp34iy0yf8Jb+JmKNu+G5fnEX7eLA5fEnlHoB48xcor0Ta5tR9XOCddocsKF5sDIz+r04fBea8zK1FebrXjjSR/vVi8gzxThiknBeYRbyKxWBschZVjSTMnJqSOcQmfsQwJ2wOMtK/AjvX+POz6O0CF9HQ+RBtLWVfcRmJxdnHVLCnhPJJJHQatmJw0xq4HuhiCk+nzgzlUOzfpsnfvguOPx/gQr+ZHSVgeN8H4JuP8MEsq2JKZulNyLzc9hT1ufOztW2RK4IEW9MkvD3c5vxdqyJWaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vaWrRjaVGyhSGho3y59api/xlhHASaaAnG582TVJe9M=;
 b=E1uaQMKPG6PH8MuEl2VcPqD5+4kX93AP56Gb0t0DesFV54A8q3BtHUFOd/NTWb4jt1KxtiP90oXoqM2BZAVWnKtZWqI0wT18wj3xUSVgZhjMwTFD36Gfio0c05kKZTu7orbVOAhXj7tCiTPkaAjnzdKzvcQFEXm+isS3SEt5q1otsuvICnv0an+AT1dtuQ7MCir1wwOLuo/R67O55vzB3jOiAQdAnK3PdChD17oI9aUg+6a02Xm0+njDbUuRzjPHJ//GAEJ1aeYnUDwFnSnpEhTy+/nKLyL3CmGwCalSjBpxbXto99+ffayuflI7eOMKaRyDfrIjpBIt+JqlF63TyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vaWrRjaVGyhSGho3y59api/xlhHASaaAnG582TVJe9M=;
 b=uRwz46fJx9ZhMBYR/3gC+5/Wt5WjCzqviZbHaqmpF6r02LiGLEAOuN5+n777sqWmbi8Z8QIJefQSX9WNLAI/Qvl4EhECFAkJakhj83Fxkz/IGtVePqhrV3yHLdKZgO7gKUh4MAL/fEjam90UyaAY6iaBcilc2YTlwXyyJdx2li0=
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
Subject: [PATCH v3 3/3] xen/rcu: remove rcu_quiesce_{disable,enable}()
Date: Fri, 18 Dec 2026 21:31:22 +0100
Message-ID: <aef7619f171cd6f8bc65c33378dfc28b6e8b7a6c.1797620984.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797620983.git.roger.pau@amd.com>
References: <cover.1797620983.git.roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MAD0EPF000008EE.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::31b) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|SA1PR12MB6726:EE_
X-MS-Office365-Filtering-Correlation-Id: 7cb3e6a6-60f3-45f9-c9d1-08df5d4609bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	qcCE/bdSwCd/qiF9FDwQNcrOOhMIzES57FtijDMgym7DHrZW+SSnhWpzXbVKbui3ly50EgN8RRbyFbEEO1hEc4VQFCj/z0ZkaycJK3ShlFipcUhW1vMkWkCtHFnKepflKDEysfAq88mQj1DTQJfWlwOiclGhP7OFuJUsImfvcuDNJKvZNOUsC5NQL6j8JKzctHvqh5A70qLQ4OYeszgg1QUheL3d9r7e3MOnlr27Nei10NHtT9fcLNiP90eUPoSDxh+MOqMb46K3nfnnP+QHrnAEueBjJrqJtSdqA5MPVEf9LNivVoQTHUTQA9dlFlqhI5OD8AjL0Gzh6EA2q2DqK6FtfJG+YA9aqH45+DU9eFgkJ1x6gHfOiWMoMC4NbvxLqxzMoNSdlh+6sMqVA7FXMqt2apomJW/fviDbdK+kgQO/gcVFE8ZWxDEGaD5ImbRaZZO2k2PVW2cub9nSLfdc6oEiRN6kz9GWd5OlbEczPKQONMqtsf2SoHhpOIKHQJnHp958JBocMg2HE/n9mtCmqyH48mmlu0cI6h8LrZzZ1Qvk7gtoeC+3J7gDVqLJ7M+5aFmKJ9MN814cgxvpa7i4EDkqjpGmSAaPjTclHeMAzYTnrCOBZkdAzQoeEZEc7rYXMtNrFPtK4mDTcRTsIBQsepQYK5648olaT1eacuAFDsc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eFpjWmlMMDZldkY3eVJBdzlEVWNya0RyZGwvN2IxNXJHdnJoNm5zMmV3YlZP?=
 =?utf-8?B?YkU5aVozK0liUUZTcjBpWmZpaFQzSE5STEhrbDNTNUxuUDBUR0MrazNBK09N?=
 =?utf-8?B?ZUwraXpad1hudW5ZMW9tRlZNVEswZW83OWpzNnJKRnJsVDM2K09PTmljTklr?=
 =?utf-8?B?ZmdWWktidFA5L24rTlhuT3p4c0pnQSsxdGhZdzVpMmNOa1Vud2I1MDBpS3hN?=
 =?utf-8?B?dm9mUHJFVnR4WlAzbXJJUklVWk5QSnVlblNvZjBzK0h3YjhIT25DYXBSRUlj?=
 =?utf-8?B?RUdZdDl3Z0t5UFVsTVpkWE55dEYvR2MxZG5VdEc3NFhNMzJYcThweFhOSk9J?=
 =?utf-8?B?Z2FSQ05ob0M4SVRrT0djU2pIVXlVTkxWaFF1M1NNZWJUWjk0N3RZaTdpYWEy?=
 =?utf-8?B?VGlYY1luZ1gzRE4zcHIzZjZGTm4vR0xGVFJObDczUW9DR3krWmtRTGRhWXdR?=
 =?utf-8?B?L3VwbjNkZk51NmJSTThTT0hkMVFGYjdRRjVsL2VYaG1hT3NrNjFvNHF2REEz?=
 =?utf-8?B?S09CUFNJYlNVNTYwZUZJN053UHd6eHk1bnNrMTBkbE9va1l4eUJQcDk2MjUy?=
 =?utf-8?B?ejlxZWFFV0hyZm5uakdZT09oRXltN3lSM3RUQ1FhM0FXREVIWnZFUFJCUUdS?=
 =?utf-8?B?eDJDc1dyMzR4VDFHT0laYjVsUDBuS3VPY0pkZFVnbExkcGRIc3pncHkxdFIr?=
 =?utf-8?B?SThteG5WV1BwOE5nRy9ScnVsUXFvRDZrRk1uT0k0czlZU1puQ3ZseU51Rm5P?=
 =?utf-8?B?aEFQYVhMR21oNWw4UDBJdmoyOURHV3hJRzdXMWExUmdrQW5ENGNYbEdJTEdX?=
 =?utf-8?B?TTgvYVFaNHNxNHBGaDdqaVJFbGkvZDQzaHRiUC9YOGtWREltaHdyQ0hnL1Jz?=
 =?utf-8?B?QWZXRU51NDJiNFpvR0VOd1JwdWhRWFlIRkV6OGlHblpxdm40U0NUZ2FscU43?=
 =?utf-8?B?YWUvejdMRjJFNUk5TnFxcDRwc005Z3dVRjVJTG9pNEEyK0JNWTFJWW41SGYx?=
 =?utf-8?B?eG5HMVBKZzdIWGFSMy9wMmpJYXZldDY2K3FXSzVTSkw2SFl4OUlmRjY1dHNo?=
 =?utf-8?B?elRaK1pjRVhLd25QUEVlcHloYlhYN2F6a1ZTdEprUUJIbE9MMG1XNVpDUXg4?=
 =?utf-8?B?Vmh2QmRXcytKanpLYWJXNDFuWWU3c2J4Y1Z4emcxaWlNY1FacnBQMWFmSEZX?=
 =?utf-8?B?eTI3aGIxOFVKT3pmUVMzN3lsNmlzSURhQ2NpTmZuMzd1Qkd2U3FMdnU5TmRj?=
 =?utf-8?B?cmNXWVRiZVBmWWVLR1hDU28yMlJEMm1ZT2tnVXNjdlQxOFMwdXpYU1hUWDI3?=
 =?utf-8?B?MUI5d1dvbDRwTGtNOGJKZXdSaFkwMWhPd1FKcS9VdWRiallXRmx2VjdIYkMw?=
 =?utf-8?B?NkhpdUJxMitJc0NnajFPcFk0cnNmb2dITUtUY0lMd3MzUVlwRVRhSVY1MDBP?=
 =?utf-8?B?NTRUNXAwRWVzWWYvOG1Ha09McitxZnJ5eFp2L1pnOUZxaHVXV3ZibWt4M0xq?=
 =?utf-8?B?Z3JOdjNDc2NEcjE3cFZoWU5Nd1h3ZWV6Q1Q0aStiNWxtenl4RFNIQW40R2dq?=
 =?utf-8?B?bkpOd1pvYURpaTJuSjdNZ2x1YThtSWw3K1kvWnZGUlRkbUlUN0NUdTh5QjBU?=
 =?utf-8?B?UnNvOCtWc0xpV3FrN0trMTdPT1ErN1JFZjlWa01QdWZ2eFlZZEdTT3FvQ2tE?=
 =?utf-8?B?OWJ5dDFQZ29Db05QNmdJNUpxTHFNRXg2VlhJcjRqQ2ZRNWd5d3ZJRTh4aC9R?=
 =?utf-8?B?YmtPd2lNV3k1c3JvZHNEZGNqL1F4ZnNmWDBWcENLeU1OZjRweEU5V0ZPam53?=
 =?utf-8?B?T1hncGQ0d2lROURJcTlUdWd2dU1qMjdsMGxPYit6WkpyRGJzbjJUb3g1RnQr?=
 =?utf-8?B?ak9WRitieStGYkF1RmJkTDFUQlNuSDJvRFlDTVpIbzRmUUxvYUZRYkxkQTRS?=
 =?utf-8?B?YkhKUUJMRm1SNXRwZTc4dy90YUJIYzlSVytOeDlUVG90b1pMWUlqOUU0S1ha?=
 =?utf-8?B?eDlzL0pRWm9xOVc1UVZjSDM2SEdHTlgyTE5TT1dWMTlXdTFaQnJFdWxJZXlr?=
 =?utf-8?B?eDRzY3pFY010ZGN1Vm8wZGdhbFNNbW1NNGVFd0VFWDlLZzlvMGxvZzVBYUJN?=
 =?utf-8?B?aWZpZkZ1NkFUWStQVmVORnlFWE1vMzMvTS9tSXh0Y0dDekM1V1RodzM2V2VN?=
 =?utf-8?B?U0p5K0U0RjQ4Vzc0aC95S0liNXRqR3E2bnl0V2NiQ0twbUhQcXcvV3lEbmZF?=
 =?utf-8?B?L0FMWUZCZWVwNnpvVU40d2YzY0w3d3Zucy9KaW5FNnB0YWZNdlRHL1NjRjBS?=
 =?utf-8?Q?KhE4UPzU09w+daKRoH?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cb3e6a6-60f3-45f9-c9d1-08df5d4609bb
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:32:30.3725
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: StBoc6imgtquIlnpNZb5dU33qaNi6gTWJE9lbQQ4GaTqk0EIwiixrAOZNoC7Qctm1yTmCPsBckoM7/Yedgb6+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6726
X-purgate-ID: tlsNG-bad1c0/1797625953-FC411034-DDCF0D49/0/0
X-purgate-type: clean
X-purgate-size: 2949
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fold the code into its callers, having them as separate function just makes
the code harder to read.  Rename rcu_quiesce_allowed() as the RCU
implementation no longer has the concept of quiesce periods.

No functional change intended.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
Changes since v1:
 - New in this version.

 xen/common/softirq.c       |  4 ++--
 xen/include/xen/rcupdate.h | 32 +++++++++++---------------------
 2 files changed, 13 insertions(+), 23 deletions(-)

diff --git a/xen/common/softirq.c b/xen/common/softirq.c
index dc3aabce3330..39e1a9844afa 100644
--- a/xen/common/softirq.c
+++ b/xen/common/softirq.c
@@ -31,7 +31,7 @@ static void __do_softirq(unsigned long ignore_mask)
     unsigned long pending;
     bool rcu_allowed = !(ignore_mask & (1UL << RCU_SOFTIRQ));
 
-    ASSERT(!rcu_allowed || rcu_quiesce_allowed());
+    ASSERT(!rcu_allowed || rcu_processing_allowed());
 
     for ( ; ; )
     {
@@ -61,7 +61,7 @@ void process_pending_softirqs(void)
                                 (1UL << SCHED_SLAVE_SOFTIRQ);
 
     /* Block RCU processing in case of rcu_read_lock() held. */
-    if ( !rcu_quiesce_allowed() )
+    if ( !rcu_processing_allowed() )
         ignore_mask |= 1UL << RCU_SOFTIRQ;
 
     ASSERT(!in_irq() && local_irq_is_enabled());
diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
index db031927dae4..f058483cdce5 100644
--- a/xen/include/xen/rcupdate.h
+++ b/xen/include/xen/rcupdate.h
@@ -46,24 +46,7 @@ DECLARE_PER_CPU(unsigned int, rcu_lock_epoch);
 
 extern unsigned int rcu_epoch;
 
-static inline void rcu_quiesce_disable(void)
-{
-    unsigned int cpu = smp_processor_id();
-
-    preempt_disable();
-    if ( !ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu))++ )
-        ACCESS_ONCE(per_cpu(rcu_lock_epoch, cpu)) = ACCESS_ONCE(rcu_epoch);
-    smp_mb();
-}
-
-static inline void rcu_quiesce_enable(void)
-{
-    smp_mb();
-    ACCESS_ONCE(this_cpu(rcu_lock_cnt))--;
-    preempt_enable();
-}
-
-static inline bool rcu_quiesce_allowed(void)
+static inline bool rcu_processing_allowed(void)
 {
     return !this_cpu(rcu_lock_cnt);
 }
@@ -129,7 +112,12 @@ typedef struct _rcu_read_lock rcu_read_lock_t;
  */
 static inline void rcu_read_lock(rcu_read_lock_t *lock)
 {
-    rcu_quiesce_disable();
+    unsigned int cpu = smp_processor_id();
+
+    preempt_disable();
+    if ( !ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu))++ )
+        ACCESS_ONCE(per_cpu(rcu_lock_epoch, cpu)) = ACCESS_ONCE(rcu_epoch);
+    smp_mb();
 }
 
 /**
@@ -139,8 +127,10 @@ static inline void rcu_read_lock(rcu_read_lock_t *lock)
  */
 static inline void rcu_read_unlock(rcu_read_lock_t *lock)
 {
-    ASSERT(!rcu_quiesce_allowed());
-    rcu_quiesce_enable();
+    ASSERT(!rcu_processing_allowed());
+    smp_mb();
+    ACCESS_ONCE(this_cpu(rcu_lock_cnt))--;
+    preempt_enable();
 }
 
 /*
-- 
2.47.3


