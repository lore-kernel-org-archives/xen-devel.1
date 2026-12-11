Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E6D606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=c7DOf/WC
Received: from list by lists.xenproject.org with outflank-mailman.1523944.1710462 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0yq-0002pG-Cp; Fri, 11 Dec 2026 13:48:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523944.1710462; Fri, 11 Dec 2026 13:48:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0yq-0002p7-9q; Fri, 11 Dec 2026 13:48:12 +0000
Received: by outflank-mailman (input) for mailman id 1523944;
 Fri, 11 Dec 2026 13:48:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xc0yo-0002np-2V
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 13:48:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc0yn-004osk-FE
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:48:09 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff04-e002-0a2a0a5209dd-0a2a450acdb4-44
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:09 +0100
Received: from [52.101.56.18]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff13-f2d2-0a2a450a0019-346538120ef2-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:07 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by PH8PR12MB7302.namprd12.prod.outlook.com
 (2603:10b6:510:221::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:47:59 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 13:47:59 +0000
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
 b=Jq3vk8WVC95KN6HoghbpSdpjCkaWNnw79pS7t8SCAZFKxqmxEX3wV3E5gWE2FXJarOltXAtW3xWsZ5ozzP/finE6w5sKhNTmBO8ktMl//8HlvqCSa1+d35sTNpxt716tBOIT/9Ey6fAuBcK8fefaJR/SnGStlP6cdOe3WX5QPSarTST7C1WhPRFpV5OdxMp2JhMuGpk3MIRH4STiwexvm3R9AZagxDp/Uy5BfauU78wr6y2+32lBd7+lq9F8tbPHQSxO/OK82jXx2djss7vMp3SEg5xsbLfEY1wFQ/NDqWRa4IFkQLEYuxGCuo+4vddGyAdttcEv9SLJ30lFX4cvLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wqu0OnHJoB/2SFz6R9K17CnO73DWWa5j1A2S9ttDiQ4=;
 b=cTUuPtVBp8iL1E1zgtkIB/LiKXWRAt4CSoTU3nF/uoHQrgNjks6ot9un8xmUeAkhcxxw5qv9SDeHenEcpv0vCLVOc9i/PAFS4cOpr0k+5wcSrWiBS3ekmPehgvlAzNSCWPOcuiUm0O8nW5BcC5G3CjSDaD9juz+REWWXd12S2KDNyB3vIzB3wKSV8m7DHEIyzB3SwUdcotYWp3RVU2NFpuypYdIvnZD5GHFh9YVa7Tvj49xVSODn8h303gXIzmn02l4/7HwC710iORbUq0nzqVomgwGn3gRZTU1OjewCOhwCe1E2sWvx+Pf0ojUVoMfviDzt1YBVcYKoeaXMaAReyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wqu0OnHJoB/2SFz6R9K17CnO73DWWa5j1A2S9ttDiQ4=;
 b=c7DOf/WCamtGdAJOf7DKoeU2Y3MqY4ZptiiUzyjKI4TvYdq9OiVQcs+X1i1Edbl+jbeh1D/X34t70bXpUmoq5nIE4wydRCX0YB/AFuZSHXgBWdtb5P/84tD2/6bqcGOu6CEfKbbiyp46T4qak/skj5YkBI1McKkRneab7gZl1cc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH 2/6] tools/fuzz: add a harness for rangesets
