Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E702606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=AvE4o6J3
Received: from list by lists.xenproject.org with outflank-mailman.1551960.1723675 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiNOr-0000Mf-LM; Tue, 29 Dec 2026 02:57:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551960.1723675; Tue, 29 Dec 2026 02:57:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiNOr-0000MY-Hs; Tue, 29 Dec 2026 02:57:21 +0000
Received: by outflank-mailman (input) for mailman id 1551960;
 Tue, 29 Dec 2026 02:57:20 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xiNOq-0000MM-F9
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 02:57:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiNOp-008owz-Fv
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 03:57:19 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b3320fc-02d0-0a2a0a5309dd-0a2a4509a0bc-34
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 03:57:19 +0100
Received: from [52.101.43.41]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b33218d-be1a-0a2a45090019-34652b29bb3d-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 03:57:19 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by DM4PR03MB6094.namprd03.prod.outlook.com
 (2603:10b6:5:395::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 02:57:15 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%5]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 02:57:15 +0000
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
 b=vNUJ638aFc6SbRed6QgKxR4nXuBEW/UjTDHgK+PAeRZS3WewG+hptERDMpze+OjozxIwlIeYYrX8hwz4h4ALZRf12fvoPm0F0APDLa0k/QMIG906h9bqRz2LphSi7VEzrx2VMblrP+C/mTrUpdG0pWD+ZjPQAV8PEUxCTGxFG8fpA87nuK1dgiXC2tp9uTxhrY7uyYyKWpvjGcnkEdiU/yuRCYkxvbuKH+7d5tvfJPBg1efhuwVC/108blXpeSvUbUtDYAFPXIkQBn5IRgHkoy5nVqLzr4QiFuhxOb031hkjIxOKOVEdGCbevwXbbYI+/4uhXqfS4gdd/+cepaxDaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ykPRMgC+rdC8l75d5VVh6wIM1TrolwHR5/YNu+4PDF4=;
 b=dYsDSmwNULVIhEhtV5pFEY1ZJNPY22su44AFErEDvLQXfrMozNBtv9iBpXqC6VOOKRwhVty1kw03oOpq0zZe4xuNlwIs+eQQYEY24LE9ZXAwY3V9OU66nosOtWyJEskaSF8H09qzATT7CBwixk19iZPgWwd91UWRthdNSiVrpjd08iZn88nvkJM2Cif8bNFojboNiLVAfufL5l20/uy11Qh9LAS+yOtu1Y1lEIqhFEa6yGeVreSs8nIku9zQPh5qDZ26tvHj1K6Sf82mnST4kS9f/b5U+sUJkLg2m4LDrxEf+tCp6mBN8e2QYyD+dbtxWjJqYpY3n7vxnsRZ871rMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ykPRMgC+rdC8l75d5VVh6wIM1TrolwHR5/YNu+4PDF4=;
 b=AvE4o6J3fJ1/sqv6s1aO/4gEVt6CyepWmi17o7m59uJRs//y22pKzWgEKBIDjDxNXyWs25PZ7XB2NQIFY0Duo0laB7812DEhGbBrWXHx1YAEfmYIwkUzQECFvhdz4ib2TsLIpJqAyok4Hm4ehCEkVVriMfBLSgKOr8Yev7UjpDE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: andrew.cooper3@citrix.com,
	Corentin Oparowski <corentin.oparowski@vates.tech>
Cc: dpsmith@apertussolutions.com,
	marmarek@invisiblethingslab.com,
	xen-devel@lists.xenproject.org,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: Re: [PATCH] efi: Ignore authenticated-write attributes of the SecureBoot variable
