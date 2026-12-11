Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01977606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uymG7xHh
Received: from list by lists.xenproject.org with outflank-mailman.1523943.1710454 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0yj-0002ZN-7o; Fri, 11 Dec 2026 13:48:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523943.1710454; Fri, 11 Dec 2026 13:48:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0yj-0002ZG-31; Fri, 11 Dec 2026 13:48:05 +0000
Received: by outflank-mailman (input) for mailman id 1523943;
 Fri, 11 Dec 2026 13:48:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xc0yh-0002Yr-CO
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 13:48:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc0yg-00GRBT-P2
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:48:02 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff05-8faa-0a2a0a5109dd-0a2a4509becc-20
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:02 +0100
Received: from [40.93.196.10]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff10-be1a-0a2a45090019-285dc40ad113-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:02 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by PH8PR12MB7302.namprd12.prod.outlook.com
 (2603:10b6:510:221::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:47:57 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 13:47:56 +0000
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
 b=nXsC5QbuCH8RdKtlq4HBwtye2xfYvnzLnxo5ZIKxCTmX0c2WQfkVKlUff+kCrkOPcoVMP99jBDbZ7hLAH2SzlCrtZbLQ5FMBoA/SmnYyNxIh7fffhvRgnt0De2vE2s1DuluvQWXko47G/Uei9MHdnc74kBiytNcTm7et0zmHWZ0ffUK7oDDtBkPwtM1MYmDilSRQtA/bzNRtkn4NAdQTnwOlgxbdFixA69z1x5Xrv0BUJhYagrZYL/yu9oPDQIj8J0UtDGnJpl8iW/k3d/Jrt8P8Np36GlxvGkUrQDkjy0D/SolivIT+/m/0B3X86US7KBzqeqmnXCTF7sDRafINYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rRuRPSokeiC0GRLSFuhSgerN2FsSqqNVeZJF1VoAHT8=;
 b=xsmT6VckUpFpncutkl0ynBlEh6W0s1dDpEQiGZ+cNq+v9RPo66AzNapv0caK7U/HuWcvxNlxtnJYpAgeVtDOav6IKGzyfcFEhl8NIP6Fk47LksZ2JaFvAVLPq04qgRNYD59sSFUcE9SAOtNk/e6IwLSIu85ub/FCaBRWnY1rgXlV9O6AFljoD3hKneXKimckzX1wzh/hgRXiLoMPSHebM4O3xmBNg3ke45GNB8f1ZVV3t4EDYLhhgSxI8hj0mbImj1f65CaMDmokRbNQDnBWl54nTr/u+seTNyO9eW/3Uq19ZH2SteKeXTuHAV4d6b6M+D66E/2Ix86MqxSvb8TQLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rRuRPSokeiC0GRLSFuhSgerN2FsSqqNVeZJF1VoAHT8=;
 b=uymG7xHhtfnNJjvNsb+7lLQP/i4xy3p+CE7eaEbVKqR1fMXMVqTE9tKZTrQbdrj3eVKwJJQJRzxot7vEpLMw8S8II2G/saMOzPouKtqqzJxoKAymyVwwVsgsG/ucIFvANN5vYM8FWpdDPo2AIFJpXiIlkYC91v9f45wYwm/Cbgw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH 1/6] x86emul: move two definitions that the decoder uses to util.c
