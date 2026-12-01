Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45206606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=U3PUDNpK
Received: from list by lists.xenproject.org with outflank-mailman.1508937.1701794 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgU-0004Zc-Ce; Tue, 01 Dec 2026 17:30:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508937.1701794; Tue, 01 Dec 2026 17:30:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgU-0004ZN-9E; Tue, 01 Dec 2026 17:30:30 +0000
Received: by outflank-mailman (input) for mailman id 1508937;
 Tue, 01 Dec 2026 17:30:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bernhard.kaindl@citrix.com>) id 1xYRgS-0004V3-PN
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:30:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRgR-00FA2Z-Qu
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:30:27 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0420-8faa-0a2a0a5109dd-0a2a450ab66c-30
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:27 +0100
Received: from [40.93.194.43]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0432-f2d2-0a2a450a0019-285dc22bddc0-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:27 +0100
Received: from LV3PR03MB7707.namprd03.prod.outlook.com (2603:10b6:408:28b::21)
 by DS0PPF05D0BD7C3.namprd03.prod.outlook.com (2603:10b6:f:fc02::385)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:30:24 +0000
Received: from LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf]) by LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:30:24 +0000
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
 b=hsQT5+NgVZBrU9WsVkb3N1xGHuhGZMq9uLN9PV1ljXwLJvsysBb9d7Su6Daw/AwvL97eMZZcogJ3ysyofk1FBWYZyMSSV/G80RnuWFZN+mjT8q2RQhgC23RzKgLXINV1O774zGCrEZOEWoT7v0+jkODKfkztqLPwfSI6NuDqO5SRQygh8/L/16rNXGfhY1PUkcImbBMahedbtm6cKCUsmSsFZ0ei5OsydLQCWMflrOdct7Vg9c4yfl0Mh3SGJvGzcuhDM1etq1n4G4vmRXa+0jUquCORSfkGpFueMQ8paxLUhDAptroOuEu7S1479oXDmXrA+uogZqDYD0/UhcTNWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IDhBarhLtYR/FJIXg4ZRs0Kzg8oc/8xLIjbhGS5IQmk=;
 b=oZO2e6Qal2o1fL1vmF2Av0hsIm+tBfr4hMgSduYOAD/LS2dleopLyGmbTLI7eh/nLXI+xpUmkxgJu/ANH4fFoNYHFMWvrDHzG7+j5OrfLuH/eFW31Q6wdPMo1RUUUpTzR4upddJb7opPt/RKM32PSBEAXTSlaZNq8Y4ec7tMVAkTdq6oI6OrYMFmEjlKx3rGfpIKeNZ1ZXR1apiAOoBX2WLmVzkEeWcCEhm6QHvUHl6o0Ees6ZP2vGhPV0zLQcJQTOsNiCxBrXl8zhLzcSRqh9RMh2PR6xZqRGCCFXV1EUGrpfJ9D6a6fb7B7HbuBcjLIU93GJnr+K26Pue4J1WGXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IDhBarhLtYR/FJIXg4ZRs0Kzg8oc/8xLIjbhGS5IQmk=;
 b=U3PUDNpKseJs0dE+kX94tCpQ6o+Ix+3KU5t7LCBbQ4MLEOLNBcMdDoguH3JrHBQIGBX2ItwQ3QCzH1SJjiWMJN3x6cQeyQ2KMHJybx9fX0GRzLAtzOErMZ2zzDNDxcMH3v+SlItLUZlKfs7QB3sMNGDsdHubHRnSRV3DXL+Qte0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
Date: Tue, 01 Dec 2026 18:29:45 +0100
Subject: [PATCH v8 5/8] xen/domctl: add XEN_DOMCTL_set_memory_claims
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-claims-main-v8-v8-5-d0e0d1630cc1@citrix.com>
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
 Bernhard Kaindl <bernhard.kaindl@citrix.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796146196; l=9179;
 i=bernhard.kaindl@citrix.com; s=20261024; h=from:subject:message-id;
 bh=g22ZZX63keuqrboFfJB3z844tj/Ij7ZRmv51psNf458=;
 b=aG0SFEOS14q5/sBjnGNBtlHh9ainqbI+lKoMebMB2HmRTs3bBUp9zGr2CRAXuJp9WRg84vXkJ
 m8WWoeTaNTuBfbWizs6dYJx+eR1PspJgGdbTjSS9Fu2ChAFmqeFmtCu