Date: Fri, 11 Dec 2026 14:47:28 +0100
Message-ID: <20261211134732.68134-3-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211134732.68134-1-roger.pau@amd.com>
References: <20261211134732.68134-1-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPAP307CA0008.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::16) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|PH8PR12MB7302:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a381717-80a3-44b8-b6d2-08df578d5e7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|5023799004|6133799003|3023799007|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261022113327099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Ipr/z/hy7nDK2AYH3/yBn++vR8nEBWpHnNcOy7izLWUUShNm0giA14QPt8TWHkq3YI6xDcq/snMWobOrIMbjnwgyGNxOMu8NZnV5g+Up/ef9jgJ74Q9Pvy+guXxwsB70gUM4YV4QgVvs2ZlB1WNQdxvKB4nBsDWUGRVk95Xi4IJe1DCWrbxin+8lVE0kN5QWfHPZang5fsLMf+12Wv9xhmW4VWfJ1lTh1qYLYY9ld2XLYPYNzYkprKALgEBFhF0Rob5WTR5j0b5pYUqhDpbjGtnFPaq7V9zumVe6/fjteeA1VqogelHaTfduShp/Cw+7e24LeLb+W/oaeSthuIkU6WlJ+1Mkr6EjnJYKrO70XdNR8UpzIpQ7bz+OzSKSe3RubZnRKpE7upXF2W36wMlMZgrq3cQO9VjsVQZgfAxuDvt0HkvQrxD8U+RCH/H/2GSrNRBp/d/tz1Y33eJF3wbelGkOYbP6zYIwccRW6dih2Z1Kip5cB459qLMxIxmyjViDAOEvmXEIHwSZXLTvhlbB1hz+BrzB1KuDvGKoPcyg/oyuoxbZBAxYWUvRL6fNcfEeU8IonM/fCp8AoEsrKZMwuWa3fKrQXePFQSOB8kn5vqLtgoLuDrcFy1bAN/9W76HJI+tmschb9HJe8ZnjC04AwPK7SvmX5CQh3LeYd7K4+A8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cno4eTBLQjFmVU5SOStpMTBqSm1CU3BvQ0h4T25RSUJDWVpuMmVaWXNYZFdy?=
 =?utf-8?B?RUtvaTZ2UWEzQVp4ckNtT2JsYVBFL0RpMm9KNjg1dG92RWR5QXVqQ05lQUlx?=
 =?utf-8?B?M3I3RnM4eTc0U3dGVjZGdThyQkpXRGVFV1Uyam5sTUc0TnRXQ3VxWlE5RjBa?=
 =?utf-8?B?ZjdveTJlMzhtRWpCY1VPVTlGY01NZE1IVkNWNUh1Y1JhSHRzdWc2NnBQOUI1?=
 =?utf-8?B?Ykk5ZW5wdHhCTGlQY1BIY0RuWWJia0sxZ1pIbm5pS0I4ME0xRloxWFlOalRD?=
 =?utf-8?B?bXMwMFBna2FrWCswc0pOK3VvczlzK2JDd3RnL3Uvelg0L3lJdzZWV1NKSm5W?=
 =?utf-8?B?OFhBbjZ1VDFqUng2N2NCMzFIVi9YdENkYVh6dTFaakFORk1DdDdqMjI4T1Zk?=
 =?utf-8?B?UDRmUDdhSVllT2lvM08wNmRFVy96Nzd2UnAzTDZ3cmJpR1JUeitOdnBYRy82?=
 =?utf-8?B?VlVpYjFFdjUxZk1DNVRscVJSaTJsQW9wV0N2OHRLTHB3N2JiVmpxYVJiZHZI?=
 =?utf-8?B?TFVka0Z3L0FMeHhlOWVTOHR5ejZVTnZhNlRXWVhNUytieXZ5SkxQcnRHY1Zy?=
 =?utf-8?B?SVNxVlI2SG05MUt1Vi9Ed2VvWEVpTW1VdmkvZ1NBUm0wallvamkrNXR0OU5U?=
 =?utf-8?B?dldsMURBZWVTTGgvRXNiSG02amJjVlh0WGZMcnFzb0RoSjA1YlMvMW4zUDFX?=
 =?utf-8?B?WHhSYWljaWloc2ljOHBNbEdwSjVGVGJYNTFFWTJPOS9ycmpXMWtuc3JDWXh4?=
 =?utf-8?B?enluUmd3bW8zLy9jUzBoSzB5UUZ4c3BCV3drTGF2SWtwTDBhVkNUVnNxc3BP?=
 =?utf-8?B?QkJBc0dVdStQTTVFSnNPTGlJWDJyV0tnSk9jc21NVDFFdnUvUy9PY2liMzlF?=
 =?utf-8?B?QXBpcGlWMnU4Rk1CY085N3BzbnVuTXdFRzBIcXppMld1dlZSTi9NU2w4Y0xP?=
 =?utf-8?B?V0VpdG8vUk5ieU9ZWWsxN05HRTN2K0YyaXFIWVhCc2xBdG1wSXpEblpUcTZ2?=
 =?utf-8?B?a1k3WENLVU1WNUtDZlpjdXA2MnpxVEtyeFE1Z1ZOa210WG9HVDJCWFpTRUFI?=
 =?utf-8?B?MWdMQURrbUJEVXVkOEhmZDZFY3RNdWd6VU5YTEVnYkVrOUlEU0lVdkViemcx?=
 =?utf-8?B?b3BGSlo5YXVSU0I5anFGM1dmbjRZZWZBRXY4UDBpMS9kejduNkkrMnQvQkZq?=
 =?utf-8?B?NWlwR21CWHIxQjQ4SDdWbngzck1xbGtPUXJrTGRsUjhZdEliTCtFeDZ3WFZP?=
 =?utf-8?B?Z01VdFNaZUovR2lrZk1lYllhcDJjbEtNaDZLN1B4SmNOazByMU1Hek5mSVAw?=
 =?utf-8?B?Mk40VDVRWTRMdFpocSttWXN5TS9FTEdVakVwd2o1MXZFUzJDUkxrVWZ0Vm0r?=
 =?utf-8?B?SE1NRWhsbUFrVlRhM21PQld2RzBvYWdVVUZyZUJDaW5oc0pZQkFqR3REYURo?=
 =?utf-8?B?dXJwWEkwRmsxc2I2VlJCRkptWk5SV2p2R0dIY2FwVUZKSmhWZHNMQ095SnUy?=
 =?utf-8?B?NUhCQ3BOOGo2aDVGSDlSdXBUbGNuY01tb2J6ZkJtS1A0bWI1VFdSejQwY3RP?=
 =?utf-8?B?SHhWLzR2dlZJdGNOWlR1VkduNUtFMnJtdTJRT1E0ZHVBeHpUYkRkL3MwdXU4?=
 =?utf-8?B?ZTZIdHZXRkt1OXgwdmNibEpBb0JUc2NlOSt0N1NBbW5odnRjL29CZHlHU1ZK?=
 =?utf-8?B?Z1AwNFVBelpjcU9mdHhLTEJTd0EvTi9IbFczbTgzYWd1Y2dCc2RrdXRJZzd5?=
 =?utf-8?B?enZzSDVNQU5EQXZ5aDB0dDZFZW1tOVRKV2dnSVFJTHZGWmFkaHhWUEpHVUs4?=
 =?utf-8?B?cmxNdU1RbnhDbGsxc3lsbE1HOFJrN1dpMWNnQURvdWwyL3lJakYveUNybFAv?=
 =?utf-8?B?bXU3MVh0SU1meEwyUndvK2craXBjSGFBdkpOZGhNaFJSL2l5cXdWVGxXTktB?=
 =?utf-8?B?UzZGdXdUNWtZV21DWFhJRG13Q0FSSExIbWJ1eVRFUUFpZHBlaXJIajRoMko2?=
 =?utf-8?B?ZW05YVpIa3dJcTV3ejdNNnJWT01xallVbXNtMDVDdVhxZ2lpalhBaE53U3Fa?=
 =?utf-8?B?UTAwVVVRc045WGdBQUVYTTBaMklQSlRIUFRqM1Qwd3Z2SGFYRFdJdTBDOVA4?=
 =?utf-8?B?R1JOckI3R3lzQVIwWnJicjc3Nll2NktPYlRCMU50b2MvL2p4NFhFaU9RWExK?=
 =?utf-8?B?Q2dEYldvWlVIaUplNmpQNWJDc0x3NytROGc4YjRaMkRYTXM5REI3V2RKa3pQ?=
 =?utf-8?B?S2tzdDY4UXBMYnVTc2hTMk56UG9XdUtIR1hldERTZ0g1KzhxNXJrNERKcGlo?=
 =?utf-8?Q?sLSTRn933eS8EZlUdx?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a381717-80a3-44b8-b6d2-08df578d5e7f
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:47:59.8472
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6yR2St5mt3ScJqrbL7piJh5W//3mdBW+p+W8nG7OHQJNIOKPLu4BAvT0+G7BFobwWKNaLQcTvtWrOTxANHVYsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7302
X-purgate-ID: tlsNG-4011c0/1796996887-516C6CFC-DEB45700/0/0
X-purgate-type: clean
X-purgate-size: 19514
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rangesets hold the I/O memory, I/O ports and interrupts that a domain may
use, so the values and the order of the calls on them derive from
toolstack and guest requests.  tools/tests/rangeset tests fixed sequences
of additions and removals.

