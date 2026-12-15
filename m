Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBD0606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Gl6hj+J/
Received: from list by lists.xenproject.org with outflank-mailman.1531124.1713680 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdH51-0003xp-Q8; Tue, 15 Dec 2026 01:11:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531124.1713680; Tue, 15 Dec 2026 01:11:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdH51-0003xi-Md; Tue, 15 Dec 2026 01:11:47 +0000
Received: by outflank-mailman (input) for mailman id 1531124;
 Tue, 15 Dec 2026 01:11:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xdH4z-0003xY-VI
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:11:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdH4z-004LTY-CN
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:11:45 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2093a1-bab6-0a2a0a5309dd-0a2a4509d1ba-24
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:11:45 +0100
Received: from [52.101.69.139]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2093d1-be1a-0a2a45090019-3465458bc129-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:11:45 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by MI9PR03MB215464.eurprd03.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 01:11:43 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 01:11:43 +0000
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
 b=OMuEAWBKZDLKhqTbcFSfOu9RTmd1/20zcSKs4SmIesS3oyX9DBlxTq9KgeBDBjebNpuDj0nk/xaL+Ub2j6iYVjbBK3DVJY+hVSki0y2DDN8V6gLL/QhDu25+hdcqolmk8HTsmvSxzRKS/ZUreNWi56QCc2NgkHReY10u3yLMkurSsABXLJKHwwDL5eNc0zZjbcJmyZ/C7D9zcyM093/hXyuDrIP+4+iOomInYLM8D74hgQdXCCv9cCmlfrMae+1Zerw/mHVtaGnmw4Fu3i4ECCML1769o4u+/Eoax5meYt5MUAC7FAH+dOFHNTlOjrgRYJOsdDogT1dHBHvuzj6k0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fiMJxRi0XNUR2eSAvSUoTfpMtQJZIDupvcPRS6Zwcdg=;
 b=Vo4KGLx08iKkJybYp09fng+K+WIC4OFZhc2jQ1x/7cYfQE71kazPktOBW0Fj25kA6GsLa6+V2wxFJlihKLQQ5tLJh+iTuozafXuVlUDOPt8ru2SKOLho7iMg8VxDqkXIUy85xDaTsM/gytIJ0LejkePj8+xahO69x4boQ+XmH18lCoIoUzflkgMn4fwGgzUBLlm7TQnIbJaoQ4VvSkWkQBfNLDGHTYnYVoSzGgRKKQsP92wpJOikjqYiZjeFVkckq/K4kBQKntHsdE/R+QaE9qiE1SS70SC0HjDnNlWpGUoN8JGR5Hjm+Lkp2huvzd30rXuwcEnvJEtXXINBVmV9zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fiMJxRi0XNUR2eSAvSUoTfpMtQJZIDupvcPRS6Zwcdg=;
 b=Gl6hj+J/xOczG4bsgtN6PObAUN0YGXi2LPJ2CmLD2R+lvye1VdGb8C6AbWwQvIJjDV7jlFLExUycm/RCsQu5gmJQIsQFZP986Rmm2Kv5DPJtIoPBuIffjR/DRKp+6WY0EYxInBDW4DlmcAooOBKmvfKJ0QkANHTrJuvZH2CEoWfIgqkmyGYHnofPZikOhS4IV+ybqkQjdO5b5D7aa4JZj0KoSj6ouo+jlaM2VRkHVM6HggIp5XybjLkJRtK/a2Qs1eS2v8CNmkWggNVSLVG36oKaMQ486b1TxksSUUuDFnMHLRCASnlHHTuVAwcRU+NqsA5TMeBDqk0gRLeevmKrAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <fe777365-3bc0-4cd2-8b75-39b8dabad03d@epam.com>
Date: Tue, 15 Dec 2026 02:11:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 04/22] xen/arm: vIOMMU: add generic vIOMMU framework
To: Mykola Kvach <xakep.amatop@gmail.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Rahul Singh <rahul.singh@arm.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Jan Beulich <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <28ea15da6f8b3d85e6d068b9ecd96bcd76d556f1.1793726692.git.milan_djokic@epam.com>
 <CAGeoDV_7JWz1RQ9eEsW7+X1iSLfxPB=TjFO3qg_caH_GrfXQNg@mail.gmail.com>
 <CAGeoDV9_46uHVLDKxZVa0N-T+bYUJ4QdCmBZ3aOx5hTJ2gZLkg@mail.gmail.com>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <CAGeoDV9_46uHVLDKxZVa0N-T+bYUJ4QdCmBZ3aOx5hTJ2gZLkg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0153.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34c::18) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|MI9PR03MB215464:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2921c6df-c782-4e95-98ca-470f2922a425
