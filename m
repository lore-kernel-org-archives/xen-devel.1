Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AC8606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T54mFqSa
Received: from list by lists.xenproject.org with outflank-mailman.1523948.1710480 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0yt-0003HB-Us; Fri, 11 Dec 2026 13:48:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523948.1710480; Fri, 11 Dec 2026 13:48:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0yt-0003Gy-Rq; Fri, 11 Dec 2026 13:48:15 +0000
Received: by outflank-mailman (input) for mailman id 1523948;
 Fri, 11 Dec 2026 13:48:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xc0ys-00033O-PE
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 13:48:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc0ys-004p1H-5D
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:48:14 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff16-e002-0a2a0a5209dd-0a2a4501c65c-24
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:14 +0100
Received: from [40.107.200.6]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff1a-5bcc-0a2a45010019-286bc8060d21-4
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:13 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by PH8PR12MB7302.namprd12.prod.outlook.com
 (2603:10b6:510:221::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:48:08 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 13:48:08 +0000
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
 b=SKvWNvvBC40LhNryuEqVSjWKvboQgOaYk7AR5VXwLkXAzEsGSW9HzV3RmCTgs3RFZg84dDmyBWf2SF7IDcEhQsUsMuBmCGKfyCW5AuOeBjIDqDFK2rHa+s/fM4xfEoidAY2aIMF251bzUDaJI40eaWcyfSDWtTa9wdHCeDtfjYg4ggbLJDsWJ1CqAVRhlAGodKzKi4QoMnS6vxl53DQ7EMOdCSFsT02jkCQ6TmMpQwDVABaJYK8knclst0SDB8J7b+GuuGHBFl53YOA6kz4xpSG2HomP/RSHEg1WaI7Xn0Clr5ju72hJ/sQtYtpRcR53C7CmVgyB33GDvOhK9lwFxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oIhTqRrnC8EoERp2IJXv6vocJC46szpS7+1d5IhXjfI=;
 b=ZV7FNfz2AG5NgAi3FQJFu3CJYN4nwbkW6apdeq+tneEjYZIAxhCzSSsnoupcZIU6O4NvMvdgcIhZJFL0LGTz2UrR8s+k8MGqga+2r9BfAEtgK8t+KjrYhX8QOHrls9wq0g7Ub9mL5CsA0fbEVf1NWtA2VbV/DrpJoSGelispU+toqrgr32knFMRIASb5hrP5gtTliJa3N7nKJnO9R7DUFGoW54kFg1Rr9QNto3bU9JhtSOB8d+w48GCjI1fAzKQg4JYNX/RLehV/ii5+X+7mMyh0L58ZJtXJ5yM3yWWqneg9b134LYQchPzOPjoMqCY7jFW52WcOBtUIvKr/qChGkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oIhTqRrnC8EoERp2IJXv6vocJC46szpS7+1d5IhXjfI=;
 b=T54mFqSa1jnQ3BSKW9FP/Oz2k+kS9aVQjgT78n1Xk8daUP5yh7fOdSP2pORXQKLlrCYHt/cYCs2x29bZog7ha2KXrTfPkSDA1W95KjH60hOfB3TA6VRFIbuY/WsCJgX/Ete4JmvOC+P9ZUK+KHN08GuA7AUDVH2/04oKDc44ypE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH 4/6] tools/fuzz: add a harness for PDX compression
