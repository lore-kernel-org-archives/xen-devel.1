Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD07606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=Ehp/E5YE
Received: from list by lists.xenproject.org with outflank-mailman.1508948.1701811 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgb-0005Ft-4o; Tue, 01 Dec 2026 17:30:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508948.1701811; Tue, 01 Dec 2026 17:30:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgb-0005Fk-1L; Tue, 01 Dec 2026 17:30:37 +0000
Received: by outflank-mailman (input) for mailman id 1508948;
 Tue, 01 Dec 2026 17:30:35 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bernhard.kaindl@citrix.com>) id 1xYRgZ-0005Ag-Ka
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:30:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRgZ-008if1-0c
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:30:35 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0437-bab6-0a2a0a5309dd-0a2a45078f8e-10
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:34 +0100
Received: from [40.107.200.21]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0439-b4ea-0a2a45070019-286bc8152c9f-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:34 +0100
Received: from LV3PR03MB7707.namprd03.prod.outlook.com (2603:10b6:408:28b::21)
 by DS0PPF05D0BD7C3.namprd03.prod.outlook.com (2603:10b6:f:fc02::385)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:30:32 +0000
Received: from LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf]) by LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:30:32 +0000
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
 b=CzCC/V/sKZOOu05u4fI+m1o+9xChyIv777h702rm6+sAZ0HWj9hT0OPFSTjBglStn/gcNrL1mkC35hnZvzrCHAyqqVU3H2Y5sV0OYyyKIwypLvBi/CKQzDSw4B6x0UWGmS4dIpEgriVmk6hRwXbX7jJr4urHLeX5tmWbjhKRqBqyqruXBqbLMMyxz5lMlhly9deFOEUgpHiIJoLmZfAcdBBX48ht3VdhxvferI6Xll54thh/GxblrrbdXdZJhcwYBkkY3jJovG6NxUl7Qw/z0UUBTO9QQLFW7pQESnAfkSTGiFiDT9IBiw02GjhJjjnfy+7gozqx++CCwbnYC+sg0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pAtQ0EXE9ray5EuAKRWp8ryB02yuergXDor0CZGGg1E=;
 b=VQ2R0pJdlnALrh+GeTn0dONzzii+t5f0JG+xHzQcOoZOhiBlXeP9wpdTbFfyAVNQTI2Tj0rWFy25DioyiATzQFf/MqpZsMwh6oTVlai96guPT+eeXZOnSLCzcDxoPQYm5o9ogB7JnaO8pj1TF5gtTRdcYiyr/jDMiUsGaOpldiljYboreW/0bSJc/Vbmzgi/q8LpIO0djO8htbbWASS7srl09wey/hn5hsdvEjbthz+foJCXAVdAgNQKNumU9kIpnxNG09CsIS5ohgqgR2vqnBm9Bp5EEYUpHpXS0BHD+Nx+WYPSAJkd1uEi7wFrdfi+agXMOo/+xTF2mXp5SB9YkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pAtQ0EXE9ray5EuAKRWp8ryB02yuergXDor0CZGGg1E=;
 b=Ehp/E5YEX6Zvq5TnFEXrjgJF22JQFD332KvJohXGLTjxCcyJWL6m4f5P6xvYRYXy9XKQ1Y9dwr3XomVvOd12be/GQYPffAj2TkbtFfQ9KuyHxuI/59dinNtRYnN6pWiFS+3E/rX610ZeRKfiALXX43huLlEBIw5HF2LDFKeWg3Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
Date: Tue, 01 Dec 2026 18:29:47 +0100
Subject: [PATCH v8 7/8] xen/domctl: add XEN_DOMCTL_get_memory_claims
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-claims-main-v8-v8-7-d0e0d1630cc1@citrix.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796146196; l=10523;
 i=bernhard.kaindl@citrix.com; s=20261024; h=from:subject:message-id;
 bh=k97U1FnQqT5/3YydKtsv5SmTnzqdiLTGETJ+35B8GSE=;
 b=lR8oLgRAGmDs3eY05421b4TYTE0Kg33kq5GcrhCmEsVK9WGKpS2rf7uUnlKo5NUjmSZll2r+E
 HExBRb3cCqsBH1djEkL9CW6llZl8nDKMNeM5hqXjQS0Hs7+lX0khMxi
