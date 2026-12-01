Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939D0606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=yBDEwwR6
Received: from list by lists.xenproject.org with outflank-mailman.1508931.1701767 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgH-0003ct-Eu; Tue, 01 Dec 2026 17:30:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508931.1701767; Tue, 01 Dec 2026 17:30:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgH-0003cl-BZ; Tue, 01 Dec 2026 17:30:17 +0000
Received: by outflank-mailman (input) for mailman id 1508931;
 Tue, 01 Dec 2026 17:30:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bernhard.kaindl@citrix.com>) id 1xYRgG-0003bz-7b
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:30:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRgF-00F9vC-Jt
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:30:15 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f041c-e002-0a2a0a5209dd-0a2a450b9db6-18
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:15 +0100
Received: from [52.101.85.49]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0425-b7e8-0a2a450b0019-34655531dd3b-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:15 +0100
Received: from LV3PR03MB7707.namprd03.prod.outlook.com (2603:10b6:408:28b::21)
 by DS0PPF05D0BD7C3.namprd03.prod.outlook.com (2603:10b6:f:fc02::385)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:30:12 +0000
Received: from LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf]) by LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:30:12 +0000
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
 b=Oos6HoORvA0SlzRTlpTtfy2LYaZjlB40EWnDKNVN4ZMSho0ln+qvtC7EBG+dAql233kS2m/z8jQ5EHKeZE8D2q8zB4VNvMF3QFa3Uxtm+L/3mZ4Rstfbq5brtF6c3quwW3nc/eXKJ7RyRNsOOAO4+4l2gU9pYWbtut2NpavzItBezNP3qQMzyNGk9w6wKO22lziGclcb9zPwW0z4xtvLssTPLE3xyXMUQjfTg3S63BBc4uKw6HPhOIQ4F2N6p4VQbGAOwb3MqtaDYDuqggqV3cbTpErKAIAo0hswtKzsR+BO6I49LO6qyhyBv0Nd5/4t+9aX+tXwf03eq9ohIeqzEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6nrbX/cklIzLAkdgntjtSKVdc6PUmEQihyWsJryKXD8=;
 b=ItwPrbPx3b7j9m+YL3br8960BVWtu3XwV4XZhR1Q7P9618WA9Yk/eNum8UR18+qnoRYVGEDR5GOb5OgWJrAcQ1JbyTZfy6lbTy4bynj44YO6OTKaxSMaQpdBOLgTVQcDbkYGqC+t4seZKOaF9erZ6Q0g6d96iKfOOPkVXevDd5dXPRMLUc2iQbgbyHn0c+4KEnajOyLYKHg5y3Su+XOWh+snwlG29VQHtFFsm2ys8Sw2LY8KK5SwMWvvSUthJHCvDOM17xp1uJOyPPfMmhSL3Z92CpkoiwkFa92IK2Np/MzMM7OzPn4z+MB0cLIDibwPefD1T81HfRtQU1mGu9uYOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6nrbX/cklIzLAkdgntjtSKVdc6PUmEQihyWsJryKXD8=;
 b=yBDEwwR6X35cYM6ST05vFxyHqihlzJLwNH1yhlnMsLfBT/H+czb9k2k2yuDgCIdJm7wwctbLFy5T0/SZRsvJVMhfp6ur2p+jLLSe4Ub743NE1N0RFnpr8vpnNL0uOvknYzvb1FJjqdRxTCTd72gZIWlKat+umbURgsGpGvTPh9o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
Date: Tue, 01 Dec 2026 18:29:42 +0100
Subject: [PATCH v8 2/8] xen/mm: release per-node claims in
 domain_set_outstanding_pages()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-claims-main-v8-v8-2-d0e0d1630cc1@citrix.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796146196; l=4326;
 i=bernhard.kaindl@citrix.com; s=20261024; h=from:subject:message-id;
 bh=6lPWtXE5gdERZDD9RBQrfldDZLIZ866PulXbPc2wPlQ=;
 b=rgDad6ugPrwkpPgfnASUX/mmLnCkzwcG7G3faYrcXFB9QdYtFAy6cx2yy/jmGWNnyv3IXZLF+
 zlyMzkGFnNhAcHb0xFhz1i0zxQIh1lOFV1B+iwDrvbHP4FkYg7fZEOx
