Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FFD606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gfSI+lkF
Received: from list by lists.xenproject.org with outflank-mailman.1521170.1708687 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbjA-0002xj-P7; Thu, 10 Dec 2026 10:50:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521170.1708687; Thu, 10 Dec 2026 10:50:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbjA-0002xc-MH; Thu, 10 Dec 2026 10:50:20 +0000
Received: by outflank-mailman (input) for mailman id 1521170;
 Thu, 10 Dec 2026 10:50:19 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xbbj9-0002xW-1Q
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:50:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbbj8-000zRi-EO
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 11:50:18 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1a83e5-2eae-0a2a0a5409dd-0a2a450b9bdc-22
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:50:18 +0100
Received: from [52.101.46.58]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1a83e8-b7e8-0a2a450b0019-34652e3a4c53-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:50:17 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by CY8PR12MB7729.namprd12.prod.outlook.com
 (2603:10b6:930:84::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:50:14 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 10:50:13 +0000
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
 b=DqimN3ssC1U4KGVN2q2F3BX3tx9xaVI8jqobjnq/+mVXJVd96qW2jRT93pyaRagqWG1cqJaRAogDr/9t4Wi/+nEvsRN29Yo2F1QXNsUG0Y/4KL2yvMxfcZPh/J6WpmHK0Bs5gZR7hU9g57s/DQt4zKu4cPlAx08bu6Rp3v27Q1g+Nong+J5duwX5j315XV8aWqCnndlwInZeLZRAgGWrmqscfPg69zePDr99G5uS9P9b//pXpN3A2/BwZ0Zs5vdVOaJdwAg6F0wUOlTckRFs618nXzZ6bZkvEdjHnvq/w0371SlZUoLjHbX4yy6XABkgEV4zFYDYXGoKIzpM4T6a6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JX0ZadFGBL02mauWQy+XilUuFZu7TMcSy4WKhSmSsVU=;
 b=D9U0j1Fs6b4N5OAO6GjQihh5EX5hzLM7623TQMCfIR7hd+Ui3fzgeQqbOAtfnH+h5hhj7U3k7MNzQBcVbufReH6ar/OXYSV5n3JFP4D5SiP1YB4+qR53xSLfJSUm1vO7ujZjmG3O3WUSvlYc0DrcKltXrl3cZa3zFRlMBoE6LeTgYFjzTRO/09iDyYK+TeFMMI6UcVC5gJfC9lE7MmsSZUNBpkRmRUXLMdxDdJEuZh3vIWUcGlVvygubJ327aSSTlsVDpwUjv1KQsPy/EC6y5jdtJq/emNvTg47mbBc7Z3J59bf3J04/z9NfXAvYXpZrSx2BCZ/viPa/y5S7bbfm7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JX0ZadFGBL02mauWQy+XilUuFZu7TMcSy4WKhSmSsVU=;
 b=gfSI+lkFuHmPV9/uUX/q3/CFE/QzDhr9OTuKsd6ESCs+Wfj3bhqThl0CKLBgC5MEb5Ith1pFLAMAkOrVRhn63ZYEJagUQLC9XpcyNZxhcXvRG9O58BDVguwLkOhjzvPZAhF4IvYSfMNzI5HtYAb5hGczFOoaOFG1d2vEeFijFnI=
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
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 0/2] XSA-548 followups
Date: Thu, 10 Dec 2026 11:47:13 +0100
Message-ID: <20261210104715.42416-1-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0055.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::16) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|CY8PR12MB7729:EE_
X-MS-Office365-Filtering-Correlation-Id: 49a0b166-b28d-4de0-9d16-08df56ab5e99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|10067099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	ni7QUwwxgSAx92QuBf8O8wq8MM3iZPJ+SChvc4wUouX6n2dKjo63nYzp8+Hd1VwOXc9+6oA0ztZuY043otcOXoDmxqBDzlmBdkE3O7KrkPr83LpffVYCOQJRl+JbTEcfqpa97XLsx0SJZILKTuWrRA6jDo8+d+2fatTIVzFwdy2z8SSUr1eZix7xdXOTJkzgNP9unhpcR8BQ/a+zDvB9skC5pXIOW+gJ7NM+ffkO1vNGtKjb5wsRh3mseLyklMduh2XX1VJmv3Td+7fYh/kulEnhd08uQ/a41WELwKuij1R2yCFuD7b7blnCbBP2hirgUjlJEaCmYWibxk027PoLqH4TyplOdF4G+gtbenIPZpUcnJ689ZhlaN8q/c1BwYd0CFQAHR/WpnxO+Tj3q5H0SHvO0G8v5U4IGVqbViQIOD7dLzerMS6PcjkKIgOExKeUdPll5/6QJG1/7B0+fQQvQKTl8bimdF/J3B8fSlg2u6PVMx1PWNglnHm7D16njfOswNsrgq2hDRibIaaboltuY4SdzC8FrdJS5Y02YD4Wz6PBjpw9z8FlksbQqJV4lGyuaSnRfO1muY5pK8vuoL1sB/ZbJUCgk+jAKBo++yxf/KYX/gsyvE+KzwMJke9oRrBeIuVUtuHkerzkLxw8ogGDnjKYgCQc8yKawRQMqs78/3A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RHFCenBBaGtTMi9tZ200OXRKUjZucGVac3FYRkwyRm94SnBIajM5eExITUdz?=
 =?utf-8?B?ZDVUOWlIU2I5QjRVOGVWazgwLzAzSEN4ZkxMQlBINUZUSjNDcVdKcW5GeTRk?=
 =?utf-8?B?N2xKNTFWL2YyMlloRFcveENTc2dJYUVxRllBZWNSUmVEWGxjb1lFZTRVbUI2?=
 =?utf-8?B?akJvZk9Wc2d5TlZVbUYwS3ZGS3NBNXBjK2IrVnZQaUhXVldTTDE5TTdYbGx6?=
 =?utf-8?B?N1RRbU9KU0JCUW9tdmNmRC9uZW1tY1NBY3BxT21lVmd5QXU4cUxlaFV5bVJV?=
 =?utf-8?B?dUUvTFQ0NUE2U3hoWXg2aFcxdFRSZTY3emw2aVNkZGhMVlQzZC9Rek5GQTY5?=
 =?utf-8?B?bUZVaXk1TTJLOVFJazByOE9EaFZ3TkVMTDRqKzdSd01NSVl2Tk4xVmpETStx?=
 =?utf-8?B?UW9kMWd2M3M1Ni93dUV0dVc5L2pvZGFjN2JkKzhmMWhCeEI3a3lORi82c2Nh?=
 =?utf-8?B?NDFEMVdEMzVFZ1JYMkx6cGdtR2JsSXpaWWxMYzhqNVZ6cFJFNUZpazdrTjVx?=
 =?utf-8?B?a29iMzhlSjJ0THZFSEdYU1Z3c2dJZGlaT2V5U2xSajV3WkVaVmFoRURNakJO?=
 =?utf-8?B?c3U4dnhkZjc2L0NNeERhdERZRU1YeEdFVk1QcFJ3eUczZGpCSjFhSSt6WnNw?=
 =?utf-8?B?TGpqUzAyakN3L01VSXdBaHFwMnYvU0dVaXpBckw3dGpBUms2SnBqS2VlNFVN?=
 =?utf-8?B?NXV4R0RMa1VWbGk4QU9QNmJtc3E2SGpEQkRFYmcxZ2ZqM0h0SXk2OUxSRzhQ?=
 =?utf-8?B?YzFSaDd2SXNwNWNpUGxjUHJIalNNMTl4VnRJSUZiQ1hZSUpXUnh1TCtHbXBH?=
 =?utf-8?B?R3ViS3VGRmtJYy9LRFg4S0gxVWt2QXljbjZzWlhXU0t0d0t3K3oxYXU0aVBO?=
 =?utf-8?B?UnRBZGo4S3J5OFc2aytXbmZMTnI4Y1k3MzhqRjQwZzBwTjV6emdndCthd1hB?=
 =?utf-8?B?dXJBQUZtSEZhcWQzYUhYTkdHSkxUTTFpUWZDNEFDMU03N3RqNnc4b2Y5WklR?=
 =?utf-8?B?V0lYSEVNRlJGN3lCNm5tL2lxYTNJM3MySzNoNE9IQ1ZlejRmWThwRTFwZTBz?=
 =?utf-8?B?djNsTUZSOWtCTitzUzFLVU9sMnNkb05KRlZTQzdGSDhZVDQzNjdKWGRXUDlo?=
 =?utf-8?B?SUg0T3VZaWF1SnRzVXZJK1ZyNDFJcExMNFNHdk9adzNIeHJxQVVEZ1N0MFYy?=
 =?utf-8?B?RWw1ejdSSWdQTGJuRjErZm91MWVVN09qbXp2a2VIdVJkNzE1WDFnSDdrTVFy?=
 =?utf-8?B?cGpMVVVVK2xVUUhnNDlTM0dDS3pNTWFiZmliWEFMNWpNdkVQR3VVc0FQU0Ra?=
 =?utf-8?B?WkY1a2haL2V4b2hNRDE2RGtPZXlkUFRJbFc3ZlZMWCtMVFgzWHg1OU5ZVjRv?=
 =?utf-8?B?cDFjS0F2RGNhcTFaRTF4ZHkwNFBDeEZKT0g4K0hVNForR2syWnM0UklLZHBs?=
 =?utf-8?B?bjJWSGNUREtHRDdxa1REdmZiYnFkRXo1REZCNytrTFp5TGdGbDlsaG5LUHFL?=
 =?utf-8?B?VkY3TE5selBQcW56K1lyZ05ESzFQWk84LzN6emsrOFF5ckxEdlIrVm52UHNR?=
 =?utf-8?B?Y1hab0dFbGFCbkNtRVB1WXZKZC84SzdIUDFITnZVYzNaVk5uSDdFUDcxSXNu?=
 =?utf-8?B?SldKdmNVcEVmelZGS3YrcmxQcUd3UXgvWmVyck9OSlhwbEN3MFFTQ3BXTXNE?=
 =?utf-8?B?RHBPSTJvM25FeW80STFVZXBxdGJLZ1RKTDViVUZ3ZFdFanA3RC9FQXZud1k4?=
 =?utf-8?B?T2I5Q3FLWmtzaHJlQ1FmYnZlY2dEYnhQcmF5c2tmWXpmRTgxWGttaVZlYnl1?=
 =?utf-8?B?UjhkK05aVnpNY2N2L29KaW9rVnpCN3pBc25yWEhPSnFIQWxZN1k2RjVFOGI0?=
 =?utf-8?B?SS9aMzBMV0NlSGFqczRBNG5vZXcvcUNPRnNaVGJ2SDc1cHlOL1dGVDR5K1Fa?=
 =?utf-8?B?SDlrMTE1UmNlbXBwS29yMVF2eWtsdFVHSFF1WEhhSk9nL0ZnR2pxd21TZmYy?=
 =?utf-8?B?aFFnODNYeVlRVE9YNHpZckx2MVllSTAva04xRVYrVVdESWV1U2hDbjY5ZG90?=
 =?utf-8?B?ckJuZU5KbDJXTUVYblViK1d6c1RQb1NmSnBTd28xajhjemVhVmhXSEFNZmlU?=
 =?utf-8?B?Z2J6VjFXNU53bkUzWEdCdGZSd25VWmJUWVJJNnROcjRHb2M0Vm53RlorTFNI?=
 =?utf-8?B?dURSL3ZHUitrYjZCTXZjbi9xNDZUZ1UzVnkyUnYwbllvTWgyczZ5Y2VKRW4w?=
 =?utf-8?B?aXdXc1BzWDgraEhEVkc5eGhGd0F6aEtwRklSM3c1S3BGQ0tTNGFZRlZ3K2VW?=
 =?utf-8?Q?fmbFEtDkW3rKOcz0xZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49a0b166-b28d-4de0-9d16-08df56ab5e99
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:50:13.8552
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lOe0ZEuGhm3x4yDcGksTT1SEMxEP7+UsHjV/gz+7vbMva3eNPjUbrqu/T7SUYhTRPVNKYSTnSPhi9pZx45v5NQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7729
X-purgate-ID: tlsNG-42698a/1796899817-AA6DA9EA-2FDF1DAE/0/0
X-purgate-type: clean
X-purgate-size: 414
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Two followups after XSA-548.

Thanks, Roger.

Roger Pau Monne (2):
  xen/domain: refuse soft reset on dying domains
  xen/mm: refuse to deal with special pages in guest_remove_page()

 CHANGELOG.md          |  2 ++
 xen/arch/x86/domain.c |  3 +++
 xen/common/domain.c   |  3 +++
 xen/common/memory.c   | 15 +++++++++++----
 4 files changed, 19 insertions(+), 4 deletions(-)

-- 
2.55.0