Date: Fri, 11 Dec 2026 14:47:30 +0100
Message-ID: <20261211134732.68134-5-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211134732.68134-1-roger.pau@amd.com>
References: <20261211134732.68134-1-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPH0EPF000005F5.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::62e) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|PH8PR12MB7302:EE_
X-MS-Office365-Filtering-Correlation-Id: c7c32da0-bb3f-471a-5860-08df578d6350
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|5023799004|6133799003|3023799007|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	NUHpt/WRY0y9HV2F1iPRAyOSrM902sTqt5DjCv49SdWsqt0bPwoWDmq7Ut06PncCvrEa+94qtAOyUDZbKP7FkqphEJnqhhHdM5r+Ps8CMld2faYaNonkPW1HBTLr4ekLHUFkv8dZepLj54aN4TiXxPxQXPmjBKQIqfse+mHTmIrK3qFVfw8eABx87986lDGF9Nr/cHzEwOwmyFM9M53jKs5zXDRhwGYGihbp7lXbeZK7U84wggulcRfrgCnTczQddYb4HOHdkwoehMIZuuZqWgnfJ1bwU4guW82fY+2YmPlshlURmK5stdidXhl0Wb1AXiQ1M91bEqDpuPznmr4K1FCX6rCHr1ENxPXiXQNREOsnlxbqtr+EgBiQgGB6q8yUl0u5EqrOgAruJiqrL+ktWEaYBVE8KOiTgQFQPTAaD6DwOMjxGHPuPW0/bmgByYKhrigYyiYCn3CHm136cQoKN7qS5KUcU0Le3RVHQQDCnqBw7I86pL/soTQDAOp2tXM0P0Eq4fiCfJ9DokNUSA5FDMMOjk9m7cEokEG+1fE49iUCPDoferTlGGJERupjwnnYqQxAYZ8x0ZBkJfhnctpYwywpQ8dEGPHh1QU3UK+js1QkfSitFAwhO25di9/NTpD8A5MGm2Cu86iLgZJ5jP2mmrkcu1xwPdmqop2JBjhdEMk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dndqbHVwdGNZSTBUaU4zQUUyWmVMc3hSbmI4YlZ2SEJaVGNON2NwSktIYTdV?=
 =?utf-8?B?YVFOYkJxN1RhSEt4RFUrZzVBdEkwbituSWJFQnFUZGo2MXdibUpFODZkc01N?=
 =?utf-8?B?QnV6OW02YzhJcTZpNlRJVmJmTDVwUFU1MTdIMUNuWlpyUzJzS2dBZTBLamRh?=
 =?utf-8?B?cS9wWlBvN1lFaW1Pb3JkQjVOOG1yMEhLVVE4eDJscytVcW5yQ2dVakNlem5M?=
 =?utf-8?B?OElOeEZab2hqd2wyV044dVZHVlptUnlaNFlKN1ltUVp2UzAwc3FaNXppMkhD?=
 =?utf-8?B?aU5ZZG52TWhva0VmR05zZDlaVkRuMUowV0k5eXorR2RGVnhBYlFPeVRLcVYw?=
 =?utf-8?B?NlA0Qk5HN3FJYXNlZ1RrYnc0SXRsSFIvTEgyNWNZTlltOUpBbnhQQ3htRWNu?=
 =?utf-8?B?alcyQnZnb05NMEU0eUhmUCtoblkzM3dUaDBueGJiV1BvdVZYTG1xb01QeFB0?=
 =?utf-8?B?QlltMW85c1RtZGZ4N3g2MURKa2lmcVIvRDNxRHRybForYmR6VnNiNVJxTVE5?=
 =?utf-8?B?b3NCa2ttczNNYkxzWnpyTjdwSEVPanB4Z0xSdGF5YmtYZUZZL2NEWmlUdmFG?=
 =?utf-8?B?WXBoZG83Q2E1dFhMSjZyMTZ2akxVQmVIK05mKzJOcEZJWFZNdXFwYnY2ZFdS?=
 =?utf-8?B?TWpGRzJFa0FsUXdkY2hBbDh2KzZLQi9DK1hlOFZrUDBiR29ETmxtOWprYmxr?=
 =?utf-8?B?MThnNDRmajdqZmc3TXJ2ZWQxajdWUEFsalZYWmdKU0JoNlJIV2pZRnpacmhY?=
 =?utf-8?B?UXF4WkhKbTAxcTFmTGdSREliTVcweC9RYXlhaHdEMnNZaWdIZ1dIdWZEdGdm?=
 =?utf-8?B?RE9ZekpPbmJXbFlIVG5BQmE4S0tGZDVzdHFya01HdFpZMHJwb3RITG5QTThl?=
 =?utf-8?B?RzVZeEQreitlSy8wNkV4dkN5NWJOeXFWL2ZWaEFkVFRyNDNLNVJnVTJXU09y?=
 =?utf-8?B?K05ZOTY1NkxJMmJER1lZMnRlYU9FYWREaFFLaWpnRFVHZEFxUUx2bmF4THdo?=
 =?utf-8?B?Zmk0MjcxbCthakJyOHVNcG9Hb2oyQlc1RGlBamtydjcyQXpYdXlhZXJJN3hO?=
 =?utf-8?B?ZGdNZFFINTNFUHBaQ3kyZkxrK2g1eDRtdmNIWjFEMmMrMHQzUmtPRENOK05P?=
 =?utf-8?B?bzBscEhIM3FiRUJLVDhYcGNPcmovcEVEVENPeWZ0dC96MHhRWnVFWVlvUDRn?=
 =?utf-8?B?OWxJMGcyRlNlSmpOa3pBQ1U5c0pwZk9xeGdhNnh4d1JHSzc5RDBvK2FNQWNv?=
 =?utf-8?B?cnR3RXZMblYvRTNSTGxrenJiaFdENzlCL1QxQkV6SlJMSzF2L3ZrcUJUZ0Nr?=
 =?utf-8?B?NFAxR0pZdG91N21QaGJSQ2tiSDJiQlFXTDd2TnpxWVNjZkcwNXd5ajlQaW0r?=
 =?utf-8?B?N3VPQWhiTm92R3FvYS9CVWx6SElBVTF6RnpxNnhycW5UR3dGaHRWVGw2alQx?=
 =?utf-8?B?MXFrQzBCT0ZZQkZiMnNuYlJBNm5oQnRQUUErcmRjK2g1c3owK1JSZTV0WHpm?=
 =?utf-8?B?MzRQT0wra2tmdW14TFJmMENGWkJQVnhaRXVldDFkOTlJb01LU3k4YTE2WkJz?=
 =?utf-8?B?T2Y5VUlsRjlodktETjNWWCtMNWxlbFhTSUxmKzA5d2lDbUdyQ25FUmFRR3Fr?=
 =?utf-8?B?Vlc4VFFSd3F1YkIxVmtvcVFDdkczbGRiRUhYREVVSVVIRk5LaFBVQ1FRNHdv?=
 =?utf-8?B?VEJBN2tYTDVwQXRuNVMxOVBkeU1xOVR2cFc4aW9MdW1Lc1pucU94VlBQTmVF?=
 =?utf-8?B?M3JmL3VIWHdpRHZSWGZKdnh1WURQY25KdWYrMnV5VllTbHJ0am5FTjJPbXRU?=
 =?utf-8?B?VnRmWUw3WjdET2JqSHJxU25ESlpRelcyNUFhdnpON2FmVUZ5cGxvK2JiUmdT?=
 =?utf-8?B?MS9JM2IySUZ6T2pJbEN5QUQybjhFUTdZRThYMEgxK1k4enc4M1FQV1Z3N1B5?=
 =?utf-8?B?ajBmR1kyaklXdUV4bDlhK0JZQnB0cGFTbUlYY1VUYlZLQ2I1ODFaQjkxOG9p?=
 =?utf-8?B?OUFKNkpSM0UvNWRNeStwQisrK3pVTnNlS2prYjlHbS9GaEtvMUZTTnVSMDdW?=
 =?utf-8?B?LzdFR0ZKT1F5R0l0cVQ0YzUrSWNHMjdKZUdwWmNiSlpZZlVlTXRMV2YyWlQr?=
 =?utf-8?B?aEFxTXhaT2gxT2RiUldqeHBKTGFpVDhZME5JUldPT2w1L2xEMEd4emd6WXVl?=
 =?utf-8?B?cWh3RUIyU1hOZTBvUVpQbVFueEs3SWJUc3hUT0pad0hWSjNKL0h3cXJlbllB?=
 =?utf-8?B?NFlDbzg5K1pzblRuOUhaaFRJb1BLQlNxd3NIdE1SRlVDSmNuMTZPYnZETXlo?=
 =?utf-8?Q?ZfO2GW4aWyVMICIbwf?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7c32da0-bb3f-471a-5860-08df578d6350
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:48:07.9649
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x/x7EyjNlAdLNRziMcopew9pbAhDNl0h0usQq81rQsI3d606Ls8Fc/3FM2meoAlXCO43cGTTsPiuSjvetWeA+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7302
X-purgate-ID: tlsNG-d62444/1796996894-4E5455FD-693777BD/0/0
X-purgate-type: clean
X-purgate-size: 10651
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PDX compression is set up at boot from the memory map of the machine.  A
wrong translation between a page frame and its PDX would make Xen use
the wrong entry of the frame table or the wrong page of the direct map.
tools/tests/pdx tests the first and the last page frame of each region of
a few memory maps.

