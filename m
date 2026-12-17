Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF650606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=VVZoVYYp
Received: from list by lists.xenproject.org with outflank-mailman.1535975.1716492 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe2Ju-00009A-Ri; Thu, 17 Dec 2026 03:38:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535975.1716492; Thu, 17 Dec 2026 03:38:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe2Ju-000093-Om; Thu, 17 Dec 2026 03:38:18 +0000
Received: by outflank-mailman (input) for mailman id 1535975;
 Thu, 17 Dec 2026 03:38:17 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xe2Jt-00008s-EP
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 03:38:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe2Js-003INR-RY
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 04:38:16 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b235900-2eae-0a2a0a5409dd-0a2a450ba4b2-20
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 04:38:16 +0100
Received: from [52.101.57.8]
 (helo=BN8PR05CU002.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b235927-b7e8-0a2a450b0019-34653908d615-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 04:38:16 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by DS7PR03MB5511.namprd03.prod.outlook.com
 (2603:10b6:5:2c5::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 03:38:13 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0709.005; Thu, 17 Dec 2026
 03:38:12 +0000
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
 b=A04OrU8VhqLm9t4Sh6EvyJntobzwxqf0bMWTyDQXGBH376hR/xtxj5W21s2/xtAaTvjDFLsJk0jMt1jzF2XPGZK8HnmFQ6Kft8ZzIiQO1qDUQp88YWvyPs+t0xMBExHW59Ze4HzPpQnRfAnpiRJ7CAWOhZIlUlj6dctCZyFZzECbRkh4+T74wILxZF/6dpDGijDzzFChSi9YWuodyOkl12rg5tFUD0HUxcXOw5es2wEvH0d+ubvdeQnYxSFspWEJI6IAVc5GZ9plVWRB2UlG2FvzraAR0oLrx37fB9AAI6CcTIVtjMHI6Z8UrxqWIb0RwpqtA9yxjRWVL2GQYh+fyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DMNKicEMls38vpun0UtAeK/agc0TLtcef4UqBoGYCNM=;
 b=XqAkdQvuTWCAyjAoMRQYP2PUnfLu5Ifj6qwLKolk37n43+uYL+9yTy6LMTlPDIzyZB1NoUpCyIXpKjfZ1dqrgWKg+8x+InRyXUKAEAYw1ovVvjaLJ4lxVPY7LYoq5jqu+yhj4u32wHSmoB5uBCNQoqOyc9xM2u22ijKbZ2G6wAZGfi4fRD0K/K6linTIxGue5FFNoOr465e1PVJPGt/H0heJIq4NPGVOx2xt5VlCvh8/XqRpAmHrtbKZpoMHZsROc0PfHMwCwEYYUefSDX1UfOG/4keEp6pJ8DFV7uWOECIN4LcjRunZ1kzXBMmDDoYwgMcU58GyA6nt0bGvtf1Tlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DMNKicEMls38vpun0UtAeK/agc0TLtcef4UqBoGYCNM=;
 b=VVZoVYYpYfOaeJNWdYDd6rvUdZYmTZOK+yiiie71f5PuyH7nQ/OXQ3Y7r757niDeQ8ATEUf6rF+4BoJIuYlB6V7NvYIWD8lwpvQapYfPiQBx+fa2NrWEcNPPJLi9v0/e8gu4sWrj3GFvfWtKXscqOPwnw0/00fx02FTmMIKKa9Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: changlei.li@citrix.com
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	chunjie.zhu@citrix.com,
	community.manager@xenproject.org,
	lin.liu01@citrix.com,
	oleksii.kurochko@gmail.com,
	ross.lagerwall@citrix.com,
	stephen.cheng@citrix.com,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH v2] tools/xenconsoled: add --syslog option
Date: Thu, 17 Dec 2026 11:38:02 +0800
Message-Id: <20261217033802.38885-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217031800.86796-1-changlei.li@citrix.com>
References: <20261217031800.86796-1-changlei.li@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0008.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::19) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|DS7PR03MB5511:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b2d59f0-ffee-456c-894f-08df5bef2d60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	owCecLPA2eRhn0wpFtSJHYSVeVgZX2kT4qNddlnTX0S+zMxTuHhWN4TnIn+uVBolfTKLs0BHWBv2eHw4TgHyotMAgZgSUAWXx6sxub0GNzgQix3cn3MfjuEHm3re0e3wdbajTDEf2yaLjS61FYGQFs5NgxVkVR1/Vzj70FSeLExDRbx5pQD9eChMjBCX5luzhhn1og9Q37DU8NjUuQNeFs1MlqB3YJmLqfvWLObiRVIh7OjakuxtSU3otm646Ho9Wjom9Th52sL+AcgeupZ08OxRCdj68VMnbm5M/SDxxOzPaChi4VgeTYPO1B/nn35E20fkr21SIhP9ptwvCzHhi4YS33pKQu1y5BBVQjvWNyCIc4vcNb9I8zP9xQKUK0HyviwgjlwYQWDeYYtlAAhSZXhEVW+/SeSxJIzUphXJnkndoqnpkooFD9M8Sx3tqLBEbOvLYoRse+JCPBNej7Lx6Y4Ggd4uHB4e5/EB+bGBQdC0d1G+6lTDnPnJgxd7I8/mPE7xYb9LxqCmKooeqlYIlSPKPue/C/fA/XyI+DcnoyoEirLY6igYlH/hwBIgz3E0aPC0S3IH5OvA/hn42rVJ7dOqgaLVjGCq0qIvyLSbKsfw5ZOYB7IxcaJOREIV8sfi2J3KiPMAcyeOz8OaPoMS6ktZDZSdhKSmVNx33UJ/ee8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?50CmhI4KA3k9qfM0X/GoQbKEQi9lPbAVbnDD7dXjwBbHGVbX9INZqeNctjo0?=
 =?us-ascii?Q?OszxSt6ksmgS8BAvPPjgMWiQocz2mKKkCvbaHVQixe3iQmmSn0jbKG87W+Ar?=
 =?us-ascii?Q?8S50E06kQ2hXadtza21ZH5JCVBrppk9W8HvkDOavFp7gEpOSSozGQH2MecCm?=
 =?us-ascii?Q?8faDIDv5TbA1cig36nGTWDqFAox5+4v5prUvhDzgomV4UI3A7qReNrh36RNJ?=
 =?us-ascii?Q?0vq5AvHDAMc7BYPsYzlTfKqxYO2D9nu8meQumEz99Eh4fr3HMlnyvFlKt2HP?=
 =?us-ascii?Q?Id5k8ZeBbt4e0E1yS9O0Xq9rNZMxuW+WlWo8PTThvV/MW8u3bwTgAE/fKrxS?=
 =?us-ascii?Q?rtWWAh9hy/qP6orQLqnEdfVqBx56dmU6FAR+IvDLjcjiq3bF8QDSRk+2TWmS?=
 =?us-ascii?Q?/i3p5MckpkOS0mWfUAj6WnCXBqs5yLmploOlxUEeaOKVyG4r0UPc0hPHACWR?=
 =?us-ascii?Q?dVPFewlA2cwz7kb1CbW1xmKaWzPjfgYByHsokBT60POSt9TNFVCVtm0ORDcx?=
 =?us-ascii?Q?tz2lYQ/5kzzaAnekrojRScgPJCytcYALldtKqHWk9vWAtczrDBAZ1lUtr1y+?=
 =?us-ascii?Q?koHYF9q5Dygkt5geAHk3tA1N3DfYb2JOSg6x2GH9KmDxL0yFUlMo0n0/qBJW?=
 =?us-ascii?Q?6RWgGy4z/okIrc6ivywDEpUrJWnN6Yhvnof95i2m9YBuzMqIbGDtKanjkNmd?=
 =?us-ascii?Q?Spr1dBXtHZwzn6i3VJ7s1xki9X2v0oOePks/8MiTkZKb2aBKxSxzPBdzY6XN?=
 =?us-ascii?Q?80CjVBGPWJtr9DAwnuxWvPEbtPMWo3XdOqv3ApdnlTDSSNwkxCuYh/Z1gkuC?=
 =?us-ascii?Q?2H4p1Qmz27wTfbIebEkixQJkbVoWT//FQ479pXdU9z37kQE/9Suieo5U2Mbm?=
 =?us-ascii?Q?GqmLRJzafbO/omXwC5FmopiI7xLUl4pDwuG4osdBb1VEZuvUjKY8taZtG5+H?=
 =?us-ascii?Q?qQbC7iPa08rYRLBdJIMSa+9Cuniopux3XT9vqLMwemG9JqybaMtrQRf+2cp8?=
 =?us-ascii?Q?JTPTVryhjKuW+hpfaWE+xrXZqgM2OxrKJSoZnyrZkpo+Qa0WHQM1iVe9uxJv?=
 =?us-ascii?Q?CRs3GV+zpG5TMgJ2GRmn41tZ9ggwpUdVQpriiDSNZzirSHeOdM92/1B2lFgY?=
 =?us-ascii?Q?PB8uZuA78hx3LVCgnA+YFdUXTun5rbafrUKlc9Pbrk2Ladkir/jlo37abY+X?=
 =?us-ascii?Q?p2ya3fjJt+S1UJkPZ+S5nauIx6MbVYuSgh7tJ0OPSYVGvVP4Edrl7EhXm+as?=
 =?us-ascii?Q?+iLPkrqVug7M17+irF0OhQ3g7z5U9qFPAf1ma9i1L0omtIjgSuQGzsZpo28B?=
 =?us-ascii?Q?hnAS6ywqVAYSA4S8+XooSqc3BJYZ79vLMcNBlR9Tfh746aMg4SpRYT8MzwYH?=
 =?us-ascii?Q?6V64dBGBvR+m//ukePD3YrdUkMfIAKq5TwdlWaJ8mEtjvOsjUqYtC3bdJ7va?=
 =?us-ascii?Q?GQI/1BlZAKMk/uItvTNUYcKdGxy1t9YD8Mz9bHdQ5DHybGe7L1dQ+Np5LBRi?=
 =?us-ascii?Q?K0+Ov8eBoGv9bFk1KD68Wy55ARpN0JgVoMq1tw/rSR72uWbQvYZEtPwdS2Fu?=
 =?us-ascii?Q?PSisQsZUZ8/cG/y18jrAZ236OjF8rWKtDseVEGCxI1hxRK6wjh065qCyD7Iz?=
 =?us-ascii?Q?0SGTmxyqxxt9/FPEKCnPVq1YJ9MNOUxah2cIkcFwAeBYJF0YsCdicltFipeY?=
 =?us-ascii?Q?67wPHmqqVZLtWlMgrvwCikyTBvV9EM3vd+bHCw3aXgaQTcpFSkWwrreCVOpD?=
 =?us-ascii?Q?Bpa79l209A=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b2d59f0-ffee-456c-894f-08df5bef2d60
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:38:12.7846
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CBzLkBKZ5z90h3HtSzxvpcJWXVtoNTngU3uGFMy7IKs5fGODMjArtdIs4FRBaINBVWazxVEZdilrVflMyJljSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR03MB5511
X-purgate-ID: tlsNG-42698a/1797478696-1A2C49EA-AF9DCAD0/0/0
X-purgate-type: clean
X-purgate-size: 474
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

On 17.12.2026 11:18, Changlei Li wrote:
> Changes in v2:
> - Replace NUL with '.' before syslog(), and say so (Chunjie)
> - Say in the commit message that empty lines are not sent (Chunjie)
> - Do not exit when the syslog buffer of a guest console cannot be
>   allocated; that console is not sent to syslog instead (Chunjie)

Thanks for addressing my v1 comments.

Reviewed-by: Chunjie Zhu <chunjie.zhu@citrix.com>