request-id: fa3bff67-2e3c-49ef-be1a-08df5a486175
X-MS-Office365-Filtering-Correlation-Id: fa3bff67-2e3c-49ef-be1a-08df5a486175
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261026121527099003|261021121427099003|261102123227099003|261022075727099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 EZbeltfDDETpdbHXmMM0keQ/U5QS0fAmpSo3sNkff1XxvGNdzSVUcuuf9MPZHl3kZA+eYt5WOzihnVEBSmPs807RlaiT5nSpeIfzIkt16cSQ+pORdKV88HvD+Q0r4fRGooo70krahvJE1P/joiRcK8r3PnUavE25dZeEa2HWbv4oaA6NoihOmLEF6Ec7gR1tn3UWlkdStCbsLyHqLEwsmVspCxk97HuVpBVBZmdiWAAwUkI8eRH6II7l0VxK802WKzvlbL2EyAwXMhYQKyDdZovKnTsfT7BHWypn3qc+4Scs3qMOJ8F2S0i0oFjYvr/sLZdnqcyLTwn1ga4pLi5GeCbBIz2vIj3Ur462A91eWjGLpeXtg56fs1DkPXM/xAJy/9ftGsXEQ1bN3LfwaaaQJ8ulvAePEB1+8hx7NCE+zxNI1dhW07v11XRO1Z7yF9I0n9oNtoFmCxbE7GoaJIU0HxjwJGSAu0yN4mvxwvfWfVhYq9viiq2qVLMuqRkny3OAwJikIyyXTfuGnFr70F8yLfeCW2mPg2Yc+fxGjTcu4LyRZ/fGheueu0PmT9BdJkNqM01U4s++DS435vEobgCVi1GdzPiFLUg4WZSgUbG/mQWe5itleVDzLd/DeTE4GCkRtdCv6oLOonoADR5EW0eNI7IQLPfhEV6b+6yvNittXrc=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261026121527099003)(261021121427099003)(261102123227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?Uk10RGY1R3R2ZUNpN1ZCR292b0pJdzhNNmtmOWlyMlFIMFRnbGc3a0l0WHV2?=
 =?utf-8?B?TVRnTmdyODhxNExmdDM5U1hEOEFlUDBYRll4U2FkK1hTZGJ3Vllid3Y5bGVw?=
 =?utf-8?B?RmdjQ3FqdDlzcFc2dnBhTE5vQUFCMUV1UUdGSE5oQlZCTVE0VUZ5aGRIN2ho?=
 =?utf-8?B?SWlqK1VzS2t3QUovSU9MWTJLNXdSZ1VMRXluOS9RN2d3bHFPVXhVbit4RkEz?=
 =?utf-8?B?bjcxSGJqalpwTmdNRGEvS2x1bmlocE1Hd3RYdkxCRlhtdnlZZisvVnJCQ3hT?=
 =?utf-8?B?ZkozYlpVT3NwLzFBQkhVemtjY0dpYlE3VDZORnRFRW00SHkreFFOVFBCaWg3?=
 =?utf-8?B?K21HUUFJdHg4WEl1MkFKNXNLNWlXOFFLc1Q2a3BiR1pvb2lSNVNPWlNFSlJO?=
 =?utf-8?B?d08zbEptMmRVbCs1YzhOVHBMUXg5OWpzaHpkT0tnd09YdjcrQmlCUUlKVnJY?=
 =?utf-8?B?cURBb2YwM1h0Qy84MGU5cTNOZ2JTWk9iQ3JzbDhHWExFRjUzQzIrQWE0eU5w?=
 =?utf-8?B?amRkbGtKbG16Ynd6eTFxeGN2V01TUTF4UEtXRVZIaG9TWkllbkY5Q0hwaW9m?=
 =?utf-8?B?T1pZbEpZZko2R3FXbCtkWXhaVVF6MHFlZDhJUllwMXlsTjQvWXdTeXpRT1NB?=
 =?utf-8?B?eloyUkV4Y0NMSVVoZk9Uc01iMnE3OHp4REtYVnpjc0hnUmZ0VCs0Q2E0b0w3?=
 =?utf-8?B?M3hZc0ZmRDBSd2gxVjdsVlFybzhFYm9JSVh2Nkl6Wk5pdjFnR2tsTmpRZUkw?=
 =?utf-8?B?bkhrL0NFWGNGa0oxQkc5Q2Rzc2ZWOHhiQUNPMmlCd1lLQjZ4OTZMOS9nbmF3?=
 =?utf-8?B?TUJ2MVl1K2RnTk83VjRPRE0wYjFKMGF2THZkdUh3WGNFWWpSdlhXNVRqdzFH?=
 =?utf-8?B?VW5YV08vVFlZK3FtVmNXQm1ydzcwRm81MkZEWHBOWUNWaVN6MzdLRWYydkg4?=
 =?utf-8?B?ei8ycW5vdFZFdjFRSXZZd3VzNFlOaExLbmJhU3o4UDVMczA1MFRId0w1RDlU?=
 =?utf-8?B?cko3ZSs3YWpEOVc4cFVqUzJRVFdwNWU4bXRmbHZOb2FkMzRualBwSldocHAw?=
 =?utf-8?B?Q2tPQUlCeENVMXhac2k3Y3dNR3VxV2tQcHlLNldwQm15WEkwV2xONGVydzQw?=
 =?utf-8?B?aEowT1I1TElFV0NSNytDVmQ0c2NDSW1MTnhpc0hCUnhMUTc0c0hMemtQNDQx?=
 =?utf-8?B?Z0VxZ2N0TVFINzB2cFlVaFNWYTFMVDd4RkM5Um9SZ0RFWnRhSTBNYW9laWlE?=
 =?utf-8?B?Nnk4bzlFYzNuZzdFMXV2Z0JBQzVPdkRGVWVlcUZiSjBIMWtQTEE0cjhiSVpX?=
 =?utf-8?B?VjRYYlRQa3dtUXpHaU9ZV2RUWW91TEdEZ2owamJ4cEVCS3o5blQxRnFZNjZF?=
 =?utf-8?B?eGxWNU8ybHdQd1cxbVF0WWZrcHBZdStpUmdXSzBHakk3T1RYNGV4SGtDYVpD?=
 =?utf-8?B?ZktDdXQrZ2lFNGxJUGkxQ3BDMnZQUTZuUWdTRW1Melh6NHB3Qk5zL1MrN2t4?=
 =?utf-8?B?QzRNTHlieENuU21oVndVcEhPSWk2UGxDdzByazFLUmJHNk41ZGFsK3dkVmtN?=
 =?utf-8?B?YVl2elNNZUw3cElrRUFiZ2x3R3pva2Zmb0V5K1JEUnRnY2Nyc3ZBOG85Zm1q?=
 =?utf-8?B?cTdGTUdHYzRWODlGZEQ1MElRaC8zTnIya2VGSXFQSjRtNkExcEdhR3lVUENW?=
 =?utf-8?B?K3AwcHpiOHBCMG03VFpFL3F6MEJqV2tMZEViN2d5OFViV1N6WUJnOVN4OTli?=
 =?utf-8?B?bEpPRFMxWHhKVVZNMkl0WDhOTjNpTXFMTmJPdm5URDhxeE9mRW05dXNHTFYx?=
 =?utf-8?B?WHZyMnQvT01jMGlPY1hENklGTko1VlpvWGNhaXNPMEJYUWdhSjRlaTd2T2JG?=
 =?utf-8?B?TEJId3hNWnVzWmoxMlNIUEhTREw0eUViZEk5Z3JuKzZudXh4a1RrN3RUcmpv?=
 =?utf-8?B?SlBab0tON1ZpVlhLcyt3ajJsbDVwa2ZTQVU0NDI4SkFoU2Y3bEYvRkVvbm5o?=
 =?utf-8?B?VnNOYVVMUXVvK0VTc3RveWN4MWRMUkpUM2FjYU4rQTVsbHh0cUE0Mmp3VGZV?=
 =?utf-8?B?cGpaV2lESEc0cFE3blFkL2FKVm1NMWZ0bXFWek1saDUvTTFkQ3J4QndzUUVV?=
 =?utf-8?B?VEVQeGpqQytNcnRXMXZMMTdOQStKVG1PVzlYcmJuSEJYcnVBbEtaYUIrbndt?=
 =?utf-8?B?bTYxOW91WDM0QmdBVnVtK2JWaEtkbjVGNU5PbzRLZVhJbGRLYjBUb3V1c3Z4?=
 =?utf-8?B?dWFvOURRb0lBKzRNZW9SUk5KMldYSUtxZmdKRzVhbXJTNVM5Yng0MlFZNDdF?=
 =?utf-8?B?TStjVlkrekNwb1E2WGRsd0dNRThIQ2xnZ284bmlmSlNBay9zOXhidz09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa3bff67-2e3c-49ef-be1a-08df5a486175
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:11:43.0079
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4w8OJbvR6wWAvN35vuebEJ/jZ2NAA/oYsR4j00OzfIGI0U/1nhJUJ4gFRF6wADNAWv1kL1vhwQyw/CHGgQJCiw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR03MB215464
X-purgate-ID: tlsNG-bad1c0/1797297105-3AEDE034-70275F6B/0/0
X-purgate-type: clean
X-purgate-size: 9118
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 12/14/26 05:30, Mykola Kvach wrote:
> On Mon, Dec 14, 2026 at 6:16 AM Mykola Kvach <xakep.amatop@gmail.com> wrote:
>>
>> On Tue, Nov 3, 2026 at 8:11 PM Milan Djokic <milan_djokic@epam.com> wrote:
>>>
>>> From: Rahul Singh <rahul.singh@arm.com>
>>>
>>> This patch adds basic framework for vIOMMU.
>>>
>>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>>> ---
>>>   xen/arch/arm/dom0less-build.c        |  5 ++
>>>   xen/arch/arm/domain.c                | 31 +++++++++++-
>>>   xen/arch/arm/domain_build.c          |  2 +
>>>   xen/arch/arm/include/asm/viommu.h    | 70 ++++++++++++++++++++++++++++
>>>   xen/drivers/passthrough/Kconfig      |  5 ++
>>>   xen/drivers/passthrough/arm/Makefile |  1 +
>>>   xen/drivers/passthrough/arm/viommu.c | 49 +++++++++++++++++++
>>>   xen/include/public/arch-arm.h        |  6 ++-
>>>   8 files changed, 167 insertions(+), 2 deletions(-)
>>>   create mode 100644 xen/arch/arm/include/asm/viommu.h
>>>   create mode 100644 xen/drivers/passthrough/arm/viommu.c
>>>
>>> diff --git a/xen/arch/arm/dom0less-build.c b/xen/arch/arm/dom0less-build.c
>>> index 7bbb2eafb6..b55218d920 100644
>>> --- a/xen/arch/arm/dom0less-build.c
>>> +++ b/xen/arch/arm/dom0less-build.c
>>> @@ -24,6 +24,7 @@
>>>   #include <asm/domain_build.h>
>>>   #include <asm/firmware/sci.h>
>>>   #include <asm/gic.h>
>>> +#include <asm/viommu.h>
>>>   #include <asm/grant_table.h>
>>>   #include <asm/setup.h>
>>>
>>> @@ -370,6 +371,10 @@ int __init arch_parse_dom0less_node(struct dt_device_node *node,
>>>       uint32_t val;
>>>
>>>       d_cfg->arch.gic_version = gic_domctl_hw_version();
>>> +    /* Set detected vIOMMU domain type only if IOMMU is enabled for the domain */
>>> +    d_cfg->arch.viommu_type = d_cfg->flags & XEN_DOMCTL_CDF_iommu ?
>>> +                              viommu_get_type() :
>>> +                              XEN_DOMCTL_CONFIG_VIOMMU_NONE;
>>>       d_cfg->flags |= XEN_DOMCTL_CDF_hvm | XEN_DOMCTL_CDF_hap;
>>>
>>>       if ( domu_dt_sci_parse(node, d_cfg) )
>>> diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
>>> index 34b5a85f9f..950163a927 100644
>>> --- a/xen/arch/arm/domain.c
>>> +++ b/xen/arch/arm/domain.c
>>> @@ -33,6 +33,7 @@
>>>   #include <asm/vgic.h>
>>>   #include <asm/vpci.h>
>>>   #include <asm/vpsci.h>
>>> +#include <asm/viommu.h>
>>>   #include <asm/vtimer.h>
>>>
>>>   #include "vuart.h"
>>> @@ -659,6 +660,21 @@ int arch_sanitise_domain_config(const struct xen_domctl_createdomain *config)
>>>           return -EINVAL;
>>>       }
>>>
>>> +    if ( !(config->flags & XEN_DOMCTL_CDF_iommu) &&
>>> +         config->arch.viommu_type != XEN_DOMCTL_CONFIG_VIOMMU_NONE )
>>> +    {
>>> +        dprintk(XENLOG_INFO,
>>> +                "vIOMMU requested while iommu not enabled for domain\n");
>>> +        return -EINVAL;
>>> +    }
>>> +
>>> +    if ( config->arch.viommu_type != XEN_DOMCTL_CONFIG_VIOMMU_NONE )
>>> +    {
>>> +        dprintk(XENLOG_INFO,
>>> +                "vIOMMU type requested not supported by the platform or Xen\n");
>>> +        return -EINVAL;
>>> +    }
>>> +
>>>       return sci_domain_sanitise_config(config);
>>>   }
>>>
>>> @@ -758,6 +774,9 @@ int arch_domain_create(struct domain *d,
>>>       if ( (rc = sci_domain_init(d, config)) != 0 )
>>>           goto fail;
>>>
>>> +    if ( (rc = domain_viommu_init(d, config->arch.viommu_type)) != 0 )
>>> +        goto fail;
>>> +
>>>       return 0;
>>>
>>>   fail:
>>> @@ -818,7 +837,8 @@ static void resume_ctx_reset(struct resume_info *ctx)
>>>   void arch_domain_destroy(struct domain *d)
>>>   {
>>>       resume_ctx_reset(&d->arch.resume_ctx);
>>> -
>>> +    if ( viommu_relinquish_resources(d) )
>>> +        printk(XENLOG_ERR "%pd: Domain vIOMMU teardown failed\n", d);
>>>       tee_free_domain_ctx(d);
>>>       /* IOMMU page table is shared with P2M, always call
>>>        * iommu_domain_destroy() before p2m_final_teardown().
>>> @@ -1054,6 +1074,7 @@ static int relinquish_memory(struct domain *d, struct page_list_head *list)
>>>    */
>>>   enum {
>>>       PROG_pci = 1,
>>> +    PROG_viommu,
>>>       PROG_sci,
>>>       PROG_tee,
>>>       PROG_xen,
>>> @@ -1101,6 +1122,14 @@ int domain_relinquish_resources(struct domain *d)
>>>           if ( ret )
>>>               return ret;
>>>   #endif
>>> +    /*
>>> +     * PCI devices may rely on the vIOMMU, so its resources
>>> +     * should be relinquished only after the PCI devices are released.
>>> +     */
>>> +    PROGRESS(viommu):
>>> +        ret = viommu_relinquish_resources(d);
>>> +        if (ret )
>>> +            return ret;
>>>
>>>       PROGRESS(sci):
>>>           ret = sci_relinquish_resources(d);
>>> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
>>> index 1ee1f1f6a7..f749f9ae10 100644
>>> --- a/xen/arch/arm/domain_build.c
>>> +++ b/xen/arch/arm/domain_build.c
>>> @@ -37,6 +37,7 @@
>>>   #include <asm/arm64/sve.h>
>>>   #include <asm/cpufeature.h>
>>>   #include <asm/domain_build.h>
>>> +#include <asm/viommu.h>
>>>   #include <xen/event.h>
>>>
>>>   #include <xen/irq.h>
>>> @@ -1988,6 +1989,7 @@ void __init create_dom0(void)
>>>       dom0_cfg.arch.nr_spis = vgic_def_nr_spis();
>>>       dom0_cfg.arch.tee_type = tee_get_type();
>>>       dom0_cfg.max_vcpus = dom0_max_vcpus();
>>> +    dom0_cfg.arch.viommu_type = viommu_get_type();
>>>
>>>       if ( iommu_enabled )
>>>           dom0_cfg.flags |= XEN_DOMCTL_CDF_iommu;
>>> diff --git a/xen/arch/arm/include/asm/viommu.h b/xen/arch/arm/include/asm/viommu.h
>>> new file mode 100644
>>> index 0000000000..95f82d9cf5
>>> --- /dev/null
>>> +++ b/xen/arch/arm/include/asm/viommu.h
>>> @@ -0,0 +1,70 @@
>>> +/* SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-2-Clause) */
>>> +#ifndef __ARCH_ARM_VIOMMU_H__
>>> +#define __ARCH_ARM_VIOMMU_H__
>>> +
>>> +#include <xen/lib.h>
>>> +#include <xen/types.h>
>>> +#include <public/xen.h>
>>> +
>>> +struct viommu_ops {
>>> +    /*
>>> +     * Called during domain construction if toolstack requests to enable
>>> +     * vIOMMU support.
>>> +     */
>>> +    int (*domain_init)(struct domain *d);
>>> +
>>> +    /*
>>> +     * Called during domain destruction to free resources used by vIOMMU.
>>> +     */
>>> +    int (*relinquish_resources)(struct domain *d);
>>> +};
>>> +
>>> +struct viommu_desc {
>>> +    /* vIOMMU domains init/free operations described above. */
>>> +    const struct viommu_ops *ops;
>>> +
>>> +    /*
>>> +     * ID of vIOMMU. Corresponds to xen_arch_domainconfig.viommu_type.
>>> +     * Should be one of XEN_DOMCTL_CONFIG_VIOMMU_xxx
>>> +     */
>>> +    uint8_t viommu_type;
>>> +};
>>> +
>>> +#ifdef CONFIG_ARM_VIRTUAL_IOMMU
>>> +
>>> +int domain_viommu_init(struct domain *d, uint8_t viommu_type);
>>> +int viommu_relinquish_resources(struct domain *d);
>>> +uint8_t viommu_get_type(void);
>>> +
>>> +#else
>>> +
>>> +static inline uint8_t viommu_get_type(void)
>>> +{
>>> +    return XEN_DOMCTL_CONFIG_VIOMMU_NONE;
>>> +}
>>> +
>>> +static inline int domain_viommu_init(struct domain *d, uint8_t viommu_type)
>>> +{
>>> +    if ( likely(viommu_type == XEN_DOMCTL_CONFIG_VIOMMU_NONE) )
>>> +        return 0;
>>> +
>>> +    return -ENODEV;
>>> +}
>>> +
>>> +static inline int viommu_relinquish_resources(struct domain *d)
>>> +{
>>> +    return 0;
>>> +}
>>> +
>>> +#endif /* CONFIG_ARM_VIRTUAL_IOMMU */
>>> +
>>> +#endif /* __ARCH_ARM_VIOMMU_H__ */
>>> +
>>> +/*
>>> + * Local variables:
>>> + * mode: C
>>> + * c-file-style: "BSD"
>>> + * c-basic-offset: 4
>>> + * indent-tabs-mode: nil
>>> + * End:
>>> + */
>>> diff --git a/xen/drivers/passthrough/Kconfig b/xen/drivers/passthrough/Kconfig
>>> index b413c33a4c..a92cfbea98 100644
>>> --- a/xen/drivers/passthrough/Kconfig
>>> +++ b/xen/drivers/passthrough/Kconfig
>>> @@ -35,6 +35,11 @@ config IPMMU_VMSA
>>>            (H3 ES3.0, M3-W+, etc) or Gen4 SoCs which IPMMU hardware supports stage 2
>>>            translation table format and is able to use CPU's P2M table as is.
>>>
>>> +config ARM_VIRTUAL_IOMMU
>>> +       bool "Virtual IOMMU Support (UNSUPPORTED)" if UNSUPPORTED
>>
>> Shouldn't this depend on HAS_PASSTHROUGH?
>>
>> With CONFIG_MPU=y, HAS_PASSTHROUGH is not selected, so
>> drivers/passthrough/ is not built. However, ARM_VIRTUAL_IOMMU
>> can still be enabled, which leads to linker errors.
>>
>> Alternatively, would it make sense to add "if HAS_PASSTHROUGH"
>> before "if ARM" and close it at the end of the file?
> 
> One more question.
> 
> Should ARM_VIRTUAL_IOMMU also depend on ARM_64 for now?
> 
> Patches 05 and 13 fail to build on ARM32 with
> CONFIG_ARM_PA_BITS_32=y due to the use of PRIx64 for paddr_t.
> 

Yes, I think that's the right approach. The virtual IOMMU codebase 
depends on ARM64, so I'll make ARM_VIRTUAL_IOMMU depend on ARM_64.

Thanks for catching this.

> Best regards,
> Mykola


