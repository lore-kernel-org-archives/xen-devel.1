Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72A9606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PPZ6MLq4
Received: from list by lists.xenproject.org with outflank-mailman.1523950.1710489 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0yz-0003dj-AI; Fri, 11 Dec 2026 13:48:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523950.1710489; Fri, 11 Dec 2026 13:48:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0yz-0003da-6b; Fri, 11 Dec 2026 13:48:21 +0000
Received: by outflank-mailman (input) for mailman id 1523950;
 Fri, 11 Dec 2026 13:48:20 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xc0yx-0003aX-UJ
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 13:48:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc0yx-005J2Z-Ah
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:48:19 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff19-2eae-0a2a0a5409dd-0a2a450a83d0-16
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:19 +0100
Received: from [40.107.200.70]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff20-f2d2-0a2a450a0019-286bc846571b-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:18 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by PH8PR12MB7302.namprd12.prod.outlook.com
 (2603:10b6:510:221::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:48:12 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 13:48:11 +0000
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
 b=rXhwBq5xeu5Ir3suQPKf0EBsI0PMtqhavA5/K7wrnDgQCEHP9uzNlcsK9gv917XEPoF+OB3m8iIGsUFomBug4P6BqWGhN6WP3cJru7TZiHyLESE9romFRjzwmjT3pZkUOM2oG4VMKS50g9OtkK+JZucDNm3UFK1o+2oKd1N8objI+PXId6YomkptZwhLwPlc7K3xhOY7F0i6lNI50VBtigCf6wbbTq0FXk2qfeidGEzBVNV51IPZ8AWiQCrUhNqsizSSb+pjT3JK4EsPepz7YGmyGEbg0coqdn/8O93XkIJlO9RYUpL67weFkkl+HrSZMlsRiulsIeL4YRmixFdQZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uiKbSzUD24NpMkjn3a+kHpb+Ffgb3sankuBl+j6/M4E=;
 b=E3lJYlesrOnITHzQSKvuCQBwub3A+1WupjuicslLqKyOzrVRbYWSDUicKlrpTxbOYVmpzd8aZePZ3BJ7Wc/7AtNEy756L3utrhq41iAFEpkbxTmg9WNEjmkGNFc7Zhf7dNWeuwQ1FhMhWIhOutu9Jm6vKjG84745Q4M/VuttD5+HLRVNa56kEPtMoUF+YLqC6ZTtdthBYIur3mPCp6hlNJEKZq72dKtmvOq1/romLRkfaPAbHhqhFqGRjcrznBnaqTo9snuxS5dlWxXtZh2X2ojHbwoDLJvOMnaF7kYxMSlwLCa0osybEn4Wb2wBbYb7MMZ16+fBWMmW7ZylcNRfVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uiKbSzUD24NpMkjn3a+kHpb+Ffgb3sankuBl+j6/M4E=;
 b=PPZ6MLq4quKDf0pwry32eQozpZbiAu7uCn6EUQKoVItuBDGn/Erktf4LoYt3e/gBB5MVf8MGgZupcc4M0KyICQ8PLDffO2LK2dP3Fvs+ffEDnM9Iq2ATKYoPZxiRWAPkqVlrDEjS3Jdm2Hla8Eughv19aaMEZ119SJcdj19cxas=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH 5/6] tools/fuzz: add a harness for the x86 instruction decoder