Date: Fri, 11 Dec 2026 14:47:27 +0100
Message-ID: <20261211134732.68134-2-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211134732.68134-1-roger.pau@amd.com>
References: <20261211134732.68134-1-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPBP307CA0006.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::16) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|PH8PR12MB7302:EE_
X-MS-Office365-Filtering-Correlation-Id: 39887173-ffab-4ea4-7099-08df578d5c7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|6133799003|3023799007|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261022075727099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	SOEn2uCgzyuracoLd5fDc/5Ni+hiR0mhHMAyJ1h13/BGeI0CmwbJ3D92vIWLXN1qKp7lzzp/556zEUrf52a59x4KCOkMDUMUG/dUJj9gApFiR395M/ieABa82XdxRj0LyvbkjmuDr05pnQjqiQx4MqTJSiVqD9yVnh7CZDN3y3NIfnGXc1sWnyxAelKMW6L1ZzKgLxne/3HgsAdM/zcpHEPKtGpEHBRx1w+6otGxzUs3+hNr9qNBIw7PFQDBcaa1VZwVXTORxOno9vfakIpLTMabMCYBt/EUhoHgt9cuPT3pPQhCsLjE8KhEYP22Aid2s56V6TDVnNDSaW2NLLAmFwo5KkAjmdxKn+u9PsHuz77rDCm83Cqk8kbdj9zDf9cZ8p+LgF3kwIagef2tOFzG8XcFffPGwYC84djYxeowpNOlt+dLxFEIY9KMLlWphrMza+26emWTfSGlvw9QQ72y/Fq96EVpUyMwM+yGUGFLTf0a2BloXX06h+ybVI4wbxtD42Oeg3h1SiSkJoJc9zfJF8OxyNcpdQOq+Xms99KB3QVGulPniZlxVgTeTnfx1O7l0CNKma/lz/krowdoNnnNYyr1xljwlnL2EyIptvCgw0rGOEF94iStcpw2tLzcf/R2aTFW7EAZumnNaFDMVRpwbw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z3VySWVrSjdyVldlWTBESERxbTBCcEdvVHVsZDVWSXRDTW53NEo4eUdpdnNz?=
 =?utf-8?B?UGk0WDdhZGNrcGx4enBTTGc4QlY1TW9CaG5teTV0RFdKMFdMaldTM1psUUkw?=
 =?utf-8?B?K0RqZ3VMT3BDSW1xYlhVWWozVmtRZ3I0RmJuaXBpMm92NlorOEVaQjg5U3pr?=
 =?utf-8?B?N1R2dDhobUFUc3VWNnlZRm1HNENvNlhmQmRiQVorL2xxTzVHOCtEYkgxK1ZQ?=
 =?utf-8?B?ZWJSa0ljU0swTGsyN3pqd2FkeGNEM1RONEV0c09FQU10M2FrUUZyNFY5bUJ4?=
 =?utf-8?B?aVl3RjJ5RUhZUjhBUy9Od3dseFBlT3Fub3BqcG5UZHlJSTNKTUpkbXlONnY0?=
 =?utf-8?B?YlZwbXFQUE9FTWZ4MHJGVVQ0RkluMlN0MElCS05FckY2K2xEL1JRbGhMeHMy?=
 =?utf-8?B?b1RuRVdJTWZBNDBuZlFXRVd4V2cyZU4weHJZeWRCbUhwS2I0bWJnNWlDU2Va?=
 =?utf-8?B?RHJnV2JXSXFRNUl5Ly94eUZCQ2dGU3VnYSsvdUZPb0cwNDIyei85dHcrcWNJ?=
 =?utf-8?B?dk1NOXBLdU5IeFhrTHVJc0xKLzJQcUdIVXljQ1p2a01hRWdXYkVRay9sYXNs?=
 =?utf-8?B?V2daTStUUytNR1l0TjVlSGxXSElQejc1NDNHSUpvQ1hkM3IyUlQ3Mk84TmRI?=
 =?utf-8?B?Z1p0cFFtQ0FNMnlKMVVzMDUrQTROck9rdUhhemFlYXhiK0JhVzFlVUpBakth?=
 =?utf-8?B?dTBGblpTd2NRdTNqTGZZQWhRanNwc1NsQUR0UWF4T2oyYk95aWkwWGtZZlV5?=
 =?utf-8?B?VGNvZW9CbVpQaTdtNWovSlhIZlRFbTNqYVhxa0FlbVBmYjJEeUlJQ01wdzlY?=
 =?utf-8?B?UEE4azF2ZWRLNnZ4UkpBMVkrRm1iaVFnSVgyOC9uSklCdlBCRTJjcGZOZUhR?=
 =?utf-8?B?V0lmUmZnWmJKRTl4RmdHaXlla2xDbit1U3d4QUd6L3FBZHVoVzFUNDZRTDlp?=
 =?utf-8?B?WThZdjVCNGxOcVhUM0l4UmF2RDFkWFpYM0lTN0djdUdXeC8rK1oweE5vTzQ1?=
 =?utf-8?B?M1JFSnM0UDFnQXBVWTNpMkM3YzhsZVBEZUtqeGs0UXhTMmw4RitHVzZkd3Z2?=
 =?utf-8?B?aGhKMUdnRHQxd0FiV2pWRC9FYmVJUmYxRUlvVzlxOWIybUIrUlFrZVhsYXk1?=
 =?utf-8?B?MG1nU3R1VWRxK0Y5M2ZUT3NqOXA0bmhpOE9JQ1gwODRXZGl3OFNlbEpzUzBo?=
 =?utf-8?B?WDcxZ3RyTUxOUUJOd1lKU2Q3TEkyZm01dDFBUWpkaFJEM05yeTByWXUvaU1r?=
 =?utf-8?B?VHN0MklTNzJ2cEtQVm5nRW01Q1ZqTnBrVEx1TjRicENjZUU4bWc3N0svVzhr?=
 =?utf-8?B?bXZoSWRUUmFJRmJ4T2hWQzBaMFFscUdmN3B0M3krNm9YekU5ZjZOcmxrK0Ex?=
 =?utf-8?B?T3NzK0hYd1dOMEN4aTQ5UVpEWk52MUxWWFhZR0hoV2k5V1FiVExBanNkd3NF?=
 =?utf-8?B?Wm1PUkNMRnhMeWJOWnVQNzNKS3lVNTVzQXlVNGFlaGVDc091UnkrcWtOdy9N?=
 =?utf-8?B?V0tlaWlBYnB6c2xUZWlQWUk5VzMzQ3N6UStUYWh6aFlqbVEwVDhLci9wdmg5?=
 =?utf-8?B?cmJ3aVUvempkR2VzMW1hRlRxNUN5aHhYWUhGTWJOZ2kyZWVWTUltNVo1M0ZR?=
 =?utf-8?B?bnVVZm9XMnI4Y1VVZS9IeEZyQUJ6c3dqQkpDcGgxVlliMlhYK3dxSWs4bFVZ?=
 =?utf-8?B?Zk9PNWJTeTlJQ0YyYXRzVEg5aFo3a0VpeVBXbllDTHM5djVzSE9xNTdYZ2Ey?=
 =?utf-8?B?T0FmVEx0RHhXSWx5RjRleXI2ZGo2Q3VtVEtxdUcrYXB2K2prdVZSNzFtd2da?=
 =?utf-8?B?VSt4b2JFN0w2QjI2YmNZMzBjTmF2bmtKZE1HMTdOdkxURkt5SVljYjIwRXZv?=
 =?utf-8?B?cnIyeHVGdGR4K1JRNkFoOE1wN013SDQ4U255SmlSMndQd1B2eldYa0krMzhN?=
 =?utf-8?B?RGlUbHpHbHhadHY5WDM2ckNiMW1mZ0VYSytjaWVvTGdsem84WEJIL1VtV1Mr?=
 =?utf-8?B?SkVWY0sxODFQbFZCS0JSY2FiRTYrL1RBU000TWp1eE9acjMxQmNWZWVVTTk5?=
 =?utf-8?B?YUVzRmFrZTdBK1E4SWtGbjFNODcwbUpaK1ZuOGNzeWlQMk93NFRzZWxZQlNM?=
 =?utf-8?B?cWdHZ0FKakQyN2tNNXF5WSthMmFMWm9uMm1WMG9lOUpIVTREcGoxbjcxWHFX?=
 =?utf-8?B?RUNrcG0wTUl0VG5PWFZQZTczakxFMHdsTjdvTmNNOFdyZEJUYXpZcXU3aFM5?=
 =?utf-8?B?MzJVeHIvbXpIMG5jMVlaN3Vrclc0N2ZlOW5Ya2VMTFd1UkszbTJBVTVtKzFF?=
 =?utf-8?Q?JIF1ls1F/eZ7f2I0YM?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39887173-ffab-4ea4-7099-08df578d5c7c
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:47:56.5237
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rsM006QnYXHzILnBN8UJIgLQ3WTwQQyvF4LOoSPKx+joq77xJib0Ctj0RV4D9GO48HkjdMx4wgTaIMyp516VdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7302
X-purgate-ID: tlsNG-bad1c0/1796996882-FCA16034-54594BF9/0/0
X-purgate-type: clean
X-purgate-size: 4817
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

