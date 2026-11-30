Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C84606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=LhX48iEK
Received: from list by lists.xenproject.org with outflank-mailman.1507462.1700463 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxD3-0002V0-CN; Mon, 30 Nov 2026 08:58:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507462.1700463; Mon, 30 Nov 2026 08:58:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxD3-0002Ut-9P; Mon, 30 Nov 2026 08:58:05 +0000
Received: by outflank-mailman (input) for mailman id 1507462;
 Mon, 30 Nov 2026 08:58:03 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xXxD1-0002Un-MH
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 08:58:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXxD0-000xd3-Jr
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:58:02 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d3a97-bab6-0a2a0a5309dd-0a2a450593d2-8
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:58:02 +0100
Received: from [52.101.61.27]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d3a99-4cb1-0a2a45050019-34653d1bdcea-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:58:02 +0100
Received: from DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
 by PH0PR03MB6382.namprd03.prod.outlook.com (2603:10b6:510:ab::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:57:58 +0000
Received: from DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81]) by DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:57:58 +0000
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
 b=MbVVfGRktYVKVvoAyr3Wu6Ht+BR+qmYG0NX9uZI46Mk4pj9kLfmKgvxMKGe8urInIOO9gyBbWhgkjrTjO0Zer3SScIq8SysIVUvdYHuxPkOKMslZoPOltFG2zxpmVq+CW56t7hRmFycXCQUeQU4U5Cqg2Jtcsqm8QangkFcIfPXOXiDSixZbROJWw2h6YGh+dAY6xUixDY8djD48Wp378E9qW5QzCmqH41T2NsihIkgFJ6C6oXbiIJALE7TcpyVQvuxWRJCs4BEQVdjW+L0yGEC0WHjAMCNB/9gZ7ip5qA+2ochdom5qF8hn7bIx52HeidMNOpsUj8qvuQFw1dIAFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q4ZXY9z7IDjzF2iXIC8tiEYX+49xXNBRDasSBqmhX1s=;
 b=tptNgsMgwGnXKEaU7xdIdYxNBKnrptiqnjowuYUhgBj+eHkCoWg92zai1EBGCPD6J7PG5SE/59QA1c4kLSIvdayl8SaZskj0VTxt/UT07dOm7fejv/ixXYYyOQWCsphD7BEg+G11A2UDQGTsCmOPTbCacY9OkgPovrHUOHbzogSLO8SeGRyLPBuGyHamhPwrQMh1leBlCVV+0FuLmGQ3TVBHbXgtfs5aHMLFoG3wwzfbYv16IjtmMholK5Ij3XlmCn8DScrRWPeWwiKYzXahb3ksZxDcgp1p/Wxhk0xisd9dlihvod/fmudCR4JnMii+hJ5jHdVYieOc8WFZx31QEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q4ZXY9z7IDjzF2iXIC8tiEYX+49xXNBRDasSBqmhX1s=;
 b=LhX48iEKu19bNlbCzdy89flvBCtLPF7ia2BIbtQ1K0p1HTDeAGYFrvTFN3NlH+cjHRcks30BYkA7H1R+RpClvv2bXOLMwJh1KMY4B70eStTHouEOG2nO5ChlysS6z0Ngnqh0e247CyPYp5IXdpW2kf5njNnPLwv8a+Zxawnb4BU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Chunjie Zhu <chunjie.zhu@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@citrix.com>
