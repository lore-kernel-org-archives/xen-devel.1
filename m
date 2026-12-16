Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801A0606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=RXxjMN1b
Received: from list by lists.xenproject.org with outflank-mailman.1533538.1715425 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddQJ-0003bE-H1; Wed, 16 Dec 2026 01:03:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533538.1715425; Wed, 16 Dec 2026 01:03:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddQJ-0003b7-Dq; Wed, 16 Dec 2026 01:03:15 +0000
Received: by outflank-mailman (input) for mailman id 1533538;
 Wed, 16 Dec 2026 01:03:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xddQH-0003ae-1I
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:03:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xddQG-000cFZ-ER
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 02:03:12 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e2fc-8faa-0a2a0a5109dd-0a2a4501d864-42
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:03:11 +0100
Received: from [40.107.74.95]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e34d-5bcc-0a2a45010019-286b4a5f1bb2-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:03:11 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by TY7P286MB375520.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:402::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 01:03:07 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 01:03:07 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U+WDp/Voj1T9XG6afBtRFGSNzeaDY3ASzatAlwf1ey4+2/yFLFT+xADt29t/1O60GThjotKTsamxe6mY1EFG7KVqipGftUc5xjeljHrr4PhUsbakngWp0+bgw1MHgTg05IKkL/SHAZez1h984DMsmG/vBZYy2tzbJ8MngZ+3WcyPwy6jt4EStdk7Wr3iBeBLi7qhthdKga9lDIPF850H3NpXK5jSN6c8gcc88PJ6rVPuaLHc8yhe1zHtV44Gwnk+is6T6wANfsDpwXB222jLQTCzxn1ob2fONDsKvWBdeGVV8MHNowZzCyKa21MT9iMn2VEnqxQAHHpRV3swatNQiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3YD+O86MuMBZCF7VK16VnMjUYlYZhGfekUyj6vWl/60=;
 b=sPS8AWhIbC3iRtcXoDuk4TUY8iOCdgs75R0yDP3lwclKQey7MlawmlRc8Lfpeon7zgNBkSCZigQDDfzIS62i3C7Y6LI0MFB7cE0duzMArR/8mlewU2jlfKngUxBk4A54jZzviIfiamPh4r4f4z4XpR7jCjNiPGhF0ao2OlrX78x+rdCpLT9P4M1BdXAxdnwAR5U1BK4pIhbY3navoCH5WHvWhNARTsH1EK5hQKPi76J9GaFX6gFzqCNLTw7mq/DF8nhdkI1XC9PQBYRcPie/sjkCjtbKV65htbsyJubDa/Qaw6b2r/CXmx/KVF6ENDSqhfJTrJVjwHDT7wK3fQfXJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3YD+O86MuMBZCF7VK16VnMjUYlYZhGfekUyj6vWl/60=;
 b=RXxjMN1b2V9ncq6TQ/D+ZtH1aVSf/rjQFE0Bwx47foaUUx/5eWRL+tYu2g7CRx3jdhy2oQz8S0xxuZJoLyM6Ex8HM7AxSW37uXPWRckxfgxlG03xJzgNEcfdz6m2bIooJxLdQmZngC9B0WC/+cvl+udoFjwWEUGpX2wTQte6dpk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: sstabellini@kernel.org,
	julien@xen.org,
	bertrand.marquis@arm.com,
	michal.orzel@amd.com,
	Volodymyr_Babchuk@epam.com,
	roger@xenproject.org,
	ross.lagerwall@citrix.com,
	bernhard.kaindl@citrix.com,
	Ryo Takakura <takakura@valinux.co.jp>
