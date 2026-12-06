Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04613606A31F
	for <xen-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=rWo2Zikn
Received: from list by lists.xenproject.org with outflank-mailman.1516716.1705762 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaCuY-0001Ob-7o; Sun, 06 Dec 2026 14:08:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1516716.1705762; Sun, 06 Dec 2026 14:08:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaCuY-0001OT-3M; Sun, 06 Dec 2026 14:08:18 +0000
Received: by outflank-mailman (input) for mailman id 1516716;
 Sun, 06 Dec 2026 14:08:17 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xaCuW-0001ON-Rx
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 14:08:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaCuV-00544K-UX
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 15:08:15 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b156c04-2eae-0a2a0a5409dd-0a2a4505b0d8-42
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 15:08:15 +0100
Received: from [40.107.201.1]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b156c4e-4cb1-0a2a45050019-286bc901e12a-3
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 15:08:15 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by DS1PR03MB7941.namprd03.prod.outlook.com
 (2603:10b6:8:21c::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 14:08:12 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 14:08:12 +0000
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
 b=v+pmTBwtDkmkmhKE2FKnp82wh40wQ2mNUd7pxRE1jFz5NDK2EYs/9+Qt/YxUnTSy+yH7ADhtxE30knO3dYg6SCzCnbia2PMcYlI2QAcmy51DQbMl3LBbP/cYwdV/wK1vfEsAo5QKPtY+O7WaGgOqt2tqQhGgIFW58fVoASwXkNtTg+6b6X0+w2PN/n8W7XnmwjdA6Sj/CcxvwD1aLzLAcQbqLNElE9mm3EYMsEnWRpMJH4r71ZpGH/QPmZic/+8ah3spopPFz0MRkp2g1L8H+2QMihG+B+yOMeVb86XPuYcD5nUxl89OAB9HW8SQMIn6JL1yf+3mPRpDaBFLWYKRgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=swgD66bR3qITDRfSUd0CizZE3k6BrNxueR43NYmq+6s=;
 b=M50ZDbPnD6JsXWMFTvO31VjqbzBho9v5cRrcwuFHFG0gZugdiBgDgWaVCySIa7Sxh1g8/EULfof+4t9bvpkZ8bWPCyfLCmOiBPdRdxImU7AJS5lOcaGGXPLMSFF5HorEXX6EBGdNICC/Mfwr2JX7C5dgnz3czmNLsGiHMcsgUaDb+4Yyg4jKzyzZhSzbo1ucRmivcTENkYnyNxZb+VCK8Db6MTRpH6nFXJHDCGMLQ4P3v49fCXMUAix9DrSNnsfNETWuHLQmgmqxHWWTeesVMhYoET0Mo/6NlWHDSoMnWBJbA9bp8r3YxhHe45ltMy8ex5/WZAIndGBP2ro7ZH9ZlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=swgD66bR3qITDRfSUd0CizZE3k6BrNxueR43NYmq+6s=;
 b=rWo2ZiknTTkca8Q65EqHdkTPhMILXE3Q0Z4pMYJbO3UwO+Z1bkBK9Dku9lwSk46LUXpPprxOYsaRnz3y7DIuBtvmejNPLfcWutO0prh45hITEQVi5Xf/DVHCyn7Dfq76b5NvEDt4YNiQuIQ26yubygB67RGpcQm8prSWgruod+o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: andrew.cooper3@citrix.com
Cc: chunjie.zhu@citrix.com,
	jason.andryuk@amd.com,
	jbeulich@suse.com,
	roger@xenproject.org,
	ross.lagerwall@citrix.com,
	teddy.astie@vates.tech,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH v2] x86/nestedsvm: write back V_NMI and V_NMI_MASK on nested #VMEXIT
Date: Sun,  6 Dec 2026 22:08:03 +0800
Message-Id: <20261206140803.312303-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <a98d47db-7313-4c1f-85eb-118abbbcdcc7@citrix.com>
References: <a98d47db-7313-4c1f-85eb-118abbbcdcc7@citrix.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0086.jpnprd01.prod.outlook.com
 (2603:1096:405:37d::14) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|DS1PR03MB7941:EE_
