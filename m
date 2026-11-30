Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF365606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=DaTCgVsj
Received: from list by lists.xenproject.org with outflank-mailman.1507311.1700323 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXtrD-0003UZ-KS; Mon, 30 Nov 2026 05:23:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507311.1700323; Mon, 30 Nov 2026 05:23:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXtrD-0003US-Hq; Mon, 30 Nov 2026 05:23:19 +0000
Received: by outflank-mailman (input) for mailman id 1507311;
 Mon, 30 Nov 2026 05:23:18 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xXtrC-0003UD-QP
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 05:23:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXtrB-002s9X-Vl
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 06:23:17 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d082a-e002-0a2a0a5209dd-0a2a4509d47c-30
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 06:23:17 +0100
Received: from [40.93.196.65]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d0844-be1a-0a2a45090019-285dc441fc3e-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 06:23:17 +0100
Received: from DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
 by IA3PPFD0CD2113F.namprd03.prod.outlook.com
 (2603:10b6:20f:fc02::2d5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Mon, 30 Nov
 2026 05:23:15 +0000
Received: from DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81]) by DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 05:23:14 +0000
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
 b=C+ieuOgDM3y5Z/s6acZspS3NNzPiNA1LE6Qx3Vd5lLoqPYIRtNt398wkyAGGgfsdQySdSqz1pZ3T2WQi0rnHIcB/4xDyOWKKoltZb2MoSm9Ch9CbyxAH0P/hSZ/gqKR38EDl0+KS/5s3Ac5n6ezC0vj7rLKn2r2FwY9eHor5HczHMtfUV0Wz/579rLIUZ0VN/5CLfpqnj8vtzSj0vhz/7sKSCz+B7P7WMlszVUI0ztSezycQedKLOI+p1vf8RG4QXkuTb8laRYv4sH797XyksepxDS2HvwBXKxxvEQ9aQBDs71+ynesSqI6Y8kLPQeRGYrl9rFYsqMx/QxL4RHoe3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tOYqdCnfug/3VBo+fQ7/s9iXi5OCx/qpGbDdTkeJTAw=;
 b=O3+h80MF2/k0qfOTgE5vsrKIvAf2sGMQUFx+pwL3QrA4GpufboR9EY3vqKdz0rLiTMd5jxNa2H5Zh7ztCd0FAtnipabSrSGrCjfdOCNiX7UrS9sWmETdyJvCoKEQU1ICfbFQF8ctWqd13XVKSQwNm4dqfAwAe/SJh/xud7Ko+Xc7cJ7jCTDzOl253AinEm/Uxwm2OTK2kO77EkN+AogmtkihTryg5DZDOlPiUoQSZivu61Fb8/yNJxeIPz1/2ELJ1JaQTmA+JYwm1TPAosKLOZ5lyXukRn7T7DNlH/KEdZBfxlTIyMSOszJSC4O5PansVGkOdTQq2aVoneUiFdLqvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tOYqdCnfug/3VBo+fQ7/s9iXi5OCx/qpGbDdTkeJTAw=;
 b=DaTCgVsjT4LCv2mhmWluQFkKfhjAfXBi1VAEgUhp5jxnG7zgtf2pCewtUhQlcjgeIxAp4UQTvqdUgdF3+fu/ErvBHzx0hBwzGjTZ4XCqc4huIhdVgxDs8BRIxXI23c4yYdLdFO/03tSPqUQ5MsOu773Kz+DtuiHP8IMv4NUj/to=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH] x86/vmx: advance guest RIP on PAUSE-triggered VMEXIT