Subject: [RFC v2 3/5] xen/arm64: livepatch: Enable livepatch tracer
Date: Wed, 16 Dec 2026 10:02:59 +0900
Message-Id: <20261216010259.35509-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216005713.33645-1-takakura@valinux.co.jp>
References: <20261216005713.33645-1-takakura@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: OS0P286CA0131.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:16b::15) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|TY7P286MB375520:EE_
X-MS-Office365-Filtering-Correlation-Id: 22274d43-4f55-4f0b-1023-08df5b105887
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|5023799004|6133799003|3023799007|22082099003|18002099003|261026130827099003|261028144727099003|261022113327099003|260925021311599003|260925021911599003|260925022911599003|261021130227099003|261022075727099003|261026140227099003|261022105027099003|261022115727099003|261026121527099003|261021123027099003|261021121427099003|261021133027099003|261026135527099003|261102123227099003|261009223027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8luGPh+3UqOOO1LzRISKCaUQHWWX9hA5VjTUNXORwWiSvLFv1Uyw0tkjjAi5cJiJuC4pNR6Py4FRfYBbBl5kZXdxO2FJ7T+4Btdmt2wEAtewfMccU2gTd6tFuu1gUjBC8qiG6hp6OndoQdte98CEQO3MSmV4fRIh3dAlUButFGvyoaP1sYx8iDLM4noTiVeyQsyCQFEOenBI1UdoySidTr7wN1z31p1aq+6z5XSn//06Upgr0cnOs2q0pv1VjG8gCck6jwlcoot/87xshrADOlORSqi2gixSPl8lrkxw0gB9NtUaIKUBc5dOpanfaMldSVC4hocNZPC3X0dHHhXh+t49dkEefQ3vOBpOqGHnFiXQa8ZIp19epem7bP/IAjMOGE06ElpA6uO7FwhZtTzIuUso7XyyelSX+o2aL0Prt9xQ3yeWo/ku/zsHeblu7036oSA+tc1RSmXnGRqJudV0WoljZE4fetL6+eVhBempa4ZycULhwY9Z4XohU8H+Ei3hU74cOUPx5PRYLae/VctcR1aQf3yIe+ed5e3ou6vyt60v77AvEzEnXJAU89nqOx9roH+DYMlhmSutzzn3NcNkE5Sl7YjWlABEe93gChRQYUKXQ64v/GZSwz6pFOP2t/L9soYKgP9f3vOk214PLjRpEEFXDZa+HcDMjwEQmcDx6Eo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(5023799004)(6133799003)(3023799007)(22082099003)(18002099003)(261026130827099003)(261028144727099003)(261022113327099003)(260925021311599003)(260925021911599003)(260925022911599003)(261021130227099003)(261022075727099003)(261026140227099003)(261022105027099003)(261022115727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261021133027099003)(261026135527099003)(261102123227099003)(261009223027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vzjuHSNybLeFVvcVyhZsNPsVM8y4/Yvuw3oTpRMaib/V+feZqlAvgVH1njXm?=
 =?us-ascii?Q?8jeATEm4Ha9KHX5QrbRPdsrTChXV4ig1ruMICOaZwO1M39JcnmoQmER+WB14?=
 =?us-ascii?Q?yIVrodT2mpAHg/aPgiTm/ixnCTWKfrzG3r9NNvBbAms2QskK8uzaNH6fU9Oo?=
 =?us-ascii?Q?0TWLq7RTU6b5KXFUnYpOEO2i7xT8eflmqglQ4QVdqID00A6XZ9+E1SfHYNy7?=
 =?us-ascii?Q?x8scbdwJ8hT/YPinVdH/kS+k2r83t/DMSxSHwXStwk1CSEAFvatWc0ekVhoG?=
 =?us-ascii?Q?Y93Yjjej1Kwm2GNoWKvJTv5VKp4SrANFX4gRetUeJ7o+ToCDoZc5i2DYsnZ4?=
 =?us-ascii?Q?P5YaEEJVEzSF/o1o4fizlKdBSKDnCbIAod1jCN8HJxK0k0yXkxCu9VsE8wad?=
 =?us-ascii?Q?/PIPqgztDN7K49OBh7eVGmVD3d1cd+RY1a9cuxIfi5M2aOOT1+nKn7BQ0WQN?=
 =?us-ascii?Q?OERr9DLbWuxYc/TGo+vylQkJXnPNffSHZijhyB0p4+kEEjhPlBRuZf/Q+jgO?=
 =?us-ascii?Q?DebQsfqtAVV/v4upGPa1QrbMsd5i42ewbFmPJEFheY9Z81O4m/EcoDZ9T40p?=
 =?us-ascii?Q?/MsGSgIH92Eo43U0PQclxlwrlyePnF5tguK8rKWuLsdauxlUSctpMLvzfHn1?=
 =?us-ascii?Q?S2/kPbmpIi9xQ+F6LBn7XbfLHw38QPJW4YbVmVAkcbRNlyzckrrkgfbwVTr7?=
 =?us-ascii?Q?Yf9P5ZAepv2Z0xAgkR1Zn/62b1yW5xmo79XNJfpml3o+wou/TaFPWvvLMXct?=
 =?us-ascii?Q?mKKFVfrjRb2mlEjBIGp/viRLZK4v2fHpSDdHB5xS+FRkL4NrSbNYZoKa82/X?=
 =?us-ascii?Q?X3IwjPI22o7lLp2MMTdvgcj/dz1VeOEbNYMAW0TI/lIMOLYqAYCzDNc8yGVt?=
 =?us-ascii?Q?1ToCpAVlcYmGHXXgGmm7nCe8w1RiZJF7ekGmqiAZoZgD6tLzPScG0BqY/wS4?=
 =?us-ascii?Q?sjo0XUiVLG/KaHhQfDKIW/dDTa1embxp8swQBv9r4MLR7HSNu9fAEI5EHLSa?=
 =?us-ascii?Q?yiMo+2v5u6ouiKPHXQh7wymdC5FP0h4JpEXfrjEheyMVVQoTbh3POQMrS8ey?=
 =?us-ascii?Q?T2NVKNkDsjeGL1l7gM8FhoGJENDCGPmZjqdfGkz3VbTetcYBCjo+stv30lyY?=
 =?us-ascii?Q?AI3uW3v7869kz2CFYl6hlvLzxLxRzIZou9sGfTmo/TwIZqtyQeKwJ6EomlXi?=
 =?us-ascii?Q?80ZJW6iU8hPNfhmtGVvaf0XNW8V67KJ1Tr7MyosZENm3tKNIQ78e0yCwKCiG?=
 =?us-ascii?Q?Ahwoj8TDJu6e23sRlp1JLt3V4zCAdiHWUZeuPITvvQ8ajxqlg+LC0lEx74d/?=
 =?us-ascii?Q?Jgb6liRHZyOaKnNnvkpz3A8g1X8bC6bmTLgt7pWozqlLI5ppOXXzbpYW2Ml5?=
 =?us-ascii?Q?/6V9QonCDKOIx/akqPkVj+082eycofdljmOT32/kUr0CuBJcLboQkNzHgpG4?=
 =?us-ascii?Q?ZWFas2PUbHIacMsmUFxsMAH2MNXWLODsar6fFec3pQsNFzl2gPSuYrpx7LwT?=
 =?us-ascii?Q?bbe4bxWl5FFsSa5fNpl8e3CUrAK5nakgjsXrNJ/E1BGfSNlLoFvYGbM8fte5?=
 =?us-ascii?Q?CJjTHTYRh5QeEqxE1hc5Ln6FG2iC5ksKiWkfsoTZboaE9plL2QW8XPHooVRQ?=
 =?us-ascii?Q?fb6Z8HG6SmeKRHcC/sKp6ukzoDB3Rs9ZlvLMVjadHdbkbQB/l9JRk6BPeNir?=
 =?us-ascii?Q?k4rk7BIuGnHwKqbzFYoc6ZfOL6Ps30bJhkkrR2JxURduWJeMzu0eaQ6Nq38U?=
 =?us-ascii?Q?mOhJogGlhA=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 22274d43-4f55-4f0b-1023-08df5b105887
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:03:07.4001
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YVxJSEP49nqOGa380SO34OMWp/LvAJrSF2u1Z/hikS2MJmw6IZ59OIUeYru+mndhoOYW1XT2VWdij6ypYN993w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7P286MB375520
X-purgate-ID: tlsNG-d62444/1797382991-4D1535FD-A095662E/0/0
X-purgate-type: clean
X-purgate-size: 9818
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add arm64 support for attaching callbacks using livepatch.