X-Developer-Key: i=bernhard.kaindl@citrix.com; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-ClientProxiedBy: VIUP296CA0147.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34c::10) To LV3PR03MB7707.namprd03.prod.outlook.com
 (2603:10b6:408:28b::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR03MB7707:EE_|DS0PPF05D0BD7C3:EE_
X-MS-Office365-Filtering-Correlation-Id: dce2d0d4-62a6-4f32-037f-08df4fd0cd35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|3023799007|56012099006|10067099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	GAdCVWElId5fTLDJcmMuIJiRRBrEpsgz+ZQkvvkrSlN6LuX/Zptbn8u0OJHf28LUmbZoQnytI5LH+NnKXL7+HbngIukxbM0BgJibOzzfaFcif92Zni2STgOv8jy0x00TGU2VtgtwStj3dgbWtsszNEY+j5lXbJaFnr+y2S3AhFLWql/NvHlLosar2YDsY1slKTvtUCfrwG2oQK8n2+ml28aMAss53ZEkAfKXoDjXWqNfxUP5xgoSCp+AoqIhtPx5TfGddlHSBkB/F3CNEo73CQR+PfWV1+OqefuQKT5/GN7j8syclgjgmyb/dmN93Zd/f8+l1Md8u7jJkJCF3KHVH6HyUc6eAEmqvMejuvge/XHEO43HeborLs4JY9LEGjhrScS6pXqh+4LbFd5BEbj3hLziFYQruNc3nbWz+heqLuXPiOI8zPtfxGB7s8YDUa/iLCicKv7nBLp0fOV2WMswTjBG+tkQRqvuBRd8fseSbV47y8L3zXtTDSh4OvZKli4tOvoZMAgA0Z57iJpNmP4GeVbU3fyI89FD3bKTqMq4unIzRuwVcSq8/AXUl+BdpBsIu1WBzZzFpJW7plECXdoRDwiPTeQqu66UO7K9uKevrooojJVhKZONcTxA9mvOEtlXjZu9d238qn7UXR3+D4WOBP+WlRjIVpSYm0ZEuPRFqak=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR03MB7707.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YXg5bUtJRWlqb2pIT1RsMFRPTDFIUXZ6YWoyelY4UGNmbnJXSGZEbDBHZ0JH?=
 =?utf-8?B?QXM5eGl5eWh0WTF2MVpaa3NjS0g5TkZvcTl0QjZTcjFOMFVDZFl0WWxWR0gr?=
 =?utf-8?B?NW5CelgvTng4RXZNUy9tbkpMTUlpbjE2NHZVOFVRYkJPMm1NaGU1ZUNVRHpn?=
 =?utf-8?B?bFRyY2xBR2pkQXpEMnM1OVpCdDhIOUVYcTJWSmhsMzFTeU0xN2VCc0toZTN2?=
 =?utf-8?B?SE5lN2I5TTAyYUFJMVh4VTVNRCtGcFJUc1RkWWg3dmdqVmlxaFZEeHdKSnN6?=
 =?utf-8?B?cmJNc01PQ25PTWY0WG9WeDRicEUxMW1GT1hzOWR3SUxhRXVtaVBBR05JdXh5?=
 =?utf-8?B?TVJmSTN3THlmbFNNa3FMTWVYVFNTTVBMSE44M1NWRUFMaE5rNzFZZU9LRWRC?=
 =?utf-8?B?SnQ3UjFPYXBlQ3IrVUdGM1MrYkRRTm15L0V5T0pTVklKbmhCNlZzSFVsNFVw?=
 =?utf-8?B?SHlpOVV3USsvYldlbXhpWkcyVTdvOHlsNDdRdjBkTkpOemlScXdhWnlKdXFG?=
 =?utf-8?B?RlVOTHMrWWVDc3l1Y1lweVB4Q0lLb2tvWS94RVp0bktFZmo0TnRBOXJWY1hI?=
 =?utf-8?B?NGkxRWRvSjI3UXJ3VXVQQ2RHVWZHbHhyRGV6eTU4YUNkK0lnb29QN21QVUww?=
 =?utf-8?B?MGtWMmM4TjZuQ0RqSFFHdjUvaFJ0MkNHK2ZqS1dFRW1ORVFVYkZVc3lPcjV4?=
 =?utf-8?B?K293enNPbzFlMFAwVWgvalFVeFpzYy9xRmpJaHhydzdIU29UZUtSeTJtelBj?=
 =?utf-8?B?ME9mbU9CS1FGSEZCejBoR3UyQTVLdEFOa1hRQ0tyR1Nua0Jrd0JJcDgyZU9m?=
 =?utf-8?B?Q3R4SUdEQUNvV3IydysvWnliSTNDUTNSMEJqemFhY1BsNGYrYmtDSS9TOTZZ?=
 =?utf-8?B?U1dhK1RtaWs1b2l1bXFrU0I2VzRkUXFvWTlHMHY5dWVVTEM0OTBWT3VZVkR5?=
 =?utf-8?B?R3Q1SU9TMDRyZTJmOHVnU1F4Nkx0ZXZWQTRESmt4ZkxrcFZmRjlRZStpV3hn?=
 =?utf-8?B?NkhaR3Fod2tmcTNuY2xEYTJkcTg4UXg0S2lKODIzcm5PQnFsbjBpbzlSQUNL?=
 =?utf-8?B?SnFwdmlML0hiMCt0MDQvTFFPRVc5VXl0TnVzM29nTlJySGhLRmFuRDlxZThV?=
 =?utf-8?B?anpKMlFwRG9LaFppWDB0Mk5UWmh0dUplSlFSOW5POVh0VDNONEV3QzI5RGox?=
 =?utf-8?B?eDZVUS85UmdQNHRJMGtGdnFQcEtiUkFTL1J0bE1VOGpIZE9DVFdxd05LYkU5?=
 =?utf-8?B?cmF5RVBUQkJnUXBEcHhSRHlWTDdSNjk2Q3ZBTTRyc2MwWjloWUc1MjRKdDA2?=
 =?utf-8?B?bmw2cU15aC8yUlRudklTOFBPdUhsU3IwN0hPM29TYzBDbVVZUW9nejJFaDBr?=
 =?utf-8?B?V0VFbnJKN2gxMUFxcmtqNXBzanRjSmpvTnhTU2RKam0xcGZ2L2lKZnpNU1di?=
 =?utf-8?B?b0RYdzNNVFhJZk1heUc3WndwNDBDUmEzU1pvRThUWnlVOHN2djQxTlgxSytK?=
 =?utf-8?B?cElSb0pGSDZDR1paRHZTa25nZnJPWlRyQzRhMmpDL0xmOHFKRk1ZanU1aVBl?=
 =?utf-8?B?blJoZEZUdXNEank1OFNmT2RLNmN5anoxMVVvQ1RxaE0zTHJtSEcxQ1c1aU9L?=
 =?utf-8?B?cGJqU01rL2RqOEFOd0hpblJ6V1R4eENUTDZyTHFzYysvRzRmKzhxcjRkRWYv?=
 =?utf-8?B?N3ZEZ1B0RCtrNFdveUY2L3Q2WmQ1b1BsR0Jxc1dMWVFtZytmK1hwcTQwZU5O?=
 =?utf-8?B?SEJ2K2N6RWJyZkczQ3d0Qm1ZclpWVHdhR1Nydlg5S1EzY1pXRmE4RDlCR3E2?=
 =?utf-8?B?N1NzV0tEVmUxSm5nSDFYd214UlQvTjk2eGFLdWthWWh0alV4c3BtdEJXeDkr?=
 =?utf-8?B?aTByenJMaEhZam1LaVYzVUN5aFB3eW1HUUdOMHFEYlg1VWMwcXNnL2ZKK095?=
 =?utf-8?B?NzUyUDllbVpYS2ttQnlWWVBjVEdWNCtxT3BVTWdKRHhvSi9KRFRmcGg0cndL?=
 =?utf-8?B?QWEyTHN0OERyMlJ0K0NERHZpa0w2RDJaZXV2NTlNK2lzK0daR0Nna1lFYmxs?=
 =?utf-8?B?d0hHUDVNS3VIcmRNeWE4MWpyMWRQTUppdFBKbnJ0WFVGRllBa09yOUtiTmdO?=
 =?utf-8?B?aWJONkxzbnlXRFc2YXFtQ3R5SFoyZEdEUlRid1ppQzJ2U0xDeWhtTmxCU2J3?=
 =?utf-8?B?ZVpRaHFVVjZvckthdlhHdHFDTTc4NmZBWVYzOVZWZmY2VzN6UmlJb3BmOHE2?=
 =?utf-8?B?S1V0bjdZWHhoQWZXcFl0Wi8yc1Q0ektPQzZoTTQ1MDcvelFyWmJLWEVXaWZ3?=
 =?utf-8?B?WW5MM2VYQlAvSjFzTGNDV0hldXpDdmVWZHFadjYyS3o1ak1rNzhRTzdLR2pz?=
 =?utf-8?Q?hmClw/zUzcYrkCOQ=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dce2d0d4-62a6-4f32-037f-08df4fd0cd35
X-MS-Exchange-CrossTenant-AuthSource: LV3PR03MB7707.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:30:32.5386
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TwigJSbmGDQbFB9im6P24y0IFGXHPcQPLgct8AqrYQVc9VLBlP2fy9/JmTBRMZwxoqwJT8VowZj7oCwfrnAsyYzoOiNw2mdZV5vMPkHp6Yg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF05D0BD7C3
X-purgate-ID: tlsNG-ef75cf/1796146234-374D3AE4-CA9B00F7/0/0
X-purgate-type: clean
X-purgate-size: 10525
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

XEN_DOMCTL_getdomaininfo reports a domain's aggregate claim
count in outstanding_pages, without a per-node breakdown.

An allocation can fail even when free pages remain, because claims can
make those pages unavailable.  The aggregate count does not show which
nodes a domain's claims cover, limiting diagnosis of such failures.

Add XEN_DOMCTL_get_memory_claims to report nonzero claims by target.
Under FLASK, reuse the `getdomaininfo` permission.

- Take a private snapshot under heap_lock and copy it to the
  caller after unlocking. RCU protects the domain's lifetime;
  heap_lock serializes the snapshot with claim updates, so
  the query does not need the domctl lock.

- Use nr_claims as the array capacity on input and return the
  required entry count. If capacity is insufficient, return
  -ENOBUFS with that count without copying any entries.

- The caller can query the required count with zero capacity and then
  allocate an array. Claims may change between calls, so the next call
  can still return -ENOBUFS with a different required count.

Assisted-by: Vibe:Mistral-Medium-3.5, Copilot:claude-opus-5-5 # review
Assisted-by: Copilot:gpt-6.2-astra, Copilot:gpt-6.2-sol # review
Signed-off-by: Bernhard Kaindl <bernhard.kaindl@citrix.com>
---
v8:
- Refactor the submission into smaller topic-focused patches.
- Split claim queries into XEN_DOMCTL_get_memory_claims.
- Flatten control flow in domain_get_claims().
- Handle it without the domctl lock; RCU and heap_lock are sufficient.
- Use xvzalloc_array() for zero-initialized output storage;
  the buffer need not be physically contiguous.
- Omit the host-wide entry when its claim is zero, so every returned
  entry is a nonzero claim.
- Like XEN_DOMCTL_get_vcpu_msrs and XENMEM_get_vnumainfo do,
  return -ENOBUFS instead of -ERANGE when the buffer is too small.
---
 xen/include/public/domctl.h         | 33 +++++++++++++++++++++++--
 xen/xsm/flask/policy/access_vectors |  3 ++-
 xen/xsm/flask/hooks.c               |  3 +++
 xen/include/xen/mm.h                |  5 ++++
 xen/common/domctl.c                 | 36 +++++++++++++++++++++++++++
 xen/common/page_alloc.c             | 49 +++++++++++++++++++++++++++++++++++++
 6 files changed, 126 insertions(+), 3 deletions(-)

diff --git a/xen/include/public/domctl.h b/xen/include/public/domctl.h
index 76d6b81687..8e0772eea8 100644
--- a/xen/include/public/domctl.h
+++ b/xen/include/public/domctl.h
@@ -1280,6 +1280,7 @@ struct xen_domctl_get_domain_state {
 };
 
 /* XEN_DOMCTL_set_memory_claims */
+/* XEN_DOMCTL_get_memory_claims */
 /*
  * Special target for a host-wide claim, not associated with a NUMA node.
  * Other values with bit 31 set are reserved for future special targets.
@@ -1331,10 +1332,37 @@ DEFINE_XEN_GUEST_HANDLE(xen_domctl_memory_claim_t);
  *  ENOMEM     - allocation failure or not enough unclaimed memory,
  *               in total or on a node
  */
+
+/*
+ * XEN_DOMCTL_get_memory_claims
+ *
+ * Read the outstanding memory claims of a domain: the host-wide claim,
+ * if any, followed by the per-node claims in ascending node order.
+ *
+ * nr_claims is the capacity of the claims array on input.  On output, it is
+ * the number of claims of the domain, which is 0 for a domain without
+ * claims.  If that exceeds the capacity, no claims are written and ENOBUFS
+ * is returned, so a capacity of 0 queries the number of claims.  A capacity
+ * above the maximum number of nodes plus one for the host-wide claim is
+ * clamped.
+ *
+ * XEN_DOMCTL_get_memory_claims fails with:
+ *  ESRCH       - the domain does not exist
+ *  EINVAL      - pad not zero
+ *  ENOMEM      - allocation failure
+ *  ENOBUFS     - the capacity is below the number of claims
+ *  EFAULT      - the claims array or domctl cannot be copied to the guest
+ */
+
+/* The argument of XEN_DOMCTL_{set,get}_memory_claims. */
 struct xen_domctl_memory_claims {
-    /* IN: array of claims. */
+    /* For set, IN: claims to install.  For get, OUT: claims of the domain. */
     XEN_GUEST_HANDLE_64(xen_domctl_memory_claim_t) claims;
-    uint32_t nr_claims;     /* IN: number of claims. */
+    /*
+     * For set, IN: number of claims.
+     * For get, IN: capacity of claims, OUT: number of claims of the domain.
+     */
+    uint32_t nr_claims;
     uint32_t pad;           /* IN: Must be zero. */
 };
 
@@ -1431,6 +1459,7 @@ struct xen_domctl {
 #define XEN_DOMCTL_set_llc_colors                89
 #define XEN_DOMCTL_get_domain_state              90 /* stable interface */
 #define XEN_DOMCTL_set_memory_claims             91
+#define XEN_DOMCTL_get_memory_claims             92
 #define XEN_DOMCTL_gdbsx_guestmemio            1000
 #define XEN_DOMCTL_gdbsx_pausevcpu             1001
 #define XEN_DOMCTL_gdbsx_unpausevcpu           1002
diff --git a/xen/xsm/flask/policy/access_vectors b/xen/xsm/flask/policy/access_vectors
index 0658853f23..25a56010c4 100644
--- a/xen/xsm/flask/policy/access_vectors
+++ b/xen/xsm/flask/policy/access_vectors
@@ -136,7 +136,8 @@ class domain
     getaffinity
 # XEN_DOMCTL_scheduler_op with XEN_DOMCTL_SCHEDOP_getinfo
     getscheduler
-# XEN_DOMCTL_getdomaininfo, XEN_SYSCTL_getdomaininfolist
+# XEN_DOMCTL_getdomaininfo, XEN_SYSCTL_getdomaininfolist,
+# XEN_DOMCTL_get_memory_claims
     getdomaininfo
 # XEN_DOMCTL_getvcpuinfo
     getvcpuinfo
diff --git a/xen/xsm/flask/hooks.c b/xen/xsm/flask/hooks.c
index f9b6eab109..06fb73c357 100644
--- a/xen/xsm/flask/hooks.c
+++ b/xen/xsm/flask/hooks.c
@@ -884,6 +884,9 @@ static int cf_check flask_domctl(struct domain *d, struct xen_domctl *op)
     case XEN_DOMCTL_set_memory_claims:
         return flask_claim_pages(d);
 
+    case XEN_DOMCTL_get_memory_claims:
+        return flask_getdomaininfo(d);
+
     default:
         return avc_unknown_permission("domctl", op->cmd);
     }
diff --git a/xen/include/xen/mm.h b/xen/include/xen/mm.h
index 4402b6e14e..8374c4ee0b 100644
--- a/xen/include/xen/mm.h
+++ b/xen/include/xen/mm.h
@@ -132,6 +132,10 @@ int populate_pt_range(unsigned long virt, unsigned long nr_mfns);
 /* Claim handling */
 struct xen_domctl_memory_claim;
 struct claim_request {
+    /*
+     * Set: number of entries.
+     * Get: capacity of entries[] on input, number provided/needed on output.
+     */
     unsigned int nr_entries;
     struct xen_domctl_memory_claim *entries;
     /* Sums of pages, computed by domain_set_claims(). */
@@ -140,6 +144,7 @@ struct claim_request {
 };
 
 int domain_set_claims(struct domain *d, struct claim_request *request);
+int domain_get_claims(const struct domain *d, struct claim_request *request);
 
 unsigned long __must_check domain_adjust_tot_pages(struct domain *d,
     long pages);
diff --git a/xen/common/domctl.c b/xen/common/domctl.c
index 55906bd301..5784bfa51c 100644
--- a/xen/common/domctl.c
+++ b/xen/common/domctl.c
@@ -51,6 +51,36 @@ static int xenctl_bitmap_to_nodemask(nodemask_t *nodemask,
                                    MAX_NUMNODES);
 }
 
+/* Take a private snapshot so guest copies do not hold heap_lock. */
+static int get_memory_claims(const struct domain *d,
+                             struct xen_domctl_memory_claims *op)
+{
+    /* A domain has at most one claim per node plus a host-wide one. */
+    struct claim_request response = {
+        .nr_entries = min(op->nr_claims, MAX_NUMNODES + 1U),
+    };
+    struct xen_domctl_memory_claim *entries;
+    int ret;
+
+    if ( op->pad )
+        return -EINVAL;
+
+    entries = xvzalloc_array(struct xen_domctl_memory_claim,
+                             response.nr_entries);
+    if ( !entries )
+        return -ENOMEM;
+
+    response.entries = entries;
+    ret = domain_get_claims(d, &response);
+
+    op->nr_claims = response.nr_entries;
+    if ( !ret && copy_to_guest(op->claims, entries, response.nr_entries) )
+        ret = -EFAULT;
+
+    xvfree(entries);
+    return ret;
+}
+
 static int set_memory_claims(struct domain *d,
                              const struct xen_domctl_memory_claims *op)
 {
@@ -617,6 +647,12 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl)
         goto domctl_out_unlock_rcuonly;
     }
 