Add a fuzzing harness that takes the memory map from its input: up to 20
regions in any order, overlapping or not, and the address that
compression starts from.  It registers the regions and sets compression
up as the x86 and Arm code does.  Then, for page frames inside the
regions, it checks that a region which was registered can use the
compression, that a region stays in one piece, that no page frame moves
up, that no two page frames get the same PDX, that each translation can
be undone, and that the direct map uses the same compression.

As the unit test, the harness includes pdx.c and is built once for each
compression scheme, on harness.h of the unit test.  The messages of
pdx.c are compiled out, because a fuzzing harness should not write.

In a 32-bit build the page frames stay below 2^28, which is what the 40
bits of an Arm32 physical address allow, and the translations of the
direct map are not checked: they give an unsigned long, and only 64-bit
Xen uses them.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
 tools/fuzz/Makefile         |   1 +
 tools/fuzz/pdx/.gitignore   |   2 +
 tools/fuzz/pdx/Makefile     |  43 ++++++++
 tools/fuzz/pdx/pdx-fuzzer.c | 207 ++++++++++++++++++++++++++++++++++++
 4 files changed, 253 insertions(+)
 create mode 100644 tools/fuzz/pdx/.gitignore
 create mode 100644 tools/fuzz/pdx/Makefile
 create mode 100644 tools/fuzz/pdx/pdx-fuzzer.c