Subject: [PATCH] x86/nested-vmx: Only log L0-handled PIO in debug builds
Date: Mon, 30 Nov 2026 16:57:49 +0800
Message-Id: <20261130085749.26213-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KU0P306CA0050.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:28::7) To DSWPR03MB989140.namprd03.prod.outlook.com
 (2603:10b6:8:362::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSWPR03MB989140:EE_|PH0PR03MB6382:EE_
X-MS-Office365-Filtering-Correlation-Id: c5e584b7-fce9-4f64-259b-08df4ec007ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|18002099003|10067099003|56012099006|261022075727099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	NheSduS7iQ7p5g/NdNbp/tU2dF0OlPFpQ6nDTNg2u7d84r4edlXf7dGFVR5k5dmEp04kyJV2cpO85IhIuLhk/5tKB73wjO8vPu3Ev6ka5DuwZxNCKgG9KbRSb3Tnwjz+usF9fupfb3AmzLvnUY5zfm53w3k4FoF9ysj5i6evHsrrjFEDxTu/LlmQ1nbPe4h3XduLZRGzjGirKe9OgXnDrWhLh8TE0DuofplHgSOcn34JNlBQk5M5ZdweiIT7kx8xw/7CePQGy3tZGMT2FTIbFLRO47WTCINeRAP9cPPQNuqyaOC7R+lCaPCC35GNlFxUcJiyPbkxYG/5fgtMqgugVnc8dWKB5oUXgKZzsRGvflBf7VfpEnF98AEJ+fQ/oZ06hW3HJHq5YVt8n2PGQOAyCnodhwoaclkjm7saBGENxPXtIxVqYuZOH4OOeGjY6/FSHKK1UQ4oXQHQjvq3XYKA/lvOrbxwqsuHCwqZsyNinzYQNRKqxJCIXBOhNy503//2CF3HbkJoskkG2gJQDj3fWuWW5VBwBo8kLGuev2xOyXxJhL+S2HBwry52UlPutYcU2VbrGbWj2Jq14qeohGsIJlxP9dQgALbNC4Gc9J1XeoyWWuotPOV2ahksWqiCIvnAWk6E4BRURLQwgMFXbAudqp8lvHrDHT5iw/GO/ZEw5jA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSWPR03MB989140.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9U8tow47y2lf/3u9cQajARUKv5WuQarLYlG53Bosxw0xNkN0ftNkWNEJLwrl?=
 =?us-ascii?Q?oUe8aX4cNO6tnZH0M6JA6Y+oooxRrDPJqpon5oOCWJj3V8Om+W+sS3DJ7gBC?=
 =?us-ascii?Q?InoO9QRlxUYPUqH0SCwLFJfYiR10kRU/+0XNMxCGgPFsM83hOt1+af6NockR?=
 =?us-ascii?Q?X12UpHPAbLL1q1OJevOMfJHp2Ki519zDpsZntwPZv5w3sBAf/TYB3bcl7IWH?=
 =?us-ascii?Q?kj80hCFyOndECcU2FAlN9mCgM27OwJuGd5fnwmiHJoh62TzNnJPISMnTfehM?=
 =?us-ascii?Q?u73tclW7stDmSbKlejBbRd6L52syXdOaqpAyoM2kRokfxkkmNu5ywCHsAat0?=
 =?us-ascii?Q?55yolSD96/sHWIyHV3xz3DtDZj2GnNtM+6IKYSRpd7kDw9m3H/0xVBAA4uRt?=
 =?us-ascii?Q?xYDEMvrpYJ1dF5G0RHagKC00Rwgb10Fqg5rHKwGm3T7hKlpIcM/SdjTfU+4w?=
 =?us-ascii?Q?KBDI7pw5cqWtlm7yYgbruAzvkXDtTsIHtn9uSCqi23RN5ZxIVxUXOvYBe1E7?=
 =?us-ascii?Q?UPJ12myfTtKATqL8wbVAg0LSi/44p1motZjo2lK1irlqB3/nI2Txeh72VARu?=
 =?us-ascii?Q?zBVXtfTVPbP44/8OMpEbmZWGDnGrEokmT9apILREh69b5W7D7MdmziuMsYCQ?=
 =?us-ascii?Q?dILbU+eTUL2yTrTbUdkAsL39MEt18RCeQFtgjhQ3EZ7kVr/BNC1xIiPab2fo?=
 =?us-ascii?Q?mS+WaYw4WykRHinXTfzR4vYu9UY9mGIoqvQ59H7LJ07pjoEB8UNGD7Xo8Dt7?=
 =?us-ascii?Q?2/Slwe5sahOeuPIss1xU7+5I0quD8Tl/qrMiYCmLgDUYhsVYHqjmNut7j3cF?=
 =?us-ascii?Q?iWODkL5M49+bhPIFb9l2Au4Mj+awG2TNHm0qgFXxf3w0AHHgNmurAfkFMQ7q?=
 =?us-ascii?Q?npYzTizrk2Q5WHYAOao9AVa3ZuM1nVKWqXAwgx/XhFevLqeo4VIcMPLqlOcU?=
 =?us-ascii?Q?TMti8RuZ5vWb72KJkSAelb9eAEV8mozL38Kb7Ptvj9p5uA2q2g+YiwCtBKYy?=
 =?us-ascii?Q?Jz4dVAK2tdwlDSIdEDAhIwkmva11Tak/hldRaEj+3Wy/IzrSAhprSHSJjdFE?=
 =?us-ascii?Q?uoBt/4l46BcHlFzeYuiM3ZpYnlj0LV0HY1chFW1Wc34ox8C68TPKDKOimJ9P?=
 =?us-ascii?Q?crzeSOlhcrW+s/SJ0PYCTa+5BPVIJHoIUrVhlgyqnIRNcB3LifIBr4REzV2q?=
 =?us-ascii?Q?LgQIn6tncWgDSEHZieTqI/b4y3V2e/jL0P+ewB4ULsmEAo8e6B2bQ1A4OGF6?=
 =?us-ascii?Q?qEw50zGrw5D4NutXKkKsisHyGFRmqkxCbRykn3QVIe0Rbi088OLhGafrezj+?=
 =?us-ascii?Q?Qy8B8BHxGid6t7mrJLefMDGcQrLMPCDusuELQpl5pASI7Xjq3grBGYnyZSWO?=
 =?us-ascii?Q?s3KoEIeVVUh4nLrVxQye9lJXh+EhQri2jyVa/pFVAejQsO5Z3k0kUSpxCPyh?=
 =?us-ascii?Q?wKCORRcisvodgQg7f/WaNL54PEjgCp9k6F3yuIqGQ+tAGsBCha0ESUQ/HpuU?=
 =?us-ascii?Q?Yi6V9jCo3kOG1JV1YMZGAy8jOrWQy54C1BAX+ydpeK80D4exC/q39ohrxV3A?=
 =?us-ascii?Q?4q9SGOjyE7Tm6vgHbceRQjk/uJapmWoXUEqVlF+BlD7kXdCAMuJsDnrYI7el?=
 =?us-ascii?Q?JrDodS0CfxO9GxsH4bELr+dwPn0CWPwuZRVt8IzpxYNonZKkKL8alMASuOLF?=
 =?us-ascii?Q?zT3T4SVjs248fwZGcItG7dEolQlaJZHwPMMpV7Pt2+wUc23c9qzVHy8GQ3Vg?=
 =?us-ascii?Q?Ac871yA6SQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5e584b7-fce9-4f64-259b-08df4ec007ee
X-MS-Exchange-CrossTenant-AuthSource: DSWPR03MB989140.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:57:58.4264
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eB3EBVlpg1dtWA3BbiCKzckdURYyinPlf2ItLrf+kwBHRdB4YzumeMSoqYcdUV2oNTWkiznmeSyjz022iSIDOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB6382
X-purgate-ID: tlsNG-c201ff/1796029082-243112A1-41A863A6/0/0
X-purgate-type: clean
X-purgate-size: 1242
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

nvmx_n2_vmexit_handler() prints "L0 PIO <port>" whenever an L2 port I/O
exit is not intercepted by L1's I/O bitmap and is therefore handled by
L0.  This is an expected path, but when running Hyper-V on Xen it fires
so often during boot that it floods the console.

Use dprintk() so the message is only emitted in debug builds.

No functional change in release builds.

Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
 xen/arch/x86/hvm/vmx/vvmx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/x86/hvm/vmx/vvmx.c b/xen/arch/x86/hvm/vmx/vvmx.c
index 74ab9bfd0986..38f36f4acefe 100644
--- a/xen/arch/x86/hvm/vmx/vvmx.c
+++ b/xen/arch/x86/hvm/vmx/vvmx.c
@@ -2770,7 +2770,7 @@ int nvmx_n2_vmexit_handler(struct cpu_user_regs *regs,
                     nvcpu->nv_vmexit_pending = 1;
             } while ( !nvcpu->nv_vmexit_pending );
             if ( !nvcpu->nv_vmexit_pending )
-                printk(XENLOG_G_WARNING "L0 PIO %04x\n", port);
+                dprintk(XENLOG_WARNING, "L0 PIO %04x\n", port);
         }
         else if ( ctrl & CPU_BASED_UNCOND_IO_EXITING )
             nvcpu->nv_vmexit_pending = 1;
-- 
2.34.1