+    case XEN_DOMCTL_get_memory_claims:
+        ret = get_memory_claims(d, &op->u.memory_claims);
+        if ( !ret || ret == -ENOBUFS )
+            copyback = true;
+        goto domctl_out_unlock_rcuonly;
+
     case XEN_DOMCTL_shadow_op:
         if ( op->u.shadow_op.op == XEN_DOMCTL_SHADOW_OP_CLEAN ||
              op->u.shadow_op.op == XEN_DOMCTL_SHADOW_OP_PEEK )
diff --git a/xen/common/page_alloc.c b/xen/common/page_alloc.c
index 19a7d2f089..17c51a8b0c 100644
--- a/xen/common/page_alloc.c
+++ b/xen/common/page_alloc.c
@@ -762,6 +762,55 @@ int domain_set_claims(struct domain *d, struct claim_request *request)
     return ret;
 }
 
+/* Snapshot the nonzero claims, with the host-wide claim first. */
+int domain_get_claims(const struct domain *d,
+                      struct claim_request *request)
+{
+    /* nr_entries is also the return value for the number of claim entries */
+    const unsigned int capacity = request->nr_entries;
+    unsigned int node, count = 0;
+    unsigned int host_claim;
+
+    /* heap_lock guards d->outstanding_pages, d->node_claims, and d->claims. */
+    spin_lock(&heap_lock);
+    ASSERT(d->outstanding_pages >= d->node_claims);
+    host_claim = d->outstanding_pages - d->node_claims;
+
+    if ( host_claim )
+    {
+        if ( count < capacity )
+            request->entries[count] = (struct xen_domctl_memory_claim){
+                .target = XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST,
+                .pages = host_claim,
+            };
+
+        count++;
+    }
+
+    if ( !d->claims )
+        goto out;
+
+    for_each_online_node ( node )
+    {
+        if ( !d->claims[node] )
+            continue;
+
+        if ( count < capacity )
+            request->entries[count] = (struct xen_domctl_memory_claim){
+                .target = node,
+                .pages = d->claims[node],
+            };
+
+        count++;
+    }
+
+ out:
+    spin_unlock(&heap_lock);
+    request->nr_entries = count;
+
+    return count <= capacity ? 0 : -ENOBUFS;
+}
+
 int domain_set_outstanding_pages(struct domain *d, unsigned long pages)
 {
     int ret = -ENOMEM;

-- 
2.43.0