X-Developer-Key: i=bernhard.kaindl@citrix.com; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-ClientProxiedBy: VI1PR07CA0153.eurprd07.prod.outlook.com
 (2603:10a6:802:16::40) To LV3PR03MB7707.namprd03.prod.outlook.com
 (2603:10b6:408:28b::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR03MB7707:EE_|DS0PPF05D0BD7C3:EE_
X-MS-Office365-Filtering-Correlation-Id: d8696188-df34-4005-cd32-08df4fd0c88e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021123027099003|261021133027099003|261021121427099003|261021135927099003|261028144727099003|261102123227099003|261021130227099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003;
X-Microsoft-Antispam-Message-Info:
	Njhs3+KMrm/4znpghGDLnreuowggaJeKNxrTPKGqOEE5yB+ZgeC3yQQsneIMJLE5N3GKV5+eO9udowHA3NHDiESGNUgEXDTpwxdUrDSfkHbA4wFVlLo3OX41Fbrc3ZIY9LLLgwdj4ZlbCW2Xjh6/lF7WMoCFYtikqkRBiufDDhy0hdOkyIVs/KbPR2KeJb2Hi/zeSKpZHz8G7WaJab5dqxQJt2CQEwErfae1vmS+Ag0WB1RKenMC3WCIsQmpBp+tTBKppyzcuixi61FJ0CjUexp3nBj+n2ywnjSuA3nV45uQWaboDDrWXq1E8+LakTAARkAqn/rq6wbbABE8JE7m1pB0Nr2i45XaX1ZqxPxlOevx6GMpxbVOnJ5d1Ft3kqrMUutBhNIl4A6wOBgcSh+IYU0dcUVPakiUVnSaIHONTB+pfxaJjEV4MLbTeOBzDjoKx7A0lYJAFGv//YW9QOzvVSD+DYnGrt6yIx5E1FDBSNmLroD141Aefk0JxabVC+MGsoWXjBlfQQ52t7Qz6LQMqN8yRSX/KOxxNijhRk1CoZR7BHBjRwrizVhAuXsS9ul/ECAo2bZff95AZDXJjDM9jO3unLLhyXFU9Bvcaj4fF9JmjUb3eHWB1PX9s6ZjJxJI
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR03MB7707.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261021133027099003)(261021121427099003)(261021135927099003)(261028144727099003)(261102123227099003)(261021130227099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T3hhYnh3ZzBwRVdWZkRMV1k4UkJ6QlVaTW4vdVhCQVA4dFBuQWwxdFR0dldo?=
 =?utf-8?B?VG8wVEczby80QnEwd2htOVQvRTg2VkJKbHZWdDRGTkhaTzlwQnpibmRvVFpG?=
 =?utf-8?B?djBSQW8zZHRxT3pINm5nSWphMEU2U1FIRTd5dDUreHBiZEpQUm4zWFZZc2ht?=
 =?utf-8?B?MjRnOUhyaERlckdpMEZiT2ZxSlF6ZWt4RExEWWQrTEcrY3Z6WDFBNWN2Smd2?=
 =?utf-8?B?cUxmQThwZGRMRWRGQzBHT3M3eGZORER6WUt1clNCMkY0aXR3K2RQbktZRWht?=
 =?utf-8?B?Uk1xSFJDUFAyeWx6WGVOcnhXYVprdkdldExXT2xRWGZLcWJwcXVSYzRKeUdG?=
 =?utf-8?B?MjI0MCtIMmtmRXljM3VZa1dWUXhBcnd3YllwYXdaN2puczFIQTh5a1NzU1NR?=
 =?utf-8?B?ZW04NUJQM3JlQVRkamt1MU1sMG95WlZJUFhMNVBjME8wUDl0L3VjbnZBUHJQ?=
 =?utf-8?B?U0lsaDA4WTBqck9aSkNIdDlDTnBpRmVtMEpIdm1KbERpeU5KZ2hSK3hSYW1K?=
 =?utf-8?B?cU5ndzNudFI0bmMzQVk3L01KbWRYUDF5RUhHaUhjM0hYSnF2Z3Z1WE9aTkdq?=
 =?utf-8?B?ZWI5VEpjQ1R2RlBGYk9NaWRHbkhDMmZyVjdHbitMTFlhaXZnTjMzdTdUcjcw?=
 =?utf-8?B?T3NpNXpzMnRYZ054dE1aRytQRjIwdHBpNkU3K05oSDR0STVLSnVoUjdtVUNu?=
 =?utf-8?B?R2piaDE4ME5GYnZtVGhpbHVUMGxXanZlUFB4czJKMnJ3Z2hOdlJkZGFadmN4?=
 =?utf-8?B?eFVJZWRtbnFTYlg2UElSVml4bTVTWWxpRHhWMUpUUVNVQXc2N3loSmpTZFJt?=
 =?utf-8?B?VGd2dVVsdnFwdHkzdlQ5Um1ONzMzSE90OVcwRmNiaGhwQS81MzJpaFF5QWNa?=
 =?utf-8?B?VW4xYmsvdEl2bVBHYUludm5zU1JGS2Q2Rkwzb3BnV3d4ajZIZ29tQ0p1MTlS?=
 =?utf-8?B?Skx1d3NjbGNlMHo5YzNPQ0xOSmllM3pmQ1VxSEtQSDBvR2xoRkMxNHBybTRC?=
 =?utf-8?B?anhhQTd1cDBhMGFseGZEV3R0dkRVZkVqYjIvM3hzazdTL0JoT0RxMDNlY0ZS?=
 =?utf-8?B?RWd1dm1rdjFOTUdCL1VwUms5d215WUdTVlRoMERQWHNoRENnM0hEQnNKUmdl?=
 =?utf-8?B?SzlOWTUzWHRwMnZDSVZveXlKa3NhWEVwblY5a3UwUGRCaXZUK3BSaFBQemxC?=
 =?utf-8?B?c1Q4YUxQd2p0aEVmcm9oNTlqSWxTa0FjeXhpbWhaSDRETGFnQnJYWXYwMzV0?=
 =?utf-8?B?S3l6cGdXSzVRaGxncnN4a3dYL20vMVp0WlpzT1laVml1L1FzR0NYZ0RZSFFO?=
 =?utf-8?B?Z1BYa2Q4SjNBSFJjN240dndJRFBMaUhtRVpKZit3RklhQkc4ZVJvZ3Fic3l1?=
 =?utf-8?B?RU9GanBCRGU4dTNnNmdLZTFJYkNsQ2F3UHFsSEo1RjYxb3dwMkNSQzlodU9v?=
 =?utf-8?B?WTNKSkxDMUh2a2RPRDByS1c2TExnWm1ZN01oTGhnUzNld0JDRFVaTk0vNnY3?=
 =?utf-8?B?Z2l6aE5EV0VzQUhGa1dGU3hGYnJZT1JDeHFqU3p3a2UrbDhwaGpYaEkySWt5?=
 =?utf-8?B?L1VIa2Rvc0NSRWVPbmRtVmp4V3FYTHBYbUltVThUM1JDOUxUYmp2bWx4YmlX?=
 =?utf-8?B?dFZFSzNoVCs1OWlUY3lhRGdNd3RoQSt2Y1d2eXN4bVhQU1hOM0pVZm0zRWNs?=
 =?utf-8?B?NFV5L3JiOVBFclVtU0toTExCa0lRYzIrVWVsdWh4amxyYnhVNkFnWXNnV3Nq?=
 =?utf-8?B?T04zbXZrRlFwQmFyS3dJTS80cTVEZWo0RXpnZmNkNFhVdWF4b1Nsa0orU0x5?=
 =?utf-8?B?VXI3TGw0eWpBSzlQVTVvaTQyRUNybW82S3k3MDN5dHJ6Y1lGRDNWL0VxNEJX?=
 =?utf-8?B?NkFyQWVNS1NVZGhjS3VTM2hGVEkrRGlDOVp3V1MwR2ppRjk4TDlhL09qRllx?=
 =?utf-8?B?MWZRNmI5amE3NCsrQnA1RVFPQU9JTUJCaCtTOUhjOW9iUkRjTm4ySmkvY0t3?=
 =?utf-8?B?N1V2YTVna01uRi9lOURUNXcxRnArN3NSTEFOZDdtWDJVS0ZZV25CZGF6Tk5u?=
 =?utf-8?B?VWY3VzFEZ010ZURaMHJTZU5US3crZ3lub0hPejhNczVieVc1dDd0U2x2U1k4?=
 =?utf-8?B?cFFKbGRBRFRleERQd2NuaW9OZ21WQklGa1lNODNCNFZwNFgyTWNsOVBpSlFF?=
 =?utf-8?B?ZTR4cXNyZkl4UXlQSjZSQzg1cnZCQ1NRVGJiUFpuNnFDVSt0dnVJcHpxUThz?=
 =?utf-8?B?RHlVVHFOREhTR3JwN0MwbU1CUktwTjlCWEVYMkpKNFVQYnJWbEpQS1BDWkVu?=
 =?utf-8?B?THU5NGtkRkFGanJLMXhESWVyOHRKendleEJlL2NOY2lPVTFDcHBsNjdSUFcv?=
 =?utf-8?Q?WFvn2MtqRMiA8sV8=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8696188-df34-4005-cd32-08df4fd0c88e
X-MS-Exchange-CrossTenant-AuthSource: LV3PR03MB7707.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:30:24.7722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CJ5rZlOaJN1cTS2aNUADiCWY1xN2b+DXGZ1Gq0Fybl5ORGsRTPJbOsw4Tk7G8/MFCQLVbIalYfxIc0aIdU1qRKMP+oO1BAPOYlDXAZj4mzo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF05D0BD7C3
X-purgate-ID: tlsNG-4011c0/1796146227-51CC3CFC-76DBC807/0/0
X-purgate-type: clean
X-purgate-size: 9181
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce XEN_DOMCTL_set_memory_claims to pass claim requests
to domain_set_claims():

- Reuse FLASK's existing setclaim permission through flask_domctl().
- Reject new claim requests after domain creation has finished.
- Reject new claims with a separate Xenheap or LLC coloring:
  - the admission counters would include Xen-only pages, and
  - the colored allocator does not redeem claims.

The domctl lock serializes installation with domain destruction.
An empty request to release outstanding claims is routed to
domain_set_outstanding_pages(d, 0).

Suggested-by: Andrew Cooper <andrew.cooper3@citrix.com>
Assisted-by: Vibe:Mistral-Medium-3.5, Copilot:claude-opus-5-5 # review
Assisted-by: Copilot:gpt-6.2-astra, Copilot:gpt-6.2-sol # review
Signed-off-by: Bernhard Kaindl <bernhard.kaindl@citrix.com>
---
v8:
- Refactor the submission into smaller topic-focused patches.
- Document the operation's failure modes by error code.
- Adapt to the domctl changes in Xen 4.22: check the setclaim
  permission in flask_domctl() instead of calling xsm_claim_pages().
- Rename the operation from XEN_DOMCTL_claim_memory to
  XEN_DOMCTL_set_memory_claims.
- Rename the fields claim_set and nr_entries to claims and nr_claims.
- Allow release before the lifecycle and LLC-coloring checks;
  reject nonzero padding for both installation and release.
- Use domain_set_outstanding_pages(d, 0) to release all claims.
- Use xvmalloc_array() because the buffer need not be physically
  contiguous.
- Reject new claims with a separate Xenheap builds: The counters
  would include Xen-only pages, so claim protection would not work.
- Reject installation after domain creation finishes and
  document the domain builder's serialization requirement.
- Roger suggested restricting claims to domain build:
  https://lore.kernel.org/xen-devel/Z9BZ-V8fWHOAwMJ7@macbook.local/
  Afterwards, return -EEXIST as XEN_DOMCTL_set_cpu_policy does.
---
 xen/include/public/domctl.h         | 48 +++++++++++++++++++++++++++++++++++++
 xen/xsm/flask/policy/access_vectors |  2 +-
 xen/xsm/flask/hooks.c               |  3 +++
 xen/common/domctl.c                 | 44 ++++++++++++++++++++++++++++++++++
 4 files changed, 96 insertions(+), 1 deletion(-)

diff --git a/xen/include/public/domctl.h b/xen/include/public/domctl.h
index 163e246ff4..76d6b81687 100644
--- a/xen/include/public/domctl.h
+++ b/xen/include/public/domctl.h
@@ -1279,6 +1279,7 @@ struct xen_domctl_get_domain_state {
     uint64_t unique_id;      /* Unique domain identifier. */
 };
 
+/* XEN_DOMCTL_set_memory_claims */
 /*
  * Special target for a host-wide claim, not associated with a NUMA node.
  * Other values with bit 31 set are reserved for future special targets.
@@ -1291,6 +1292,51 @@ typedef struct xen_domctl_memory_claim {
     uint32_t target;        /* NUMA node or special target constant. */
     uint32_t pad;           /* Must be zero. */
 } xen_domctl_memory_claim_t;