Date: Tue, 29 Dec 2026 10:57:04 +0800
Message-Id: <20261229025704.30749-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <aa9b3b9a-4297-49aa-acea-97d4dd5573b7@citrix.com>
References: <1798451227.8631fc262581453bbf619ec5b2062170.1a2bc0becce0005ffa@vates.tech> <aa9b3b9a-4297-49aa-acea-97d4dd5573b7@citrix.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0039.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::8)
 To LVXPR03MB989161.namprd03.prod.outlook.com (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|DM4PR03MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: 25600c58-725e-4b66-25a3-08df6557718c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|4143699003|56012099006|22082099003|18002099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fM2XYxtChtTONuiND/6BfUjm5MbiRHOFe57/uZzKy+HiwY80vcnJl931BHYyZP/ENrsRcSJpecy3lhIhgVODTeQnfBjpcgs1yCyBl9Gq+xn8LbZhYFqsWDeuFX+vBykKJRMoqvc9ekKrXpTuIDVvps+c6Ru58a5rXXlE1WI1Tsn8hxfy4L4Ik8w68RtjQBOkGurwdPMWAQF0IaxXe+G7tYmZWha9AZicR+iEVYwFGrJi2Oy4aqz1mSNELxATklTIy6xnjA3f6M7AzFnsM25It4lUg1yL1fuN2GMuLnsNjo9EnWzFsrZPgwEwUU6dFkqAD8ziKGzJlzGbnQjm0KlKwK76s/lBtrUk9JuVYNayuqPw8pjXB7jM/y20zdPwP/oINWqbHrmv5gMOiPDD5lzFdfu04pfkwCkZTS3XyK58znLs+DpOMd4oSkGO+kbsgawYInPDoln2xDAjIocdJT0FBvtKoZn2R232jj5IAhwtTBxUN74Zh1VyAUFIEb2PtbGzFcoevPniAXE4rU62rPdyNARMwX6onsG8ipn0l10vMsU1AHfIJYRZf/84rqguxL7BNQKWA4/2kobYvr3XutUIXL50i05DGey7zsQYvAHPJvnVRbjzh9OrWOI2jEOc5jhXlC3mkmtCwMNkqFCfaPSmAyC+YyzEzID81yqObg74M74=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?r9cMSNnwQuLpKaxbMkL/aknGcfEDou9Y7FbgrKVsLrjP+9l/IQ1Hy1wsu4FR?=
 =?us-ascii?Q?FnC7sZPyzyqd9HkeETB6QA/0mzQoo5WQXhvxi8P2GWyrugtgcFn8tD9sMlfb?=
 =?us-ascii?Q?5MvnSfpM2nP1IQl8cxvtgNlbusd/UdKhhoy06pifIXF/XelLJULCTSSdonWn?=
 =?us-ascii?Q?DDtNOZKTeaq3cxo8ISHj8VZs9d4S8T+7rZ7wxQo9wZPnyg0lXtvN+2dxNA7V?=
 =?us-ascii?Q?R7MOUfQ8w3sTuGI3tp4W6EkuhMszKpdwJ9lDG924TrACzyPxdwCX6U5GlGhL?=
 =?us-ascii?Q?uyKdSEf/bP45sCkSAAFdOMB2gEzgwOBj6yqb4eatjYzRi1c8vqANi67MoK/d?=
 =?us-ascii?Q?RvUDFePFCpF9hYsBxsdAkYOYe0S3VWcA48gFCkoT9a8ODzGQjZvRfnkYr9Rt?=
 =?us-ascii?Q?WKKs4oCNFsaH3Gt17x6cv1Dl3qqckeNwNHc40sY3DKnm72jbPLa9GkJX2Zks?=
 =?us-ascii?Q?s+pjDkEZWD4+BuSLf+tzDfL/QPIkskLM78DhY91FANE0/BlcndDeInXfqhn4?=
 =?us-ascii?Q?EDeqEM20wdcqZ7s8a/QhLI5YLuLIYjrb7TIHFv4BEgq99DZh7KSy5Tc9EYq/?=
 =?us-ascii?Q?pT4a93gghIY+YcTL/11rS5CHByAR5R5VkAwo10FB1tK5SD3q3gDQhGIlYXzG?=
 =?us-ascii?Q?KhvfhHv+PSbzXumPakeEVtHGkb/cxu5wBl5xbxZyzKwEuTG2E25dj37lsIp2?=
 =?us-ascii?Q?ADtj5RV0YYhU9yYkmdN9+35fgP9kau74tLAzcUgDgx1O6ZecMM6be5CJuTXV?=
 =?us-ascii?Q?hCbnxuN5xDPG4udZJmaqUiPnYVZtlve9NpVRQ6XaUtPixfbfNowKuZXfbMay?=
 =?us-ascii?Q?uW/5uGEH5TyKoZrwxqtAdk72FAqVX8FMZoqHBRRysiu0ccsd3J+J7QfE3Pn7?=
 =?us-ascii?Q?nLV9bKvHxB0RiX5VjsSMhN8DF+x+rKMZcYS/jw8gCmfZguoeJJUE+F1JiB/i?=
 =?us-ascii?Q?OAZrEKfdnD7B+cRIh+iGJNZIABeF5Spg++DHQElr/o7Fhc2YiOSR2SNKZBo9?=
 =?us-ascii?Q?a0sj6RiUTk8BrrOcjOLUMQy+hpmJ5HRPs++zTGNNt9BefNO2sOrF1UjmN7Aa?=
 =?us-ascii?Q?9yP50IR2wSS6TRsTPEl0DyMPh6pPlQnSJcEjYHOpzQwnFVU4meB4lPWqfO7B?=
 =?us-ascii?Q?np+Uk30tFIjOhey3lLxYYUVP27mkDw1TODMR51z0BJK8KFekCw5fZs9wDOKw?=
 =?us-ascii?Q?ZgoLSgNLxEmh2CboBj/RWleMwPkMhMrNKR4Lh/olmiwuNRY2MOp3yHi+RupF?=
 =?us-ascii?Q?UOsxmfV7n0O/l3om09XYAi+E6nT9w0Jm3B87C4c9p7ZgJk5Fin22pwcHBGMT?=
 =?us-ascii?Q?3unJsDK7B3nRaAWbRJgK6968GbYn1rsO1TCIMhCGw9iqnBcg0W+ScknLs4fa?=
 =?us-ascii?Q?3AKZA1UH+ukeiFSqw4ZzeSqBRJlJTzk9NziO/oSVGML/9hkwg/wm+KJqBuA7?=
 =?us-ascii?Q?UOdKItRd8xemQCV80Qr0MqyPXrB5BvNaedJSjBrHwUMEpeHTWpWQOCb5ZUTg?=
 =?us-ascii?Q?w4p9gI8wczbkmo1ik+MJixnnM8p6LLL/98j6Lk2Vl+asMshVmlo32qDQdTId?=
 =?us-ascii?Q?B6qiuu4rXB7Np0U6iBovoZzwQqyxurVhZ8Vs104SiwhmiwmIxqgswfXXJNev?=
 =?us-ascii?Q?bnrXu7RE8GwePsL8CHpdQPQQ4FHjRHHOu54ID4TtOnwm0Vu/xYB4DcxgBhO5?=
 =?us-ascii?Q?SE4iGHRtk93FKOjcWK0qeHSbRbbrlZWcaveziq1FMBhlELA/2diBREtVzs1U?=
 =?us-ascii?Q?dP9QzXftFw=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 25600c58-725e-4b66-25a3-08df6557718c
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 02:57:15.2219
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2G3Xv6wr29cJG1zRncR+8+O/sNrYJZyowF0pCfL1FlhmPCMOkt06TtVEvaf72mpxXF41IcbiJ3e78gu6krdkpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR03MB6094
X-purgate-ID: tlsNG-bad1c0/1798513039-FDA6E034-82E0607B/0/0
X-purgate-type: clean
X-purgate-size: 699
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>=0D

On 28.12.2026 11:15, Andrew Cooper wrote:=0D
> Linux does check the SetupMode variable (which, confusingly, covers both=
=0D
> Setup Mode and Audit Mode).=0D
=0D
I agree with Andrew.=0D
=0D
The patch relaxes the attribute check, but do we really need that=0D
check? The authenticated-write attributes describe how the variable=0D
can be updated, not whether the firmware is enforcing Secure Boot.=0D
=0D
For comparison, Linux's efi_get_secureboot_mode() in include/linux/efi.h=0D
reads both SecureBoot and SetupMode without requesting their attributes.=0D
It treats Secure Boot as disabled if SecureBoot is 0 or SetupMode is 1.=0D
=0D