X-MS-Office365-Filtering-Correlation-Id: 09c4529e-f1ed-4aaa-8206-08df53a25d03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	eHsJXisF7GeKPWUYep6ole6CZW7NBXdeRCeiwmQqZBJx8+SK2zWYkbTyX0NrO3hbN8zKicRwjIDnXxTR8MZ0ZEb30NHCTSgj3HkKwCb5crj0BrxLkTxFpAvLT25jjGT4Ry19URLBcElGLQ8PtWH/nUNn6yhz7IrOHjD+I9bk2ZMd3xo37cnoIWw1LisElGWg4gEFGYOriYtdRBGluCl/18ApsEURvw8RCkMUdvanwsKxb8a0fxJTu1OjrQOaa3IhfxSqvxo9h1+WvUTTLgINBMLjieMql5voVAz065lxivkSa1WO9oI/mY2klYIeYeRuSi9c1xFioK8fHMXLpOs5WfZG3L5otxCqeORPZsSu2rSKMIgjFW8X4RWEOX8hDTxSTbOv8GpLPBvNqab02qxB8noyf6ioYAHuUllWJFqau/FuodvrxRRuXH1RVqrc5uTWqQjTEcRWE4pOCkOnBKNWXnJLMq1SevFYn4yB49B0gKsthq0Dma4fzDrUFk6OFN6d2qkb/fQBfbT81D5/P1OCTcFX5gq7xdnU4aAafxU9u0sNWRE5avz0KjjeWMIuaqYn8fWTVYfbjJsjCh1FRicOkjSSUmzA8mKYBJ3/wi+361FsL/b6D11OBhr0KJZbNQgrtl5ngEtNNilmu3wDif+L8bNwCLHTjVb1kbGuWgRpTHI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1UYbHUaeTy0LzXr6ZxtXWzqbSVodn3qc0phl4rUGZq9jiyzKeSHDd1lzceaL?=
 =?us-ascii?Q?vf90zm1nTmzUxyRfmQ5Hlb+1R7gN/xlJ6SvTDsxJrleRD2hukiRyGeA3bShq?=
 =?us-ascii?Q?OYXbt+Zl2cws9rhB45qEZiF1wZQwkOSzjJQXO/7/I1Wxm58MXqsQtl7KvX+R?=
 =?us-ascii?Q?kNyjG8AaRihKVJ/T29Fx0gWDRNV+Ku57jGABG3EZzpBHitzRH5JW1jPC0Uyk?=
 =?us-ascii?Q?G8nM6HZKWnePpmMehJjRXMFiHCUBqqXHdmuy8kdWmzJA3Y0WSMFLudCPR2zJ?=
 =?us-ascii?Q?rL0buvI09c18ybk5zwyJo4XaEBhfmbGa/hVx55WoQMtq1ezltNaGgJbi8UmF?=
 =?us-ascii?Q?H3tKk2pG4klkNq1/DRYWmykqG1HXeytXu4LZzoc5Gr1WdLax4zM1P27AQOnf?=
 =?us-ascii?Q?9O9jnlrghWwIovoldJM4ORneaD+HFfxwIBD8bZT44TEl0RC7Rsmk31LfA283?=
 =?us-ascii?Q?cYA6LzheI+srjLEqFCzFobYNCsTj0h1h1IsLw0ebrEzBKOynUMIaGYvVcnR/?=
 =?us-ascii?Q?kZ1BgOhHs9N9xxGlQGENZ7UICrTULRfMh475L8RS4Q7O7ktjJollYtGL0rNx?=
 =?us-ascii?Q?x7Ji0/2tO1cXkwRVWw7ToAK06DYwJDHG5JOn7DqR+Ovks5YnM7rb93CqhlsD?=
 =?us-ascii?Q?BQyjT6XmPTDZHugKT771RuDWU/nOHaB9jPDE6fppbvpLUqrCwH8mnVz6mu2r?=
 =?us-ascii?Q?GHMk6TYuJsMJN090RS9FSLZOSpnlKtP2vRMCVYUTBbIe7ZYuFSYEBAKfUPsQ?=
 =?us-ascii?Q?q+AZBrVaEoF33GFlTkysA46jblUE7TLbaOsDXnJ0PX0n0QYXAD19pdycF1Lb?=
 =?us-ascii?Q?fEGK2Vv8OivpnHA3pXuwrO52pPudnXQwEt/L0B007bEA+QzTLM2c4ZZNtT5T?=
 =?us-ascii?Q?sMCHr/Xn2hUHNgvAy0l09P1ZPfb9V1pR6CL5HQdH6mRUUcW7zyIaNeiiuUzQ?=
 =?us-ascii?Q?ri6VHORKe/YTDnuwtC8jWqvXo4ikCSyoqXKm+FkPMdBaNUM/XMHxr3YD7Ttf?=
 =?us-ascii?Q?/EWWy6bM80DBnsaOXczOJN6GtQaPAemwuLvEoHj9ti+fh01KJxJQQHocI8f+?=
 =?us-ascii?Q?kxPRE20YnoVpd/8SbmegyCLTPxlsRcyOBXas+mquNpSGtSwFpie/vPn+2wPA?=
 =?us-ascii?Q?tTsQhitcUeS+R34sB7oSqr5uvoRwfdS63IHoDBItiTkOccwIPXNNbVDlMo2F?=
 =?us-ascii?Q?OgfkUonHuDTLH402QhwLx9FEzUhAVQCh2oTElAMe/yRhyveABgruQnrkzeTM?=
 =?us-ascii?Q?s5KuLIWWY304sHT7bfffoNRdUvcAvik52PxpOk62EjAjSEH2ElXb1yKunDTI?=
 =?us-ascii?Q?DZyqWu5zlCCRZnZd/ZE+O1+0XMOE7L8mt7j39sLfOLZ4CCD5SMyLiNA/AYO1?=
 =?us-ascii?Q?+dxWzGRAp636iCdWQrFFmXXdBHvIlXTY/1zPAXkbVEYbxWYlexPaawXU+nTQ?=
 =?us-ascii?Q?TmhhJZS0Sveq+3s3hxoszRoXsDD7T2aJUayGr/ZYoFIWrDlkZka+0zK6g00K?=
 =?us-ascii?Q?s+jTDT98GOi1yMqjBsH284Ln86awxBvlICibhLtmTOB8CcG735zICewRhBUf?=
 =?us-ascii?Q?D7RlK7pX/jTLsrjG+C0nZkEkPp2oEjHIOUvAahMd7SrUMj4Sg6PNYLkU/yxm?=
 =?us-ascii?Q?15nn+HUNTQDd2uEFza/Bbmhl+Kz2POlN9t/4GQpVSUlfcWErkyTS2LTD4JGv?=
 =?us-ascii?Q?0G7dbGgSKNqbs5HXElPXnDLLK6g3gAP1Lkfj2diX7WESop1Zf6EOQpUfRUNg?=
 =?us-ascii?Q?osiGcnfbIg=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09c4529e-f1ed-4aaa-8206-08df53a25d03
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 14:08:12.1418
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QVjFOljS2dYF74s+YAWhlvSlHcMcWX0ojTE35wJuNDfAQvQkb16hSEP4gj4EOhQN+q5K4jG5PsIcKcRUe6uCbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS1PR03MB7941
X-purgate-ID: tlsNG-c201ff/1796566095-724B42A1-F7B44063/0/0
X-purgate-type: clean
X-purgate-size: 909
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29.10.2026 18:29, Andrew Cooper wrote:=0D
> This comes back to policy work.=0D
=0D
I have checked the following commits in Ross's code branch,=0D
=0D
- d5b1400e9f99 replaces the wholesale copy of virtual interrupt controls=0D
  with an explicit whitelist, preventing unsupported controls such as=0D
  AVIC and vNMI from reaching hardware.=0D
=0D
- 23ac57d2083d clamps the domain's SVM feature bits to the maximum CPU=0D
  policy, including choices supplied by the toolstack or migration stream.=
=0D
=0D
- 0ec538119f0dc then exposes vNMI on capable hardware and gates its use=0D
  on the domain's CPU policy and L1's enable bit. It checks the required=0D
  NMI intercept, writes V_NMI/V_NMI_MASK back on nested VMEXIT, and=0D
  preserves the relevant NMI state across save/restore.=0D
=0D
Andrew, what to do next? Is it sufficient to wait for you to commit this=0D
work to upstream?=0D