It reserves function entry as 2 NOPs and replaces them with:

     mov     x9, lr
     bl      livepatch_trace_caller

livepatch_trace_caller serves as a trampoline for saving
registers before calling livepatch_trace_dispatcher where
callbacks are invoked. Callbacks receive:

    ip: Address of the traced function
    parent_ip: Address where the traced function was called

This patch will also let arm64 use the livepatch tracer.

Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
---
 xen/arch/arm/Kconfig                  |  1 +
 xen/arch/arm/arch.mk                  |  3 +
 xen/arch/arm/arm64/Makefile           |  1 +
 xen/arch/arm/arm64/insn.c             |  5 ++
 xen/arch/arm/arm64/livepatch-asm.S    | 68 +++++++++++++++++++++++
 xen/arch/arm/arm64/livepatch.c        | 79 +++++++++++++++++++++++++++
 xen/arch/arm/include/asm/arm64/insn.h |  1 +
 xen/arch/arm/xen.lds.S                |  5 ++
 8 files changed, 163 insertions(+)
 create mode 100644 xen/arch/arm/arm64/livepatch-asm.S

diff --git a/xen/arch/arm/Kconfig b/xen/arch/arm/Kconfig
index 4569c76615..71f75ba031 100644
--- a/xen/arch/arm/Kconfig
+++ b/xen/arch/arm/Kconfig
@@ -10,6 +10,7 @@ config ARM_64
 	select HAS_CPU_ONLINE_OFFLINE if !HAS_ITS && !TEE
 	select HAS_DOMAIN_TYPE
 	select HAS_FAST_MULTIPLY