decode.c and util.c make up the instruction decoder: x86_decode_insn()
and the x86_insn_*() helpers.  Together they use two things that are
defined in x86_emulate.c: the table cpu_user_regs_gpr_offsets[], which
decode_gpr() indexes, and x86emul_unhandleable_rw(), the read hook that
x86_decode_insn() installs.

Move both to util.c, so that the decoder can be linked without the
emulator proper.  A fuzzing harness for the decoder that is built for a
host other than x86 cannot build x86_emulate.c, which executes
instructions on the host.

The emulator's fuzzing harness did not link util.o so far, and has to
now.

No functional change.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
 tools/fuzz/x86_instruction_emulator/Makefile |  2 +-
 xen/arch/x86/x86_emulate/util.c              | 32 ++++++++++++++++++++
 xen/arch/x86/x86_emulate/x86_emulate.c       | 32 --------------------
 3 files changed, 33 insertions(+), 33 deletions(-)

diff --git a/tools/fuzz/x86_instruction_emulator/Makefile b/tools/fuzz/x86_instruction_emulator/Makefile
index 4e4877a203..aeeb433fbd 100644
--- a/tools/fuzz/x86_instruction_emulator/Makefile
+++ b/tools/fuzz/x86_instruction_emulator/Makefile
@@ -32,7 +32,7 @@ GCOV_FLAGS := --coverage
 
 OBJS := fuzz-emul.o x86-emulate.o
 OBJS += x86_emulate/0f01.o x86_emulate/0fae.o x86_emulate/0fc7.o
