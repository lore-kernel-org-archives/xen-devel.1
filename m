Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA83606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=JNeqAoKR
Received: from list by lists.xenproject.org with outflank-mailman.1508956.1701821 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgf-0005ld-EA; Tue, 01 Dec 2026 17:30:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508956.1701821; Tue, 01 Dec 2026 17:30:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgf-0005lN-Ap; Tue, 01 Dec 2026 17:30:41 +0000
Received: by outflank-mailman (input) for mailman id 1508956;
 Tue, 01 Dec 2026 17:30:39 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bernhard.kaindl@citrix.com>) id 1xYRgd-0005er-O1
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:30:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRgd-00FA5x-4A
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:30:39 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0420-8faa-0a2a0a5109dd-0a2a450ab66c-48
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:39 +0100
Received: from [52.101.56.35]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f043d-f2d2-0a2a450a0019-34653823efb8-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:38 +0100
Received: from LV3PR03MB7707.namprd03.prod.outlook.com (2603:10b6:408:28b::21)
 by DS0PPF05D0BD7C3.namprd03.prod.outlook.com (2603:10b6:f:fc02::385)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:30:36 +0000
Received: from LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf]) by LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:30:36 +0000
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
 b=qlt2TSLRxxhHLJGwH3yhLtiAwfAo/mky+JAkebiP+CX1kQIw8oFQVLvm42HOiM6+fCQ5H1oXK30K8vsmU5uDeZgf6JmzJb2sxtA+h1iIDxvg0TTlpNLGs3I8rre2/2e7Ndc7WD0VVzoLBaEYruyE4lf2D1rT4CANSuQFxDjfExZWDHwuPigvGiHKHkVgkmcqI6hz9lcKuYZzu+UT7WpkreXOsamikuZ2Hq3DZ4qUVQLpLDkZGBtDFhOqzjQNy/ciwoK/aHbjNE8Hmt+YkefXSImlYIwCctgT7fI4TIPGnuBpAsGCauKsGbgl+gjnsHSO428O0M7oOHTRnc865kM40w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vr27EYwUretTM/Dq+PyfAOGCISVwP5n1Gf77dWn0KhU=;
 b=H1jMqkN9PhcSFBVoQDmnk0jxw/dv0cLGGiM+soD/YnarE8cAJTynewjfdCOGGRL8RHRY+LEWF8xTvpEnNfSqDne3UMBwTzsVxTePOF3NuVNETIxJlvIAwF6fQxml00udgqVNoavBAqwA7jl+C3WaVa4KayPy/SMsMdVxRDrthKQAzQwWr0LVfAZalQbBIRJG9AUFRPvmImWjA3XCPI6eiNZXdnugY/ixtv/y5sZTx9F4QWrB4PpPkJQNdMy+W9CrjqMVqOaZoLBj/95wn2SGq/SEG4Ku+eYpHQadYE20mh8ZmZ0ne8jXz3BEEyED8NZwStsjWBkFKTMpsTiJgorwww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vr27EYwUretTM/Dq+PyfAOGCISVwP5n1Gf77dWn0KhU=;
 b=JNeqAoKRyaojfgtz0YasZ/4HbiOhto3PhRgjrmrXgbuaOMjywFnonKkQGuETM0G5waHpJHDg+iO6hV5QWd/VAEJsZLaioiXNvtOKkIAEiacaosHiofN8JXegZnzr5a960BK/D1bs4ntbA84OhDBmlXakBSbEoQvLAyQd/SHrtGE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
Date: Tue, 01 Dec 2026 18:29:48 +0100
Subject: [PATCH v8 8/8] libxc: add xc_domain_get_memory_claims()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-claims-main-v8-v8-8-d0e0d1630cc1@citrix.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796146197; l=4582;
 i=bernhard.kaindl@citrix.com; s=20261024; h=from:subject:message-id;
 bh=RLfa8RQMMhPjzfebq6WOJnQ64OPomSRoPAagt4oIZpI=;
 b=NYMg5ydxjwpz5ww7xMHSzudmYDlv8W4j1ayvcQ4cQXyad2RGHqH1tGKVZmq/NADvVLPVDCYJf
 /+9qw3T1SAQA7DOZS3DVGVuVwNGuMgF5iHRGpCRjwPxOhmVYBj3Cn18
