Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34814606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=yslir5nE
Received: from list by lists.xenproject.org with outflank-mailman.1508896.1701731 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRLz-0005qY-41; Tue, 01 Dec 2026 17:09:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508896.1701731; Tue, 01 Dec 2026 17:09:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRLz-0005qR-19; Tue, 01 Dec 2026 17:09:19 +0000
Received: by outflank-mailman (input) for mailman id 1508896;
 Tue, 01 Dec 2026 17:09:17 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xYRLx-0005qL-8Q
 for xen-devel@lists.xen.org; Tue, 01 Dec 2026 17:09:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRLw-009y84-GV
 for xen-devel@lists.xen.org; Tue, 01 Dec 2026 18:09:16 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0eff31-e002-0a2a0a5209dd-0a2a45078b8e-22
 for <xen-devel@lists.xen.org>; Tue, 01 Dec 2026 18:09:16 +0100
Received: from [52.101.52.63]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0eff3a-b4ea-0a2a45070019-3465343f98ad-3
 for <xen-devel@lists.xen.org>; Tue, 01 Dec 2026 18:09:15 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CH8PR03MB8300.namprd03.prod.outlook.com (2603:10b6:610:2c0::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:09:12 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:09:12 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y/IdmtW2jvbWeolxX1Sz+10r5hDHmFmj2zMRB7/ZedcNosI+qFoLm3EEQ+WlJoquQYO/uddXcTmyON+QyNZBm9LsK4xz+ix6Pdvu3/mfIVqI6/DqgNBqyjXlnB/VpSEhaoe8axHESC8zP9hQnMkEr7ebv+uV7mL9h5BpKZyTVhH0q1jpAG7gMha5wkOmyBk08kxIrXH6jl3hM7stt88SMYdfY17+fmztoWfGN+5nLHZENwoqfnOEm0jGcnXVY0r4fRyJ1mKfwsk7D4+hpSgI9RJTrB3f3wcoy0DkaJ/wAdPXUlTSTq564YE/P/N+zVhuKWX8T38mRxMAS1Qmcd0wNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NGDgjN2QjDbKT8IkTRQGnVCCGfZxnWDY4IiNn/HVxI8=;
 b=DRfWSeO+V0mtVo3Kagda8xaCQptHttSSaLRRC+UdzQL1jrpovcW9naebbpi9M6kNEYKZt2AooaKFjRRcV/fgvOqhpjYIGznZOJiANIvFelga+AYxkNcqUq8mL9H4kL5oaO7ZenlFOXrRH0Hiwzo8Jht3ESNciyS5fMi4fU31iVblKAazE4RDJt5wRQy3IwvNM5guqJZy3R5QLYmJqrICFba67HlXT1UoVuiNXxIhCrbQEroZNm5pBTBetE63/0Q3q71r6pqvTPdi7GUbYi4k3TxQy9ZWLh8dn6+f3g5onAeRutPesvIgjoFxAtyEARRDgMVL2RWxU9LyJR9d1cZkvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NGDgjN2QjDbKT8IkTRQGnVCCGfZxnWDY4IiNn/HVxI8=;
 b=yslir5nEFzhSU4CPYeZKrnZv+TikO1QL8uMD93JuUvTGnzg0tdN+bbsh5oRv4JQXRjgw0zL0LTEBpGiUv6tfTSnYoaisMPZ1Uqpy8VS7Mq1qbVl4IZBWGz0hL1eYjv2HbzXv0B9aGjMsKppbD/IRv6jqo7cUgVdhVULC06KHXlU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <8902d9ea-8433-49b0-bb46-420615713521@citrix.com>
Date: Tue, 1 Dec 2026 17:09:08 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, Jason Andryuk <jason.andryuk@amd.com>,
 Soham Dandapat <soham.dandapat@amd.com>, xen-devel@lists.xen.org
Subject: Re: [BUG] Xen BUG at mce_amd.c:100 (mc_ec2type) on Zen 3; host left
 wedged, no reboot
To: Peter Deggendorfer <pd@cortex-media.de>, Jan Beulich <jbeulich@suse.com>
References: <b9a98b3b-d11e-4463-ac80-4145ca991925@cortex-media.de>
 <eff24ce3-bb48-4d2b-993c-65974d3af00e@cortex-media.de>
 <ad48ac1c-176d-407f-87e1-ae303e8eb195@suse.com>
 <8138ed44-727f-45bc-9673-9684e922595b@cortex-media.de>
 <ecfac9d0-eb72-4bb4-8aab-879cfa5dffd9@suse.com>
 <2a44faa9-9a9f-4681-84d6-8267acbec9b0@cortex-media.de>
 <a1785adc-93e9-42dc-a3cb-9e8edf00289c@suse.com>
 <d39dd9e5-b58c-4504-b559-cc449a8f7f87@cortex-media.de>
 <0d3f95a2-6eb7-47d1-9910-bee2a048af22@suse.com>
 <044602ca-3665-47c9-b250-b1f19cb0b2bc@cortex-media.de>
 <a519d8af-262e-4630-afc0-e04bfbc8e5e6@suse.com>
 <cf2cb273-0dbc-4a21-8d86-73c6c4261e2c@cortex-media.de>
 <8d1b403f-bdd5-42b6-93a9-b6fdd8494428@cortex-media.de>
 <8bc97eec-8ae3-4d7f-b603-b7ed43f12960@suse.com>
 <db05687e-ccb4-499d-8ab4-11fca50d7b57@citrix.com>
 <f6e06278-f447-4a12-a073-b7db477c2cd6@cortex-media.de>
 <f4c756bc-3f98-4db8-942f-b981e6398361@suse.com>
 <34740e9e-3f21-4644-ba11-9dab7ec2d798@cortex-media.de>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <34740e9e-3f21-4644-ba11-9dab7ec2d798@cortex-media.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0006.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:150::11) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CH8PR03MB8300:EE_