Add a fuzzing harness that takes the calls from its input, and compares
each set with a model after each call that can change it.  The model is a
64-bit mask over 64 numbers, which are the lowest or the highest values
of unsigned long.  The harness checks the members of a set, what
rangeset_report_ranges() and the query functions give, that a call which
fails leaves the set as it was, and that a call fails only with -ENOMEM
and only when it needs a new range.

The harness is built on harness.h of the unit test.  It is built a second
time with -DALLOCATION_FAILURE, for a fuzzing driver that makes
allocations fail: there a call that needs a new range may fail although
no limit is in the way.

rangeset_claim_range() and rangeset_swap() are not called for now.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
 tools/fuzz/Makefile                   |   1 +
 tools/fuzz/rangeset/.gitignore        |   4 +
 tools/fuzz/rangeset/Makefile          |  48 +++
 tools/fuzz/rangeset/rangeset-fuzzer.c | 521 ++++++++++++++++++++++++++
 4 files changed, 574 insertions(+)
 create mode 100644 tools/fuzz/rangeset/.gitignore
 create mode 100644 tools/fuzz/rangeset/Makefile
 create mode 100644 tools/fuzz/rangeset/rangeset-fuzzer.c

diff --git a/tools/fuzz/Makefile b/tools/fuzz/Makefile
index eb70b24624..ed960fc310 100644
--- a/tools/fuzz/Makefile
+++ b/tools/fuzz/Makefile
@@ -3,6 +3,7 @@ include $(XEN_ROOT)/tools/Rules.mk
 
 SUBDIRS-y :=
 SUBDIRS-y += libelf