X-Developer-Key: i=bernhard.kaindl@citrix.com; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-ClientProxiedBy: VIUP296CA0146.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34c::11) To LV3PR03MB7707.namprd03.prod.outlook.com
 (2603:10b6:408:28b::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR03MB7707:EE_|DS0PPF05D0BD7C3:EE_
X-MS-Office365-Filtering-Correlation-Id: 900b0ecf-40ac-48e2-a486-08df4fd0cfad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|3023799007|56012099006|10067099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	VsbxSVQ8AVpYNp6p1Uf1QGoRSycFBitgTDNdBvB/hyqJ5SJvxIUmlXKtsah2icYkluJS5+UOYAEmlGlsd5ZosoG+y4acAfRRn7Os6vjzTWjRaSIqbZeUGeNCdgKox0SJ1V2Es6xPRLmF0VkF+VyOUPBI160L77gwDBYYuoZdjuTzGNAxIBaJmfnd8hMMJeD+IX0JT6Vn8RM551pum0kpQj4EuFi1DGsXyyKwCcM8Pdwgc84FCVcH/rvc/lchq+cl8vHP4+lytqt4P3h39X21UfjtDfv/M5Q/np7vosznmja57wq06h5Ww6k2dA8jw/lAgEV2S2wGRy9e0UXUgIzUqAvAO2F46nuo2DizJtd6byJPFqVgLSsJjxH1OhLFIkYx2pr/cDXgk7txIFIkOMmeOU2MHFBDsWnYxdWXNjb/ppfzTqbRAZEWZEKcHPmOEQMEDi9NCNOa9HOlsktn1FmVP6ke+cK+wr4rrjb9MmqzZgoGZS+7SswwxJObFHMUWPSDZMSg6Xc4QiYUnU4lVcmKaFeDIurtALwM8mvhghqAfHYUQbiBifCPIRE1pSVUTO/j1dsluHd1JFYH0INgC1MxH03XuxpbO7ZlTrTSSTZx0Qk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR03MB7707.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZVMvYUdvc1JnUGdpVGtMU2NPSFhzcEk1ZGlzVWNLZ0pmTFN6ZWQwODFnMVNL?=
 =?utf-8?B?NXhyVG9sS3JVaGd1YnpYcWZKTm1QbDY5N290amdXa1VGb1dqdkppTzhwdGJx?=
 =?utf-8?B?Z0VWQnFRYlY0UWZ2Nlhkb3hnWXRTOG00QU0vTUJzTnZLQUVpZG80cis0MGh3?=
 =?utf-8?B?REF0dTEreXUwcGRaN3hyUHhVelRhRkdlczM0NWpyS1Z6M1dEUWpkZUNNZTh0?=
 =?utf-8?B?QnZyeFVNd0paQWgzOXhlVjArQkFaK3o5M0JCL2tKUDl1SXZleUp4UnJ2aktq?=
 =?utf-8?B?dGFEaEZOaUhtMWs1Rk5XTkZ5cnZQbGNFYzRJM2x1eHlBL2dNaTVOK1psVHZ6?=
 =?utf-8?B?eElNeDF5bWlxL0RJTG5WV2RDVWRRV0RXdThWV2ZFZFZreW1CMHNjRHlYMXNi?=
 =?utf-8?B?eW9VWmJxV2VwVmxGcWtxcER3SElGcEJDNDM5a1gwaEloWUpzczhCY0hHb3dn?=
 =?utf-8?B?cGZReWZyUEV4NDR0R1RTUmg1VFFDRFFqM08wZEFQNVp0dnIzNjIwZGVHdnYy?=
 =?utf-8?B?dXZVbk1xdnRQTHVzUVJCaHFURE96UkhLSk5Tck10Q2ttN2F5MDdyUWdWUVNm?=
 =?utf-8?B?T0dWU0NPYmJoVEQyeEJCcEV1bFVrUU1MVThQVnRXM1V0THpMbkcwWkgxRnB2?=
 =?utf-8?B?U2phaE1CbElhcnVubkpsUzBsKzdNcEEwanMvc2dTLzZHWmFna3VwNEpoeTVT?=
 =?utf-8?B?SXlxVG5RUmFCSS91aTdXY0ZsVTJPL1R0SWNmcCt0eHQ2eTFCS1lXUzVra3E5?=
 =?utf-8?B?ZTFBZWkvMnFYSU9JeXg1QnZzNDNPZm90V0hBdDlqSWkrMU04MXJGMzdOZ3FD?=
 =?utf-8?B?cE1xWnNWOXQwSHFVT1VDdjhtc1R3Smh2OTB2b2tqZGtXRkRjRjdwUXgxdmJW?=
 =?utf-8?B?Wlo3RmJFb0RjVWVCbllhQ3UvcUROWUdWZXA4eEVQWUJ2NU9INTJvSnZPTFpm?=
 =?utf-8?B?aGxGbG82aTZRcGZwQ2R5YzR1MG9ZbGtaNWh6bldDN3pwUlV1NVBmUDljdS84?=
 =?utf-8?B?ZzBXU2JuNmx0YjV4Qk1PODZkZCs4OHUzUEhoUWZOKzRkeElVMGxWQmJzVWND?=
 =?utf-8?B?YnBrblU3SE5JK1ZyMUhXdUNDajEwU1NXd1daaG9wcVJjS1pEQ2JZNTBLK0o3?=
 =?utf-8?B?ODQ0OWRFazF4ckdjcU1ZWWMrbkVZdzV2eVBsajN4YzNkRkMrMzNWeTIwakZB?=
 =?utf-8?B?bVcyY05CL3NJckJoTDJxL1BGRnFxT015ZUVPMGQxbGpoNDluTVZVc3ZoQlhs?=
 =?utf-8?B?RXhlS2NWU3hCMUtkSzlKMEdVNFdNOG1KaEUwaGZEeW01MTdLZHhXZ3RIdjhX?=
 =?utf-8?B?NEpIWmhuQWtIaVFKNHMvQlU1V0tGQ2RScThRenBCb3prc1Rpc0dXSkRZOUFi?=
 =?utf-8?B?NCtBTXZxRGw3WjViVndxc1Q2cWU2RTVGeklaKzJ6NnMvQ21QSUVLcjI3ejZx?=
 =?utf-8?B?dFpjc2d4a0lVZjhuQU5yU2JlLzBZekNzVHNMN2JHdWtrbmhNdkcrbWgyL3lW?=
 =?utf-8?B?aXczMU9kV2JUMEsvM0l6NXVQaWlwMTRWVm9ndmRCRTRldVR1cGMyNGdFUnJn?=
 =?utf-8?B?cjM0YTYwcnlqQS9uNEhSZHZjS3c4cDlxMWl0OG5BZXdocDRJSW4ycWFkVVVC?=
 =?utf-8?B?STZpUzcxWlRQZkErMjkwUEVnOGZ0eWthTjIwL3N1bzVWMGdiTElkNzFGV3Zx?=
 =?utf-8?B?ZTg2MGtKbHgvQnNqRlpKc3JhVWw0enlseEdZSVRvbW5CQ2V6OTdkTGdCRzRG?=
 =?utf-8?B?RlBrblZOelpGdkpnVnA2bDE3VWs1ZE5MblRRL3N1YWZKMW1TYUoreDZlVkVN?=
 =?utf-8?B?emZnaHNBR3Z6eTg3M1FKS01Ca2Rkd1RyR3lNaUIzak9rRHhFc1lPSU5JNEhv?=
 =?utf-8?B?Yi83QVRDbVczNkdCbDMyOTNlQmpRenFlVWpUQVlwNmMzdXU3blE0Z0tpOEJt?=
 =?utf-8?B?R1hmMUwyM1Y2cU0zbEpMcXBWVjFRYy9PZktBdWZIaGUrR1hVWURZTXNLQnl6?=
 =?utf-8?B?ckVJWExyeStpR2ZrZ3lwMlRSL0tySHRzMzVVQmdrb2lKcUZhTjlQckhjcDU1?=
 =?utf-8?B?My9TQStHQi9ZWGI1b1lOTzM0Q3hkNnNSSmJtR1lSOVhPcHErNTdYd1hSTEhO?=
 =?utf-8?B?YTZPVFh4YWFtVXEwT1diOWF3Q2ZEaStORUZpN1pJRVJoZDJ5R01abVdxU3VM?=
 =?utf-8?B?ZXFoY1piNzZFc0Zjd1hDTzlESVNQUXk4THl5aGdleXNpQmtYai80TW5UTUhG?=
 =?utf-8?B?d1E4THB2WGdBL0VWbHg1bkE4WXhYUm45L3dFQ3p5eTdPVTc4bldpMnl1eUJl?=
 =?utf-8?B?RWhLaW1GL0NZSmxtd0ZnMzJIKzJNQkNxbndqR3VnOXpzYXl6TlF0ZGFNMndh?=
 =?utf-8?Q?6STabJRbGfGoff/Y=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 900b0ecf-40ac-48e2-a486-08df4fd0cfad
X-MS-Exchange-CrossTenant-AuthSource: LV3PR03MB7707.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:30:36.7789
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fht7oV3L8D1TBRjvmjTyjTOvDAFVH01tb1oo7btr2N9tW6+5+2VlS/oA1NJtgg6T017bGMXcUUup8n2tR9CRPs7vrA6hqPdPaKH3koB/VHk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF05D0BD7C3
X-purgate-ID: tlsNG-4011c0/1796146239-4ACDBCFC-C71480C2/0/0
X-purgate-type: clean
X-purgate-size: 4584
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add xc_domain_get_memory_claims() with *nr_claims as the
array capacity on input and the entry count on output.

- Use an output-only bounce buffer, copying back only the
  returned entries on success and nothing on failure.

- This leaves unused array capacity untouched and preserves
  the caller's claims array on failure.

- If capacity is insufficient, fail with errno set to ENOBUFS
  and update *nr_claims to the required count without modifying
  the claims array.

- Pass NULL for claims and set *nr_claims to zero to query the
  count.

- Add the query interfaces to the memory-claims changelog entry.

Assisted-by: Vibe:Mistral-Medium-3.5, Copilot:claude-opus-5-5 # review
Assisted-by: Copilot:gpt-6.2-astra, Copilot:gpt-6.2-sol # review
Signed-off-by: Bernhard Kaindl <bernhard.kaindl@citrix.com>
---
v8:
- Refactor the submission into smaller topic-focused patches.
- Split and rename the wrapper to xc_domain_get_memory_claims().
- Use the new domctl operation XEN_DOMCTL_get_memory_claims.
- For consistency across the wrappers and claim path, rename
  the function arguments and pass the array before its count.
- Drop the mode argument. This dedicated get wrapper uses
  XC_HYPERCALL_BUFFER_BOUNCE_OUT because the array is output-only.
- Copy back only the entries returned by Xen.
- Add XEN_DOMCTL_get_memory_claims/xc_domain_get_memory_claims()
  to CHANGELOG.md.
---
 tools/include/xenctrl.h     | 12 ++++++++++++
 tools/libs/ctrl/xc_domain.c | 27 +++++++++++++++++++++++++++
 CHANGELOG.md                |  1 +
 3 files changed, 40 insertions(+)

diff --git a/tools/include/xenctrl.h b/tools/include/xenctrl.h
index f2ce836c9c..94ba904de8 100644
--- a/tools/include/xenctrl.h
+++ b/tools/include/xenctrl.h
@@ -2680,6 +2680,18 @@ int xc_domain_set_memory_claims(xc_interface *xch, uint32_t domid,
                                 const xen_domctl_memory_claim_t *claims,
                                 uint32_t nr_claims);
 
+/*
+ * Get the memory claims of a domain.
+ * *nr_claims is the array capacity on input and the number of entries
+ * returned on success. If the capacity is too small, fail with errno set
+ * to ENOBUFS, set *nr_claims to the required size in entries, and leave the
+ * array unchanged. Pass NULL for claims and set *nr_claims to zero to
+ * query the count.
+ */
+int xc_domain_get_memory_claims(xc_interface *xch, uint32_t domid,
+                                xen_domctl_memory_claim_t *claims,
+                                uint32_t *nr_claims);
+
 #if defined(__arm__) || defined(__aarch64__)
 int xc_dt_overlay(xc_interface *xch, void *overlay_fdt,
                   uint32_t overlay_fdt_size, uint8_t overlay_op);
diff --git a/tools/libs/ctrl/xc_domain.c b/tools/libs/ctrl/xc_domain.c
index 35143d00db..5653b3d4ca 100644
--- a/tools/libs/ctrl/xc_domain.c
+++ b/tools/libs/ctrl/xc_domain.c
@@ -2246,6 +2246,33 @@ int xc_domain_set_memory_claims(xc_interface *xch, uint32_t domid,
     return ret;
 }
 
+int xc_domain_get_memory_claims(xc_interface *xch, uint32_t domid,
+                                xen_domctl_memory_claim_t *claims,
+                                uint32_t *nr_claims)
+{
+    struct xen_domctl domctl = {};
+    DECLARE_HYPERCALL_BOUNCE(claims, sizeof(*claims) * *nr_claims,
+                             XC_HYPERCALL_BUFFER_BOUNCE_OUT);
+    int ret;
+
+    if ( xc_hypercall_bounce_pre(xch, claims) )
+        return -1;
+
+    domctl.cmd = XEN_DOMCTL_get_memory_claims;
+    domctl.domain = domid;
+    domctl.u.memory_claims.nr_claims = *nr_claims;
+    set_xen_guest_handle(domctl.u.memory_claims.claims, claims);
+
+    ret = do_domctl(xch, &domctl);
+    *nr_claims = domctl.u.memory_claims.nr_claims;
+
+    /* Claims are returned only on success; copy back just those. */
+    HYPERCALL_BOUNCE_SET_SIZE(claims, ret ? 0 : sizeof(*claims) * *nr_claims);
+    xc_hypercall_bounce_post(xch, claims);
+
+    return ret;
+}
+
 /*
  * Local variables:
  * mode: C
diff --git a/CHANGELOG.md b/CHANGELOG.md
index 64c0f87062..60543964d3 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -21,6 +21,7 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
    on selected NUMA nodes while building a domain:
    - XEN_DOMCTL_set_memory_claims/xc_domain_set_memory_claims() atomically
      sets a domain's host-wide claim and per-node claims.
+   - XEN_DOMCTL_get_memory_claims/xc_domain_get_memory_claims() reads them.
 
 ### Removed
  - On Arm:

-- 
2.43.0


