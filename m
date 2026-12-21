Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B73D60A2625
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xf1yUr+5
Received: from list by lists.xenproject.org with outflank-mailman.1544133.1719496 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdYV-0005TC-IF; Mon, 21 Dec 2026 13:35:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544133.1719496; Mon, 21 Dec 2026 13:35:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdYV-0005T5-Eb; Mon, 21 Dec 2026 13:35:59 +0000
Received: by outflank-mailman (input) for mailman id 1544133;
 Mon, 21 Dec 2026 13:35:58 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfdYT-0005FT-Pz
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 13:35:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfdYT-0097CQ-6M
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 14:35:57 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b292b23-bab6-0a2a0a5309dd-0a2a4501858c-26
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:35:56 +0100
Received: from [40.93.195.22]
 (helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b292b3a-5bcc-0a2a45010019-285dc316e99f-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:35:56 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by DS7PR12MB6096.namprd12.prod.outlook.com
 (2603:10b6:8:9b::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 13:35:49 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:35:49 +0000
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
 b=lVDZwEnuYrF3W8KCaMKmChYMBqLxUB8mzxjRtU2l+uhhDy3bqaERsvPD8wjFmveAmWztYEkkGyITJT5lrEfhc9PNKzZedCXtvjoFXeUtzGp5bTiFtnSQmUKOO06zYv1xTDvFTm6A7XNJl3P/g284Ijl7SYZFX3iM7sG6Y1CcmNCrHR+t4JwHgzvZadyqMRiSbl+4/Ow7ZHXYJkUSrDeZy/7I5RRy798kb8aNqxjVOAummbSLTwb/FjBnOai9GvdS1PFgF9JTn8TVL09B7h0i5sbPRLgEowV6Er4n7/TaCubB+pcNmzV/9hs/GBm14WgogYv03Mc29Yo3Nt1aUtyGgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KwQscE6fcWkzOUOKAC4RpMJR7GH/yBYZX73y5/ABl20=;
 b=I5+8P0YT7c6YIW1jhQmUE1QzrSizxteV3nf026fjCN7cOTmyWZmTOw6z4z4SIuMI2AlX1fv4dw5hjS6VHkEShO7Ovjn9EUaJr3hfPMTtssScmRabhQn3JEBgKNvZ7BF08luH7eTBxxbB3FjLjT6r7rl2Mbd3mPYlBGRyNEWYUOMvCo8vrc+u54Ca/9c7HE2CAll/3KPKu9Nj7+P6y7YcyQdl/bAJdGw/eCu/NeTuOenjQKcMD4eMhJ/MkRQ5ERcCi48pdiL10nduSNT2O9Fq0Nr+wq5degPn/XkgWFjBaP9os+LKx2pcjfZ36Z+ZOzx0fr0eopwf5j4WSwT6he650Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KwQscE6fcWkzOUOKAC4RpMJR7GH/yBYZX73y5/ABl20=;
 b=xf1yUr+58jCPLP3mVi2SY5Ei1xzHM14cgbvNbm6P/gERxmSBlTfMrXKDQLid0IpCvh7WMA35+LhqglnLf934oIAVkQ58m6heRZVdfZWGIgCvnFKpv7OUrgveL4y1022y8BZoEukOXLuZHse3OsybD3bR7c/bP5TLdvA65gptFxI=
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
Subject: [PATCH v4 2/4] xen/rcu: simplify RCU implementation
Date: Mon, 21 Dec 2026 14:34:38 +0100
Message-ID: <2c0f4a036d1afed151074d81b44d372135775543.1797859711.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797859711.git.roger.pau@amd.com>
References: <cover.1797859711.git.roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0187.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::20) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|DS7PR12MB6096:EE_
X-MS-Office365-Filtering-Correlation-Id: c4e459c1-3325-4597-099d-08df5f675319
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261102130727099003|261026130827099003|261028144727099003|261026140227099003|261021123027099003|261022115727099003|261021121427099003|261009223027099003|261021133027099003|261021135927099003|261021130227099003|261022105027099003|261022075727099003|261022113327099003|261026135527099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GitZOzOUNdc3F3A/tWeFnpwSMxE7lVDKfXzh24y4b0C3YkrMvqHK9Qc6Ryvs81IaRXswyzLh/tcVRpuUk3ukRNUGCarP0T2LJrpcUGyjzlNj/LRPlVr16fU3o9K/7JjL2Rk3puGPEgA4jNlxy70JcNWQL4fpxuIDRQSA14mIOZ2j6zTw/El8rEBqXB2u3MeT+d4pnQG4eF2Voe1zCxPacus8cmgq2A2kO3Wkt7lvIFQ6MBbZM5vACXTwzX7q4zu9f2BEF5T+ehNPZZqdLL4YzdWY+HcYdec8yE1ILTnSn12dAidn1PEiXix6pN7E5XewoHPBNiJoSKtH0arDZvgBf6hZWAuftQSRMINaGTVjvdONZ3XLnwRc431dH+EkoKYCREhLyYjZlRWjb3pycosL7wixX4Td1OmV6sC/C2jss8o1/LQslk3ign+nJ/StCUJUyR/U4E6hn35VBWLjwkYk3VkmqI0hdi9Vu4Sk8eSZIrQ8eyzJWQd1dIKxxi3s4147R8tVw7mM+UCy4hANgcqpSQyoWiuX9szzoHcWcplJmLDUH6C2zRLzvpz0314xxVqL+gjl6wLSlDL3UIrZvdKv09VuJfh0LQ8c9h0TK04OHNbTNiJWh/OO/UfnWOdTKyV7YrSdhyzfu/uBEESZE8L0955+g793QPNgIQRU3WXCmFo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261102130727099003)(261026130827099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022115727099003)(261021121427099003)(261009223027099003)(261021133027099003)(261021135927099003)(261021130227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026135527099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SVpHT2U2VXFtNDIrc0hDeUU5eG8xSE92VWdHeW1lVTlnZ2tSQ3kvYUp5NjVl?=
 =?utf-8?B?VklteHJSUmxzSnRaK1FnNnBsTjlObExVUmY3YUI1aUozZHZwWTlPQ3gyUk9V?=
 =?utf-8?B?cHBrcE40MFcyUHFWTS9peFJlMHBwb202b1ZsLzA4NitFemFYcnhRRWMwTysy?=
 =?utf-8?B?T2ZTRC9CdWd0VjliemZEbXpOWlVScExNcHpHN3RJRExvN1l2b1h5TThyZVFC?=
 =?utf-8?B?Mk4xUTFzeGNQVjlYeUhoa3pkS1RuL1hSL1psNlBhcFpHbFVxVFMyWFVzeU8w?=
 =?utf-8?B?OVZETkhBYWtNQi95SzRGQlZodzRSWUVpNUptUCtub2VLbkNKL2ZiOW1zTnZz?=
 =?utf-8?B?MjAwRWtPbmszZmtnUTR6dElvK2JtQkF3dENJdllmNGVadUxxNHhuTEdIcnhB?=
 =?utf-8?B?Ty82V3o1ZDVtbU5Qdk9GMldFRHpSWWhZQ0M2ZWxtVlhVSjdyNFpFKzdwRGox?=
 =?utf-8?B?eGQ2YStmT0FHN2J4SytTM004YWVscEJkTGFySG5Ec1h4dWpMNmlLVXd5c01S?=
 =?utf-8?B?UkRmUVJpQkxvS0NRNXEwRS9oMlZXMHl2NENJTkhUaitJUVRBUWtsdEpBVFhR?=
 =?utf-8?B?ZDFHZDhmK2VnbGVpbmMrR3I2RkZCYk1MRFhIR2taemFWNzZEQkVnVU9pVVJB?=
 =?utf-8?B?aWlJVVo1QUtlUStNS3JtVGZNaWdUcVN6QWtyZXhyUDFzVG1qMkdmY0hBemY3?=
 =?utf-8?B?VzN1YkZSU1FaRHZtWS81Uko4bGpzYjh3QklOMHJBeFFSZTFyTW80bGRCaCt6?=
 =?utf-8?B?WTlpTkw1UTRack9hZ2FDcjNYdUZhYnhNWm9TZGxFT3lsRVEycXM0TjRtOFYz?=
 =?utf-8?B?ZW9SbGhiS2NUUTlPZ202ZC9BNVdBVWxFdHNkTm5xNkw3dGNYSjhhbW5sQzVP?=
 =?utf-8?B?dndzQUcvTVlQcmhjdkpEOXI2SlBLMm9LNk1PbGZMWnB1Y0xRdldKZGdyMnFh?=
 =?utf-8?B?bFBxekZ0TG9sZXNxdjlNV1ZJOGZ5S3R3ampJRkNBd1RJaGdNK1VtTU83NlM0?=
 =?utf-8?B?L25PNzhycWVwRzJBVTVpMWl6V1ZoVEZTQjQ4SElPNTE2NjNpQzVJN0JJTDRz?=
 =?utf-8?B?M1d6Z1RzcFF5NEw0ZzVNcld4Z0VoV1N2SUUyMU9GSDFYajZMNy9IcGlybDlP?=
 =?utf-8?B?QWlMSjRtU3hmWitnOG00L0JsNnY1WEEyZllNb2NGeEFndG9IU0tkNkorZTdF?=
 =?utf-8?B?VTJHZnJ0SXZQVzNUOWxTWjhURzFLdTN1OHR1azA0ejFpandwcDBHajVvUFdJ?=
 =?utf-8?B?RHR3NnMxUkxvbWMvMk1HVU03OUxTbmlwTm5reGNraWFvbmRPZWJGemZHamdy?=
 =?utf-8?B?T3d6eTVJWDhEcXFYS0Qvb2VBVkpVM3Bia3hDNmZyMlowZXdUUlZEVzliWWw4?=
 =?utf-8?B?ajBFSERLZ1RBQ3grWVphejBDeXpDTVVyLzhPaEhwV3dVRm1aVnFqcjljUlI2?=
 =?utf-8?B?aHVmL0daNnhRandoSzVQd0lQWnlIZE9BeGhNeVVLYlhMY01WaUZIT1VmaVZD?=
 =?utf-8?B?V3piZ1p2OFp1R2VIMEtHVVBDQzIwcmdoUjNYSmlHVFFZUEE5T2F3bmF6THor?=
 =?utf-8?B?RTZhV2RHWFFLOG16eFo3SUkrTDIrSzBweElPaWVGOUw4Z2FudHZCWDViYzJG?=
 =?utf-8?B?cWFUQjM0Yjd5b3BtT1QyMVFyV3ZxdTJSdk9HdDdIQVkwaVR4bDJUbFk5V0xH?=
 =?utf-8?B?WmtFeGlGdm9zZnBnbWdrdDZRR0tlaSsyNmw0ZVNOQUlZK0NHS1JZaVZ5SzBK?=
 =?utf-8?B?MmhWY21oNmUvcnZHblVpUzRLK3VTNm1oUlJsYlkxVFhTNi93VDBaaXFrdG9y?=
 =?utf-8?B?RzlqRlZYa1FjdDl1Vk9WcFRhTGdoK1NuNnV6WFdvUExRUC8xMU1UNjRTZGRS?=
 =?utf-8?B?eDVsMzFqSXF0czlRVVkwaWhVNFg0bnkrQ0pPL2hPRlpFVzc1ODduUnJGZTNj?=
 =?utf-8?B?VDZFcVUySTViWUNQZThReEc5L2hwTkpqK3k0TjZpb2pVejNFYUJoY2V2VXVl?=
 =?utf-8?B?WXgxM3JldGd5QTlTckFpMEtSZ1NHQU5MZFFxdTRPWnl2OEJUMUhKR3R0QkFE?=
 =?utf-8?B?RC94WktwMjRGQmlROXA3UmdkRTRkQis3VERWRXVCQUIrWkNYaGhCZFBYcC95?=
 =?utf-8?B?eGNpdTc0R2tvQy9wSmRWcnd2K3FXVkdSOEpGakVyNU0rdlRtbjBJMmpQRzFB?=
 =?utf-8?B?VGQ4QTJQcW00bGdJY1M0d0o4elNaTVI3anJjRU9lN0JPL1gybGkzTEFDWmU3?=
 =?utf-8?B?emgxZU5raEtyNklobDZpcFdoaE5CbkllRDRTemFSUXlvSFp3WENoRTNwTnpj?=
 =?utf-8?Q?G4Ilw25TbjdS3C8blL?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4e459c1-3325-4597-099d-08df5f675319
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:35:49.2071
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7iF+ns6/520YHl2lGXbRS8mXPSlFVavXHy4HW7Cw/Co7N49yrJSEiK+C212DsqXzykwWscekg5uNF0HdfLfRmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6096
X-purgate-ID: tlsNG-d62444/1797860156-CB74C5FD-EF691351/0/0
X-purgate-type: clean
X-purgate-size: 29680
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current implementation has two shortcomings for certain Xen usages:

 * When using the null scheduler it's possible for a CPU to never enter Xen
   context.  A CPU not entering Xen context can block other CPUs from
   executing RCU callbacks, as there will be no quiescent state observed if
   the CPU doesn't enter Xen context.

 * If a certain amount of callbacks are pending, RCU will try to force a
   quiescent state, by sending an IPI to remote CPUs.  This causes unwanted
   interference.

Keep track of the RCU epoch when a callback was added, and only execute it
once all CPUs are either outside of RCU critical regions, or any CPUs
inside of RCU critical regions have entered such past the epoch when the
callback was queued.  Knowing whether a CPU is inside a RCU critical region
is done based on the CPU rcu_lock_cnt value.

This removes the grace/quiescent period state tracking entirely: the
control block, the per-CPU quiescent bookkeeping, the batch lists and the
forced-quiescent-state IPI all go away.  As a result there's no need for an
IPI to force a quiescent state on remote CPUs, and callback progress no
longer depends on every CPU passing through Xen context.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
The maximum batch of callbacks processed is limited to 10, this is bit
arbitrary, but I think matches what the current logic attempts does.

There's a bit more pruning to do regarding the usage of grace and
quiesce in comments or functions names - I've done that as a followup
change to reduce the size of this change.
---
Changes since v3:
 - Make rcu_pending() return true while an rcu_barrier() waits for the
   CPU to execute its action.
 - Don't access the per-CPU data of offline CPUs in rcu_pending().
 - Drop the usage of ACCESS_ONCE().
 - Add a memory barrier ahead of executing the callbacks.
 - Adjust the commit message regarding IPIs.

Changes since v2:
 - Add a missing rcu_lock_cnt check in rcu_pending().
 - Scan CPUs in RCU context with interrupts disabled in
   rcu_process_callbacks().
 - Adjust rcu_idle_timer_handler() so it takes into account whether
   callbacks can run before deciding whether to grow or shrink the period.
 - Use ACCESS_ONCE() in rcu_needs_cpu().
 - Restore the check of the idle timer in rcu_needs_cpu(), so a CPU with
   blocked callbacks can halt.
 - Adjust comments about the idle timer period and the visibility of
   rcu_lock_cnt.

Changes since v1:
 - Rework rcu_pending() so it reports whether there are callback ready to
   be pruned, instead of simply reporting whether there are any callbacks
   pending.  This matches the previous implementation.
 - Force a barrier around entry/exit to each critical region, instead of
   doing so only in the first and last entry/exit respectively.  This
   makes the logic more obviously correct.

 xen/common/rcupdate.c      | 513 ++++++++++++-------------------------
 xen/include/xen/rcupdate.h |  13 +-
 2 files changed, 165 insertions(+), 361 deletions(-)

diff --git a/xen/common/rcupdate.c b/xen/common/rcupdate.c
index ebd6df756c87..2935054038ca 100644
--- a/xen/common/rcupdate.c
+++ b/xen/common/rcupdate.c
@@ -35,6 +35,7 @@
 #include <xen/cpu.h>
 #include <xen/init.h>
 #include <xen/kernel.h>
+#include <xen/list_sort.h>
 #include <xen/param.h>
 #include <xen/percpu.h>
 #include <xen/rcupdate.h>
@@ -55,74 +56,31 @@ DEFINE_PER_CPU(unsigned int, rcu_lock_epoch);
 /* Current RCU epoch, bumped every time a new callback is queued. */
 unsigned int rcu_epoch;
 
-/* Global control variables for rcupdate callback mechanism. */
-static struct rcu_ctrlblk {
-    long cur;           /* Current batch number.                      */
-    long completed;     /* Number of the last completed batch         */
-    int  next_pending;  /* Is the next batch already waiting?         */
-
-    spinlock_t  lock __cacheline_aligned;
-    cpumask_t   cpumask; /* CPUs that need to switch in order ... */
-    cpumask_t   idle_cpumask; /* ... unless they are already idle */
-    /* for current batch to proceed.        */
-} __cacheline_aligned rcu_ctrlblk = {
-    .cur = -300,
-    .completed = -300,
-    .lock = SPIN_LOCK_UNLOCKED,
-};
-
-/*
- * Per-CPU data for Read-Copy Update.
- * nxtlist - new callbacks are added here
- * curlist - current batch for which quiescent cycle started if any
- */
+/* Per-CPU data for Read-Copy Update. */
 struct rcu_data {
-    /* 1) quiescent state handling : */
-    long quiescbatch;    /* Batch # for grace period */
-    int  qs_pending;     /* core waits for quiesc state */
-
-    /* 2) batch handling */
-    long            batch;            /* Batch # for current RCU batch */
-    struct rcu_head *nxtlist;
-    struct rcu_head **nxttail;
-    long            qlen;             /* # of queued callbacks */
-    struct rcu_head *curlist;
-    struct rcu_head **curtail;
-    struct rcu_head *donelist;
-    struct rcu_head **donetail;
-    long            blimit;           /* Upper limit on a processed batch */
-    int cpu;
-    long            last_rs_qlen;     /* qlen during the last resched */
-
-    /* 3) idle CPUs handling */
+    /*
+     * List of pending callbacks, sorted by ascending epoch.  Use a threshold
+     * value to raise an RCU softirq if the queue exceeds a given length.
+     */
+    struct list_head pending;
+    unsigned int nr;
+#define RCU_QUEUE_THRESHOLD 100
+
+    /* Keep track of CPUs blocking first RCU callback execution. */
+    cpumask_t rcu_blocking;
+
+    /* Idle CPU handling */
     struct timer idle_timer;
     bool idle_timer_active;
 
-    bool            process_callbacks;
+    /* Barrier handling. */
     bool            barrier_active;
 };
 
 /*
- * If a CPU with RCU callbacks queued goes idle, when the grace period is
- * not finished yet, how can we make sure that the callbacks will eventually
- * be executed? In Linux (2.6.21, the first "tickless idle" Linux kernel),
- * the periodic timer tick would not be stopped for such CPU. Here in Xen,
- * we (may) don't even have a periodic timer tick, so we need to use a
- * special purpose timer.
- *
- * Such timer:
- * 1) is armed only when a CPU with an RCU callback(s) queued goes idle
- *    before the end of the current grace period (_not_ for any CPUs that
- *    go idle!);
- * 2) when it fires, it is only re-armed if the grace period is still
- *    running;
- * 3) it is stopped immediately, if the CPU wakes up from idle and
- *    resumes 'normal' execution.
- *
- * About how far in the future the timer should be programmed each time,
- * it's hard to tell (guess!!). Since this mimics Linux's periodic timer
- * tick, take values used there as an indication. In Linux 2.6.21, tick
- * period can be 10ms, 4ms, 3.33ms or 1ms.
+ * If a CPU with RCU callbacks queued goes idle before the callbacks can be
+ * drained use a timer to ensure the CPU is woken up to process the remaining
+ * callback queue.
  *
  * By default, we use 10ms, to enable at least some power saving on the
  * CPU that is going idle. The user can change this, via a boot time
@@ -137,21 +95,17 @@ static s_time_t __read_mostly idle_timer_period;
 /*
  * Increment and decrement values for the idle timer handler. The algorithm
  * works as follows:
- * - if the timer actually fires, and it finds out that the grace period isn't
- *   over yet, we add IDLE_TIMER_PERIOD_INCR to the timer's period;
- * - if the timer actually fires and it finds the grace period over, we
- *   subtract IDLE_TIMER_PERIOD_DECR from the timer's period.
+ * - If the timer actually fires, and it finds out the first pending callback
+ *   is still blocked by CPUs in RCU critical regions, we add
+ *   IDLE_TIMER_PERIOD_INCR to the timer's period.
+ * - If the timer actually fires and it finds the first pending callback can
+ *   be executed, we subtract IDLE_TIMER_PERIOD_DECR from the timer's period.
  */
 #define IDLE_TIMER_PERIOD_INCR    MILLISECS(10)
 #define IDLE_TIMER_PERIOD_DECR    MICROSECS(100)
 
 static DEFINE_PER_CPU(struct rcu_data, rcu_data);
 
-static int blimit = 10;
-static int qhimark = 10000;
-static int qlowmark = 100;
-static int rsinterval = 1000;
-
 /*
  * rcu_barrier() handling:
  * Two counters are used to synchronize rcu_barrier() work:
@@ -246,35 +200,12 @@ void rcu_barrier(void)
     put_cpu_maps();
 }
 
-/* Is batch a before batch b ? */
-static inline int rcu_batch_before(long a, long b)
-{
-    return (a - b) < 0;
-}
-
-static void force_quiescent_state(struct rcu_data *rdp,
-                                  struct rcu_ctrlblk *rcp)
-{
-    cpumask_t cpumask;
-    raise_softirq(RCU_SOFTIRQ);
-    if (unlikely(rdp->qlen - rdp->last_rs_qlen > rsinterval)) {
-        rdp->last_rs_qlen = rdp->qlen;
-        /*
-         * Don't send IPI to itself. With irqs disabled,
-         * rdp->cpu is the current cpu.
-         */
-        cpumask_andnot(&cpumask, &rcp->cpumask, cpumask_of(rdp->cpu));
-        cpumask_raise_softirq(&cpumask, RCU_SOFTIRQ);
-    }
-}
-
 /**
  * call_rcu - Queue an RCU callback for invocation after a grace period.
  * @head: structure to be used for queueing the RCU updates.
  * @func: actual update function to be invoked after the grace period
  *
- * The update function will be invoked some time after a full grace
- * period elapses, in other words after all currently executing RCU
+ * The update function will be invoked after all currently executing RCU
  * read-side critical sections have completed.  RCU read-side critical
  * sections are delimited by rcu_read_lock() and rcu_read_unlock(),
  * and may be nested.
@@ -283,205 +214,97 @@ void call_rcu(struct rcu_head *head,
               void (*func)(struct rcu_head *rcu))
 {
     unsigned long flags;
-    struct rcu_data *rdp;
+    struct rcu_data *rdp = &this_cpu(rcu_data);
 
     head->func = func;
-    head->next = NULL;
     local_irq_save(flags);
     head->epoch = arch_fetch_and_add(&rcu_epoch, 1);
-    rdp = &this_cpu(rcu_data);
-    *rdp->nxttail = head;
-    rdp->nxttail = &head->next;
-    if (unlikely(++rdp->qlen > qhimark)) {
-        rdp->blimit = INT_MAX;
-        force_quiescent_state(rdp, &rcu_ctrlblk);
-    }
-    local_irq_restore(flags);
-}
-
-/*
- * Invoke the completed RCU callbacks. They are expected to be in
- * a per-cpu list.
- */
-static void rcu_do_batch(struct rcu_data *rdp)
-{
-    struct rcu_head *next, *list;
-    int count = 0;
-
-    list = rdp->donelist;
-    while (list) {
-        next = rdp->donelist = list->next;
-        list->func(list);
-        list = next;
-        rdp->qlen--;
-        if (++count >= rdp->blimit)
-            break;
-    }
-    if (rdp->blimit == INT_MAX && rdp->qlen <= qlowmark)
-        rdp->blimit = blimit;
-    if (!rdp->donelist)
-        rdp->donetail = &rdp->donelist;
-    else
-    {
-        rdp->process_callbacks = true;
-        raise_softirq(RCU_SOFTIRQ);
-    }
-}
-
-/*
- * Grace period handling:
- * The grace period handling consists out of two steps:
- * - A new grace period is started.
- *   This is done by rcu_start_batch. The start is not broadcasted to
- *   all cpus, they must pick this up by comparing rcp->cur with
- *   rdp->quiescbatch. All cpus are recorded  in the
- *   rcu_ctrlblk.cpumask bitmap.
- * - All cpus must go through a quiescent state.
- *   Since the start of the grace period is not broadcasted, at least two
- *   calls to rcu_check_quiescent_state are required:
- *   The first call just notices that a new grace period is running. The
- *   following calls check if there was a quiescent state since the beginning
- *   of the grace period. If so, it updates rcu_ctrlblk.cpumask. If
- *   the bitmap is empty, then the grace period is completed.
- *   rcu_check_quiescent_state calls rcu_start_batch(0) to start the next grace
- *   period (if necessary).
- */
-/*
- * Register a new batch of callbacks, and start it up if there is currently no
- * active batch and the batch to be registered has not already occurred.
- * Caller must hold rcu_ctrlblk.lock.
- */
-static void rcu_start_batch(struct rcu_ctrlblk *rcp)
-{
-    if (rcp->next_pending &&
-        rcp->completed == rcp->cur) {
-        rcp->next_pending = 0;
+    list_add_tail(&head->list, &rdp->pending);
+    if ( ++rdp->nr > RCU_QUEUE_THRESHOLD )
         /*
-         * next_pending == 0 must be visible in
-         * __rcu_process_callbacks() before it can see new value of cur.
+         * Raise a softirq to attempt to force draining the queue, albeit
+         * there's no guarantee.
          */
-        smp_wmb();
-        rcp->cur++;
-
-       /*
-        * Make sure the increment of rcp->cur is visible so, even if a
-        * CPU that is about to go idle, is captured inside rcp->cpumask,
-        * rcu_pending() will return false, which then means cpu_quiet()
-        * will be invoked, before the CPU would actually enter idle.
-        *
-        * This barrier is paired with the one in rcu_idle_enter().
-        */
-        smp_mb();
-        cpumask_andnot(&rcp->cpumask, &cpu_online_map, &rcp->idle_cpumask);
-    }
+        raise_softirq(RCU_SOFTIRQ);
+    local_irq_restore(flags);
 }
 
-/*
- * cpu went through a quiescent state since the beginning of the grace period.
- * Clear it from the cpu mask and complete the grace period if it was the last
- * cpu. Start another grace period if someone has further entries pending
- */
-static void cpu_quiet(int cpu, struct rcu_ctrlblk *rcp)
+#define RCU_MAX_BATCH 10
+static void cf_check rcu_process_callbacks(void)
 {
-    cpumask_clear_cpu(cpu, &rcp->cpumask);
-    if (cpumask_empty(&rcp->cpumask)) {
-        /* batch completed ! */
-        rcp->completed = rcp->cur;
-        rcu_start_batch(rcp);
-    }
-}
+    static DEFINE_PER_CPU(cpumask_t, rcu_scratch);
+    cpumask_t *in_rcu = &this_cpu(rcu_scratch);
+    struct rcu_data *rdp = &this_cpu(rcu_data);
+    unsigned long flags;
+    unsigned int queued = 0, cpu;
+    LIST_HEAD(expired);
+    struct rcu_head *rcu;
 
-/*
- * Check if the cpu has gone through a quiescent state (say context
- * switch). If so and if it already hasn't done so in this RCU
- * quiescent cycle, then indicate that it has done so.
- */
-static void rcu_check_quiescent_state(struct rcu_ctrlblk *rcp,
-                                      struct rcu_data *rdp)
-{
-    if (rdp->quiescbatch != rcp->cur) {
-        /* start new grace period: */
-        rdp->qs_pending = 1;
-        rdp->quiescbatch = rcp->cur;
-        return;
-    }
+    cpumask_clear(in_rcu);
 
-    /* Grace period already completed for this cpu?
-     * qs_pending is checked instead of the actual bitmap to avoid
-     * cacheline trashing.
-     */
-    if (!rdp->qs_pending)
-        return;
-
-    rdp->qs_pending = 0;
+    /* Clear any existing blocking mask - we will redo it if needed. */
+    cpumask_clear(&rdp->rcu_blocking);
 
-    spin_lock(&rcp->lock);
     /*
-     * rdp->quiescbatch/rcp->cur and the cpu bitmap can come out of sync
-     * during cpu startup. Ignore the quiescent state.
+     * Populate a cpumask with any CPUs inside RCU critical regions.  Note that
+     * CPUs entering past this point are of no interest, they will certainly
+     * use an epoch past any queued callbacks here.  Interrupts are disabled so
+     * that no callback can be queued on this CPU from the start of the scan
+     * until the pending list has been processed.
      */
-    if (likely(rdp->quiescbatch == rcp->cur))
-        cpu_quiet(rdp->cpu, rcp);
-
-    spin_unlock(&rcp->lock);
-}
-
-
-/*
- * This does the RCU processing work from softirq context. 
- */
-static void __rcu_process_callbacks(struct rcu_ctrlblk *rcp,
-                                    struct rcu_data *rdp)
-{
-    if (rdp->curlist && !rcu_batch_before(rcp->completed, rdp->batch)) {
-        *rdp->donetail = rdp->curlist;
-        rdp->donetail = rdp->curtail;
-        rdp->curlist = NULL;
-        rdp->curtail = &rdp->curlist;
-    }
-
-    local_irq_disable();
-    if (rdp->nxtlist && !rdp->curlist) {
-        rdp->curlist = rdp->nxtlist;
-        rdp->curtail = rdp->nxttail;
-        rdp->nxtlist = NULL;
-        rdp->nxttail = &rdp->nxtlist;
-        local_irq_enable();
+    local_irq_save(flags);
+    for_each_online_cpu ( cpu )
+        if ( per_cpu(rcu_lock_cnt, cpu) )
+            __cpumask_set_cpu(cpu, in_rcu);
 
+    while ( queued < RCU_MAX_BATCH &&
+            (rcu = list_first_entry_or_null(&rdp->pending, struct rcu_head,
+                                            list)) )
+    {
         /*
-         * start the next batch of callbacks
+         * Fetching rcu_lock_epoch out of order is not a concern here: in the
+         * worst case it's going to result in an older more restrictive epoch
+         * being checked against.  Note the adding of a callback issues a
+         * arch_fetch_and_add() which is a barrier on itself, and guarantees
+         * remote changes to rcu_lock_cnt to be visible to the scan above.
          */
-
-        /* determine batch number */
-        rdp->batch = rcp->cur + 1;
-        /* see the comment and corresponding wmb() in
-         * the rcu_start_batch()
-         */
-        smp_rmb();
-
-        if (!rcp->next_pending) {
-            /* and start it/schedule start if it's a new batch */
-            spin_lock(&rcp->lock);
-            rcp->next_pending = 1;
-            rcu_start_batch(rcp);
-            spin_unlock(&rcp->lock);
-        }
-    } else {
-        local_irq_enable();
+        for_each_cpu ( cpu, in_rcu )
+            if ( (int)(per_cpu(rcu_lock_epoch, cpu) - rcu->epoch) <= 0 )
+                /* Record CPUs blocking the execution of the callback. */
+                __cpumask_set_cpu(cpu, &rdp->rcu_blocking);
+
+        if ( !cpumask_empty(&rdp->rcu_blocking) )
+            /*
+             * Callbacks are sorted, exit loop as soon as we find one that
+             * can't be processed yet.
+             */
+            goto process;
+
+        list_del(&rcu->list);
+        list_add_tail(&rcu->list, &expired);
+        ASSERT(rdp->nr);
+        rdp->nr--;
+        queued++;
     }
-    rcu_check_quiescent_state(rcp, rdp);
-    if (rdp->donelist)
-        rcu_do_batch(rdp);
-}
 
-static void cf_check rcu_process_callbacks(void)
-{
-    struct rcu_data *rdp = &this_cpu(rcu_data);
+    if ( queued == RCU_MAX_BATCH && rdp->nr )
+        /* There's more work to do, yield and raise a softirq to come back. */
+        raise_softirq(RCU_SOFTIRQ);
+
+ process:
+    local_irq_restore(flags);
+
+    /*
+     * Order the reads of rcu_lock_cnt and rcu_lock_epoch done above ahead of
+     * any access done by the callbacks.  Pairs with the smp_mb() in
+     * rcu_read_unlock().
+     */
+    smp_mb();
 
-    if ( rdp->process_callbacks )
+    while ( (rcu = list_first_entry_or_null(&expired, struct rcu_head, list)) )
     {
-        rdp->process_callbacks = false;
-        __rcu_process_callbacks(&rcu_ctrlblk, rdp);
+        list_del(&rcu->list);
+        rcu->func(rcu);
     }
 
     if ( atomic_read(&cpu_count) && !rdp->barrier_active )
@@ -492,52 +315,52 @@ static void cf_check rcu_process_callbacks(void)
     }
 }
 
-static int __rcu_pending(struct rcu_ctrlblk *rcp, struct rcu_data *rdp)
+bool rcu_pending(unsigned int cpu)
 {
-    /* This cpu has pending rcu entries and the grace period
-     * for them has completed.
-     */
-    if (rdp->curlist && !rcu_batch_before(rcp->completed, rdp->batch))
-        return 1;
+    struct rcu_data *rdp = &per_cpu(rcu_data, cpu);
+    const struct rcu_head *rcu =
+        list_first_entry_or_null(&rdp->pending, struct rcu_head, list);
+    unsigned int rcpu;
 
-    /* This cpu has no pending entries, but there are new entries */
-    if (!rdp->curlist && rdp->nxtlist)
-        return 1;
+    /* Modifying rcu_blocking per-CPU mask is only safe if done locally. */
+    ASSERT(smp_processor_id() == cpu);
 
-    /* This cpu has finished callbacks to invoke */
-    if (rdp->donelist)
-        return 1;
+    /* An rcu_barrier() is waiting for this CPU to execute its action. */
+    if ( atomic_read(&cpu_count) && !rdp->barrier_active )
+        return true;
 
-    /* The rcu core waits for a quiescent state from the cpu */
-    if (rdp->quiescbatch != rcp->cur || rdp->qs_pending)
-        return 1;
+    if ( !rcu )
+        return false;
 
-    /* nothing to do */
-    return 0;
-}
+    /* The per-CPU area of a CPU that went offline might have been freed. */
+    for_each_cpu ( rcpu, &rdp->rcu_blocking )
+        if ( !cpu_online(rcpu) ||
+             (int)(per_cpu(rcu_lock_epoch, rcpu) - rcu->epoch) > 0 ||
+             !per_cpu(rcu_lock_cnt, rcpu) )
+            /* CPU no longer blocks callback execution. */
+            __cpumask_clear_cpu(rcpu, &rdp->rcu_blocking);
 
-bool rcu_pending(unsigned int cpu)
-{
-    return !!__rcu_pending(&rcu_ctrlblk, &per_cpu(rcu_data, cpu));
+    return cpumask_empty(&rdp->rcu_blocking);
 }
 
 /*
- * Check to see if any future RCU-related work will need to be done
- * by the current CPU, even if none need be done immediately, returning
- * true if so.  This function is part of the RCU implementation; it is -not-
- * an exported member of the RCU API.
+ * Check whether the current CPU must stay awake for RCU: either there are
+ * callbacks ready to be executed, or there are callbacks queued and the idle
+ * timer that would wake the CPU up to check on them is not armed.  This
+ * function is part of the RCU implementation; it is -not- an exported member
+ * of the RCU API.
  */
 bool rcu_needs_cpu(unsigned int cpu)
 {
-    struct rcu_data *rdp = &per_cpu(rcu_data, cpu);
+    const struct rcu_data *rdp = &per_cpu(rcu_data, cpu);
 
-    return (rdp->curlist && !rdp->idle_timer_active) || rcu_pending(cpu);
+    return (rdp->nr && !rdp->idle_timer_active) || rcu_pending(cpu);
 }
 
 /*
  * Timer for making sure the CPU where a callback is queued does
  * periodically poke rcu_pending(), so that it will invoke the callback
- * not too late after the end of the grace period.
+ * not too late.
  */
 static void rcu_idle_timer_start(void)
 {
@@ -545,10 +368,9 @@ static void rcu_idle_timer_start(void)
 
     /*
      * Note that we don't check rcu_pending() here. In fact, we don't want
-     * the timer armed on CPUs that are in the process of quiescing while
-     * going idle, unless they really are the ones with a queued callback.
+     * the timer armed on CPUs that don't have pending callbacks.
      */
-    if (likely(!rdp->curlist))
+    if (likely(!rdp->nr))
         return;
 
     set_timer(&rdp->idle_timer, NOW() + idle_timer_period);
@@ -587,7 +409,8 @@ static void cf_check rcu_idle_timer_handler(void* data)
 {
     perfc_incr(rcu_idle_timer);
 
-    if ( !cpumask_empty(&rcu_ctrlblk.cpumask) )
+    /* rcu_pending() relies on rcu_process_callbacks() having run. */
+    if ( this_cpu(rcu_data).nr && !rcu_pending(smp_processor_id()) )
         idle_timer_period = min(idle_timer_period + IDLE_TIMER_PERIOD_INCR,
                                 IDLE_TIMER_PERIOD_MAX);
     else
@@ -597,55 +420,51 @@ static void cf_check rcu_idle_timer_handler(void* data)
 
 void rcu_check_callbacks(unsigned int cpu)
 {
-    struct rcu_data *rdp = &this_cpu(rcu_data);
-
-    rdp->process_callbacks = true;
     raise_softirq(RCU_SOFTIRQ);
 }
 
-static void rcu_move_batch(struct rcu_data *this_rdp, struct rcu_head *list,
-                           struct rcu_head **tail)
+/* Sorting functions for RCU list concatenation when a CPU goes offline. */
+static int cf_check cmp_rcu(void *priv, struct list_head *a,
+                            struct list_head *b)
 {
-    local_irq_disable();
-    *this_rdp->nxttail = list;
-    if (list)
-        this_rdp->nxttail = tail;
-    local_irq_enable();
+    const struct rcu_head *l = container_of(a, struct rcu_head, list),
+                          *r = container_of(b, struct rcu_head, list);
+
+    return (int)(l->epoch - r->epoch);
 }
 
 static void rcu_offline_cpu(struct rcu_data *this_rdp,
-                            struct rcu_ctrlblk *rcp, struct rcu_data *rdp)
+                            struct rcu_data *rdp)
 {
     kill_timer(&rdp->idle_timer);
 
-    /* If the cpu going offline owns the grace period we can block
-     * indefinitely waiting for it, so flush it here.
-     */
-    spin_lock(&rcp->lock);
-    if (rcp->cur != rcp->completed)
-        cpu_quiet(rdp->cpu, rcp);
-    spin_unlock(&rcp->lock);
-
-    rcu_move_batch(this_rdp, rdp->donelist, rdp->donetail);
-    rcu_move_batch(this_rdp, rdp->curlist, rdp->curtail);
-    rcu_move_batch(this_rdp, rdp->nxtlist, rdp->nxttail);
+    if ( !rdp->nr )
+        return;
 
+    /*
+     * Append pending callbacks to the current CPU.  By the time this is
+     * executed the CPU going offline cannot be in any RCU critical section or
+     * queue any more RCU work.
+     */
     local_irq_disable();
-    this_rdp->qlen += rdp->qlen;
+    list_splice(&rdp->pending, &this_rdp->pending);
+    this_rdp->nr += rdp->nr;
+    list_sort(NULL, &this_rdp->pending, cmp_rcu);
+    /* Clear blocking CPU mask: the top callback might have changed. */
+    cpumask_clear(&this_rdp->rcu_blocking);
     local_irq_enable();
+
+    if ( this_rdp->nr > RCU_QUEUE_THRESHOLD )
+        raise_softirq(RCU_SOFTIRQ);
+
+    INIT_LIST_HEAD(&rdp->pending);
+    rdp->nr = 0;
 }
 
-static void rcu_init_percpu_data(int cpu, struct rcu_ctrlblk *rcp,
-                                 struct rcu_data *rdp)
+static void rcu_init_percpu_data(int cpu, struct rcu_data *rdp)
 {
     memset(rdp, 0, sizeof(*rdp));
-    rdp->curtail = &rdp->curlist;
-    rdp->nxttail = &rdp->nxtlist;
-    rdp->donetail = &rdp->donelist;
-    rdp->quiescbatch = rcp->completed;
-    rdp->qs_pending = 0;
-    rdp->cpu = cpu;
-    rdp->blimit = blimit;
+    INIT_LIST_HEAD(&rdp->pending);
     init_timer(&rdp->idle_timer, rcu_idle_timer_handler, rdp, cpu);
 }
 
@@ -658,11 +477,11 @@ static int cf_check cpu_callback(
     switch ( action )
     {
     case CPU_UP_PREPARE:
-        rcu_init_percpu_data(cpu, &rcu_ctrlblk, rdp);
+        rcu_init_percpu_data(cpu, rdp);
         break;
     case CPU_UP_CANCELED:
     case CPU_DEAD:
-        rcu_offline_cpu(&this_cpu(rcu_data), &rcu_ctrlblk, rdp);
+        rcu_offline_cpu(&this_cpu(rcu_data), rdp);
         break;
     default:
         break;
@@ -693,36 +512,18 @@ void __init rcu_init(void)
     }
     idle_timer_period = MILLISECS(idle_timer_period_ms);
 
-    cpumask_clear(&rcu_ctrlblk.idle_cpumask);
     cpu_callback(&cpu_nfb, CPU_UP_PREPARE, cpu);
     register_cpu_notifier(&cpu_nfb);
     open_softirq(RCU_SOFTIRQ, rcu_process_callbacks);
 }
 
-/*
- * The CPU is becoming idle, so no more read side critical
- * sections, and one more step toward grace period.
- */
+/* The CPU is becoming idle, ensure pending RCU work will get processed. */
 void rcu_idle_enter(unsigned int cpu)
 {
-    ASSERT(!cpumask_test_cpu(cpu, &rcu_ctrlblk.idle_cpumask));
-    cpumask_set_cpu(cpu, &rcu_ctrlblk.idle_cpumask);
-    /*
-     * If some other CPU is starting a new grace period, we'll notice that
-     * by seeing a new value in rcp->cur (different than our quiescbatch).
-     * That will force us all the way until cpu_quiet(), clearing our bit
-     * in rcp->cpumask, even in case we managed to get in there.
-     *
-     * Se the comment before cpumask_andnot() in  rcu_start_batch().
-     */
-    smp_mb();
-
     rcu_idle_timer_start();
 }
 
 void rcu_idle_exit(unsigned int cpu)
 {
     rcu_idle_timer_stop();
-    ASSERT(cpumask_test_cpu(cpu, &rcu_ctrlblk.idle_cpumask));
-    cpumask_clear_cpu(cpu, &rcu_ctrlblk.idle_cpumask);
 }
diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
index 44873c948e17..3916f80e8d0c 100644
--- a/xen/include/xen/rcupdate.h
+++ b/xen/include/xen/rcupdate.h
@@ -34,6 +34,7 @@
 #include <xen/compiler.h>
 #include <xen/spinlock.h>
 #include <xen/cpumask.h>
+#include <xen/list.h>
 #include <xen/percpu.h>
 #include <xen/preempt.h>
 
@@ -74,19 +75,21 @@ static inline bool rcu_quiesce_allowed(void)
 
 /**
  * struct rcu_head - callback structure for use with RCU
- * @next: next update requests in a list
+ * @list: list anchor.
  * @func: actual update function to call after the grace period.
+ * @epoch: epoch when the callback was added.
  */
 struct rcu_head {
-    struct rcu_head *next;
+    struct list_head list;
     void (*func)(struct rcu_head *head);
     unsigned int epoch;
 };
 
-#define RCU_HEAD_INIT   { .next = NULL, .func = NULL }
-#define RCU_HEAD(head) struct rcu_head head = RCU_HEAD_INIT
+#define RCU_HEAD_INIT(head)   { .list = LIST_HEAD_INIT((head).list), \
+                                .func = NULL }
+#define RCU_HEAD(head) struct rcu_head head = RCU_HEAD_INIT(head)
 #define INIT_RCU_HEAD(ptr) do { \
-       (ptr)->next = NULL; (ptr)->func = NULL; \
+    INIT_LIST_HEAD(&(ptr)->list); (ptr)->func = NULL; \
 } while (0)
 
 
-- 
2.47.3


