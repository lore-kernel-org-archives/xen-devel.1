Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCFE606A325
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=i177vYqK
Received: from list by lists.xenproject.org with outflank-mailman.1508930.1701759 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgD-0003O5-83; Tue, 01 Dec 2026 17:30:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508930.1701759; Tue, 01 Dec 2026 17:30:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgD-0003Nw-3g; Tue, 01 Dec 2026 17:30:13 +0000
Received: by outflank-mailman (input) for mailman id 1508930;
 Tue, 01 Dec 2026 17:30:11 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bernhard.kaindl@citrix.com>) id 1xYRgB-0003Lw-Hc
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:30:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRgA-00F9wt-U9
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:30:10 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0420-8faa-0a2a0a5109dd-0a2a450ab66c-6
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:10 +0100
Received: from [52.101.57.10]
 (helo=BN8PR05CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0421-f2d2-0a2a450a0019-3465390a786f-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:10 +0100
Received: from LV3PR03MB7707.namprd03.prod.outlook.com (2603:10b6:408:28b::21)
 by DS0PPF05D0BD7C3.namprd03.prod.outlook.com (2603:10b6:f:fc02::385)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:30:08 +0000
Received: from LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf]) by LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:30:07 +0000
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
 b=sz1KZiArTRVxy+1+Eu6n7vwqrbqO+FnxT9/ArwBc2wCPr3BFKkBwYXISoQ9bezgtvZ7HSZdauGwJv4zG33c3TPaVHsNAe+Jz3fgw9M2/tRq2RW8Xdjzqs49Msoax5Rz5Z3nVqygJ68nPc0yA9nRMJ9qgKIERO001nCR77YRSoEjkQbgI7vDbBo/0nE5wySngP+8E8fyyvcMHM5mTFVglvEplzMQ7+hRSQxpauhT6wkp87aXUmjGdbZqvKrGSnsNszVV3JsdtTd+XbiFYKrCwTurlV9lRT72gtS/mYkQJI8GtEsXakM/M46torMbHasnVfHhMT+0DrYp4k31ntqC3XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ar6qZNnJUFUfSWhi9kVn62ysAa1HW+/4xsHEnFTL298=;
 b=OI6WYWMI1FjgsZgpJknBjLMIAOUZm9pK3cI6IPF9QS7+x074yC4JXPsf3zlNMRClY/pt/tkDkwEVRRv0uc6pYM0FETYdgCPgIw+hzv6A3mtvy4MdKAXE/5ZHpFFnBKdPaN7MPeTV9srU7YASDvbJL5ztrQK1upz7Pvyv776NFYaDoc8Xj2z+0cQy2Bd8bbvrDJJcuvLThUvjsMlzitxRjWvb58XQriQuVgT7jkZKJpyE1a0BGjuya84sguljBSVVvDn8B/b3bmU9lrrfT19oJ8VrOegay3SCHKuelger2nSvxEMn6Hr+MCPMMwdR+QNNi63ZSk0BSglyj2GkHtAgDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ar6qZNnJUFUfSWhi9kVn62ysAa1HW+/4xsHEnFTL298=;
 b=i177vYqK7yzNJQ5ZihHWk+WlKd/+ecw6zvzk0iUX0vEr1dg3Rvh9itoPD9L6FWGSEOKrT5sFjMnSvpgXmwfDs/g4tbXAcKKoN20rq4QN19qE/uSSht7Qprj9/V/wCbIpNEP6/MVq1cM1x//zhrj4jUff7x1U1e7IpFovp8agdmM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