+	select HAS_PATCHABLE_FUNCTION_ENTRY
 	select HAS_VPCI_GUEST_SUPPORT if PCI_PASSTHROUGH
 
 config ARM
diff --git a/xen/arch/arm/arch.mk b/xen/arch/arm/arch.mk
index dea8dbd18a..0a169a9859 100644
--- a/xen/arch/arm/arch.mk
+++ b/xen/arch/arm/arch.mk
@@ -19,6 +19,9 @@ endif
 CFLAGS-$(CONFIG_ARM_64) += -mgeneral-regs-only # No fp registers etc
 $(call cc-option-add,CFLAGS-$(CONFIG_ARM_64),CC,-mno-outline-atomics)
 
+# Reserve entries for livepatch tracing
+CFLAGS-$(CONFIG_PATCHABLE_FUNCTION_ENTRY) += -fpatchable-function-entry=2
+
 ifneq ($(filter command line environment,$(origin CONFIG_EARLY_PRINTK)),)
     $(error You must use 'make menuconfig' to enable/disable early printk now)
 endif
diff --git a/xen/arch/arm/arm64/Makefile b/xen/arch/arm/arm64/Makefile
index 6491c5350b..8fc13ef3d1 100644
--- a/xen/arch/arm/arm64/Makefile
+++ b/xen/arch/arm/arm64/Makefile
@@ -12,6 +12,7 @@ obj-y += entry.o
 obj-y += head.o
 obj-y += insn.o
 obj-$(CONFIG_LIVEPATCH) += livepatch.o
+obj-$(CONFIG_PATCHABLE_FUNCTION_ENTRY) += livepatch-asm.o
 obj-y += smc.o
 obj-y += smpboot.o
 obj-$(CONFIG_ARM64_SVE) += sve.o sve-asm.o
diff --git a/xen/arch/arm/arm64/insn.c b/xen/arch/arm/arm64/insn.c
index 6b97a84ba7..1ebcc2e04c 100644
--- a/xen/arch/arm/arm64/insn.c
+++ b/xen/arch/arm/arm64/insn.c
@@ -218,6 +218,11 @@ u32 __kprobes aarch64_insn_gen_nop(void)
 	return aarch64_insn_gen_hint(AARCH64_INSN_HINT_NOP);
 }
 
