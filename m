Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1832E606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=hi0Q3ty4
Received: from list by lists.xenproject.org with outflank-mailman.1531105.1713653 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGwP-0000si-GZ; Tue, 15 Dec 2026 01:02:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531105.1713653; Tue, 15 Dec 2026 01:02:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGwP-0000sX-D3; Tue, 15 Dec 2026 01:02:53 +0000
Received: by outflank-mailman (input) for mailman id 1531105;
 Tue, 15 Dec 2026 01:02:52 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xdGwO-0000sR-4A
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:02:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdGwN-00DES4-7c
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:02:51 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2091b7-e002-0a2a0a5209dd-0a2a4508e45c-2
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:02:51 +0100
Received: from [52.101.69.82]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2091ba-f659-0a2a45080019-34654552ecde-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:02:51 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by DU4PR03MB10791.eurprd03.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 01:02:48 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 01:02:48 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OA/peUX7rh37W4Dx9RH0GY9kDfvzg/cp0ZSM9zG+Iz/VOZ/wwR/3+OFVdKEZp4+JuSkAq7okuPYp1yKU5jle9gDbNZKCne6yT7ObIG5e8s9qQc+jJ+3Sh7lTwvJS9WRfd4Gk1/YgJ1oHYzd8zsSRLkbI0BCC/eLqenjEIb4ayG3PKSmsj5zQR/NUKFuVJPWB4ltSloaF2P63MsE/VlzNCq5Evzu8YRvPhVFKFTEynSfiR82cJYGjIesTGL8aj3UXhTrHzM7kWNhl6etPYqdx3LS0n6+UGc3cU4yZiVHAfvKNoyasrKsyHCt1m1agYLC6ehJ2+i/+NWce+k4WW58HEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1C3RX93x5u9zH53Braf6TH6+KcNgrvU58l9uMXlZQGA=;
 b=TVxnfSAwxtViKYrecrzm8LO4FJoH+LDuATMl+sZvqg3Kp0sRKCcVLwIzTrTq3nIPKTFcmCKUPSGzgNXjijOU/SozSU1TFwDK1pTYoV1fZveU/uoQvOj+2WRjUiMCQfyxSSNfToq4QqVCNnjllJzl1ZdFDCD9b16JLSLrxs9SdU3Jix1x5O2MCH1pZ3x0qzRm7pyMm14fL3/Uh3f4kWJupDqRRlGnBQyfL5gzwp5bdGIQ1s2vPiWqutRSqv0EtS4yfotwiuOT1k+IhoGpXwD6qci1c48L/Y5c5BV+hOHM3DADR1bYKLbFBobX0d2T6sTkb0G9P/qN+ubje9OpySKKMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1C3RX93x5u9zH53Braf6TH6+KcNgrvU58l9uMXlZQGA=;
 b=hi0Q3ty4awW5p4vcodeZJ6x+s19LersY+OLeuhOyw8h64BWbj8kemSCYMRnjszfvPR7uH3+Y29jrBdoUd/jRS9ClycJmP/YI7LSPTxXcoYyiQ+/HvnB+wzAE0ZFA4Y+ayhY5gFvYSTxc3YFk/pcENqrtHgqWPFNtO/KUw7q6124na5ishPsas1hTC3ohsEVunPnGNTkc1f7TGB2Tfx4waIp09yd8Ea08sNfgYzK0qDB5Y64YUxblGChgGLOhUK3E2fU92GFGsLbA3CcmXC2A1wAiPbO2QM2ZJmdsx31cDiTh1ZMYDpVd8cer9XJV/wCu2CFvAdhMBbfhFcDPl2Ab3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <d9e06ba5-dcbe-476c-9543-b6864052dec4@epam.com>
Date: Tue, 15 Dec 2026 02:02:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/22] xen/arm: smmuv3: Maintain a SID->device
 structure