diff --git a/tools/fuzz/Makefile b/tools/fuzz/Makefile
index 3b1148a874..cd128c92a7 100644
--- a/tools/fuzz/Makefile
+++ b/tools/fuzz/Makefile
@@ -3,6 +3,7 @@ include $(XEN_ROOT)/tools/Rules.mk
 
 SUBDIRS-y :=
 SUBDIRS-y += libelf
+SUBDIRS-y += pdx
 SUBDIRS-y += rangeset
 SUBDIRS-y += vpci
 SUBDIRS-y += x86_instruction_emulator
diff --git a/tools/fuzz/pdx/.gitignore b/tools/fuzz/pdx/.gitignore
new file mode 100644
index 0000000000..acd6447d57
--- /dev/null
+++ b/tools/fuzz/pdx/.gitignore
@@ -0,0 +1,2 @@
+/libfuzzer-harness-*
+/pdx.h
diff --git a/tools/fuzz/pdx/Makefile b/tools/fuzz/pdx/Makefile
new file mode 100644
index 0000000000..875d3d1b3f
--- /dev/null
+++ b/tools/fuzz/pdx/Makefile
@@ -0,0 +1,43 @@
+XEN_ROOT = $(CURDIR)/../../..
+include $(XEN_ROOT)/tools/Rules.mk
+
+# The harness is built on the environment of the PDX unit test.
+UNIT_TEST := $(XEN_ROOT)/tools/tests/pdx
+
+# One object for each compression scheme, as the unit test.
+OBJS := pdx-mask-fuzzer.o pdx-offset-fuzzer.o
+
+.PHONY: all
+all: $(OBJS)
+
+.PHONY: clean
+clean:
+	$(RM) -- *.o $(DEPS_RM) libfuzzer-harness-* pdx.h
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
+pdx.h: $(XEN_ROOT)/xen/include/xen/pdx.h
+	sed -e '/^#[[:space:]]*include/d' <$< >$@
+
+CFLAGS += -D__XEN_TOOLS__
+CFLAGS += $(APPEND_CFLAGS)
+CFLAGS += $(CFLAGS_xeninclude)
+CFLAGS += -iquote $(UNIT_TEST) -iquote $(CURDIR)
+
+pdx-mask-fuzzer.o: CFLAGS += -DCONFIG_PDX_MASK_COMPRESSION
+pdx-offset-fuzzer.o: CFLAGS += -DCONFIG_PDX_OFFSET_COMPRESSION
+
+$(OBJS): pdx-%-fuzzer.o: pdx-fuzzer.c pdx.h
+	$(CC) $(CPPFLAGS) $(CFLAGS) -c -o $@ $<
+
+libfuzzer-harness-%: pdx-%-fuzzer.o
+	$(CC) $(CFLAGS) $(LIB_FUZZING_ENGINE) -fsanitize=fuzzer $^ -o $@
+
+-include $(DEPS_INCLUDE)
diff --git a/tools/fuzz/pdx/pdx-fuzzer.c b/tools/fuzz/pdx/pdx-fuzzer.c
new file mode 100644
index 0000000000..a283952ec8
--- /dev/null
+++ b/tools/fuzz/pdx/pdx-fuzzer.c
@@ -0,0 +1,207 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Fuzzing harness for PDX compression (xen/common/pdx.c and
+ * xen/include/xen/pdx.h).
+ *
+ * Xen keeps one entry in its frame table, and one page in its direct map, for
+ * each page frame of RAM.  A PDX is the index of a page frame in the frame
+ * table.  When the RAM of a machine is in regions that are far apart, PDX
+ * compression leaves out the holes between them, so that the frame table and
+ * the direct map need no memory for the holes.  The regions are the memory
+ * map that the firmware gives Xen at boot.
+ *
+ * The input is a memory map: its first byte picks the address that
+ * compression starts from, and each further group of eight bytes is one
+ * region, in any order and overlapping or not.  The harness registers the
+ * regions and sets compression up, as the x86 and Arm set-up code does, and
+ * then checks the translations of page frames inside the regions.
+ *
+ * Built twice, as the unit test in tools/tests/pdx builds pdx.c: with
+ * -DCONFIG_PDX_MASK_COMPRESSION and with -DCONFIG_PDX_OFFSET_COMPRESSION.
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ */
+#include <stdio.h>
+
+/*
+ * pdx.c says what it chose with printk(), which the header of the unit test
+ * turns into printf().  A fuzzing harness writes nothing, so the calls go
+ * away.
+ */
+#undef printf
+#define printf(...) ((void)0)
+
+#include "harness.h"
+
+#include "../../../xen/common/pdx.c"
+
+int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size);
+
+/* More regions than pdx.c keeps, to reach "too many regions". */
+#define MAX_REGIONS (MAX_RANGES + 4)
+/*
+ * Page frames below 2^40, that is physical addresses of up to 52 bits.  Where
+ * an unsigned long has 32 bits, below 2^28: the 40 bits of an Arm32 address.
+ */
+#define MAX_ORDER_PFN (BITS_PER_LONG > 40 ? 40 : 28)
+#define MAX_PFN     ((uint64_t)1 << MAX_ORDER_PFN)
+#define NR_SAMPLES  3
+
+static struct region {
+    unsigned long start, pages;      /* in page frames */
+    unsigned long sample[NR_SAMPLES];
+} regions[MAX_REGIONS];
+static unsigned int nr_regions;
+
+/*
+ * Where compression starts: nowhere special, 1 MiB, 4 GiB or above every
+ * region.
+ */
+static const paddr_t bases[4] = {
+    0, (paddr_t)1 << 20, (paddr_t)1 << 32, pfn_to_paddr(MAX_PFN),
+};
+
+static int cf_check cmp_pfn(const void *a, const void *b)
+{
+    unsigned long l = *(const unsigned long *)a, r = *(const unsigned long *)b;
+
+    return l < r ? -1 : l > r;
+}
+
+int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
+{
+    unsigned long pfns[MAX_REGIONS * NR_SAMPLES];
+    unsigned int i, j, nr_pfns = 0;
+    paddr_t base;
+    bool compressed;
+
+    if ( !size )
+        return 0;
+
+    base = bases[data[0] & 3];
+    data++;
+    size--;
+
+    nr_regions = 0;
+    pfn_pdx_compression_reset();
+
+    for ( ; size >= 8 && nr_regions < MAX_REGIONS; data += 8, size -= 8 )
+    {
+        struct region *r = &regions[nr_regions];
+        uint64_t start = (uint64_t)(data[0] | (data[1] << 8) | (data[2] << 16))
+                         << (data[3] % 18);
+        uint64_t pages = ((data[4] | (data[5] << 8)) + (uint64_t)1)
+                         << (data[6] % 20);
+
+        if ( start + pages > MAX_PFN )
+            /* Expected: past the widest physical address. */
+            continue;
+        r->start = start;
+        r->pages = pages;
+
+        /* The first and the last page frame, and one that the input picks. */
+        r->sample[0] = r->start;
+        r->sample[1] = r->start + r->pages - 1;
+        r->sample[2] = r->start + (data[7] * 0x01010101UL) % r->pages;
+
+        pfn_pdx_add_region(pfn_to_paddr(r->start), pfn_to_paddr(r->pages));
+        nr_regions++;
+    }
+
+    /* Expected: false, when the memory map gains nothing from compression. */
+    compressed = pfn_pdx_compression_setup(base);
+
+    for ( i = 0; i < nr_regions; i++ )
+    {
+        const struct region *r = &regions[i];
+        unsigned long first = pfn_to_pdx(r->start);
+
+        /*
+         * When compression is set up, each region that was registered can
+         * use it.
+         */
+        if ( compressed &&
+             !pdx_is_region_compressible(pfn_to_paddr(r->start), r->pages) )
+            abort();
+
+        for ( j = 0; j < NR_SAMPLES; j++ )
+        {
+            unsigned long pfn = r->sample[j], pdx = pfn_to_pdx(pfn);
+
+            pfns[nr_pfns++] = pfn;
+
+            /*
+             * Without compression a PDX is the page frame number.
+             */
+            if ( !compressed && pdx != pfn )
+                abort();
+
+            /*
+             * A region of RAM stays in one piece: its page frames are as far
+             * from its first one in the frame table as they are in memory.
+             */
+            if ( pdx - first != pfn - r->start )
+                abort();
+
+            /*
+             * Compression only takes holes out: no page frame moves up.
+             */
+            if ( pdx > pfn )
+                abort();
+        }
+    }
+
+    /*
+     * Two page frames of RAM never get the same PDX, and the PDXes are in the
+     * order of the page frames.
+     */
+    qsort(pfns, nr_pfns, sizeof(pfns[0]), cmp_pfn);
+    for ( i = 1; i < nr_pfns; i++ )
+        if ( pfns[i] != pfns[i - 1] &&
+             pfn_to_pdx(pfns[i]) <= pfn_to_pdx(pfns[i - 1]) )
+            abort();
+
+    for ( i = 0; i < nr_pfns; i++ )
+    {
+        unsigned long pfn = pfns[i], pdx = pfn_to_pdx(pfn);
+        /* An address in the page frame, not at its start. */
+        unsigned long off = (pfn * 0x9e5UL) & (PAGE_SIZE - 1);
+        paddr_t ma = pfn_to_paddr(pfn) + off;
+
+        /*
+         * The translation of a page frame of RAM can be undone.
+         */
+        if ( pdx_to_pfn(pdx) != pfn )
+            abort();
+
+        if ( BITS_PER_LONG < 64 )
+            /* Expected: only 64-bit Xen has a direct map of all RAM. */
+            continue;
+
+        /*
+         * The direct map uses the same compression as the frame table: an
+         * address is at its offset in the page of its PDX.
+         */
+        if ( maddr_to_directmapoff(ma) != pfn_to_paddr(pdx) + off )
+            abort();
+
+        /*
+         * An offset in the direct map translates back to its address.
+         */
+        if ( directmapoff_to_maddr(pfn_to_paddr(pdx) + off) != ma )
+            abort();
+    }
+
+    pfn_pdx_compression_reset();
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