+DEFINE_XEN_GUEST_HANDLE(xen_domctl_memory_claim_t);
+
+/*
+ * XEN_DOMCTL_set_memory_claims
+ *
+ * The purpose of this domctl is to allow a domain builder to reserve
+ * memory on the host and the NUMA nodes where the domain will be placed
+ * before starting to populate the physmap of a new domain.
+ *
+ * The domain builder must serialize claim installation with allocations
+ * for the domain, including completion of any allocation continuation.
+ *
+ * Each claim reserves pages either on one online NUMA node or host-wide.
+ * Targets must be unique, and each claim must be for at least one page.
+ * New claims can only be set while the domain has no outstanding claims
+ * and domain creation is not yet complete. At installation, the sum of
+ * allocated and requested pages must not exceed the domain's page limit.
+ * An empty array releases all outstanding claims. The domain builder
+ * should release unused claims before completing domain creation.
+ *
+ * Ref-counted buddy allocations consume claims: first the domain's claim
+ * on the allocation node, then its host-wide claim, and then its claims
+ * on other nodes.
+ *
+ * XEN_DOMCTL_set_memory_claims fails without changing the claims with:
+ *  EOPNOTSUPP - non-empty request with separate Xen heap or LLC coloring
+ *  E2BIG      - nr_claims is above the maximum number of nodes plus one
+ *               for the host-wide claim
+ *  ESRCH      - the domain does not exist, or claims were requested for
+ *               an already dying domain
+ *  EEXIST     - claims requested for a domain whose creation is finished
+ *  EFAULT     - the claims array cannot be read from the guest
+ *  ENOENT     - a request targets a node that does not exist or is offline
+ *  EINVAL     - pad not zero, duplicate or reserved target, claims for
+ *               zero pages, claims plus allocated pages above the maximum
+ *               of the domain, or the domain already has outstanding claims
+ *  ENOMEM     - allocation failure or not enough unclaimed memory,
+ *               in total or on a node
+ */
+struct xen_domctl_memory_claims {
+    /* IN: array of claims. */
+    XEN_GUEST_HANDLE_64(xen_domctl_memory_claim_t) claims;
+    uint32_t nr_claims;     /* IN: number of claims. */
+    uint32_t pad;           /* IN: Must be zero. */
+};
 
 struct xen_domctl {
 /* Stable domctl ops: interface_version is required to be 0.  */
@@ -1384,6 +1430,7 @@ struct xen_domctl {
 #define XEN_DOMCTL_gsi_permission                88
 #define XEN_DOMCTL_set_llc_colors                89
 #define XEN_DOMCTL_get_domain_state              90 /* stable interface */
+#define XEN_DOMCTL_set_memory_claims             91
 #define XEN_DOMCTL_gdbsx_guestmemio            1000
 #define XEN_DOMCTL_gdbsx_pausevcpu             1001
 #define XEN_DOMCTL_gdbsx_unpausevcpu           1002
@@ -1452,6 +1499,7 @@ struct xen_domctl {
 #endif
         struct xen_domctl_set_llc_colors    set_llc_colors;
         struct xen_domctl_get_domain_state  get_domain_state;
+        struct xen_domctl_memory_claims     memory_claims;
         uint8_t                             pad[128];
     } u;
 };
diff --git a/xen/xsm/flask/policy/access_vectors b/xen/xsm/flask/policy/access_vectors
index bbb9c117ec..0658853f23 100644
--- a/xen/xsm/flask/policy/access_vectors
+++ b/xen/xsm/flask/policy/access_vectors
@@ -215,7 +215,7 @@ class domain2
     settsc
 # XEN_DOMCTL_scheduler_op with XEN_DOMCTL_SCHEDOP_putinfo
     setscheduler
-# XENMEM_claim_pages
+# XENMEM_claim_pages, XEN_DOMCTL_set_memory_claims
     setclaim
 # XEN_DOMCTL_cacheflush
     cacheflush
diff --git a/xen/xsm/flask/hooks.c b/xen/xsm/flask/hooks.c
index d65ba0aeae..f9b6eab109 100644
--- a/xen/xsm/flask/hooks.c
+++ b/xen/xsm/flask/hooks.c
@@ -881,6 +881,9 @@ static int cf_check flask_domctl(struct domain *d, struct xen_domctl *op)
     case XEN_DOMCTL_set_llc_colors:
         return current_has_perm(d, SECCLASS_DOMAIN2, DOMAIN2__SET_LLC_COLORS);
 
+    case XEN_DOMCTL_set_memory_claims:
+        return flask_claim_pages(d);
+
     default:
         return avc_unknown_permission("domctl", op->cmd);
     }