Date: Mon, 30 Nov 2026 13:22:51 +0800
Message-Id: <20261130052251.18990-2-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130052251.18990-1-chunjie.zhu@citrix.com>
References: <20261130052251.18990-1-chunjie.zhu@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KU0P306CA0081.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:2b::17) To DSWPR03MB989140.namprd03.prod.outlook.com
 (2603:10b6:8:362::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSWPR03MB989140:EE_|IA3PPFD0CD2113F:EE_
X-MS-Office365-Filtering-Correlation-Id: 117f1351-4e39-44ee-f15e-08df4ea208bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Vho8DOk4InIeNl47OWYYiuHPKRaJe+RJGYDIKYYL2tWQ6ntb8Gshnz3BIJSNDOB5vI2tmkq04AHp76DA/2/XobOA1J640pscaM5TVPngQzznVvp8lsftqn6w16AWYMK/0rDeTQ2NQeQKvKTF5jCclmLtFvdqKisSN0SDr9PxXiZJOYQtRGm60uLftK+8RhQ9ujYsKzRdKEr2lCaJecdBHbACKaLF8sgO4unoOYdiHtnaD9bCo/sfsDHFKsuX/TCo3Kq+jnE04FZYyyXdVFC4BWoeBJDH6Bk5Y3xJssSV+NtdJTE+9eM/oENykBUvawChq/VhHdhDv4UG+HF7Rx6X7iDWTVjfulHTx2ELYKH8a31KpDezk+e/gVCuzr5NLNSm6KqXIhAbkh8enI4WwTcZDZkleLODCy/ATdhEaKvQirJcCdCAoXy+8VdMzegpmbFZGX0GWz69DV12uOciXoCOuyBP+5B8DYONZeIHVIuolL3PImZM064Ux+kHBNP65diL3jF+WJh+O/3glTZIVyl2CJ5xPnXx2ZcvE7hhAxR+Jzye3wf6KEGXXkeG0vved/Nqibts1Eoy9wQDSIG1i7MjkZPhNtVFxgf9ow4ktYuLrFBGHccNOupD3xrziO6OO5sW5WyKEURBiOM9j4RhDWS0c7S/rcXpRkM5ULXJtRvKXtk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSWPR03MB989140.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RLSLJb2stDW2H1j1TERtdAlmfR8lDQ+onECnbAg8W34PCPer17+THXVYPJLT?=
 =?us-ascii?Q?sMRX5dAcPyg+Fvhyd7Q9P2U3LAdNsxS4IH8Uf41lJI+ac1U75fmPygxBLWIt?=
 =?us-ascii?Q?dXfvVbyGsVjWgiVNodz9rpD+X8ePXaBZytd/fksANmRraj3UoxwQwUreKFTi?=
 =?us-ascii?Q?mL4Wmw6xGSJUEQu5kR0zX3Usdo6J0u42NLjrUItWWXAsUiyvWCY8UbofaxzT?=
 =?us-ascii?Q?n9ZUIbhPU2XlpadUsVE3wuc9MMwgAwXCDSht0l2Ny8QQnCumeqNpfKIh4F+s?=
 =?us-ascii?Q?etQlb/XmMUN+Hsksagd2JAq6qn6ECgIMcPVaNw/ivLTs6ImgYe7hjdXQPMC4?=
 =?us-ascii?Q?uWIb7FexdnA4jrRmAKeBiZAfWHy0EO0hU3lbeT0PMWE46Ovgi4m9mNUCg93y?=
 =?us-ascii?Q?j9zUBksozQWAfEo07UY/u90yjiVVKR70m1l0qj9az1ojils1maO4DJ61S4JL?=
 =?us-ascii?Q?ynCw2MD+tSg/5FYYwLlChngeTBJI+K0wvNTYvPWSyz0IcfF4xNamig4jvKNC?=
 =?us-ascii?Q?6vO+fvJm3Mj+OGYT4Yihkp7zNfPZGQxtnarC1E9yrpk36nlPtxOEDiQ6x4yf?=
 =?us-ascii?Q?ZEQvUGxyJ+uvW8/qMiD40fBYOwvWD4X2p5iFNn7snKOEl4nuMHHq7xUu2Mdi?=
 =?us-ascii?Q?ff57Of/skMv+zxEVXzhdlUO3Z0QhUhkOfFcf0MowaETnGtSZDst2hqNuUJKD?=
 =?us-ascii?Q?/lweDYW7bx+QlC4ksilDl4uQU0CbI5QRp0X74wvnEx4ahP3w4eE+XZF8ZEUI?=
 =?us-ascii?Q?BoNq1GMh99NjKOVHVTu26AVp8ojocZKAsqdzg0foPtVGbSeGiA5DavPECP+B?=
 =?us-ascii?Q?8zTUIkPb0vhLznBxu6S2JddhuqHVa+U6D3uZIlzpOcxAZUjYPfKBKpDcx4s7?=
 =?us-ascii?Q?DT8fypGO4z039LMyMCxx1whIm9UqazXXHycg17RnBRM4vZSOKI+03pCGQwvN?=
 =?us-ascii?Q?kPsqdJ81mVjS7T/JWNCWAmEid0xjDD85iY1nsRJ3JY7tAxo5KJMThZObF7y+?=
 =?us-ascii?Q?5Kcx8L7lTQN4j0GmMJcM+r9mtJjtxtna3oS30UWnkk1bgdpThbVOu5yL8rtQ?=
 =?us-ascii?Q?rv+3nIVFMT4fu97WVqcxmyou71LFgJBOfMg1Q+PLPn9ntcKdieKcC+hSsrTi?=
 =?us-ascii?Q?uO6hClsWWezMwkdrfqHpVgqJhKmWC/jjFQcOlTFwohH614fxwW4gU6SUNAK9?=
 =?us-ascii?Q?IGxyO7MLWmSeo3fabn89xMrwHCrjtHYieOaikXO7B8Xs9pjyQMJk/AnDPfRZ?=
 =?us-ascii?Q?WJbkF3mBMpKhinerL1aPlLV120Z4yAWXbeL1X6iZdtkGJn/Z2w1sjzkvq4A7?=
 =?us-ascii?Q?X1/IKi1du+IkLUR5ibHpjlgoenlfJ+BoJMUdjfghKTiTqWMy/Z7qseuzAttZ?=
 =?us-ascii?Q?g1Qf0p5K6gL+Pi2i56Oa23wrA2lcdi2YoVsEvrTOdnIZkBt65Ke5MajqRYr/?=
 =?us-ascii?Q?s1wAQlVhF/kearLaKhftWzGXcvCjMO2Q4mhQ9tEOYv85yjU2VUARuToyqQGJ?=
 =?us-ascii?Q?lKgPrta45QRdNbblc3apHwtElOeZWU+8jiW8ra/hIFI75d0uXUVcDU6FZsym?=
 =?us-ascii?Q?uqkltZ3fDhpp6F9+UKbDInyEdjqfDjOM8QJaHH9lBM3uKzH78IXm4RLpIvGg?=
 =?us-ascii?Q?YTee7c8ETeGpyLlbg3SgteYMiywulqI1G9dyb8Png2tqWW8yRUVVZbJ/EUZq?=
 =?us-ascii?Q?HyQ1na9xdbcm6oE/0XZwOswewCCdv3bpMLiQDOpXtxR1CkllK1YAyPMgEITQ?=
 =?us-ascii?Q?h4VSSunFVQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 117f1351-4e39-44ee-f15e-08df4ea208bd
X-MS-Exchange-CrossTenant-AuthSource: DSWPR03MB989140.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 05:23:14.8751
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JArdSgxaTvAkURFRGraAzeibUvIqHLW2GmxcpWvnJ914gkS52blrSCebAGr85swBEissJU/uwyuJEv/P3plQhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPFD0CD2113F
X-purgate-ID: tlsNG-bad1c0/1796016197-3B4D3034-542B799F/0/0
X-purgate-type: clean
X-purgate-size: 854
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

The handler yields the vCPU but doesn't advance RIP, so the guest
re-executes the same PAUSE on resume and can exit again straight
away.

Call update_guest_eip() so the PAUSE is retired before yielding.

Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
 xen/arch/x86/hvm/vmx/vmx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/xen/arch/x86/hvm/vmx/vmx.c b/xen/arch/x86/hvm/vmx/vmx.c
index 3c7374a9ff42..a5c68b5b53f7 100644
--- a/xen/arch/x86/hvm/vmx/vmx.c
+++ b/xen/arch/x86/hvm/vmx/vmx.c
@@ -4794,6 +4794,7 @@ void asmlinkage vmx_vmexit_handler(struct cpu_user_regs *regs)
         break;
 
     case EXIT_REASON_PAUSE_INSTRUCTION:
+        update_guest_eip(); /* Safe: PAUSE */
         perfc_incr(pauseloop_exits);
         vcpu_yield();
         break;
-- 
2.34.1