+u32 aarch64_insn_gen_move_reg(uint32_t rd, uint32_t rm)
+{
+    return 0xaa0003e0U | (rm << 16) | rd;
+}
+
 /*
  * Decode the imm field of a branch, and return the byte offset as a
  * signed value (so it can be used when computing a new branch
diff --git a/xen/arch/arm/arm64/livepatch-asm.S b/xen/arch/arm/arm64/livepatch-asm.S
new file mode 100644
index 0000000000..d42d6893ea
--- /dev/null
+++ b/xen/arch/arm/arm64/livepatch-asm.S
@@ -0,0 +1,68 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * xen/arch/arm/arm64/livepatch-asm.S
+ *
+ * Trampoline for livepatch tracer.
+ *
+ * If livepatch tracer is enabled, function entries are placed
+ * with two NOPs. arch_livepatch_apply_trace() will be livepatching
+ * those NOPs to:
+ *
+ *     mov     x9, x30
+ *     bl      livepatch_trace_caller
+ *
+ * x9  = traced function's original LR
+ * x30 = traced function + 8
+ */
+FUNC(livepatch_trace_caller)
+        /*
+         * Registers to save/restore:
+         *
+         *   x0-x8          Function arguments
+         *   x9             Original LR
+         *   x29            Original FP
+         *   x30            PC to return
+         */
+        sub     sp, sp, #96
+
+        /* Save function arguments */
+        stp     x0, x1,   [sp, #0]
+        stp     x2, x3,   [sp, #16]
+        stp     x4, x5,   [sp, #32]
+        stp     x6, x7,   [sp, #48]
+        str     x8,       [sp, #64]
+
+        /* Save LR, FP, PC */
+        str     x9,       [sp, #72]
+        str     x29,      [sp, #80]
+        str     x30,      [sp, #88]
+
+        /*
+         * livepatch_trace_dispatcher(ip, parent_ip)
+         *
+         * ip: Address of the traced function.
+         * parent_ip: Address where the traced function was called.
+         */
+        sub     x0, x30, #8
+        mov     x1, x9
+        bl      livepatch_trace_dispatcher
+
+        /* Restore function arguments */
+        ldp     x0, x1, [sp, #0]
+        ldp     x2, x3, [sp, #16]
+        ldp     x4, x5, [sp, #32]
+        ldp     x6, x7, [sp, #48]
+        ldr     x8,     [sp, #64]
+
+        /* Restore FP, LR, PC */
+        ldr     x29,    [sp, #80]
+        ldr     x30,    [sp, #72]
+        ldr     x9,     [sp, #88]
+
+        /* Restore SP */
+        add     sp, sp, #96
+
+        /* ret x9 */
+        .inst   0xd65f0120
+        sb
+END(livepatch_trace_caller)
diff --git a/xen/arch/arm/arm64/livepatch.c b/xen/arch/arm/arm64/livepatch.c
index 39159ba8b5..6a52697fbe 100644
--- a/xen/arch/arm/arm64/livepatch.c
+++ b/xen/arch/arm/arm64/livepatch.c
@@ -14,6 +14,8 @@
 #include <asm/bitops.h>
 #include <asm/insn.h>
 
+extern void livepatch_trace_caller(void);
+
 void arch_livepatch_apply(const struct livepatch_func *func,
                           struct livepatch_fstate *state)
 {
@@ -492,6 +494,83 @@ int arch_livepatch_perform_rela(struct livepatch_elf *elf,
     return -EINVAL;
 }
 
+#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
+unsigned long __attribute__((patchable_function_entry(0, 0)))
+arch_livepatch_trace_entry(unsigned long addr)
+{
+    return addr;
+}
+
+/*
+ * Make sure the patch site is in the expected state.
+ * When patching, expect two NOPs.
+ * When unpatching, expect MOV x9, lr followed by the installed BL.
+ */
+int arch_livepatch_verify_trace(const struct livepatch_func *trace,
+                                const struct livepatch_fstate *state)
+{
+    unsigned long site = (unsigned long)trace->old_addr;
+    uint32_t insns[2];
+    uint32_t expected[2];
+
+    expected[1] = aarch64_insn_gen_branch_imm(site + ARCH_PATCH_INSN_SIZE,
+                                              (unsigned long)livepatch_trace_caller,
+                                              AARCH64_INSN_BRANCH_LINK);
+
+    /* Make sure the trampoline is within the range */
+    if ( expected[1] == AARCH64_BREAK_FAULT )
+        return -EOVERFLOW;
+
+    memcpy(insns, (const void *)site, sizeof(insns));
+
+    if ( state->applied == LIVEPATCH_FUNC_APPLIED )
+        expected[0] = aarch64_insn_gen_move_reg(9, 30); /* MOV x9, lr */
+    else
+    {
+        expected[0] = aarch64_insn_gen_nop();
+        expected[1] = aarch64_insn_gen_nop();
+    }
+
+    if ( memcmp(insns, expected, sizeof(insns)) )
+        return -EINVAL;
+
+    return 0;
+}
+
+void arch_livepatch_apply_trace(const struct livepatch_func *trace,
+                                struct livepatch_fstate *state)
+{
+    uint32_t *new_ptr = trace->old_addr - (void *)_start + vmap_of_xen_text;
+    uint32_t insns[2];
+
+    /* The patch site is same as the function entry */
+    state->patch_offset = 0;
+
+    insns[0] = aarch64_insn_gen_move_reg(9, 30); /* MOV x9, lr */
+    insns[1] = aarch64_insn_gen_branch_imm((unsigned long)trace->old_addr + ARCH_PATCH_INSN_SIZE,
+                                           (unsigned long)livepatch_trace_caller,
+                                           AARCH64_INSN_BRANCH_LINK);
+
+    /* Save the original instructions before overwriting them */
+    memcpy(state->insn_buffer, trace->old_addr, sizeof(insns));
+
+    memcpy(new_ptr, insns, sizeof(insns));
+    clean_and_invalidate_dcache_va_range(new_ptr, sizeof(insns));
+}
+
+void arch_livepatch_revert_trace(const struct livepatch_func *trace,
+                                struct livepatch_fstate *state)
+{
+    void *new_ptr = trace->old_addr + state->patch_offset
+                    - (void *)_start + vmap_of_xen_text;
+    unsigned int len = 2 * sizeof(uint32_t);
+
+    /* Restore the saved instructions */
+    memcpy(new_ptr, state->insn_buffer, len);
+    clean_and_invalidate_dcache_va_range(new_ptr, len);
+}
+#endif /* CONFIG_PATCHABLE_FUNCTION_ENTRY */
+
 /*
  * Local variables:
  * mode: C
diff --git a/xen/arch/arm/include/asm/arm64/insn.h b/xen/arch/arm/include/asm/arm64/insn.h
index ab290030ab..a83d8de0e4 100644
--- a/xen/arch/arm/include/asm/arm64/insn.h
+++ b/xen/arch/arm/include/asm/arm64/insn.h
@@ -82,6 +82,7 @@ u32 aarch64_insn_gen_branch_imm(unsigned long pc, unsigned long addr,
 				enum aarch64_insn_branch_type type);
 u32 aarch64_insn_gen_hint(enum aarch64_insn_hint_op op);
 u32 aarch64_insn_gen_nop(void);
+u32 aarch64_insn_gen_move_reg(uint32_t rd, uint32_t rm);
 
 /* Wrapper for common code */
 static inline bool insn_is_branch_imm(u32 insn)
diff --git a/xen/arch/arm/xen.lds.S b/xen/arch/arm/xen.lds.S
index 613511390f..a85cab62af 100644
--- a/xen/arch/arm/xen.lds.S
+++ b/xen/arch/arm/xen.lds.S
@@ -61,6 +61,11 @@ SECTIONS
        *(.data.rel.ro)
        *(.data.rel.ro.*)
 
+       . = ALIGN(8);
+       __start_patchable_function_entries = .;
+       KEEP(*(__patchable_function_entries))
+       __stop_patchable_function_entries = .;
+
        . = ALIGN(4);
        __proc_info_start = .;
        *(.proc.info)
-- 
2.34.1