Date: Fri, 11 Dec 2026 14:47:31 +0100
Message-ID: <20261211134732.68134-6-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211134732.68134-1-roger.pau@amd.com>
References: <20261211134732.68134-1-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPH2EPF00000134.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::613) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|PH8PR12MB7302:EE_
X-MS-Office365-Filtering-Correlation-Id: 145d064c-d8af-4405-8871-08df578d6583
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|5023799004|6133799003|3023799007|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026135527099003|261026140227099003|261026121527099003|261026130827099003|261009223027099003|261021133027099003|261021121427099003|261022113327099003|261022115727099003|261021135927099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261021130227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	A7O+4ajTelanoKsAl0PT6a2SjIuqh2FJSSQAtXuBTeF2vxkTd+Q0TkJU4I8To19QLoZKTbVIWr9PhQX5Oc4sEyhqAfffKjDAAN6uykg8g2e+AbUKYhk2DFfew366phHO1grZSFyvdJlLHhCsorHg462f6gFHorgRSVGETEqdmywkl2WYYERMhbvD8bhAyNVk2bHyVPgKmP7vqzMh5WeOSY7eW0rDqGt5nHvQll5jCEs/uuoF8xFZUPaWaHg3HYoY4srS+Eh7U/vxlUtYLfqEZPNlZj7uhTal1ZlcN3sL/U9/3N9HXR99z3vtVIaglamVkN2AsNFmtMiA+d48Ywi1V+2R2p72TNLGKTaDzUbKCdNvmnvjpTDWTI4pz6qGJexOynphWp/c7Bo4EK/5gO5e3QHPHwZklggRv6hQDdRj9mIqbgK6FKPoLX8JwjHHA3EO9bYb1tHEJgqC6uG4l6AI+yLd3h5HdKBhExynN/IZdPYqLbYn4q+KwvK9dgGndHnk1KjWLAwRBnLcKzca5qdLwu+4QcO8OrIeVKjwq4jzb2z2zNH9JEnvF331WqlEaWIdzlAkd9ivNMZMiy3gIPv76uKGjj+5NNhRkrCPriH9aFnqHuSzDVMnZp7gRj5LkLOM3hNvOcApa/Ef6OH7BlFiTI4MTsgZSHbD4tqNx9o9nSY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026135527099003)(261026140227099003)(261026121527099003)(261026130827099003)(261009223027099003)(261021133027099003)(261021121427099003)(261022113327099003)(261022115727099003)(261021135927099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021130227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RnN1OWdyLzhFWEZqKzdRcTI1WVl6YVB6U2dyV3RzTEU3ZTFlMFlMamhXNUZQ?=
 =?utf-8?B?bEpIMnRDWTRRY29rTDF1VHBiYkxNanBkSEw3ZXBqNEZpM2thK2FnUmNwc1Zm?=
 =?utf-8?B?TEFSQ2JoamE5WHRncTN6MWU4S2hSQ09wV3p1SWtHa2o2SGEyeUJkQkRsN0N3?=
 =?utf-8?B?cHBXQWl2RTQzSFVCMnZRV2crdmpDdHVZWkVxeWIyZ0VmWXNSbXE4Wk9vSVNT?=
 =?utf-8?B?T1VKSXVLMUgrMHVRTHlRR2luVzZ1TUhsbys5c085WFlEYk8xVFVMRG9DcjFC?=
 =?utf-8?B?Sm1ERkN5cUVTbktLRktjeHdrem50d09yMFp5eTVuc0MrSTNpWHExYmpTVTMr?=
 =?utf-8?B?eWE3eEQycWg1ZUtmMjVuc3ROM0todGNnSTUrWHJlNTNwYjNHbU4yOUdPdVha?=
 =?utf-8?B?cGlnUWRaMUYrNTBVZ1hTNzFDYVhDVVZjNERTQ2xVNE9oTzBkK0VpRnp5clBB?=
 =?utf-8?B?NXcwcUtQKzhUV0NJSWVkQ1pnajdXTGpsdFUyNlpOaExEdXQya3JKMlNRN3Fa?=
 =?utf-8?B?dVhjQk96U0R2T096VXZaMU9pbDVpUTN2THVUaDhBVjV1ZWtIZGQydEMyNFk0?=
 =?utf-8?B?NDd4R0d5MVBHblB6TW9MYjBlQWJXOXp5Y1lWa3EyVkR4cW1vcjRkTkU0blFZ?=
 =?utf-8?B?elRKTEUzaDE1cU9GUDJKblM4SjRTbDRZK0pWd2dicWpPa3FoMWlSeDVqMlo3?=
 =?utf-8?B?MWV5eGtxdjRKcXcwZ01vdXRKNVNFMjdCOGo3Tk00UXQ2WVJHMmRoeWdZSWl3?=
 =?utf-8?B?czdpVUFxSmsvR1Y4Mmcva2x6VWxZck1ITWorY0V4cFl1eCsydDNQWU5WaENU?=
 =?utf-8?B?Um0vMjM3eWNkQXNCN1VkTEV5ZFlwaEVQYmN5clNldlNURmtuMG9BM0FZTCts?=
 =?utf-8?B?UXVROWJIZkx3YXQ1eUZjV1QwcmlpZkVtZS9KS3cva0RJWmk5OEQ5MFg0d25C?=
 =?utf-8?B?V2szTlBsQUdkclpyN1ZkT2NXT0hESmZhSWQ5RUErTDZ1UkNXUXAvVTJZOUhv?=
 =?utf-8?B?UUZCWXFSNjIzcmhTRVZUbHlIc0lLRWszNXdhMVpQMTMvZjU2R3hXRWZSdUdC?=
 =?utf-8?B?OG1vRjB0OUI3aTNBT3RYeE1UdkwwRm1kd29aQ1ZDUWJNUGpiQ0g5dkJLdDRn?=
 =?utf-8?B?OTcvYUw3cVNYaTFueW5TTGNtWVMyUkJ2ajEzYTVFLzBFL2MzQXoxdzRMV3pV?=
 =?utf-8?B?YU8xQUF3RnhCQWYzbVhSSmo2TUFtaTFOT05lY2pvVXZWeDBKUDZURjB1Q0FQ?=
 =?utf-8?B?TlVwNi9FOEo3NWcxMzRJR0VGbDFNSFJ6OWJ4dDhBeTROejYyTENPeVlBTm9j?=
 =?utf-8?B?U1YxSEZkYTBWcTM0eExyT2RBREhQb29KVExKdi9BQ2ptbS9PcHUwVFpmRTdq?=
 =?utf-8?B?a3UzRUlLWFZPYjNtdmM1bkV1NE5rRFM3RndicTIxb1g4bkpUOW5MKzFSb1ZH?=
 =?utf-8?B?SU04Q3Z4VXRzcmtVZmIvbUdnWXdCSENBVi9GRm5ndmduV1BMY3BkeGlkejdQ?=
 =?utf-8?B?aWZtakVuejFTQXZpTGVEYW91WkN6dmhRSDVCUS9zdnZIRUxRR2VUUDNYbFY3?=
 =?utf-8?B?dEtWaStvOEtMZzBhdE1MMUlIN3ZmT2FtNi9YaW1FRHZUKzNkYnB1TDcyNWdw?=
 =?utf-8?B?eXg0SU5jcVRRS2l3TmpSbGlWdVppSExHWkVtR3dpak1vN0Y3RzRvNnMvNlJ0?=
 =?utf-8?B?SXZKbnBZOEY0ZVFyeWVlSGhUTUcxVEdZZ05ub0lHd0ZweFpoVDdxVGFvQTdV?=
 =?utf-8?B?dkttNHFnK3dWMDZBSUFZSmlydi9idkNxQVczZHhjL3JORHhvTXArYXlINTNN?=
 =?utf-8?B?S2R3YnFOc1ovdjRJa056TURHbHZqTURVMmxESG9YTUFBOXJ0c1pxUXBCR2U1?=
 =?utf-8?B?cGxwOGVXLzdNZG83N05KWFpjeXg2ZlQwMWM0bEJOZUVEeGFPU1ZhSVJZOHkr?=
 =?utf-8?B?OHlPK3REc21wZmNXVWUzOWd6ZnNjZ3hES0FkQ0N3YmtiN2c3c3lvNlQweEJL?=
 =?utf-8?B?ZFpGQzJldjlwVHhuMWJhVHErV0JTMm9XZE5iN0xIdis5aHJPTlZZcitOYk5P?=
 =?utf-8?B?UFFoa3NxaFRYaEV6T0x0aGd1QzFweDhXeTE0VDlsWDBVdUp1S0xpMEY3R3Mz?=
 =?utf-8?B?WEZqSUJtSUl0TEJaWmpSYlJWT3ZjNmp0T1dRcE1BWHlRUi84WjJNQVlXNWNq?=
 =?utf-8?B?dEFJUnhWKzdPblp3NHgxVTh3NytpdjlpOFhoNVo2ejNlSEp5RU5zZjA0enVi?=
 =?utf-8?B?cENsQm40ZVhOSUw1UDNXZXBjeUVtMFNXRG1VRngxOXo4UW5SWldZYnNRYTBP?=
 =?utf-8?Q?I694FOnTdrAb60CFjC?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 145d064c-d8af-4405-8871-08df578d6583
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:48:11.6812
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lfx3HHEAlpoVJxN7YFOl7tsHvAxliTSD2ntDntFtP3lr60y7ne9sdTNMRuF3T9rL56FWT8N4cW8a+6SBWXnPwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7302
X-purgate-ID: tlsNG-4011c0/1796996898-4BCD3CFC-123E893B/0/0
X-purgate-type: clean
X-purgate-size: 11268
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

x86_decode_insn() and the x86_insn_*() helpers decode an instruction of
a guest without emulating it, for example to learn its length or whether
it accesses memory.  The harness in tools/fuzz/x86_instruction_emulator
reaches the decoder only through x86_emulate(), and needs an x86 host,
on which it executes instructions.

Add a harness for the decoder alone, which is plain C: decode.c and
util.c.  The input picks the execution mode, the vendor and where the
instruction starts, and holds the instruction bytes.  The harness checks
that the decoder fetches the instruction front to back, that a decoded
instruction is 1 to 15 bytes long, and that its length is the number of
bytes that were fetched.

private.h includes "x86-emulate.h" in a build outside the hypervisor.
The one in this directory is a subset of the header of that name in
tools/tests/x86_emulator, without what needs the host.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
 MAINTAINERS                                   |   1 +
 tools/fuzz/Makefile                           |   1 +
 tools/fuzz/x86_instruction_decoder/.gitignore |   2 +
 tools/fuzz/x86_instruction_decoder/Makefile   |  51 ++++++
 .../x86_instruction_decoder/fuzz-decode.c     | 148 ++++++++++++++++++
 .../x86_instruction_decoder/x86-emulate.h     |  64 ++++++++
 6 files changed, 267 insertions(+)
 create mode 100644 tools/fuzz/x86_instruction_decoder/.gitignore
 create mode 100644 tools/fuzz/x86_instruction_decoder/Makefile
 create mode 100644 tools/fuzz/x86_instruction_decoder/fuzz-decode.c
 create mode 100644 tools/fuzz/x86_instruction_decoder/x86-emulate.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 7ba67f871c..a2e402a8e3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -644,6 +644,7 @@ F:	tools/firmware/hvmloader/
 F:	tools/firmware/rombios/
 F:	tools/firmware/vgabios/
 F:	tools/fuzz/cpu-policy/
+F:	tools/fuzz/x86_instruction_decoder/
 F:	tools/fuzz/x86_instruction_emulator/
 F:	tools/misc/xen-cpuid.c
 F:	tools/tests/cpu-policy/
diff --git a/tools/fuzz/Makefile b/tools/fuzz/Makefile
index cd128c92a7..7253ad7402 100644
--- a/tools/fuzz/Makefile
+++ b/tools/fuzz/Makefile
@@ -6,6 +6,7 @@ SUBDIRS-y += libelf
 SUBDIRS-y += pdx
 SUBDIRS-y += rangeset
 SUBDIRS-y += vpci
+SUBDIRS-y += x86_instruction_decoder
 SUBDIRS-y += x86_instruction_emulator
 
 SUBDIRS-$(CONFIG_X86_64) += cpu-policy
diff --git a/tools/fuzz/x86_instruction_decoder/.gitignore b/tools/fuzz/x86_instruction_decoder/.gitignore
new file mode 100644
index 0000000000..e007999a58
--- /dev/null
+++ b/tools/fuzz/x86_instruction_decoder/.gitignore
@@ -0,0 +1,2 @@
+/libfuzzer-harness
+/x86_emulate
diff --git a/tools/fuzz/x86_instruction_decoder/Makefile b/tools/fuzz/x86_instruction_decoder/Makefile
new file mode 100644
index 0000000000..59a47ef64e
--- /dev/null
+++ b/tools/fuzz/x86_instruction_decoder/Makefile
@@ -0,0 +1,51 @@
+XEN_ROOT = $(CURDIR)/../../..
+include $(XEN_ROOT)/tools/Rules.mk
+
+.PHONY: x86-insn-decode-fuzz-all
+ifeq ($(CONFIG_X86_64),y)
+x86-insn-decode-fuzz-all: x86-insn-decode-fuzzer.a
+else
+x86-insn-decode-fuzz-all:
+endif
+
+CFLAGS += $(CFLAGS_xeninclude) -D__XEN_TOOLS__
+
+# Add the decoder to the build.  private.h includes "x86-emulate.h", which is
+# the one of this directory: it has nothing that needs an x86 host.
+vpath x86_emulate/%.c $(XEN_ROOT)/xen/arch/x86
+vpath x86_emulate/%.h $(XEN_ROOT)/xen/arch/x86
+CFLAGS += -iquote $(XEN_ROOT)/xen/arch/x86 -iquote $(CURDIR)
+
+x86_emulate:
+	mkdir -p $@
+
+OBJS := fuzz-decode.o x86_emulate/decode.o x86_emulate/util.o
+
+$(filter x86_emulate/%.o,$(OBJS)): x86_emulate/%.o: x86_emulate/%.c x86_emulate
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(CFLAGS_$*.o) -c -o $@ $< $(APPEND_CFLAGS)
+
+x86-insn-decode-fuzzer.a: $(OBJS)
+	$(AR) rc $@ $^
+
+libfuzzer-harness: $(OBJS)
+	$(CC) $(CFLAGS) $(LIB_FUZZING_ENGINE) -fsanitize=fuzzer $^ -o $@ $(APPEND_CFLAGS)
+
+# Common targets
+.PHONY: all
+all: x86-insn-decode-fuzz-all
+
+.PHONY: distclean
+distclean: clean
+
+.PHONY: clean
+clean:
+	rm -f *.a *.o $(DEPS_RM)
+	rm -f libfuzzer-harness
+	rm -rf x86_emulate
+
+.PHONY: install
+install: all
+
+.PHONY: uninstall
+
+-include $(DEPS_INCLUDE)
diff --git a/tools/fuzz/x86_instruction_decoder/fuzz-decode.c b/tools/fuzz/x86_instruction_decoder/fuzz-decode.c
new file mode 100644
index 0000000000..f781d6a57c
--- /dev/null
+++ b/tools/fuzz/x86_instruction_decoder/fuzz-decode.c
@@ -0,0 +1,148 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Fuzzing harness for the instruction decoder of the x86 emulator
+ * (xen/arch/x86/x86_emulate/decode.c and util.c).
+ *
+ * Xen decodes an instruction of a guest before it emulates it, and in some
+ * places only decodes it, to learn its length or whether it accesses memory
+ * (x86_decode_insn() and the x86_insn_*() functions).  The instruction bytes
+ * are the guest's.  The execution mode and the CPU vendor are Xen's.
+ *
+ * The first byte of the input picks the mode, the vendor and where the
+ * instruction starts.  The rest is the instruction: the decoder gets its
+ * bytes through a fetch callback, which refuses a fetch past the end of the
+ * input.
+ *
+ * Unlike the harness in tools/fuzz/x86_instruction_emulator, this one builds
+ * only the decoder, which is plain C.  The emulator itself (x86_emulate.c)
+ * computes flags and runs FPU and SIMD instructions on the host, so it needs
+ * an x86 host.
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ */
+#include "x86-emulate.h"
+
+int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size);
+
+/* The longest instruction that an x86 processor accepts. */
+#define MAX_INSN_LENGTH 15
+
+struct fetcher {
+    const uint8_t *insn;
+    size_t size;
+    unsigned long start; /* where the instruction starts */
+    size_t end;          /* how many bytes the decoder fetched so far */
+};
+
+static int cf_check fetch(unsigned long offset, void *p_data,
+                          unsigned int bytes, struct x86_emulate_ctxt *ctxt)
+{
+    struct fetcher *f = ctxt->data;
+
+    /*
+     * The decoder fetches the instruction front to back: each fetch starts
+     * at the byte after the one that the fetch before it ended with.
+     */
+    if ( offset - f->start != f->end )
+        abort();
+
+    /* Expected: the input ends before the instruction does. */
+    if ( bytes > f->size - f->end )
+        return X86EMUL_UNHANDLEABLE;
+
+    memcpy(p_data, f->insn + f->end, bytes);
+    f->end += bytes;
+
+    return X86EMUL_OKAY;
+}
+
+static const struct mode {
+    unsigned int addr_size, sp_size;
+    bool lma;
+} modes[] = {
+    { 64, 64, true  }, /* 64-bit mode */
+    { 32, 32, true  }, /* compatibility mode */
+    { 32, 32, false }, /* 32-bit protected mode */
+    { 16, 16, false }, /* 16-bit protected or real mode */
+    { 32, 16, false }, /* 32-bit code on a 16-bit stack */
+    { 16, 32, false }, /* 16-bit code on a 32-bit stack */
+};
+
+int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
+{
+    static struct cpu_policy policy;
+    struct cpu_user_regs regs = {};
+    struct fetcher f = {};
+    struct x86_emulate_ctxt ctxt = {
+        .cpu_policy = &policy,
+        .regs = &regs,
+        .data = &f,
+    };
+    const struct mode *mode;
+    struct x86_emulate_state *s;
+    unsigned int len;
+
+    if ( !size )
+        return 0;
+
+    mode = &modes[(data[0] & 7) % ARRAY_SIZE(modes)];
+    ctxt.addr_size = mode->addr_size;
+    ctxt.sp_size = mode->sp_size;
+    ctxt.lma = mode->lma;
+
+    memset(&policy, 0, sizeof(policy));
+    policy.x86_vendor = (data[0] & 0x08) ? X86_VENDOR_AMD : X86_VENDOR_INTEL;
+    policy.extd.cr8_legacy = !!(data[0] & 0x10);
+
+    /* The start of the instruction: low, or 4 bytes below a 16-bit, 32-bit
+     * or 64-bit wrap of the instruction pointer. */
+    switch ( data[0] >> 6 )
+    {
+    case 0: f.start = 0x1000; break;
+    case 1: f.start = 0xfffc; break;
+    case 2: f.start = 0xfffffffc; break;
+    case 3: f.start = mode->addr_size == 64 ? ~0UL - 3 : 0xfffffffc; break;
+    }
+    regs.rip = f.start;
+
+    f.insn = data + 1;
+    f.size = size - 1;
+
+    s = x86_decode_insn(&ctxt, fetch);
+    if ( !s )
+        /* Expected: not an instruction that Xen decodes, or cut short. */
+        return 0;
+
+    len = x86_insn_length(s, &ctxt);
+
+    /*
+     * A decoded instruction is 1 to 15 bytes long.
+     */
+    if ( len < 1 || len > MAX_INSN_LENGTH )
+        abort();
+
+    /*
+     * Its length is the number of bytes that the decoder fetched: no byte
+     * that was read is left out of the length, and none that was not read
+     * is counted.
+     */
+    if ( len != f.end )
+        abort();
+
+    /* The two questions that callers ask: only that they can be answered. */
+    (void)x86_insn_is_mem_access(s, &ctxt);
+    (void)x86_insn_is_mem_write(s, &ctxt);
+
+    x86_emulate_free_state(s);
+
+    return 0;
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/tools/fuzz/x86_instruction_decoder/x86-emulate.h b/tools/fuzz/x86_instruction_decoder/x86-emulate.h
new file mode 100644
index 0000000000..3c3327e5fe
--- /dev/null
+++ b/tools/fuzz/x86_instruction_decoder/x86-emulate.h
@@ -0,0 +1,64 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * What the instruction decoder (xen/arch/x86/x86_emulate/decode.c and util.c)
+ * needs from the header of this name, which private.h includes in a build
+ * outside the hypervisor.
+ *
+ * A subset of tools/tests/x86_emulator/x86-emulate.h.  Everything there that
+ * uses the x86 host is left out: the FPU state, the stubs, XGETBV and the
+ * host's CPUID.
+ */
+#ifndef X86_EMULATE_H
+#define X86_EMULATE_H
+
+#include <assert.h>
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+#include <stdio.h>
+
+#include <xen/xen.h>
+
+#include <xen/asm/msr-index.h>
+#include <xen/asm/x86-defns.h>
+#include <xen/asm/x86-event.h>
+#include <xen/asm/x86-types.h>
+#include <xen/asm/x86-vendors.h>
+
+#include <xen-tools/common-macros.h>
+
+#define ASSERT assert
+#define ASSERT_UNREACHABLE() assert(!__LINE__)
+
+#define DEFINE_PER_CPU(type, var) type per_cpu_##var
+#define this_cpu(var) per_cpu_##var
+
+#define __init
+#define __maybe_unused __attribute__((__unused__))
+
+#define likely(x)   __builtin_expect(!!(x), true)
+#define unlikely(x) __builtin_expect(!!(x), false)
+
+#define cf_check /* No Control Flow Integriy checking */
+
+#define fallthrough        do {} while (0)  /* fallthrough */
+
+#define hweight32 __builtin_popcount
+#define hweight64 __builtin_popcountll
+
+#define is_canonical_address(x) (((int64_t)(x) >> 47) == ((int64_t)(x) >> 63))
+
+#include "x86_emulate/x86_emulate.h"
+
+#endif /* X86_EMULATE_H */
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
-- 
2.47.3