Date: Tue, 01 Dec 2026 18:29:41 +0100
Subject: [PATCH v8 1/8] xen/mm: protect per-node claims in get_free_buddy()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-claims-main-v8-v8-1-d0e0d1630cc1@citrix.com>
References: <20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.com>
In-Reply-To: <20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.com>
To: xen-devel@lists.xenproject.org, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 "Daniel P. Smith" <dpsmith@apertussolutions.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Community Manager <community.manager@xenproject.org>, 
 Juergen Gross <jgross@suse.com>, 
 Bernhard Kaindl <contact@bernhard.kaindl.dev>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>, 
 Bernhard Kaindl <bernhard.kaindl@citrix.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796146196; l=5920;
 i=bernhard.kaindl@citrix.com; s=20261024; h=from:subject:message-id;
 bh=V9dl5STz8RrET8ErZfLu4++JYyroFlmWUHxoLHNJt3s=;
 b=KvCaAixHGr51fCi02dZa2Mj/FsyX66FBElsd0A+FQhXOhaaeMa9Vm5gA5U/Ud7pylOmb3BGwr
 ON2vV3s6xbuAAChoRkmm4k9m2r7uKcRhKj3JkS1soxg2Edpo4b0IzMk
X-Developer-Key: i=bernhard.kaindl@citrix.com; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-ClientProxiedBy: VI1PR09CA0101.eurprd09.prod.outlook.com
 (2603:10a6:803:78::24) To LV3PR03MB7707.namprd03.prod.outlook.com
 (2603:10b6:408:28b::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR03MB7707:EE_|DS0PPF05D0BD7C3:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a41ccc1-0dc5-4f05-60b0-08df4fd0be7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	TXfWOAHt3mfRa1z1ON1MVF+2BiDkTtkPUTooioAJmV3HUcVSCxjFDxk5B612cenrZdx8hjhE6xFeQ+7uFyDj9TkklWb653eE6uCp79i1/GrKXBbOtvmlM9imOo+vvXy8vC3Hso36bqwR0Mw2JJl0oRArQOKLtjxeDL0MFe2ZZVZI21lYtTnNQRG3DCmiLNi9ctkoJ0q5I+L94AZ/4RePfOrcsVUoVEn4e1o9EoFlslJNq8Zde2yrZvqDTiGKXbPznPAOyWRnjchJPcJTVqiIm8raViPjzCX/HxkqRINzZkjGzdOAb7Yf6iCGI5kUXvSDNJs06fDBs0lMuOEEfgMmFq+y/lncujPYyZfF2u4bcpK4B62IUZRyf1WzA1CjwKqc7+py2bHUBNtGWh7AXN8DJUhWKOohduqbF2X1T+9cxw9d93UYMIsX8jXXFyOFnmGwoEV0r4aR/mLokgOBycNNSQtd1qiCfVHEDLnoVcVb35Ncso/8DAtri1cIeeOc2swM32BICBDNq7bxllXPftjGOdoOKDhjePJdNasW3j/jNJgh8oRlDaE1JYRBg/iJ1rCuOoeQJ7F2aCxsftWHz+yO8wG/zH9jpPlK6hMNpgIGL287L9ASA9mk4rD80cMXucfcKzaEzh/PuEMrhdtoLT4J7Y3/BtZ89Tgx84EJmtRZFXg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR03MB7707.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b2NvZTk3KzRBYlNoNXJFUytGNGFBNno0UWoydm9abUhsN1YwSy90TWcwWUI4?=
 =?utf-8?B?aWZYb2MxTExGK29RekduNjhrQlByUllUYUdWdWdFSnNuUHZMSjd2bGV2OTZC?=
 =?utf-8?B?bFl5SjAyZHpobmRlZHlXOFJubk80QThvWHNTa2VTampIcGdtU0Ywd0I1dVFo?=
 =?utf-8?B?YTN3VEc5Qmh0TjB5VkdtUC82QjdIcllYQTdwL2NvbUJ1MG02WEZZdysvL1I1?=
 =?utf-8?B?TXB2SmRCRG44SDF2WDd3c0ZZd3BhV1RYOVBUV1dqaEQ4Z1JjT1RTRGhqNnVu?=
 =?utf-8?B?RUF5M2xjUHBGNWxoSDFzRjRiU2IyZzVqTDBlZVgrZUJYN2FieE9rQjVJZ0RL?=
 =?utf-8?B?Mng0dVM4SzJpVytzbkJBUjM0L2tuclQzQ2FMbWw1czdZMjVXUXFJRmR4R3Zo?=
 =?utf-8?B?KytMY20yMTBvVG5wY3kyUUhIb1pmODBrdUZkcDBITlU5bXFpWjJRT2hLT0pD?=
 =?utf-8?B?UXJIZmhyVUorSFk5c0RHMVJ2OXUvckdicWVWL1JPZWZOVC9EbTV1Q3RWcjBP?=
 =?utf-8?B?Z2VHUUhYSm5zeXVIMzBMMHVoRWhWZUV0YXhhcE51YXFWb0VIMmtSbWRXanl0?=
 =?utf-8?B?Nks2VWtyeWRXOHczeVpjYzY5Z29qVDg5T2loOWxCMnVLZGY5b3h1ZnJxbjE0?=
 =?utf-8?B?Ykp2Ynd5N0JXTVhKTGhabmk0WFdQVnJQUWNZVVd6TkphOGkvL3c2YU0zQ0I1?=
 =?utf-8?B?M2pKZkZseUgyNnZwTXFTUjRLM20xZnMwN1F2WEJzVFcwaFFFUG9KbWllUW5z?=
 =?utf-8?B?Mi9zL1N4L3JLcDV4anI5SElaWFVXeGo1eEN5MWFwNHZLaVUzbTIwcXVab21B?=
 =?utf-8?B?bmd2L1JCQUFqRC9VUW5xVCs2Vk9OL1o3dkNlaTJMeVkyZTlkYXY3YmxIUzZs?=
 =?utf-8?B?cjlaNmxMQWtpWVE0MlhvZFBwM00xdG13cEYxZjdzbGdOWnZXZWhaeXlyUGtl?=
 =?utf-8?B?NnRkd1FLZ2NhZWVxODlrR2czVFh2ZStlVkNmdXMvQjl6RnZTZFBiSFhwOHJn?=
 =?utf-8?B?UTBoSEdTMHFDVllHTXFUTGlUMXM0VUhXSkdydkNsV1VzOVdta0dVT1lqc1d6?=
 =?utf-8?B?alJkK3JEdXhzdzhPdzFzbGZISUUxNjZnY2hVeGpHc0JFbDA5c0NLVU1uZlA1?=
 =?utf-8?B?MWgrOUJKSXBrbGhFeCszbkJDUTRWT0F6L0V3VWE5TmNuREM0Tmpya0pnOGZ5?=
 =?utf-8?B?bVlYYkdzMnZ3SXkzY0piTlVkQzRnbXpYM2lsS2NOaVpYQWxFMUExNU1vdHQw?=
 =?utf-8?B?Wlh3WkgrUnlQYjdwKzJLdVBXVnhWL2dJcndIUStWZENRTnRQbTFkdkZvMHg2?=
 =?utf-8?B?QndMa3ZULzVqZzhTYUJYeEQ4Y1BGM29MNjM0MUpHMTNxOTFoTW5qOTVUSzAv?=
 =?utf-8?B?N3pzRXVKSnhCY0JtQXhua1I4b0ljaVFmQm1hWkNOdU9vZGFDVU1VRTRJa3lP?=
 =?utf-8?B?V2RDaTNXd1lWNUlTeXJLNFVVNWRaUERmZmdpV2RaTTFkQ21XeHlCZUNlNWVi?=
 =?utf-8?B?ZEplSEg1aEpBVjlnRDZhSXFmSklaNmc2UEt1VzlhaDA0NDU2SDdkTGVwRzkw?=
 =?utf-8?B?QWdUSUNVM2FxZGhJcmlac2tnb3M5QVE2NUlpNCtyZFV5SUJaS2RXRFRLM3RO?=
 =?utf-8?B?NFRFT1VnVlpyUlU4L0xEWW1Id1ZuTlJGZmowVk1BZ3B6cml2c2FCN2NXVUhp?=
 =?utf-8?B?c0Y1eFVLeitObGJJZUk0NTVaL1p3NlZvaE9rMUU5WFlJRjJWMCtHVnhKQlBB?=
 =?utf-8?B?MjRXUE1TaW1QRllOdWZmMmdSNHF4V0VkcTlsck9KRFhNU3B1TG0vU1Zsa2lQ?=
 =?utf-8?B?bFAzYVdGMmthZFFjQmNSeGhLU0xJU3ViNFE1SE1jMVIzUndQY2syMzR0REdV?=
 =?utf-8?B?ZWhZek5XUEtiSDIrYUtMRk9zbUpNcGVJV29mYndQd2IxY3JhYkxOQVZoOHNO?=
 =?utf-8?B?MHZoRDFNNFVsVXNzY09MT05OdTRhQzVOOTgyeGljZkxZbzBEWjRJSWhFTnQz?=
 =?utf-8?B?YlZCaUNQM3FJRldtSkpEdWdwSnZ6ZEFWemFLbFNrQnpQZm1tMVVrMCs5aktu?=
 =?utf-8?B?WGorU0ZIbUVnRmgxek1XVWNkQkY0WWh3bVVhYSsrY3UxeTF0T2tBUzJzK0NN?=
 =?utf-8?B?Q25aTjNWSlpxVzFBVHJjN2NoelBnalB3blhzeVYwbGwwNGlZa0JSVGtxMEZy?=
 =?utf-8?B?LzlMdFA1ZGtYcDAvSkdXOEh2aTdmK0dqRWV3VVlkdmU1NFZNYnJwaGF6WTlp?=
 =?utf-8?B?TmxUUUZXWGxSeGkzaElrNFh4RE9XSitJcDRTOTNMWjhvZThKTGdFS0M1eWEv?=
 =?utf-8?B?V21UdnQ4cGc1SldubTJacWNRMVhKWGNoNW5tMmcvR2tYY2o5YnNpQ3E0dml0?=
 =?utf-8?Q?DERSQgnzfxSKwWh8=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a41ccc1-0dc5-4f05-60b0-08df4fd0be7b
X-MS-Exchange-CrossTenant-AuthSource: LV3PR03MB7707.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:30:07.9437
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ajgBdZ48zX/T5s4Lnvme5V0qvC2U1IvlfgXuQ/LnOzHhqB0xCcQ1WCKYL0xn+ST/zvtrcIynrji2LzyKllv4bB+Nhn3Pp+uPRD3Ikp6iBk4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF05D0BD7C3
X-purgate-ID: tlsNG-4011c0/1796146210-514C7CFC-FFBE64F8/0/0
X-purgate-type: clean
X-purgate-size: 5922
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before calling get_free_buddy(), alloc_heap_pages() checks
the outstanding claims of a domain. This check is unchanged.

However, allow an allocation only if the node has enough unclaimed
memory after crediting any eligible claim on that node:

- Before searching a node's zones, subtract its outstanding claims
  from its free page count.

- Clamp the result at zero, as memory errors detected during Xen
  or platform scrubbing can trigger machine-check recovery and
  sysctl(XEN_SYSCTL_page_offline_op) may offline free pages as well:
  Claims protect against competing allocations, but can't protect
  against physical memory loss.

- For ref-counted allocations, credit the domain's claim on that node
  to the available capacity. Allocations with MEMF_no_refcount receive
  no credit, matching the existing host-wide check, since they do not
  redeem claims. If the capacity is below the request, skip this node.

No functional change without per-node claims: the added check skips
nodes whose capacity is below the request. The existing per-zone loop
would reject such nodes anyway, so allocation outcomes are unchanged.

Signed-off-by: Roger Pau Monné <roger.pau@citrix.com>
Assisted-by: Vibe:Mistral-Medium-3.5, Copilot:claude-opus-5-5 # review
Assisted-by: Copilot:gpt-6.2-astra, Copilot:gpt-6.2-sol # review
Signed-off-by: Bernhard Kaindl <bernhard.kaindl@citrix.com>
---
v8:
- Make d->claims a pointer to a separately allocated array,
  or NULL when no per-node claims are installed. In v5-v7,
  the array was embedded in struct domain. Allocate it only
  when needed during domain build, leaving space in struct
  domain for permanent state.
- Replace the assertion that free memory covers outstanding
  claims with a subtraction clamped at zero. Free pages can
  be offlined by XEN_SYSCTL_page_offline_op or machine-check
  recovery, including for errors detected during scrubbing.
- Refactor the submission into smaller topic-focused patches.
- As suggested by Baptiste Le Duc, add request = 1UL << order
  and use it in both locations that need to check the request.
- While at it, fix the incorrect comment above the zone check:

  /* Check if target node can support the allocation. */
  if ( !avail[node] || (avail[node][zone] < request) )
       continue;

  to:

  /* Skip zones on the node that can't support the allocation. */
  if ( !avail[node] || (avail[node][zone] < request) )
       continue;

v5:
- Introduce the per-node claims array to track outstanding claims
  on individual NUMA nodes.
- The previous, functionally equivalent per-node claims protection
  method is deployed on all Citrix XenServer 9 installations.
---
 xen/include/xen/sched.h |  2 ++
 xen/common/page_alloc.c | 22 ++++++++++++++++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/xen/include/xen/sched.h b/xen/include/xen/sched.h
index 644cbf70d0..2ee5354bae 100644
--- a/xen/include/xen/sched.h
+++ b/xen/include/xen/sched.h
@@ -429,6 +429,8 @@ struct domain
     unsigned int     xenheap_pages;     /* pages allocated from Xen heap */
     /* Pages claimed but not possessed, protected by global heap_lock. */
     unsigned int     outstanding_pages;
+    /* Per-node claims array or NULL, protected by global heap_lock. */
+    unsigned int    *claims;
     unsigned int     max_pages;         /* maximum value for domain_tot_pages() */
     unsigned int     extra_pages;       /* pages not included in domain_tot_pages() */
 
diff --git a/xen/common/page_alloc.c b/xen/common/page_alloc.c
index 56df17ea6c..fba5a907e3 100644
--- a/xen/common/page_alloc.c
+++ b/xen/common/page_alloc.c
@@ -491,6 +491,9 @@ static DEFINE_SPINLOCK(heap_lock);
 /* Total outstanding claims by all domains */
 static unsigned long outstanding_claims;
 
+/* Outstanding claims of all domains on each NUMA node. */
+static unsigned long node_claimed_pages[MAX_NUMNODES];
+
 static unsigned long avail_heap_pages(
     unsigned int zone_lo, unsigned int zone_hi, unsigned int node)
 {
@@ -863,6 +866,7 @@ static struct page_info *get_free_buddy(unsigned int zone_lo,
                                         unsigned int order, unsigned int memflags,
                                         const struct domain *d)
 {
+    const unsigned long request = 1UL << order;
     nodeid_t first, node = MEMF_get_node(memflags), req_node = node;
     nodemask_t nodemask = node_online_map;
     unsigned int j, zone, nodemask_retry = 0;
@@ -907,10 +911,23 @@ static struct page_info *get_free_buddy(unsigned int zone_lo,
      */
     for ( ; ; )
     {
+        /* Offlining can reduce free pages below outstanding claims. */
+        unsigned long available =
+            node_avail_pages[node] > node_claimed_pages[node]
+            ? node_avail_pages[node] - node_claimed_pages[node]
+            : 0;
+
+        /* Ref-counted allocations may use the domain's per-node claim. */
+        if ( d && !(memflags & MEMF_no_refcount) && d->claims )
+            available += d->claims[node];
+
+        if ( available < request )
+            goto next_node;
+
         zone = zone_hi;
         do {
-            /* Check if target node can support the allocation. */
-            if ( !avail[node] || (avail[node][zone] < (1UL << order)) )
+            /* Skip zones on the node that can't support the allocation. */
+            if ( !avail[node] || (avail[node][zone] < request) )
                 continue;
 
             /* Find smallest order which can satisfy the request. */
@@ -936,6 +953,7 @@ static struct page_info *get_free_buddy(unsigned int zone_lo,
             }
         } while ( zone-- > zone_lo ); /* careful: unsigned zone may wrap */
 
+ next_node:
         if ( (memflags & MEMF_exact_node) && req_node != NUMA_NO_NODE )
             return NULL;
 

-- 
2.43.0


