Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40A960A2605
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qnrMKuMz
Received: from list by lists.xenproject.org with outflank-mailman.1544135.1719510 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdYX-0005mJ-Ez; Mon, 21 Dec 2026 13:36:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544135.1719510; Mon, 21 Dec 2026 13:36:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdYX-0005lo-5Z; Mon, 21 Dec 2026 13:36:01 +0000
Received: by outflank-mailman (input) for mailman id 1544135;
 Mon, 21 Dec 2026 13:35:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfdYV-0005T2-Gi
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 13:35:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfdYU-0097CQ-TU
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 14:35:58 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b292b23-bab6-0a2a0a5309dd-0a2a4501858c-30
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:35:58 +0100
Received: from [40.93.195.22]
 (helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b292b3a-5bcc-0a2a45010019-285dc316e99f-6
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:35:58 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by DS7PR12MB6096.namprd12.prod.outlook.com
 (2603:10b6:8:9b::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 13:35:55 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:35:55 +0000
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
 b=jaP2Pcd1OBb7lkvVyzgjrnQCeCCmSQpdwHGPeQInLGY+9I5EQZyW9yLWBGGH2DvjJigYzo/1tnGMKi/iyve/4KDXD1kRvHKQksSnV8pOpADKab+042tnuicdficFMaAHhOoXo3iDT7LwGOCM1z2dvbLEDeTwcnDssu+yqCjdBRkOJO1swA1ONHMjwgpXkQOLXWV3wkUP0KhZ2KTZI+DAI6VqVYe9cjIYHQF5ZWwaUjmLa8vDkeIyDUQS/tWb47mo4ktib7fLKyRu8Ha+P/zYY9vEFlX7gwWa/Cefl9Urpi6Vt8HLkSWszZpMx9ezOpKRwMTij60uXMjD97MNL4uPTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d9fB/ehBUji1S0I9zcgAOz4OXjqHYPgSOLzkQk3hIsI=;
 b=BjSgsvuPhegTZScBHPOxQPN8ZSh7vGEEZ9hNEJ6JYRFzWuxC9TuFcI4uuWe5xwH2CJN9e3T+dINvlVDIJ1wXL+Pg/8swGhOfV/xgRi013h8t6Z9/U1lRmW6Rj1+nLEit6H4S0TddAKYmQ7TtR0ByCCMrCT/g7IZSX/TIU7xYOivc8k2n27l2V9kWGpse7qNG8x78D0TzFMSSclJivUk6nQQGre9sQmkmRgAs+FUxRWEsA29H1zwxohHw6iD/qrMWY3tyZ3GChhMOzCNh7zg7jZp51rVeuLEJClrEjtEeMcCYcVv6B5eTIsyjWYuwY/+EINS1Vg86tRkRGle0GJjWQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d9fB/ehBUji1S0I9zcgAOz4OXjqHYPgSOLzkQk3hIsI=;
 b=qnrMKuMz/ByC3Kw0fPumvqlvW7/OCj6Pi/aA1P/F7M4oq1jXRzDoQWN5LGnBPZbDRzZOHwvV4zG7YfwyrY2Cyk0UG4cRw6D8XotGqzS+BNo7ON+gI7IIukSZTZUtqNZo3oBEFcFHbQxlE3fTfPzEVYoLMYjjsOEifhFl11a0HOc=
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
Subject: [PATCH v4 4/4] xen/rcu: remove references to grace periods
Date: Mon, 21 Dec 2026 14:34:40 +0100
Message-ID: <4e8cae85986614010509dce74cff38262262a3cc.1797859711.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797859711.git.roger.pau@amd.com>
References: <cover.1797859711.git.roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0047.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::19) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|DS7PR12MB6096:EE_
X-MS-Office365-Filtering-Correlation-Id: a74131f0-935f-47e1-3976-08df5f6756ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NM4Bcj4YB9EZodFjOtqZz/EG+ZxE0cwTpaNZm536YSXA+0Mf05XOXZ9Ue8AvVdFih7gRROJH08a9IG3jB3qPh/Z6wVo/wUamHy66o3BrlTrco6nPCKVe8w2YZ2TN20gIR4bppp2NQZkGfAXwe2o2UFD1DBb1EcT1RQvMKWSGg9CheiMKGrtVlYDQBtYnLwZwWIx+rr5hrI6lB3lzyyUgs7DgOaiARITd6KUoYjIgJw8mcLzYC8Q+sOu/dLG3ff0N4NodHvpiBUKfC3OOkWhUdqfAgFLaZ1+ql6oBhcysRK+z/gpOFFzss4RIROeROaDShoJdDIbW1QSioZ2oKMLekamJR8Ih22KWtmsQqIbl6tRvmxFIwefZJUwKwwMXnLaENPDdDVTQCoBbLMVtwV/Nk1K7uHLi//4kfj67Jyq9qIyeMEtVNiNyrXPmn6/j/Vz1sumhecbcYvMMZ4W1nJLU6wVs8e4ve8tfB2rmt2Ra7b7hOJ0/M4yV+ckB11MWuhveEyqwQLU+o0wg0ZtD6pt6SHSQYFa3ntY6G5BN333C2smhGxyHVew2ukQhRpVxTPsJ/JicyC2p6vcm4szdKrGe6Q1nk9j32W1Sdxy51JShr1Qa0tHjCMmSuXNTUjS3E7keECmqmspXXuzt7Rtxka0ilzpHpvRaUJQ+ksxwtZhzAyE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dDlLREl5NUhCM3ZUS1VPSGVUNEFuUXdIVzdpRTRjU3BwSUZOUjl3c2t2cm9i?=
 =?utf-8?B?eGx4MzNRMUlSNjRvK2R0NFNXaUZnK1hmQkh4UlZ3L1JNZDVwek5nZ1pzN2Rm?=
 =?utf-8?B?V2dmQ1Ftb1BER0I5VkF2K0llWUhLYW4zc21VMldmMldsZnFOK052NFRJdWMw?=
 =?utf-8?B?aU9hN3RJOWh2YnpucjZRR2pTQndEeTdRMjdTWlJrcXlWeHNEWU1ha2I1ZXd6?=
 =?utf-8?B?TGh6MktQdUxNRmJyT0lKdkp0WmpQajcvckdqSzJ4NXB0VWUvZllFdFp3VGQy?=
 =?utf-8?B?WFZpNHBibnlsMzBqSDlqdS81M2pvK3A3ajBZaW5jV1p4VDdvejBqYTR5UlZU?=
 =?utf-8?B?cEQzQTR6VEQxRUw5YzNINlBNZndNb25lbDVNYU1nRWpJQmY0N25YMVN3MEU2?=
 =?utf-8?B?SDIrdDZOSGd4dTJCc2hkWXJOMkpaR2J4djNSdFJCRmp2TzYvSnBpeVpERnI2?=
 =?utf-8?B?aEpqMnlrZHZxK0NMT3UvZ0ZtRjMyVDBDV3IzQmxUajJ0a1QwYklOL3U3QjV0?=
 =?utf-8?B?dHV3YjBTTlVIQzFlcHo2dlA2bjJCMHBhSURXRzBrdzhqM0FmQnVYYU1RdEtB?=
 =?utf-8?B?elNNbGNIMkdpSlhlcWUxRXRPOGtyRWtnQWc4bmhsRlBpTldpMHAyU3ByVHRj?=
 =?utf-8?B?TXJqdXAvelU3SncrT01kZnZTdGIwc2k1M1dFN3ZwSGVZTG1Bb0g1b3Y4U2Ru?=
 =?utf-8?B?dGZoNGNxOWhXQ0JkYVV2bjYySHZUL1VLTlYvbStPMjNlT0YyVTdmaEpJdUFN?=
 =?utf-8?B?NG15WWNKYnIzUzdsc1dEempVNFAyOGdXM0JBcHd5bklTWXlLTTlFMFZ5MzVT?=
 =?utf-8?B?eGJJWHJZN3ZDZmcyRWF5dEYzNE41ZmNyVUUxWUExWTRqZjc4Z29BUDV0U3ZH?=
 =?utf-8?B?UzV2ZnF3d1BkK2tJKys3QURUaTVEQS9QZm9aeGRPVElKSUxKRUdqT0lkeVgr?=
 =?utf-8?B?WEg1S2laZkdVZVhvb0ZmZXFKYk1pcUVWZms1bEFmQ3hyVlV0ek1YVmxIWHpx?=
 =?utf-8?B?TFA4NFdQb05naXZVQ1J2S0lEdGxSbnpXZWx2MjBpSEtBTUNKaE12M1RtZXRJ?=
 =?utf-8?B?RnV6RHpFdGtuazBtR1lRK3p4SFFrakNRdllHNnZBeEs5anpBam9iVmRGTExH?=
 =?utf-8?B?dFNrUTFIZXExZXpwOFptTDhLYzdmdWlneWRCUlNsckpPZ016aTF5dkRpOTRC?=
 =?utf-8?B?bWtUUy9yWWtYbzhmeXRUR3dYV2NYTFo3T3RjYUFqc2J2OE1MSFA5OXI2MHBO?=
 =?utf-8?B?K0FZWWtJaUZLLzFKcXNxYVpmdS9jVmtxTHVrYm44YndDZHJLVVk5THhMeVdV?=
 =?utf-8?B?cEpOMjNOZHp6VHE4WkZJclNGaXJ2Nmk2Z3k1TmNWMU9wYVBieG5xZGsrWnNX?=
 =?utf-8?B?MEVhWHQ2UEhnMDZiZE4xZGhKN3l6c2hrTXZ3R3Z1RmZrc0hsUms2SXBRVTRx?=
 =?utf-8?B?NFY0NkNqWldGYzRKYzF6S2F5UWFsb1NtTFlWV2VRaXJVL0xEOFNGQ0pRaWtR?=
 =?utf-8?B?azRHU3FFZVVwZk5EckVSYU1iLzRRbCtENUdRVkpwWE56ZFZtTHpyc090dEpu?=
 =?utf-8?B?Qk9lL3YyQU1xb0RzWXU0VUFTMkFiOVlhbTJZaVdPK091eERBZVNVT0V1SG5O?=
 =?utf-8?B?N0QreTdGTmFSTkJYQUZrM2lsWlJXeG5NaGxvUTdQTVovSG03Yk9sL25VVzRI?=
 =?utf-8?B?MmFEQXlmY3N2THBPSzVKYmlrRFczeFFSOEhTczkrYnl1Y2VCOW4xQUNsc2xG?=
 =?utf-8?B?UncwWDRYNUFDSC9WMHNTSmJzcXhwaHF4UVpjVmFYWE9FUmhYaFZCcno0VkND?=
 =?utf-8?B?T2I0ZGxUNkJKSTZ0Y2c1MitQQTFwOG9iRmxtd2VyTE1RRTFJMDJ2dlpHSmI1?=
 =?utf-8?B?NGlLYlpNbTdMS0twb1Q3WDQ0d0x0TGFGUmRyaFJMUlJyWExGV0dnL1ZqTzFw?=
 =?utf-8?B?dVNVaHVjb3JiaHpicXpxSGdvVVhIRzhQbXZ5N1llSHZvVjdlcFhBelNwYUJO?=
 =?utf-8?B?aUlENTBWRm0rSmU5U1FES2FPcjI5aWVmSXBlendwTjdyejhkUER2TDRaL2ow?=
 =?utf-8?B?Y1QzYmhRRXg2TFpJUkFEa1V4OTZkYnFBKy9jRXRzM0VmdWZtUkZ1SDBYMGtD?=
 =?utf-8?B?Z3ZmckNGaTV4dlV0Y0JyUFFrWVhmMDFHZlZVRDF2cDJGMzdjMkNPRzE3SXRD?=
 =?utf-8?B?bkFMMWJieElQMzlZMTdhMkg4THhReHNlOGFjT0V0Ri90OTVoWEZIL3lQZk55?=
 =?utf-8?B?OExrdlUvN1ZmWjFSM0Z3R2s3NnNLR05QQzhFbVE4M29KSzh5dVVwNE9nSFdU?=
 =?utf-8?Q?pFuXB5pn/1EIqvUlng?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a74131f0-935f-47e1-3976-08df5f6756ad
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:35:55.1187
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i/WIO/nCAtAVieq8UUVen483dLZNNDdX8koA2eaitNctekmYznWL69UPL66IFTX6ZteJxaYYz3wIN+iknh3Pqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6096
X-purgate-ID: tlsNG-d62444/1797860158-BD6EE5FD-41C67B99/0/0
X-purgate-type: clean
X-purgate-size: 2672
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RCU implementation no longer has grace periods.  A callback is
executed once no CPU is inside an RCU critical section entered before the
callback was queued.

Adjust the comments and the documentation of the rcu-idle-timer-period-ms
option, which still mention grace periods.

No functional change.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
Changes since v3:
 - New in this version.

 docs/misc/xen-command-line.pandoc | 5 ++---
 xen/common/rcupdate.c             | 4 ++--
 xen/include/xen/rcupdate.h        | 2 +-
 3 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/docs/misc/xen-command-line.pandoc b/docs/misc/xen-command-line.pandoc
index f14a989fe839..f4b3f99b64f6 100644
--- a/docs/misc/xen-command-line.pandoc
+++ b/docs/misc/xen-command-line.pandoc
@@ -2259,9 +2259,8 @@ constructed into a plain unprivileged PV domain.
 > Default: `10`
 
 How frequently a CPU which has gone idle, but with pending RCU callbacks,
-should be woken up to check if the grace period has completed, and the
-callbacks are safe to be executed. Expressed in milliseconds; maximum is
-100, and it can't be 0.
+should be woken up to check if the callbacks are safe to be executed.
+Expressed in milliseconds; maximum is 100, and it can't be 0.
 
 ### reboot (x86)
 > `= t[riple] | k[bd] | a[cpi] | p[ci] | P[ower] | e[fi] | n[o] [, [w]arm | [c]old]`
diff --git a/xen/common/rcupdate.c b/xen/common/rcupdate.c
index 2935054038ca..5f2292d96b22 100644
--- a/xen/common/rcupdate.c
+++ b/xen/common/rcupdate.c
@@ -201,9 +201,9 @@ void rcu_barrier(void)
 }
 
 /**
- * call_rcu - Queue an RCU callback for invocation after a grace period.
+ * call_rcu - Queue an RCU callback for deferred invocation.
  * @head: structure to be used for queueing the RCU updates.
- * @func: actual update function to be invoked after the grace period
+ * @func: actual update function to be invoked once no reader is left
  *
  * The update function will be invoked after all currently executing RCU
  * read-side critical sections have completed.  RCU read-side critical
diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
index e1512f74bf2c..2e5bd1bc7713 100644
--- a/xen/include/xen/rcupdate.h
+++ b/xen/include/xen/rcupdate.h
@@ -53,7 +53,7 @@ static inline bool rcu_processing_allowed(void)
 /**
  * struct rcu_head - callback structure for use with RCU
  * @list: list anchor.
- * @func: actual update function to call after the grace period.
+ * @func: actual update function to call once no reader is left.
  * @epoch: epoch when the callback was added.
  */
 struct rcu_head {
-- 
2.47.3