-OBJS += x86_emulate/decode.o x86_emulate/fpu.o
+OBJS += x86_emulate/decode.o x86_emulate/fpu.o x86_emulate/util.o
 
 WRAPPED = $(shell sed -n 's,^ *WRAP(\([[:alnum:]_]*\));,\1,p' \
                       ../../tests/x86_emulator/x86-emulate.h)
diff --git a/xen/arch/x86/x86_emulate/util.c b/xen/arch/x86/x86_emulate/util.c
index 4becd054c2..62913adf21 100644
--- a/xen/arch/x86/x86_emulate/util.c
+++ b/xen/arch/x86/x86_emulate/util.c
@@ -8,6 +8,38 @@
 
 #include "private.h"
 
+/* Map GPRs by ModRM encoding to their offset within struct cpu_user_regs. */
+const uint8_t cpu_user_regs_gpr_offsets[] = {
+    offsetof(struct cpu_user_regs, r(ax)),
+    offsetof(struct cpu_user_regs, r(cx)),
+    offsetof(struct cpu_user_regs, r(dx)),
+    offsetof(struct cpu_user_regs, r(bx)),
+    offsetof(struct cpu_user_regs, r(sp)),
+    offsetof(struct cpu_user_regs, r(bp)),
+    offsetof(struct cpu_user_regs, r(si)),
+    offsetof(struct cpu_user_regs, r(di)),
+#ifdef __x86_64__
+    offsetof(struct cpu_user_regs, r8),
+    offsetof(struct cpu_user_regs, r9),
+    offsetof(struct cpu_user_regs, r10),
+    offsetof(struct cpu_user_regs, r11),
+    offsetof(struct cpu_user_regs, r12),
+    offsetof(struct cpu_user_regs, r13),
+    offsetof(struct cpu_user_regs, r14),
+    offsetof(struct cpu_user_regs, r15),
+#endif
+};
+
+int cf_check x86emul_unhandleable_rw(
+    enum x86_segment seg,
+    unsigned long offset,
+    void *p_data,
+    unsigned int bytes,
+    struct x86_emulate_ctxt *ctxt)
+{
+    return X86EMUL_UNHANDLEABLE;
+}
+
 unsigned int x86_insn_length(const struct x86_emulate_state *s,
                              const struct x86_emulate_ctxt *ctxt)
 {
diff --git a/xen/arch/x86/x86_emulate/x86_emulate.c b/xen/arch/x86/x86_emulate/x86_emulate.c
index 0d50901445..da3f3cdf06 100644
--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -1138,28 +1138,6 @@ load_seg(
     return rc;
 }
 
-/* Map GPRs by ModRM encoding to their offset within struct cpu_user_regs. */
-const uint8_t cpu_user_regs_gpr_offsets[] = {
-    offsetof(struct cpu_user_regs, r(ax)),
-    offsetof(struct cpu_user_regs, r(cx)),
-    offsetof(struct cpu_user_regs, r(dx)),
-    offsetof(struct cpu_user_regs, r(bx)),
-    offsetof(struct cpu_user_regs, r(sp)),
-    offsetof(struct cpu_user_regs, r(bp)),
-    offsetof(struct cpu_user_regs, r(si)),
-    offsetof(struct cpu_user_regs, r(di)),
-#ifdef __x86_64__
-    offsetof(struct cpu_user_regs, r8),
-    offsetof(struct cpu_user_regs, r9),
-    offsetof(struct cpu_user_regs, r10),
-    offsetof(struct cpu_user_regs, r11),
-    offsetof(struct cpu_user_regs, r12),
-    offsetof(struct cpu_user_regs, r13),
-    offsetof(struct cpu_user_regs, r14),
-    offsetof(struct cpu_user_regs, r15),
-#endif
-};
-
 static void *_decode_gpr(
     struct cpu_user_regs *regs, unsigned int modrm_reg, bool legacy)
 {
@@ -1228,16 +1206,6 @@ static bool is_branch_step(struct x86_emulate_ctxt *ctxt,
     return debugctl & IA32_DEBUGCTLMSR_BTF;
 }
 
-int cf_check x86emul_unhandleable_rw(
-    enum x86_segment seg,
-    unsigned long offset,
-    void *p_data,
-    unsigned int bytes,
-    struct x86_emulate_ctxt *ctxt)
-{
-    return X86EMUL_UNHANDLEABLE;
-}
-
 /* Helper definitions. */
 #define op_bytes (state->op_bytes)
 #define ad_bytes (state->ad_bytes)
-- 
2.47.3