X-Developer-Key: i=bernhard.kaindl@citrix.com; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-ClientProxiedBy: VI1PR09CA0125.eurprd09.prod.outlook.com
 (2603:10a6:803:78::48) To LV3PR03MB7707.namprd03.prod.outlook.com
 (2603:10b6:408:28b::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR03MB7707:EE_|DS0PPF05D0BD7C3:EE_
X-MS-Office365-Filtering-Correlation-Id: 285440e2-8e2b-4757-16a2-08df4fd0c10f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	H68KUnZJv6qJTtKZGcffGnTUrhwT2PQk9gzYjk/KNljygqSUnJ8ehJu+q+oJKtA4eq59Cx/fJlnppfXsCoqCbshSTYoq38Dm6eNb2eOuhDm1fYmrCdBCZ1KTwh4muakHP2llilrUVIRwMVkkzfiExaLApvA3TTIgZxTiFsqIl2/BsrK0tGlXMKJwxcPDte0HUch2dwu2ABXH67G9qTunqRawQjVnIhmWaooUmj+A+Vb9xFUL+RiljK9b9rl4ekMc019i+mPhyvkv8MU51HwVDQqPKaFg9Gjpqzpus9fUhBx3eZLjsAiGJnDpTl+MdPOjNd5zMopa+lX68XjX5Ku7EDDBfM9O9Nc+VDk3US2oy/BuH4i9cdkHSLgeEycpFmqYenwqAUS2wiUVRJ2t1vpJuoo3s6fzGMJ6sL41i0mgs6sHM4W/gkqUSQsRLhrFhRD/IME2T7Bb0iNhxe/v9fuIc0aIeaYQMtHh0kc20nRpkpuo002iXTaayQgsGPvjBHWt98sTBY8ZCxp2CLUj02LEA9hWm+bZ2Qtxt0ySRmefiEjh3oB25pfmE3ppYskUEWgAbbj0CbjqZVEJODFJ/MM/X42suG026IQ1yhHwo0pm7svqKFBpJs1P+fW+gkAJsEE/dH0l8hNitTiy44HKpsIgPIsW39Id4GmjrPXf8A/XuD4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR03MB7707.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Yk9JelkxaWRLTmpSNjkvM1pISXF2L3pyS2p0dmhoRk9DV3g3K2xDOGc1SlRl?=
 =?utf-8?B?RG1hYUpXNUNnQThDNWlkMzVxb3grMU1NSkUzMUt2VEdpTjZocGFzV3FRSmt4?=
 =?utf-8?B?NmF1ajhvU2pyNHRaUmtHQkFPSlUvZWplZWNRRGE2ckFWUUhtalBBQit5ekRV?=
 =?utf-8?B?Ly9kVFFTK0lpMGhlRnl3QjBkVnFFY0Y0R2xLYng1OEEyMlNkWWNJZ3lYejUy?=
 =?utf-8?B?Z3BSTE9sUmE4QjlyZ0ZOSnI5bGdyV25mcDdIQkR4Z0d4ak5ib0Rmb1VKcExh?=
 =?utf-8?B?TlVyQkpFT1ZOQS9PUGFSRXB0dFBiQlFrYnJGSnpseG9MT3VXR0xWS0hkWGhh?=
 =?utf-8?B?TWZrUk9JM2ZXZXJlNG9aOHZwWmtGNTNjSVFDaUJKc3RTblF3UDluaWZ3YXpG?=
 =?utf-8?B?eW1kU3NWSlBpRXpGOEUyS25RZmhrZi8rMmJqTlZZS1M1cktHQTIrK1pmSVA5?=
 =?utf-8?B?Smp3a2dsZUZMRzNFQXd6R3Y2VDlsQUNvMi9oZGlXcWh3bStSNHlsY2NiTmJo?=
 =?utf-8?B?OVBjMkFtd3JsTDRLbjRqM1ZxNmVZQVY5bjRFekRvRW1pQnByd1c1TmxKYzRW?=
 =?utf-8?B?eDJnN1AxeUJseEF6RE9ObW8rRnRCcWxWRGg1eDZ5TGMwc1ZKaEpwQnpLcVR2?=
 =?utf-8?B?NE1YN1hDVzZvTlNSNzRoZlVwR0d3SXpiVGloeVlSSXpseW9YVWQvQUhaS1cv?=
 =?utf-8?B?RGJlSXlYQjBvQUFUOHlSVzcvaGhpeWFhRURpdG9rbEIxMFhqY2Y3eStweVVn?=
 =?utf-8?B?TGdlWHJrVlhNQnh1Tm83WDVtMjdXdkNWTHk4RGZMSU5zaWtjWmQxYVNkZWlR?=
 =?utf-8?B?ZFJSbjczQXBUOEMydDYvYlpUTHIySHVUeWdlK2tUNm9tZlk3R2xNYllobWo4?=
 =?utf-8?B?NTBwYTNWZDZHck80MHFuNnUrQ3VBemFKOE1FRHMzNnhLeTN4dWNsK21BZm9T?=
 =?utf-8?B?T05UdmMrUkhGaEVod1k2TEZkbmVrRjFQVE9TL21yY3R2amJ1K1VqNk9NRHJr?=
 =?utf-8?B?V3pKWjFMT1ltMTk1ajBBU1pjbFo3OTVPck5mdHlpMzVyY1B1RVUvRzFQcVFs?=
 =?utf-8?B?TmpZeTRaTElpbXZhL3JhdCs2WGxSSVBOVDJhWnBoVGhMMk95TE15cFl5eVZQ?=
 =?utf-8?B?ckhkNWR1WmFCRTI5MzIzd0QxWjN3RDZXSlFOY0FuUWdkRjk1a2ZnbXpvVmxh?=
 =?utf-8?B?SGtlZ2xCclg5QmVuUWcyK3g0dnhDL2NTTDVmejJYaHlrZGIxYkIySFZUdlMy?=
 =?utf-8?B?b0w1ZEtlVGpZbGl0K2d3OGpsREd2WE1mUElLL3E3RzJzaWNWeXRlSjU0MnVs?=
 =?utf-8?B?dWpHRU4va1lVTi96OGFZNjZSbGJzdEg1b0VheTBXQjNiMHpxeXFJa2tDSFJh?=
 =?utf-8?B?TVFFWjd2WTFLS1FuWmxJaFlhRFAwS2pwQi85Vy9qT09SWm1xejRsZGxuMXVJ?=
 =?utf-8?B?c0xDdGYzMVVTY1VKWWhNY3JOQkdXSGhLNFFrK1BjNUFjdzd0bE8xbXdKN0s0?=
 =?utf-8?B?MjNSMnpHVVM3NERuekdsNkdBSUtoRm9JU01SV0ROUWYvZUZZV3lkaXN3MC9O?=
 =?utf-8?B?SVZoc0NCMFZLSHRrKzFNNFZGY1FWRWlUczlEMCtxaVNCczZYam1abHJnSk9M?=
 =?utf-8?B?bDFZeDQ5MlFoL3ZWNnduYjU2RnFuUFBCR2pYSS9LdG5qWEZweXg4TkJrR0o4?=
 =?utf-8?B?Uyt5VlZkdVk3a3dMdUlGYkdwcG9wV2NHeTd4ejJ5MnJKUm1VQk5sTWI5NUhR?=
 =?utf-8?B?YUhLbFp3UE9WdDBES3Y4MHViQVNtUUxGOVJwUDVXdkVoN0k3by9NUTQwQ3lz?=
 =?utf-8?B?Rk12K1pidVE5RkFYTEV5ZGtKZzM0cW5TRTNSdzVZU1BBNmNOUFAwK05kTVRX?=
 =?utf-8?B?YjNqWXIybFp4UUR0TjBpR1dEWDE4N0xBVjFLdm81amVCdmNabys1VnFZWGRC?=
 =?utf-8?B?Zk1zcVh1YmRXTFRTcEZBS1lpMFVZcStTakxDNlFJSjRkTG1DTmlnU25PZDEr?=
 =?utf-8?B?T1V0eVREbzhHeHN5S2l2U3ZnWnRtTzUwS0VOTVphVGFvSFZDSzlPSXdXYTE5?=
 =?utf-8?B?ODA5Y09ZSzZySkpzU0JkempBZGRVMkxhM2tUdnNiMDd0dFNGY2E1Z1U2bDZU?=
 =?utf-8?B?ZjJkcEJDbGFHOGNlZi9WajY5ZU56VE5tY3BQV0pueld2ZmhMYW1VblRtYkt4?=
 =?utf-8?B?cWwydytBR29qR2JJajA4VjVtSlN4amU4U3d1UWt6aWRSaHphUEU4R3EzKzlH?=
 =?utf-8?B?ZkljbkcrN1c5NkM1dFlNS0J1WkNPWVBIYUtFcElTdVlTWHJ5Y2ZZSlZPS2l2?=
 =?utf-8?B?UlR2aEc1ajZGdjdBUS8yU2VtRmZFZkxrZmIzQ1hITk55enRrN1hPLzNBNHFK?=
 =?utf-8?Q?uAcjcFN/g2IVPfP8=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 285440e2-8e2b-4757-16a2-08df4fd0c10f
X-MS-Exchange-CrossTenant-AuthSource: LV3PR03MB7707.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:30:12.2442
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hvKz4e/xDlOYy6WGVLDpdcIFqzHHfUVv56HPi4h2rCzQiAPvxIICzLF49VHa2PNwnjdxSPKsz3AjOiKqzeCKgnvJ0Xv6wwizon9EJsvrF6U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF05D0BD7C3
X-purgate-ID: tlsNG-42698a/1796146215-A8AC89EA-4BBB19F6/0/0
X-purgate-type: clean
X-purgate-size: 4328
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

domain_set_outstanding_pages(d, 0) releases a domain's claim
during destruction and when a domain builder (using libxenguest)
finishes populating the domain’s physmap.

It does not release per-node claims yet. Leaving those claims
recorded would keep the corresponding memory unavailable to
other allocations:

1. Extend this code path to subtract the domain's per-node claims
   from node_claimed_pages[] and detach its claims array.

2. Introduce d->node_claims as the cached sum of d->claims[] to
   avoid scanning the remainder of d->claims[] when the domain
   has no further per-node claims.

3. Detach d->claims while holding heap_lock, which protects the
   per-node claims. Free the array after dropping the lock,
   since xvfree() can acquire the same lock.

Note: Per-node claims are included in d->outstanding_pages,
so the existing update of outstanding_claims also removes
those pages from the host-wide claim total.

When the domain has no per-node claims, the existing behavior
remains unchanged.

Assisted-by: Vibe:Mistral-Medium-3.5, Copilot:claude-opus-5-5 # review
Assisted-by: Copilot:gpt-6.2-astra, Copilot:gpt-6.2-sol # review
Signed-off-by: Bernhard Kaindl <bernhard.kaindl@citrix.com>
---
v8:
- Refactor the submission into smaller topic-focused patches.
- Release per-node claims inline rather than through helpers.
---
 xen/include/xen/sched.h |  2 ++
 xen/common/page_alloc.c | 26 ++++++++++++++++++++++++--
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/xen/include/xen/sched.h b/xen/include/xen/sched.h
index 2ee5354bae..b2b00c3077 100644
--- a/xen/include/xen/sched.h
+++ b/xen/include/xen/sched.h
@@ -429,6 +429,8 @@ struct domain
     unsigned int     xenheap_pages;     /* pages allocated from Xen heap */
     /* Pages claimed but not possessed, protected by global heap_lock. */
     unsigned int     outstanding_pages;
+    /* Cached sum of per-node claims, protected by global heap_lock. */
+    unsigned int     node_claims;
     /* Per-node claims array or NULL, protected by global heap_lock. */
     unsigned int    *claims;
     unsigned int     max_pages;         /* maximum value for domain_tot_pages() */
diff --git a/xen/common/page_alloc.c b/xen/common/page_alloc.c
index fba5a907e3..ceb074a249 100644
--- a/xen/common/page_alloc.c
+++ b/xen/common/page_alloc.c
@@ -527,12 +527,14 @@ int domain_set_outstanding_pages(struct domain *d, unsigned long pages)
 {
     int ret = -ENOMEM;
     unsigned long claim, avail_pages;
+    unsigned int *old_claims = NULL;
 
     /*
      * Two locks are needed here:
      *  - d->page_alloc_lock: protects accesses to d->{tot,max,extra}_pages.
-     *  - heap_lock: protects accesses to d->outstanding_pages, total_avail_pages
-     *    and outstanding_claims.
+     *  - heap_lock: protects accesses to d->outstanding_pages,
+     *    d->node_claims, d->claims[], total_avail_pages, outstanding_claims,
+     *    and node_claimed_pages[].
      */
     nrspin_lock(&d->page_alloc_lock);
     spin_lock(&heap_lock);
@@ -540,6 +542,25 @@ int domain_set_outstanding_pages(struct domain *d, unsigned long pages)
     /* pages==0 means "unset" the claim. */
     if ( pages == 0 )
     {
+        unsigned int node;
+
+        /* Release per-node claims included in d->outstanding_pages. */
+        ASSERT(d->outstanding_pages >= d->node_claims);
+        if ( d->claims )
+            for_each_online_node ( node )
+            {
+                if ( !d->node_claims )
+                    break;
+
+                ASSERT(node_claimed_pages[node] >= d->claims[node]);
+                node_claimed_pages[node] -= d->claims[node];
+                d->node_claims -= d->claims[node];
+            }
+        ASSERT(!d->node_claims);
+
+        /* Detach d->claims; xvfree() can take heap_lock, so free it later. */
+        old_claims = d->claims;
+        d->claims = NULL;
         outstanding_claims -= d->outstanding_pages;
         d->outstanding_pages = 0;
         ret = 0;
@@ -581,6 +602,7 @@ int domain_set_outstanding_pages(struct domain *d, unsigned long pages)
 out:
     spin_unlock(&heap_lock);
     nrspin_unlock(&d->page_alloc_lock);
+    xvfree(old_claims);
     return ret;
 }
 

-- 
2.43.0