X-MS-Office365-Filtering-Correlation-Id: a7fdf854-9213-4bd2-18d0-08df4fcdd22a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10067099003|56012099006|11063799006|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	kcqIqha0X8HDr+H4FGlcurxWENdQZilefR8i1SuxIgZrupbWz4uaDMiZqJcBQpi/7YKDE4No8O8E2ZDVv8NYJt3yaELF4D1KM4yIlHZ93eMmG0kr/JSrMuRnYj96UUCOmOkIRdMmq5fM4GAKqvG28DIdn7yxUsOn+ClTjFY6iFpXzBM1GMo30kgy2OeGtrBkHlj9MjqKlkEZUz2PDoYCSK12Tg0+Qt7sRGEN3lgJkYXKV+I8iS7UX8TdWjqSR+1t1L7DxdpTSj1hUeYc5zWJ1H7swM2cS2NXzvjq6owDuHST5zZV31SPpnnVAJSB0UuagoaGGVJnGgGcXTv8BQQdg3BzK6f2aWVlTLxqUWjEe+1QVkSian6XpT6DgNfRyRgqoaHlc7k7otqViFmnU4aTv1ppkrnu6Jb1nl7i3U3EktqYhkm75aHw4jWBqsGdbiE4y/F6r0qLRkJnR80Fsk6DglIRiaBJI07CU95/Xsm+18vQ7XxOe8N/mZATpGYfiDnOs0E/6UD6ZhUOl+CSvpx+qajaDS7BOFmf7GrFc6YyZ7dD6Kn7bcnRKqn9uAKfraglYlyo7RvQqJftDKLVJaMcp+JMF0Ueqe8CXz//sfMbO3ToKxDD5qy/Vy6fHu+kukzCdTYmfZPwoMGD54kiS0jQU01hRfIX+sSTZMPhgpltW1k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MndBOEVMMW0yNVhvN0FVeHhkSEQ2elZzR1lNai82NGdmbUY3WlhQQm0zbHNp?=
 =?utf-8?B?WkZlbXhWQkk4QVhtWkJrT2ppQ0ZRcFJSK3kyYXZKb3E3TFpJUGlQdUh0dXBY?=
 =?utf-8?B?WVAweDMvSFQ2NCtNK21xd1FvSzgzWWkvTFZ1Z1k1N3RDL0h0TGp1Q1N2K3Zx?=
 =?utf-8?B?Y2MvWnhHVTBUcmxxMXo4Sk9MRW5lUStEK1dEdUFaeTNhYXZKMklsNkNvUXNK?=
 =?utf-8?B?WG5HVjJTQ0JnU2FITEdaOW1xOWhzWEtrSk9PcXlpWkl3Yko3dlkzdDBvK0tr?=
 =?utf-8?B?Y3JsbngrOEVySWpKR1ZEQkl0aUpiZ2VpdXlvUXA5aHg5Sk1CTW96cS9iNTJt?=
 =?utf-8?B?Mk12WlVLWlBONkh6NXFyclFFNjF1d29xajR0a2lMRUJWZjViVXRvODdqTVVE?=
 =?utf-8?B?SWZmcDdQMEdjaUdRbkwwY1dwN0VNZllOVG1KSmhEOGZ4K21PU2RSS2FXditS?=
 =?utf-8?B?VFFKNGtDWUQ4SzNBbmtIam1hOU16SFNoM0NoZXpVMGZxNEp4VktLK29sTGN5?=
 =?utf-8?B?N0xZTFMySVJSWkJjZ1dCUDVBaDhnU3V5cUhzWG9ZK3pBZk9Zd3d1cTF4YVU2?=
 =?utf-8?B?eGxPc0pHb2FablUrVnl5eDFqelFVeEdJZmpRS01jeUNvcWJQYzZrQ0ZDMXFS?=
 =?utf-8?B?d0pmUWJCUE5VQ2RLRTlocTU5bUhBYXRMWHY3L2ZCUWQ4VnVwNXFoUGhQUUxz?=
 =?utf-8?B?ZCtwOGorNXR3cFl0VzhIcTB3RFU1VlYweEh0VmRPNXFZT2NuZm5jMmJRL3Yv?=
 =?utf-8?B?V0ttSm9sK2ZSR0VkZWFoZFVXTkZMc0pCSXB6ZWsrM3VuL1Q1VjRmOURpalp2?=
 =?utf-8?B?bVRpYmpMWUFQLzFHOXFRRkY4bHBiRzNaSnhtNzcxbG1nSlhPUlZWaWJVcWhW?=
 =?utf-8?B?OVdtMzVGZnpZQlEzd2hKUFBXYjc5RzI5bUFremFsWWtJTjhlYjJ3S2EyTEp0?=
 =?utf-8?B?cktxYlhzOUN5aTJPcGM5bjBTRlJrSk1uZllRUEJUYmU0QktHc1dCd0habHpG?=
 =?utf-8?B?YVR4SWtvRGxqaHFxdjFVQ1EyNy85TjdiQVpOaVJST3pOdXIrM25ja2pkWnVr?=
 =?utf-8?B?VnMxaWlDWVdQczZQSjN2TnZhcTdVTVU2NGptcUpzaTNOSlFBYkxMUUczeW9V?=
 =?utf-8?B?NXFwVlA2Q0Fid3dtbGFFa2o3dnY4Rk1PUHRMQjFDNEtJRnVISnhPMEtsdXlK?=
 =?utf-8?B?U0VlNmhhR1A2RldPeVhlUjZ0MUFCMGpWdjFpdjAxSXVuVWVKRkQzNHMrTlNE?=
 =?utf-8?B?VXJEQ1pDdkJRQkNuZFBGQVA3cmpYVW00SXlNSmY3UkMwd1hDbUlqWnpKL3c0?=
 =?utf-8?B?WmwwMlJqckR6NkpzT1dCL0R4akluVE1nMEh3eTZxVXZhMWU0Y25XT1BHcExS?=
 =?utf-8?B?Q2NsS0hyYmNKT2hqdlovWFI2emdzTU5mZjM5QlJUR3E5UlJUOUNTckhSV2d3?=
 =?utf-8?B?N1BpeU1CU1JKbU5ZVy80TE1STkh6b3VCenZ0ajBmaE45VUplYjFNZ2l3cGhq?=
 =?utf-8?B?ME9aZ3RNUjY4VklXTHcrRGNkTEVWWVRzblhqbGJkaXJDUjhNTGlBbE0xMGUx?=
 =?utf-8?B?RkFnOW9vSklMcXFYZUVqMVhDbitmalFxajBMa053ejRQellNNEVuL3YxT2pm?=
 =?utf-8?B?SkxGMVlwTjdwUWVYZU5OMjJpOVdtM0VsMmd4NkpQVGQ0Yk5ibUQ1L0FUam1m?=
 =?utf-8?B?Nk5ncmhRd2lmem9udmkyRjhBUU5Pc3N1amZYQUpMa3g0d28rRWNMck5oSzRK?=
 =?utf-8?B?MjVuenBES0NIODRaL2tWZ01MODhaYmlheXh3QjNndVlPOTNQRHJ6VjUwWE1J?=
 =?utf-8?B?dmRNVEdyQXYvZzhCUUs3eHEvdnRaV3doUUdwUW5EV0FXS05RUm12bkdYSmNK?=
 =?utf-8?B?aFE5ZGY3MTRyekhDWU5QWnVqY2ZYeDRaUUJiZWt1QXRPSWZaRWptS3phWGc4?=
 =?utf-8?B?VkZPY3dZU3llZms5RGJuRGhMMDcxbS82cHVvbmJ5TVA2cW9Nbkg1c2dLcjhi?=
 =?utf-8?B?ZUY1SEd0S2cxS2xSSWZsNko0eXJVSXNzcGtVNURHYWhRWGd4cUVJWUIzYS92?=
 =?utf-8?B?eUJRMnkxYTdFTXJudzcrdDR1Tjd2eHVsZGZ3MjhTNDZpZ2JnVHZ5b0dVSXJY?=
 =?utf-8?B?WUlJLyt6WlRIMlJuVXZRS3lPMy9YdytDS1pVMExUMjVyQnNVWGoxUTFTbHFY?=
 =?utf-8?B?MnR2YjFzT1pVeU1BNk00TFNaKy9QT2g3TTVzcnpiayt4dGhmNld6YUVTUy9K?=
 =?utf-8?B?OHptQjF4eDNqUWdiZVFsMGZLallIYXJCU216ejJRbFRYbjBJeDZuL1RuZFpy?=
 =?utf-8?B?T2RER1JPYno2Z1NUYmRQWU5ydGEvdnpLb3pYeDZiYW9MdzJoZ0pZaEhIVUVp?=
 =?utf-8?Q?ALbbqSZ98sNpbhBA=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7fdf854-9213-4bd2-18d0-08df4fcdd22a
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:09:12.3692
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nm0B/1mDokC0pgfQEbPSaAFx+3iJ5+eJNKLJ0faSY95aUaZZk/Tc8TDZ0zIVcE12BRn+oTKsG3QaW+5Wo+K9MggvjO8duSwrLW14JQqJlf4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR03MB8300
X-purgate-ID: tlsNG-ef75cf/1796144956-376D2AE4-CD19CD69/0/0
X-purgate-type: clean
X-purgate-size: 2425
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 1:07 pm, Peter Deggendorfer wrote:
>
>
> Am 01.12.2026 um 08:57 schrieb Jan Beulich:
>> On 30.11.2026 14:13, Peter Deggendorfer wrote:
>>> On your question why only CPU2 -- could it be that the Linux and Xen
>>> numbering differ here?
>> Yes, numbering differs. But the question wasn't so much on particularly
>> the "2", but rather ..
>>
>>> If I understand correctly, Linux counts all first
>>> threads before the second threads, so the patch's "CPU 1 (APIC ID 2)"
>>> would be core 1, first thread. Here, xenpm get-cpu-topology shows CPU2
>>> as core 1 (CPU0/1 being core 0), and the /dev/mcelog records Xen
>>> produced all carry apicid 2. So might this be the same single thread in
>>> all reports, rather than a secondary one?
>>>
>>> The patch author also says only CPU 0 has the shared banks, with banks
>>> 4 and 7-27 unpopulated elsewhere, but that only APIC ID 2 ever returned
>>> junk ("No other CPU ever did in over 250 million reads") -- and he
>>> doesn't know why either.
>> ... this aspect of it being exactly one of the threads which exhibits
>> the
>> issue. If your system is single-socket with 2 threads per core, then I
>> have a wild guess: Cores with both threads having the bank unpopulated
>> aren't affected, it may be only the secondary thread of core 0 which has
>> this issue.
>
> If I read the topology right, though, APIC ID 2 would be the first
> thread of core 1: xenpm shows CPU0 and CPU1 as core 0 and CPU2 as
> core 1, and the secondary thread of core 0 would then be CPU1 / APIC
> ID 1,
> which never reported anything here. Or am I misreading this?

You're correct in your interpretation.

If you were to disable SMT in firmware, you'd find that what is called
CPU 2 with SMT enabled will become CPU 1 with SMT disabled.

I expect some of the other findings were made with SMT disabled.

>
> One thing I forgot to mention earlier: with CPU2 taken offline in Xen
> (xen-hptool cpu-offline 2) for 5 days, no more garbage values showed up
> at all, i.e. the issue did not move to another CPU.

That's further good evidence that it is something unique to the second core.

I think this needs raising with AMD because it's clear something very
wrong is going on, and it appears to be systematic.

It has the appearance of not being a known issue, and simply ignoring
things we don't understand isn't a great fix.

~Andrew