diff --git a/xen/common/domctl.c b/xen/common/domctl.c
index 83405a766a..55906bd301 100644
--- a/xen/common/domctl.c
+++ b/xen/common/domctl.c
@@ -51,6 +51,46 @@ static int xenctl_bitmap_to_nodemask(nodemask_t *nodemask,
                                    MAX_NUMNODES);
 }
 
+static int set_memory_claims(struct domain *d,
+                             const struct xen_domctl_memory_claims *op)
+{
+    struct claim_request request = { .nr_entries = op->nr_claims };
+    int ret;
+
+    if ( op->pad )
+        return -EINVAL;
+
+    /* Releasing is harmless in any domain state. */
+    if ( !op->nr_claims )
+        return domain_set_outstanding_pages(d, 0);
+
+    if ( IS_ENABLED(CONFIG_SEPARATE_XENHEAP) || llc_coloring_enabled )
+        return -EOPNOTSUPP;
+
+    if ( d->is_dying )
+        return -ESRCH;
+
+    /* Allow one claim for every node plus one host-wide claim. */
+    if ( op->nr_claims > MAX_NUMNODES + 1U )
+        return -E2BIG;
+
+    if ( d->creation_finished )
+        return -EEXIST;
+
+    request.entries = xvmalloc_array(struct xen_domctl_memory_claim,
+                                     request.nr_entries);
+    if ( !request.entries )
+        return -ENOMEM;
+
+    if ( copy_from_guest(request.entries, op->claims, request.nr_entries) )
+        ret = -EFAULT;
+    else
+        ret = domain_set_claims(d, &request);
+
+    xvfree(request.entries);
+    return ret;
+}
+
 void getdomaininfo(struct domain *d, struct xen_domctl_getdomaininfo *info)
 {
     struct vcpu *v;
@@ -853,6 +893,10 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl)
         break;
     }
 
+    case XEN_DOMCTL_set_memory_claims:
+        ret = set_memory_claims(d, &op->u.memory_claims);
+        break;
+
     case XEN_DOMCTL_setdomainhandle:
         memcpy(d->handle, op->u.setdomainhandle.handle,
                sizeof(xen_domain_handle_t));

-- 
2.43.0