To: Mykola Kvach <xakep.amatop@gmail.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Jean-Philippe Brucker <jean-philippe@linaro.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Rahul Singh <rahul.singh@arm.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Joerg Roedel <jroedel@suse.de>, Nicolin Chen <nicolinc@nvidia.com>,
 Will Deacon <will@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <9a738e6cf9c913131239a2518cda3fa9b3b3f53f.1793726692.git.milan_djokic@epam.com>
 <CAGeoDV_RoA8k+igtwQKa_rerCcLup21Qb2thm0SFx_6f9hxP0A@mail.gmail.com>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <CAGeoDV_RoA8k+igtwQKa_rerCcLup21Qb2thm0SFx_6f9hxP0A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIVP296CA0124.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:358::11) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|DU4PR03MB10791:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5d548a28-5aec-4734-a00c-824bcc23d9be
request-id: aa6d1ce8-3ccf-43d1-01ba-08df5a47231c
X-MS-Office365-Filtering-Correlation-Id: aa6d1ce8-3ccf-43d1-01ba-08df5a47231c
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|7416014|56012099006|11063799006|4143699003|261009223027099003|6133799003|4133799003|18002099003|22082099003|261102123227099003|261026140227099003|261026130827099003|261022075727099003|261028144727099003|261022113327099003|261026121527099003|261021121427099003|261022115727099003|261026135527099003|261021135927099003|261021130227099003|261021123027099003|261021133027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 /3h+mG5SXqi10GhzXVsGkMyk+DiDDYD8XVyAGrws+dQlb6WB2H8BuRbmXBVDw+DZIGpFyttcsJl+jyQ8NRSXUqbDxN//Pz2QyzCNGsan+3Em7Obc7dY9MHbvAzRKWkGoszI0sGvCZha7IhD4kLFryFvczbTh53BQ9LrlopDsUqahfPesMu+pc0tDG8R24dMtYFE/0SZ0LtFookdKzpaCDmr6326OmSmXBE2SU+xk8NgtAjgY7JOcjx7SYTSt/wQ8nzvUhQk9yKtzm1BG9vmzl7VQIJbg0nJe8gjW+mfkE5nyCZOPxbyEwzAj8rlZQ9S8PrjHGUOy67hlNmTTP41BDTYhpHdEvWpVY0ucdG3qZyGRBdiJbaMdvGARW5G9/X1fZSRZEAfKeSVcTsS14nBKzaThYSIfD+r183emVhhRRdOSYJpeWo6iy4e68FHMumnY/owz73Nxp1pKy9+W9Trd/vYgMFYZnsbPCQ0zRz7wJoP0XRHXFPERVnmUzwm/dtdgR5t+zXfxdidsLHZo3Qn8YLAc6GlB/Fr+YaOZ4yySYdDW8ivOnveMzZYEY7WU1D5sQIP/NlmzmJuCy6caf4MlKa/0eVcUzMC8bBRvXckDgu+8xw9ZXQl2JdzJjh16lETP
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(7416014)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(4133799003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261026130827099003)(261022075727099003)(261028144727099003)(261022113327099003)(261026121527099003)(261021121427099003)(261022115727099003)(261026135527099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021133027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?cnNRMFR2RGRJTG9BREFZMGVYeEx2SjA5WXhFbnhXbSs2SWtQeVRwb0xkcXNw?=
 =?utf-8?B?K1hYd0hPNFZITTcxRTJ2QmZMU24yNVpCMDhzKzNCcE9nYmJyZnJZb0tUcG1u?=
 =?utf-8?B?MGZGRkhMVmpHbEFHYXZRdVNOdDhUY2xwa0ZGYmc0QzNNVG9hUHUzaTlpTmVo?=
 =?utf-8?B?ZzJjVVgyc0xhMGxUNDcxb1g0dmsyZ2lMK28rRFV4RUQ5WHFJVXgveGpDM0dM?=
 =?utf-8?B?NDRsRmU2VWFQdTVOT05Vbis3NHVCMzc3SGtOaHVVaXIvcXh6SzR1WERSTjgx?=
 =?utf-8?B?alRsdGdRNHpuaHdiL2lzWlNLeElINFY4bWwwcVduRzdwL0lkeGMrOWcrYk5V?=
 =?utf-8?B?a091THlUaUtzaDVMM2lFZVo4UU5PUkZnUVBFSURvY3pWTm11clNLSW1peHRs?=
 =?utf-8?B?SFZzQS90VzdESU44dUFlVDFSTWFEZStjdlM2SGNrZlVyMTlORkhCSlN4QmNB?=
 =?utf-8?B?TjVoL3ZNWGRUbXl5S3Q4Yk9vN2k2MDJCRDN4SFAzWkFtUDJndTNveHVJY0JR?=
 =?utf-8?B?Z0Q0UXNaY2xxUFpJS3Znd3k0SHhzakNRQTVkanhybkFNQlEzdGEvUnkvTXJJ?=
 =?utf-8?B?OWFTekkyWnZtWnkrVUlLV2dEMjhkanFwVS9BNks5RnVGMGthd1hpZ2txL24x?=
 =?utf-8?B?VFFiMnF6Ykw4WTdjUWpCMXovRlZBNUU2NExvK200TVE3Z3lQZVY0TUpJeFM2?=
 =?utf-8?B?SXIyUmRZYmxJNXZpc2J0Q21VMmZJTGd4UFhvK1JKbjhvNmd1RERsZFdQbUdX?=
 =?utf-8?B?REJ6cDZ1Q1ZJQWpqRUxha0JmZk8vWjc1elN2emxVV0hERURBMUNvbzdxbXdn?=
 =?utf-8?B?anA2dE1ScVdWQlQ0SHlxc1R1MjF0Q01TWEY1RkdjcjJKcVJzbnR2L2VKbG5w?=
 =?utf-8?B?cHdkeHJ1M3dPQ0NVRHRLOElzaUhwaDBmb01kMXc5NUZqQU02RDRQZ3RyNU1F?=
 =?utf-8?B?aVhmdmFIMzlsOVd0UXB2Q1ZjTFF3aGlXbndqM2xzOVVud0FmbkJQQnkyUUlv?=
 =?utf-8?B?a1pnNEg0OVQvRHJHQlQwakhDeGhHcHczelBDZlBKRWs4Sk4xbUJMWngrOFd6?=
 =?utf-8?B?WDRmbU1vNEZsYXdGanF4K3MzYWM5bmJ3bnV6Y0VXZFEwUVcrem9MdFhoN2pL?=
 =?utf-8?B?bU9CNWRvSEpEMmozdnhEeWJNcE1CZlNKVTJkYnlzWm5SYm5WaTlkQm9aVEVJ?=
 =?utf-8?B?aUZBYjVEeUMvMTAxbFpCNDZEeHZqeFJHWnRWeVZ3VW05SnNiOW5wSXZ4cDFD?=
 =?utf-8?B?ZGt1RmxwSUllWFQ4SHJoVkNPSGRCN0phTS8zcEJZNnBHNElCcXR6dE03M1Vo?=
 =?utf-8?B?dS8yVTBENGJRSndZZVFSRzFIOWxHd1FLMWNIZ1c4dGhtaFAwYnRSN2JMQnZR?=
 =?utf-8?B?RDhpZXRuY3FaTnArNFZnQzBpUGVQMWwrNlhzSllsTGVnSmgxOWR4R2E3akl2?=
 =?utf-8?B?N1YrZHlqdWE4TUJDRHFZRWk4bW85dStUMmdhellCOWMzRWNMRWFYem80UC85?=
 =?utf-8?B?WnRTUWJ5eTdwM2ZYUXZzakFGRVNrdlZSLzRJVW1UYzBQeTFHcjc5MEVuOVZ1?=
 =?utf-8?B?N2d5WVd2YTZibm1mUXAreGxoV2RLTEp4SStMQjBNQXFvQjVSa2pPRE9xSFpV?=
 =?utf-8?B?cWc4cGo0eFEyZFlYM2Q2MmlUL3FUYjJhTm4yeXc1eUsrbGVWM2kwOHY3NFd6?=
 =?utf-8?B?NUFUODN3MWdUQVVzSmFJWUJqUnZ4bzFBa1Y5Z2N5VUxlOWRwQmVIT1cyMzdO?=
 =?utf-8?B?SjBBdjBpd3NSTXFwUFJPTHF2STIxZXVKWnh0dWJzOUxDRGpsalNGZ1Y0b0sw?=
 =?utf-8?B?OTQ5MjJLQzQvRFpDZ0p6dU9RMmJQUWtFZTdaSWlmTXBFcnlGSG5idC9raGJO?=
 =?utf-8?B?SGZLWUduODFCTUkraGUrWjFIbTdteEFlZlpuMVBvNHVRSzBJaW85NldzN2Mx?=
 =?utf-8?B?YTV2c1crR3h5eUx4WEJnZ003WlRkR0xmZWo2QkJmSDlXZFFvMk9zVGROR1N6?=
 =?utf-8?B?ZSs0eGF3TWpCZHZqY3JHbHB4YmtzeWFtQXIxOUs1SnFCaGFWWmtmKzF3dFk2?=
 =?utf-8?B?YU5CZXJ4UHRsbkc5N1FxK2tzbE81bE5hZG1pNUNNN0pueDFWTUhjdzlpVFR4?=
 =?utf-8?B?c3Brdi9SeUc1UXMvV1VTZUFDMjJ2VURMTEtWNzZ3YVFMSC90N1hxS3Jwb1Q5?=
 =?utf-8?B?cWhEZUVpeDdDTDJGSmhRbFc1bzd6UWFkNDJVUDVHZnMxTklqRmhuaDIrQ1hk?=
 =?utf-8?B?Q0g5S0ZvbUNsdWR0Tnh5d0s0TW9Fak5NVlV6N1doa0JReVZFZ1F5MGc3Mmcr?=
 =?utf-8?B?cXRra1R3UCtRa3dzY2FVU1hBN0VMUDdzVVNXVjI2L3NWZWI1bGNHZz09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa6d1ce8-3ccf-43d1-01ba-08df5a47231c
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:02:48.8927
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nP1yNL9Q7XkuylTsZPJhE2GL+cdiubdv7p8NGi3hDfgwNpkmojZu9VkkJWcM+dxQ6PENgMQeaZ5UquOB7xnngg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR03MB10791
X-purgate-ID: tlsNG-c1860d/1797296571-D6B4187B-4D919886/0/0
X-purgate-type: clean
X-purgate-size: 13106
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 12/14/26 04:45, Mykola Kvach wrote:
> [You don't often get email from xakep.amatop@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Hi Milan,
> 
> Thank you for the patch.
> 
> On Tue, Nov 3, 2026 at 7:30 PM Milan Djokic <milan_djokic@epam.com> wrote:
>>
>> From: Jean-Philippe Brucker <jean-philippe@linaro.org>
>>
>> Backport Linux commits cdf315f907d4 and b00d24997a11, adapted to the Xen
>> SMMUv3 implementation.
>>
>> When handling faults from the event or PRI queue, we need to find the
>> struct device associated with a SID. Add an rb_tree to keep track of
>> SIDs.
>>
>> Also handle duplicate SIDs, as bridged PCI devices may have multiple
>> streams with the same SID.
>>
>> The backport is adapted to Xen's SMMUv3 driver structure and types.
>> Fixes are also included in the master insertion rollback
>> and teardown paths to correctly handle partially
>> inserted stream entries and avoid leaving stale rb_tree nodes.
>>
>> Linux commits:
>>
>>    cdf315f907d4 ("iommu/arm-smmu-v3: Maintain a SID->device structure")
>>    b00d24997a11 ("iommu/arm-smmu-v3: Fix iommu_device_probe bug due to duplicated stream ids")
>>
>> Link: https://lore.kernel.org/r/20210401154718.307519-8-jean-philippe@linaro.org
>> Link: https://lore.kernel.org/r/20250415185620.504299-1-nicolinc@nvidia.com
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git cdf315f907d4
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git b00d24997a11
>>
>> Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
>> Signed-off-by: Joerg Roedel <jroedel@suse.de>
>> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
>> Signed-off-by: Will Deacon <will@kernel.org>
>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>> ---
>>   xen/drivers/passthrough/arm/smmu-v3.c | 177 ++++++++++++++++++++++----
>>   xen/drivers/passthrough/arm/smmu-v3.h |  13 +-
>>   2 files changed, 163 insertions(+), 27 deletions(-)
>>
>> diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
>> index 232df2421c..d49085b38f 100644
>> --- a/xen/drivers/passthrough/arm/smmu-v3.c
>> +++ b/xen/drivers/passthrough/arm/smmu-v3.c
>> @@ -809,6 +809,27 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_device *smmu, u32 sid)
>>          return 0;
>>   }
>>
>> +__maybe_unused
>> +static struct arm_smmu_master *
>> +arm_smmu_find_master(struct arm_smmu_device *smmu, u32 sid)
>> +{
>> +       struct rb_node *node;
>> +       struct arm_smmu_stream *stream;
>> +
>> +       node = smmu->streams.rb_node;
>> +       while (node) {
>> +               stream = rb_entry(node, struct arm_smmu_stream, node);
>> +               if (stream->id < sid)
>> +                       node = node->rb_right;
>> +               else if (stream->id > sid)
>> +                       node = node->rb_left;
>> +               else
>> +                       return stream->master;
>> +       }
>> +
>> +       return NULL;
>> +}
>> +
>>   /* IRQ and event handlers */
>>   static void arm_smmu_evtq_tasklet(void *dev)
>>   {
>> @@ -1042,8 +1063,8 @@ static int arm_smmu_atc_inv_master(struct arm_smmu_master *master,
>>          if (!master->ats_enabled)
>>                  return 0;
>>
>> -       for (i = 0; i < master->num_sids; i++) {
>> -               cmd->atc.sid = master->sids[i];
>> +       for (i = 0; i < master->num_streams; i++) {
>> +               cmd->atc.sid = master->streams[i].id;
>>                  arm_smmu_cmdq_issue_cmd(master->smmu, cmd);
>>          }
>>
>> @@ -1271,13 +1292,13 @@ static void arm_smmu_install_ste_for_dev(struct arm_smmu_master *master)
>>          int i, j;
>>          struct arm_smmu_device *smmu = master->smmu;
>>
>> -       for (i = 0; i < master->num_sids; ++i) {
>> -               u32 sid = master->sids[i];
>> +       for (i = 0; i < master->num_streams; ++i) {
>> +               u32 sid = master->streams[i].id;
>>                  __le64 *step = arm_smmu_get_step_for_sid(smmu, sid);
>>
>>                  /* Bridged PCI devices may end up with duplicated IDs */
>>                  for (j = 0; j < i; j++)
>> -                       if (master->sids[j] == sid)
>> +                       if (master->streams[j].id == sid)
>>                                  break;
>>                  if (j < i)
>>                          continue;
>> @@ -1486,6 +1507,123 @@ static bool arm_smmu_sid_in_range(struct arm_smmu_device *smmu, u32 sid)
>>
>>          return sid < limit;
>>   }
>> +
>> +static int arm_smmu_insert_master(struct arm_smmu_device *smmu,
>> +                                 struct arm_smmu_master *master)
>> +{
>> +       int i;
>> +       int ret = 0;
>> +       struct arm_smmu_stream *new_stream, *cur_stream;
>> +       struct rb_node **new_node, *parent_node = NULL;
>> +       struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(master->dev);
>> +       bool *insert;
>> +
>> +       master->streams = _xzalloc_array(sizeof(*master->streams), sizeof(void *),
>> +                                       fwspec->num_ids);
>> +       if (!master->streams)
>> +               return -ENOMEM;
>> +
>> +       insert = _xzalloc_array(sizeof(bool), sizeof(bool *),
>> +                                       fwspec->num_ids);
>> +       if (!insert) {
>> +               xfree(master->streams);
>> +               master->streams = NULL;
>> +               return -ENOMEM;
>> +       }
>> +
>> +       master->num_streams = fwspec->num_ids;
>> +
>> +       mutex_lock(&smmu->streams_mutex);
>> +       for (i = 0; i < fwspec->num_ids; i++) {
>> +               u32 sid = fwspec->ids[i];
>> +               insert[i] = false;
>> +
>> +               new_stream = &master->streams[i];
>> +               new_stream->id = sid;
>> +               new_stream->master = master;
>> +               RB_CLEAR_NODE(&new_stream->node);
>> +
>> +               /*
>> +                * Check the SIDs are in range of the SMMU and our stream table
>> +                */
>> +               if (!arm_smmu_sid_in_range(smmu, sid)) {
>> +                       ret = -ERANGE;
>> +                       break;
>> +               }
>> +
>> +               /* Ensure l2 strtab is initialised */
>> +               if (smmu->features & ARM_SMMU_FEAT_2_LVL_STRTAB) {
>> +                       ret = arm_smmu_init_l2_strtab(smmu, sid);
>> +                       if (ret)
>> +                               break;
>> +               }
>> +
>> +               /* Insert into SID tree */
>> +               insert[i] = true;
>> +               new_node = &(smmu->streams.rb_node);
>> +               while (*new_node) {
>> +                       cur_stream = rb_entry(*new_node, struct arm_smmu_stream,
>> +                                             node);
>> +                       parent_node = *new_node;
>> +                       if (cur_stream->id > new_stream->id) {
>> +                               new_node = &((*new_node)->rb_left);
>> +                       } else if (cur_stream->id < new_stream->id) {
>> +                               new_node = &((*new_node)->rb_right);
>> +                       } else if (cur_stream->master == master) {
>> +                               /* Bridged PCI devices may end up with duplicated IDs */
>> +                               insert[i] = false;
>> +                               break;
>> +                       }
>> +                       else {
>> +                               dev_warn(master->dev,
>> +                                        "stream %u already in tree\n",
>> +                                        cur_stream->id);
>> +                               ret = -EINVAL;
>> +                               insert[i] = false;
>> +                               break;
>> +                       }
>> +               }
>> +               if (ret)
>> +                       break;
>> +
>> +               if(insert[i]) {
>> +                       rb_link_node(&new_stream->node, parent_node, new_node);
>> +                       rb_insert_color(&new_stream->node, &smmu->streams);
>> +               }
>> +       }
>> +
>> +       if (ret) {
>> +               for (i--; i >= 0; i--)
>> +                       if (insert[i])
>> +                               rb_erase(&master->streams[i].node, &smmu->streams);
>> +               xfree(master->streams);
>> +               master->streams = NULL;
>> +       }
>> +       mutex_unlock(&smmu->streams_mutex);
>> +
>> +       xfree(insert);
>> +
>> +       return ret;
>> +}
>> +
>> +static void arm_smmu_remove_master(struct arm_smmu_master *master)
>> +{
>> +       int i;
>> +       struct arm_smmu_device *smmu = master->smmu;
>> +       struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(master->dev);
>> +
>> +       if (!smmu || !master->streams)
>> +               return;
>> +
>> +       mutex_lock(&smmu->streams_mutex);
>> +       for (i = 0; i < fwspec->num_ids; i++)
>> +               if(!RB_EMPTY_NODE(&master->streams[i].node))
>> +                       rb_erase(&master->streams[i].node, &smmu->streams);
>> +       mutex_unlock(&smmu->streams_mutex);
>> +
>> +       xfree(master->streams);
>> +}
>> +
>>   /* Forward declaration */
>>   static struct arm_smmu_device *arm_smmu_get_by_dev(const struct device *dev);
>>   static int arm_smmu_assign_dev(struct domain *d, u8 devfn, struct device *dev,
>> @@ -1552,7 +1690,7 @@ static int arm_smmu_remove_device(uint8_t devfn, struct device *dev)
>>
>>   static int arm_smmu_add_device(u8 devfn, struct device *dev)
>>   {
>> -       int i, ret;
>> +       int ret;
>>          struct arm_smmu_device *smmu;
>>          struct arm_smmu_master *master;
>>          struct iommu_fwspec *fwspec;
>> @@ -1561,7 +1699,6 @@ static int arm_smmu_add_device(u8 devfn, struct device *dev)
>>          if ( dev_is_pci(dev) )
>>          {
>>                  struct pci_dev *pdev = dev_to_pci(dev);
>> -               int ret;
>>
>>                  /* Ignore calls for phantom functions */
>>                  if ( devfn != pdev->devfn )
>> @@ -1589,26 +1726,11 @@ static int arm_smmu_add_device(u8 devfn, struct device *dev)
>>
>>          master->dev = dev;
>>          master->smmu = smmu;
>> -       master->sids = fwspec->ids;
>> -       master->num_sids = fwspec->num_ids;
>>          dev_iommu_priv_set(dev, master);
>>
>> -       /* Check the SIDs are in range of the SMMU and our stream table */
>> -       for (i = 0; i < master->num_sids; i++) {
>> -               u32 sid = master->sids[i];
>> -
>> -               if (!arm_smmu_sid_in_range(smmu, sid)) {
>> -                       ret = -ERANGE;
>> -                       goto err_free_master;
>> -               }
>> -
>> -               /* Ensure l2 strtab is initialised */
>> -               if (smmu->features & ARM_SMMU_FEAT_2_LVL_STRTAB) {
>> -                       ret = arm_smmu_init_l2_strtab(smmu, sid);
>> -                       if (ret)
>> -                               goto err_free_master;
>> -               }
>> -       }
>> +       ret = arm_smmu_insert_master(smmu, master);
>> +       if (ret)
>> +               goto err_free_master;
>>
>>          /*
>>           * Note that PASID must be enabled before, and disabled after ATS:
>> @@ -1655,6 +1777,8 @@ static int arm_smmu_add_device(u8 devfn, struct device *dev)
>>          return 0;
>>
>>   err_free_master:
>> +       arm_smmu_disable_pasid(master);
>> +       arm_smmu_remove_master(master);
>>          xfree(master);
>>          dev_iommu_priv_set(dev, NULL);
>>          return ret;
>> @@ -1853,6 +1977,9 @@ static int __init arm_smmu_init_structures(struct arm_smmu_device *smmu)
>>   {
>>          int ret;
>>
>> +       mutex_init(&smmu->streams_mutex);
>> +       smmu->streams = RB_ROOT;
>> +
>>          ret = arm_smmu_init_queues(smmu);
>>          if (ret)
>>                  return ret;
>> diff --git a/xen/drivers/passthrough/arm/smmu-v3.h b/xen/drivers/passthrough/arm/smmu-v3.h
>> index ab07366294..ab1f29f6c7 100644
>> --- a/xen/drivers/passthrough/arm/smmu-v3.h
>> +++ b/xen/drivers/passthrough/arm/smmu-v3.h
>> @@ -639,6 +639,15 @@ struct arm_smmu_device {
>>          struct tasklet          evtq_irq_tasklet;
>>          struct tasklet          priq_irq_tasklet;
>>          struct tasklet          combined_irq_tasklet;
>> +
>> +       struct rb_root          streams;
> 
> Could you please include <xen/rbtree.h> in this header?
> 
> Without it, patch 07 fails to build with CONFIG_NEW_VGIC=y
> when vsmmu-v3.c includes smmu-v3.h.
> 

Thanks for catching this. I'll update the patch.

> With this change and Stefano's fix applied,
> 
> Acked-by: Mykola Kvach <mykola_kvach@epam.com>
> 
> Best regards,
> Mykola

BR,
Milan