+SUBDIRS-y += rangeset
 SUBDIRS-y += x86_instruction_emulator
 
 SUBDIRS-$(CONFIG_X86_64) += cpu-policy
diff --git a/tools/fuzz/rangeset/.gitignore b/tools/fuzz/rangeset/.gitignore
new file mode 100644
index 0000000000..ab524688ba
--- /dev/null
+++ b/tools/fuzz/rangeset/.gitignore
@@ -0,0 +1,4 @@
+/libfuzzer-harness
+/list.h
+/rangeset.c
+/rangeset.h
diff --git a/tools/fuzz/rangeset/Makefile b/tools/fuzz/rangeset/Makefile
new file mode 100644
index 0000000000..7982e92e78
--- /dev/null
+++ b/tools/fuzz/rangeset/Makefile
@@ -0,0 +1,48 @@
+XEN_ROOT = $(CURDIR)/../../..
+include $(XEN_ROOT)/tools/Rules.mk
+
+# The harness is built on the environment of the rangeset unit test.
+UNIT_TEST := $(XEN_ROOT)/tools/tests/rangeset
+
+OBJS := rangeset.o rangeset-fuzzer.o rangeset-fuzzer-allocfail.o
+
+.PHONY: all
+all: $(OBJS)
+
+.PHONY: clean
+clean:
+	$(RM) -- *.o $(DEPS_RM) libfuzzer-harness list.h rangeset.h rangeset.c
+
+.PHONY: distclean
+distclean: clean
+	$(RM) -- *~
+
+.PHONY: install
+install: all
+
+.PHONY: uninstall
+
+list.h: $(XEN_ROOT)/xen/include/xen/list.h
+rangeset.h: $(XEN_ROOT)/xen/include/xen/rangeset.h
+list.h rangeset.h:
+	sed -e '/#include/d' <$< >$@
+
+rangeset.c: $(XEN_ROOT)/xen/common/rangeset.c
+	# Remove includes and add the test harness header
+	sed -e '/#include/d' -e '1s/^/#include "harness.h"/' <$< >$@
+
+CFLAGS += -D__XEN_TOOLS__
+CFLAGS += $(APPEND_CFLAGS)
+CFLAGS += $(CFLAGS_xeninclude)
+CFLAGS += -iquote $(UNIT_TEST) -iquote $(CURDIR)
+
+$(OBJS): list.h rangeset.h
+
+# The same harness for a fuzzing driver that makes allocations fail.
+rangeset-fuzzer-allocfail.o: rangeset-fuzzer.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) -DALLOCATION_FAILURE -c -o $@ $<
+
+libfuzzer-harness: rangeset-fuzzer.o rangeset.o
+	$(CC) $(CFLAGS) $(LIB_FUZZING_ENGINE) -fsanitize=fuzzer $^ -o $@
+
+-include $(DEPS_INCLUDE)
diff --git a/tools/fuzz/rangeset/rangeset-fuzzer.c b/tools/fuzz/rangeset/rangeset-fuzzer.c
new file mode 100644
index 0000000000..7dd3af8463
--- /dev/null
+++ b/tools/fuzz/rangeset/rangeset-fuzzer.c
@@ -0,0 +1,521 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Fuzzing harness for rangesets (xen/common/rangeset.c), against a model.
+ *
+ * A rangeset is a set of numbers, kept as a sorted list of inclusive ranges
+ * which neither overlap nor touch.  Xen uses rangesets for the I/O memory,
+ * I/O ports and interrupts a domain may use, so the numbers and the order of
+ * the calls come from toolstack and guest requests: here they come from the
+ * input.
+ *
+ * The input is a small program.  Its first byte picks the 64 numbers the
+ * program works on: 0 to 63, or the 64 highest values of unsigned long.
+ * Each further group of four bytes is one call: the operation, the set, and
+ * two numbers.  The model of a set is a 64-bit mask, one bit per number.
+ * After each call that can change a set, the set is read back in full and
+ * compared with its mask.
+ *
+ * rangeset_claim_range() and rangeset_swap() are not called here, and
+ * rangeset_domain_printk() only prints.
+ *
+ * Built a second time with -DALLOCATION_FAILURE, for a fuzzing driver that
+ * makes allocations fail: there a call that allocates can fail at any time.
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ */
+#include "harness.h"
+
+int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size);
+
+#define NR_SETS    3
+#define NR_NUMBERS 64
+#define MAX_CALLS  256
+
+static struct domain dom;
+static struct rangeset *set[NR_SETS];
+static uint64_t model[NR_SETS];
+/* The limit on the number of ranges of a set, or -1 for none. */
+static int limit[NR_SETS];
+static unsigned long base;
+
+static unsigned long number(unsigned int idx)
+{
+    return base + idx;
+}
+
+/* The mask of the numbers lo to hi; out of range bounds are clipped. */
+static uint64_t span(int lo, int hi)
+{
+    uint64_t m = 0;
+    int i;
+
+    for ( i = lo < 0 ? 0 : lo; i <= hi && i < NR_NUMBERS; i++ )
+        m |= 1ULL << i;
+
+    return m;
+}
+
+static bool bit(uint64_t m, int idx)
+{
+    return idx >= 0 && idx < NR_NUMBERS && ((m >> idx) & 1);
+}
+
+/* The number of ranges that a set with these members has. */
+static unsigned int nr_runs(uint64_t m)
+{
+    unsigned int i, nr = 0;
+
+    for ( i = 0; i < NR_NUMBERS; i++ )
+        nr += bit(m, i) && !bit(m, (int)i - 1);
+
+    return nr;
+}
+
+/* The first range of m which starts at or above from, or false. */
+static bool next_run(uint64_t m, unsigned int from,
+                     unsigned int *lo, unsigned int *hi)
+{
+    unsigned int i;
+
+    for ( i = from; i < NR_NUMBERS && !bit(m, i); i++ )
+        ;
+    if ( i == NR_NUMBERS )
+        return false;
+    *lo = i;
+    while ( bit(m, i + 1) )
+        i++;
+    *hi = i;
+
+    return true;
+}
+
+/* No spare range is left in a set with members m and limit lim. */
+static bool at_limit(uint64_t m, int lim)
+{
+    return lim >= 0 && nr_runs(m) >= (unsigned int)lim;
+}
+
+/*
+ * Adding lo..hi to m needs a new range, unless the range holding or ending
+ * just below lo can be extended, or a range starting inside lo..hi can.
+ * (A range starting just above hi does not help: the new range is made
+ * first and joined with it afterwards.)
+ */
+static bool add_needs_range(uint64_t m, int lo, int hi)
+{
+    return !(m & span(lo - 1, hi));
+}
+
+/* Removing lo..hi from m needs a new range when it splits one in two. */
+static bool remove_needs_range(uint64_t m, int lo, int hi)
+{
+    return lo > 0 && hi < NR_NUMBERS - 1 &&
+           (m & span(lo - 1, hi + 1)) == span(lo - 1, hi + 1);
+}
+
+struct report {
+    unsigned int nr;
+    unsigned long s[NR_NUMBERS + 1], e[NR_NUMBERS + 1];
+};
+
+static int cf_check collect(unsigned long s, unsigned long e, void *ctxt)
+{
+    struct report *rep = ctxt;
+
+    if ( rep->nr <= NR_NUMBERS )
+    {
+        rep->s[rep->nr] = s;
+        rep->e[rep->nr] = e;
+    }
+    rep->nr++;
+
+    return 0;
+}
+
+/*
+ * What rangeset_report_ranges() must give for members m and the window
+ * lo..hi: each range of m that reaches into the window, cut to the window,
+ * in ascending order.
+ */
+static void check_report(unsigned int k, uint64_t m, unsigned int lo,
+                         unsigned int hi, unsigned long s, unsigned long e)
+{
+    struct report rep = {};
+    unsigned int nr = 0, from = 0, rlo, rhi;
+
+    if ( rangeset_report_ranges(set[k], s, e, collect, &rep) )
+        /* not a property: collect() never returns an error */
+        abort();
+
+    while ( next_run(m & span(lo, hi), from, &rlo, &rhi) )
+    {
+        /*
+         * A report gives exactly the ranges of the set inside the window,
+         * lowest first, with their true bounds.
+         */
+        if ( nr >= rep.nr || rep.s[nr] != number(rlo) ||
+             rep.e[nr] != number(rhi) )
+            abort();
+        nr++;
+        from = rhi + 1;
+    }
+
+    /*
+     * A report gives no range that the set does not have.
+     */
+    if ( nr != rep.nr )
+        abort();
+}
+
+/* The members of a set among the 64 numbers, one query for each. */
+static uint64_t members(unsigned int k)
+{
+    uint64_t m = 0;
+    unsigned int i;
+
+    for ( i = 0; i < NR_NUMBERS; i++ )
+        if ( rangeset_contains_singleton(set[k], number(i)) )
+            m |= 1ULL << i;
+
+    return m;
+}
+
+/* Compare set k with its model, in full. */
+static void check_set(unsigned int k)
+{
+    /*
+     * The set holds exactly the numbers that the calls so far put in it.
+     */
+    if ( members(k) != model[k] )
+        abort();
+
+    /*
+     * The set holds no number outside the 64, and its ranges are sorted and
+     * joined: a full report is the ranges of the model.
+     */
+    check_report(k, model[k], 0, NR_NUMBERS - 1, 0, ~0UL);
+
+    /*
+     * A set is empty exactly when it has no member.
+     */
+    if ( rangeset_is_empty(set[k]) != !model[k] )
+        abort();
+}
+
+/*
+ * The result of a call that changes one range of set k.  It succeeds and
+ * the set is `after`, or it fails with -ENOMEM and the set stays as it was.
+ * It may fail only when it needs a new range, and then it must fail when
+ * the limit leaves none; with no limit in the way it fails only when an
+ * allocation is refused, which happens in the allocation-failure target
+ * alone.
+ */
+static void check_change(unsigned int k, int rc, uint64_t after, bool needs)
+{
+    bool none_left = needs && at_limit(model[k], limit[k]);
+
+    if ( rc == 0 )
+    {
+        /*
+         * A call that needs a range the limit does not leave must fail.
+         */
+        if ( none_left )
+            abort();
+        model[k] = after;
+    }
+    else
+    {
+        /*
+         * The only error is -ENOMEM, and only for a call that needs a new
+         * range.
+         */
+        if ( rc != -ENOMEM || !needs )
+            abort();
+#ifndef ALLOCATION_FAILURE
+        /*
+         * No allocation is refused here, so the limit is the only cause.
+         */
+        if ( !none_left )
+            abort();
+#endif
+    }
+
+    /* A failed call leaves the set as it was: checked against the model. */
+    check_set(k);
+}
+
+/*
+ * rangeset_merge() and rangeset_subtract() work through the ranges of set j
+ * in ascending order and stop at the first one that fails.  Set k must end
+ * as it is after some number of those steps: after all of them when the call
+ * succeeds, and before a step that needs a new range when it fails.
+ */
+static void check_combine(unsigned int k, unsigned int j, int rc, bool add)
+{
+    uint64_t m = model[k], got = members(k);
+    unsigned int from = 0, lo, hi;
+    bool found = false, stopped = false;
+
+    while ( !stopped && next_run(model[j], from, &lo, &hi) )
+    {
+        bool needs = add ? add_needs_range(m, lo, hi)
+                         : remove_needs_range(m, lo, hi);
+
+        /*
+         * A step that needs a new range fails when the limit leaves none,
+         * and the call cannot get past it.  It can also fail when an
+         * allocation is refused, which happens in the allocation-failure
+         * target alone.
+         */
+        if ( needs )
+        {
+            stopped = at_limit(m, limit[k]);
+#ifdef ALLOCATION_FAILURE
+            if ( rc == -ENOMEM && got == m )
+                found = true;
+#endif
+            if ( stopped )
+            {
+                found = found || (rc == -ENOMEM && got == m);
+                break;
+            }
+        }
+
+        m = add ? m | span(lo, hi) : m & ~span(lo, hi);
+        from = hi + 1;
+    }
+
+    if ( !stopped && rc == 0 && got == m )
+        found = true;
+
+    /*
+     * The call ends at the step that the limit stops, with -ENOMEM and set k
+     * as it was before that step.  With no limit in the way it succeeds, and
+     * set k holds each member of both sets (merge), or none of set j
+     * (subtract).
+     */
+    if ( !found )
+        abort();
+
+    model[k] = got;
+    check_set(k);
+}
+
+struct consume {
+    unsigned int k;
+    unsigned int left; /* how many numbers the call still takes */
+    int last;          /* what the callback returned last */
+};
+
+/* Take numbers from the low end of the lowest range, as the model does. */
+static int cf_check consume(unsigned long s, unsigned long e, void *ctxt,
+                            unsigned long *c)
+{
+    struct consume *con = ctxt;
+    unsigned int lo, hi, len, take;
+
+    /*
+     * The callback is not called again once it returned a value other than
+     * zero, which it does when it has taken all the numbers it wants.
+     */
+    if ( con->last )
+        abort();
+
+    /*
+     * Each call gets the lowest range that is left in the set.
+     */
+    if ( !next_run(model[con->k], 0, &lo, &hi) || s != number(lo) ||
+         e != number(hi) )
+        abort();
+
+    len = hi - lo + 1;
+    take = con->left < len ? con->left : len;
+    /*
+     * Not the number ~0UL itself: the start of a range cannot move past
+     * it, and no range that Xen consumes reaches it.
+     */
+    if ( e == ~0UL && take == len )
+        take--;
+
+    model[con->k] &= ~span(lo, lo + take - 1);
+    con->left -= take;
+    *c = take;
+
+    /* Go on only after a whole range, so that each call makes progress. */
+    con->last = take < len || !con->left;
+
+    return con->last;
+}
+
+static bool new_set(unsigned int k)
+{
+    set[k] = rangeset_new(&dom, "fuzz", RANGESETF_no_print);
+    model[k] = 0;
+    limit[k] = -1;
+
+    return set[k];
+}
+
+int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
+{
+    unsigned int k, calls;
+
+    if ( !size )
+        return 0;
+
+    base = (data[0] & 1) ? ~0UL - (NR_NUMBERS - 1) : 0;
+    data++;
+    size--;
+
+    rangeset_domain_initialise(&dom);
+    for ( k = 0; k < NR_SETS; k++ )
+        if ( !new_set(k) )
+            /* Expected with -DALLOCATION_FAILURE only. */
+            goto out;
+
+    for ( calls = 0; size >= 4 && calls < MAX_CALLS;
+          calls++, data += 4, size -= 4 )
+    {
+        unsigned int j = data[1] / NR_SETS % NR_SETS;
+        unsigned int lo = data[2] % NR_NUMBERS, hi = data[3] % NR_NUMBERS;
+        unsigned long s, e;
+        bool needs;
+        int rc;
+
+        k = data[1] % NR_SETS;
+        if ( lo > hi )
+        {
+            unsigned int t = lo;
+
+            lo = hi;
+            hi = t;
+        }
+        s = number(lo);
+        e = number(hi);
+
+        switch ( data[0] % 13 )
+        {
+        case 0:
+            needs = add_needs_range(model[k], lo, hi);
+            rc = rangeset_add_range(set[k], s, e);
+            check_change(k, rc, model[k] | span(lo, hi), needs);
+            break;
+
+        case 1:
+            needs = remove_needs_range(model[k], lo, hi);
+            rc = rangeset_remove_range(set[k], s, e);
+            check_change(k, rc, model[k] & ~span(lo, hi), needs);
+            break;
+
+        case 2:
+            needs = add_needs_range(model[k], lo, lo);
+            rc = rangeset_add_singleton(set[k], s);
+            check_change(k, rc, model[k] | span(lo, lo), needs);
+            break;
+
+        case 3:
+            needs = remove_needs_range(model[k], lo, lo);
+            rc = rangeset_remove_singleton(set[k], s);
+            check_change(k, rc, model[k] & ~span(lo, lo), needs);
+            break;
+
+        case 4:
+            /*
+             * A range is contained when each of its numbers is a member.
+             */
+            if ( rangeset_contains_range(set[k], s, e) !=
+                 ((model[k] & span(lo, hi)) == span(lo, hi)) )
+                abort();
+            break;
+
+        case 5:
+            /*
+             * A range overlaps when one or more of its numbers is a member.
+             */
+            if ( rangeset_overlaps_range(set[k], s, e) !=
+                 !!(model[k] & span(lo, hi)) )
+                abort();
+            break;
+
+        case 6:
+            check_report(k, model[k], lo, hi, s, e);
+            break;
+
+        case 7:
+            if ( j == k )
+                break;
+            rc = rangeset_merge(set[k], set[j]);
+            check_combine(k, j, rc, true);
+            /* Merging changes only the first set. */
+            check_set(j);
+            break;
+
+        case 8:
+            if ( j == k )
+                break;
+            rc = rangeset_subtract(set[k], set[j]);
+            check_combine(k, j, rc, false);
+            /* Subtracting changes only the first set. */
+            check_set(j);
+            break;
+
+        case 9:
+            rangeset_purge(set[k]);
+            model[k] = 0;
+            /* A purged set is empty. */
+            check_set(k);
+            break;
+
+        case 10:
+            /* A limit may only be set on an empty set. */
+            if ( model[k] )
+                break;
+            limit[k] = data[2] % 4;
+            rangeset_limit(set[k], limit[k]);
+            break;
+
+        case 11:
+        {
+            struct consume con = { .k = k, .left = data[2] % NR_NUMBERS };
+
+            /* The callback must take at least one number each time. */
+            if ( !con.left )
+                break;
+            rc = rangeset_consume_ranges(set[k], consume, &con);
+            /*
+             * The call returns what the callback returned last, or 0 when
+             * the set was empty.  That it took exactly the numbers that the
+             * callback said it took is checked against the model after it.
+             */
+            if ( rc != con.last )
+                abort();
+            check_set(k);
+            break;
+        }
+
+        case 12:
+            rangeset_destroy(set[k]);
+            if ( !new_set(k) )
+                /* Expected with -DALLOCATION_FAILURE only. */
+                goto out;
+            check_set(k);
+            break;
+        }
+    }
+
+ out:
+    rangeset_domain_destroy(&dom);
+    for ( k = 0; k < NR_SETS; k++ )
+        set[k] = NULL;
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
-- 
2.47.3


