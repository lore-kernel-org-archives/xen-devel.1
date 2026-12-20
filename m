Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4762E606A32F
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 15:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=DfBSQXY2
Received: from list by lists.xenproject.org with outflank-mailman.1543151.1718771 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfIcS-0004VC-C3; Sun, 20 Dec 2026 15:14:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543151.1718771; Sun, 20 Dec 2026 15:14:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfIcS-0004V5-8p; Sun, 20 Dec 2026 15:14:40 +0000
Received: by outflank-mailman (input) for mailman id 1543151;
 Sun, 20 Dec 2026 15:14:38 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xfIcQ-0004Uz-5m
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 15:14:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfIcP-00GSiF-J1
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 16:14:37 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b27f0d1-2eae-0a2a0a5409dd-0a2a4501e340-10
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 16:14:37 +0100
Received: from [52.101.69.85]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b27f0dd-5bcc-0a2a45010019-34654555ecbb-3
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 16:14:37 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by BESPR03MB519314.eurprd03.prod.outlook.com with HTTP via P2P;
 Sun, 20 Dec 2026 15:14:35 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 15:14:34 +0000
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
 b=cIe3eDO2WOJOJPJZwNrDQ/JKmupBRJYpjw27TLzTmO99kxrdm2hL7106qHNPqPSrmktQppaTAah1Kq83CK3Vg4R5bPnFwCisi++L3EZBU0b0QU5xqemLQQ8wFi1wzr29hv4K4DA58dBM17+r3pxI5OkgWaMc3rOVNKdOLnn606+tkAEU28dZwz0ralAFB8deTydcMqnqRs1d8h6GsGyVk1tP+CuBtycqXsyRYmpecmRS8qrWBIgCmqZzYDZ+1NSwZkqyKf0OWzozj/SjaXNxwMnyKA/lhHIEj3BdbJTY6AE12NqAOaePxLu7t/2nJONKA9Ipd+M4+u4CE4Y8dFPO/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7zkdw/vcij3GKwOcFgqahQ4FEuZfr28q5YVJzlqCJJE=;
 b=tlJ5kR3u4e+yhR2P+GVQVtrsf7cqg/R/sDB56e5BXQVqEASZua5D1b2oQGlPnh9JW+APBYbqZSlAjf0dzOj3pHxLlmtkqfR2005yHx/1aE4PCLQzGi+3d90NZoE8FaGXbs9lmJ3CUPm82EzIozRfkIWtVjfwkUHK05547p1P1fqGUIREAgOu1MS6hhA7KL0mxu2BLADxT+Y5O8rxgVAsh4de00QIpIT4DJ65mm/Hcz6n+k21mFQfVX0G1DIyNArB7Ht2gBJrHnbuETo1vc58ZQQtCFOHdIsOjSHcRIEwcpvrDlQdlpsN56WZpmtQJl0qkV6GGGNvV2ypEOt2Y/MF9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7zkdw/vcij3GKwOcFgqahQ4FEuZfr28q5YVJzlqCJJE=;
 b=DfBSQXY2G3bl4UGp55ez6a83yEgjb+kujWaOjQuJ5SW4nEAHAjUaRpvZu2pdtLcra2x5tyPj7bP4hv6UNn3Hff6LFOkZ4oK51s2GR6iXODSZFb7IC4k5LOkfTSNDjYU7TkUSnQXYAxITuCVBh/IxHxSJjjm+iGExohQ5hXa/YlSBtwKyu1KWzc3vJAcbxi3CgDHAv9Q29KHG9OqHbeaA+S8dQ3aFT6ErSrNX2nlJ0bZWjE8fuz/BPmYjvoxZBRGIA36WVsUqLkrc9HPB/Y0gRKc2aYDErkMreUMACO2FY92lZvj3BleThBCNRgLDLnWxfqdQ2Q7tKbKg9ZBsWojqIQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <c95dfc69-f0a7-4e9d-9ba7-0ed761473bb6@epam.com>
Date: Sun, 20 Dec 2026 16:14:33 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/22] xen/arm: vsmmuv3: Add support for cmdqueue
 handling
To: Julien Grall <julien@xen.org>, Stefano Stabellini
 <sstabellini@kernel.org>, Michal Orzel <michal.orzel@arm.com>,
 Mykola Kvach <mykola_kvach@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Rahul Singh <rahul.singh@arm.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com>
 <4c199306-a372-b083-c998-875f40805885@kernel.org>
 <f8a39e90-797d-4d9e-a486-b66fbe0feff1@xen.org>
 <ffc5e67f-0795-710b-e807-c4b2958411ca@kernel.org>
 <68e69f5b-f9b0-4867-8bc6-297c9ce7e254@xen.org>
 <87c59e6d-071e-47fa-86b7-4437b4a08eff@epam.com>
 <a0cb31be-4f07-4b9f-9732-b9341567972d@xen.org>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <a0cb31be-4f07-4b9f-9732-b9341567972d@xen.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0292.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::8) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|BESPR03MB519314:EE_
X-MS-PublicTrafficType: Email
client-request-id: 98255b79-dbf8-493e-afee-9a2d2340d1af
request-id: 3d148385-48b1-41eb-a005-08df5eabf495
X-MS-Office365-Filtering-Correlation-Id: 3d148385-48b1-41eb-a005-08df5eabf495
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|56012099006|5023799004|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
 4jlHfHIMWOpnD020Ttno6lXpebAs5jqXK/xo4li+LFCKxzdaESXSdgkQYmJMpGx4vSlmkXHp3VPXr17qaDAhn2i/u1vmYHicjFpvW7G2mxir1pnffxFQjW9iHN3emPbLhB6jtvoMAA34HQI5Rh46vHduU9v0AsV+ZTSJAB0Fg3T4f1UzoktHcdj3+C+vmAb9rRiEe9MAh9AINQqI7FPowTNAYCvXBMa0d6kqLYwE7wA6qq+tk6xUS6EO01xZhYr52PCrzuK4/LY6T81l0p1fhNTaupxy3tlkuDEAxGriqzsVSwoDO0UYdmAm4LDPi8mCQqmWsnsLNYSdrXfaPmfaFZ2J9iAv7Fx6CT/HzyQmAqakUWKdjlibKN3obAJO1cQnxLwqZLGdzi9ASGcKcKu19o44yVBus8adySFXl5rvQzUsbxyBNqI2UXbo03o5u+vodtFFs0wU3TtogZl/3dy7iFPgL5QrZjHJfEOMC0vLTYoc/zSeHhm0Xm6w+Ml82CfHCTrP5mSNVAROr9Rq/swOxrpAwRQP8PgEWimG+TtOeSV9M1cLQjT6++GuJcvQ5DlzguPlBFosYGjpKWO1OED/VSZACT1JG81QAUAPwHFXcIYvv9T/3AKdi+IrrsUqjCVBpjLU/FlL7csyZUwhcDTOIVaWcQ6DtWRqzh84uQ+FCPs=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?aW1GM3hUbWo0STZoMVZJSklpcUtOTmRVcHZPUmkxdTFsOG1heG1BSVB6NU5L?=
 =?utf-8?B?WjE1Qlp6Y2h4bU9aL3cyWVhEMmdWTk1hS3VFWXNiNlF0Vms5RnZCTE5OZ1Rl?=
 =?utf-8?B?dTN5TFBUeXVZZm4xWEN4ckFNSmJ6NjJJQndvdjdwTGVuVGtZd1JBZjdrMWNx?=
 =?utf-8?B?NUlUTEZSSGhHblJBdnVwNnJpTm9SeWRjbjJFcmV1MkRQWVpHVW1Fd1dSOVBS?=
 =?utf-8?B?UzlFOW9hUmt4NW94ZkZFSmNMNXlyeVRPYnN5RXp5UlV5eDBSemYyaUFONVZR?=
 =?utf-8?B?ZlhuTHNIRFIrUXFVOU9GaHNRWTB1Vm4yT3R3eHNpdExzVEtqRExEVWxFM0c4?=
 =?utf-8?B?Z0lMRjRWTG1RZlJTVktiUGxUc2FCd2llS2M3cGlFTTlFcW5pK2oraGkwNFVt?=
 =?utf-8?B?U0xiVTNGVDB1MkVsVFlrUHlCMkNBUHBTREdrQmoxcThDSFNrclkvWEFvZzNw?=
 =?utf-8?B?akdsaTArY2Q3M3RBWG5pMXdsbmpkb1ZvMC9qOWtkMUwwdjUvalRlQ1VDdzVk?=
 =?utf-8?B?RDR2cTVXUjVMRzJWUldIaDFIRG5vWTA2QmV0aEJObW90dkFTblMrYURrVFJC?=
 =?utf-8?B?WXlkTG80bmFoOWU5SllUNnFJMFMwUVlDM2ZTY3RWZnhIY1VHc21LUFZWclFV?=
 =?utf-8?B?YkVFbCt5TER3SUFQL1Y3RUM5YjNTbzFVMFhrNE9rQkhGdllUTDB5dUZTL2ZD?=
 =?utf-8?B?Q3orOFd1TlFrRzd1UHlUMUpDOVF2NU1NdENsMDJUUUE3bG5pc0VGYnY5cm02?=
 =?utf-8?B?OU9PUFZEY3ByS3RSb24wZ0RCUlNuTnZjWlhhYmx2bERoL1JlYUpKSWFxNWRC?=
 =?utf-8?B?MjFsWVBLc2pNalMvdXB6U1RKdWNNeE1hZWJsVy83ZXozWmtwTnBBc1Y1b1F2?=
 =?utf-8?B?cXRodndwK1QwSFgxdWVQRzQyRkdNa2QzOWZtOHVtMGNXdk43dUE3VVg4ekMv?=
 =?utf-8?B?VDN6dHdLZHoreXpNN281cTQ3S3I4SWFYL0NOWTc0emQ0dHRhOTBnU0lxa1Bv?=
 =?utf-8?B?bmhUT3NmVVJLa1hOTzEzRzN1S0Q3clJnT0dGSFNKV2tranAxV2t3TTR1NTlt?=
 =?utf-8?B?aVJYU3kvYUNpcC9jc3ZWSHRuT1NNek15S0RYZjZnMkJhbFArNFNQVXZFNk5h?=
 =?utf-8?B?a2JRcXlCL0RGN3NLc0ZreDVUazlXVENUNVQwRzBUWWVVVzl1WXZ1Z05KUGJx?=
 =?utf-8?B?L281ZTJTUzRPS25LRlZNTVdJeUZQTnFWMmVPdEZBRGRlUWdDckszRjl5SW41?=
 =?utf-8?B?ZVR4SDRvVU1iZm1jb0xIZldIN2VSN20wMDhuWVZVTmVLWmlPVGJrdlBKYVhE?=
 =?utf-8?B?bTZmVFZiWjMzWmRHY1pnQlcwaXJSTmRsQUNxTCtOenpYdVZCTkNDcXc0YUVT?=
 =?utf-8?B?REFib2phbVFjeGtCcHZYdXU3S3lWbW1WVmdWeEx0M0t3TEpLalM0QUgrcGlr?=
 =?utf-8?B?ckVXZVhkTlZvc2dadmJiaTZUeHhORWNKY1VMOXhPU0JkZEJaTTh1bVhVTE5M?=
 =?utf-8?B?NHlyMEdRSEQ3OVhKU1BpeXZuTHR4MUVVUmFJdElESFJraTh5eEprM1pENElR?=
 =?utf-8?B?a1NsNEtoWXRzOWRLdTJPd2g2bnllNUNLdUJkb1JYUnpmcnZhZmlwSW5JZzFQ?=
 =?utf-8?B?VWpZby9iclA4MzU3MDJ3YVZOaC9kQXBkSndmS2JmV0lpYU9jTHhjTGJEUDI1?=
 =?utf-8?B?RTQyOHo3MTBOK0tGV0xmU1FYRmxEdUZuQjcybDRVNjlUYWYxR2J2UDQ4czdX?=
 =?utf-8?B?U1V0VGNwQzVvcld5ZmlzTUxCQ3hEV1ljMG9RNUl6V2VudFZYenRqUXErdzBH?=
 =?utf-8?B?Rnh6THFqamlyVml3cU51czQ3Ync0MGN1cTdaTnhOdFRQWk8vdUtHcnB0RnBN?=
 =?utf-8?B?dm82dHZCem5oaVZKd1dHbm9SenFSdm1yTStGTDV0ZG9CR200UllTUnlFbkZV?=
 =?utf-8?B?SDVONGNhUDhxdXk3WjRxbGcwbzBkWkNzWTg5cHIzMC9WbUF6VjhzZFhBTUpv?=
 =?utf-8?B?eUZQYnBMNGhjV0lSU3o0N1R5WDlZenlSK21HMkNPTFB6ay9KZnFNbUxjQ1Nj?=
 =?utf-8?B?MGU0ODFpdFJyemNGd01JTlAxMjNBTnVkdWhzZkJWa1B3N3p5aGVwRUFzdU9t?=
 =?utf-8?B?WGZTMEpIaWgzekY1TWptUFJ0MEJwcmFKVHJ5S1I4VHQ4eXpHTkdJdWxobFdD?=
 =?utf-8?B?S1hkNEtGa3lEbHYwSFJYZVg2QVQ1WUVsYW5FNitybWVOeDBBeXoxY3ZXMVJZ?=
 =?utf-8?B?Y2NlaEk0dFZPOGg5MzNzOE5xb0ZrNnRnVzdKRDFXNVhyRkRNaDMvUmdQRDJ5?=
 =?utf-8?B?M2FWUUMwUWtBYUdmcitXUHY3MkdHWHdKdlFPbmNTQmRFekhTa1g2Zz09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d148385-48b1-41eb-a005-08df5eabf495
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 15:14:34.7396
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zblizn92JgyvVHpHvO4aFqJpVX/FCjdZMsK7yJ9tr7iEUckVpPcYWBdHpAYWUf/DkTUyCj/grubMmTHiEYBxbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR03MB519314
X-purgate-ID: tlsNG-d62444/1797779677-BDCEB5FD-04B9C58F/0/0
X-purgate-type: clean
X-purgate-size: 5986
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 12/19/26 22:36, Julien Grall wrote:
> (+ Mykola)
> 
> Hi Milan,
> 
> On 19/12/2026 17:36, Milan Djokic wrote:
>> Hi Julien, Stefano,
>>
>> On 12/15/26 05:43, Julien Grall wrote:
>>> Hi Stefano,
>>>
>>> On 13/12/2026 17:19, Stefano Stabellini wrote:
>>>> On Fri, 11 Dec 2026, Julien Grall wrote:
>>>>> Hi Stefano,
>>>>>
>>>>> On 11/12/2026 18:25, Stefano Stabellini wrote:
>>>>>> On Tue, 3 Nov 2026, Milan Djokic wrote:
>>>>>>> From: Rahul Singh <rahul.singh@arm.com>
>>>>>>>
>>>>>>> Add support for virtual cmdqueue handling for guests
>>>>>>>
>>>>>>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>>>>>>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>>>>>>
>>>>>> arm_vsmmu_handle_cmds() should handle at most VSMMU_CMDQ_BUDGET (256)
>>>>>> commands per call and leaves the rest in the queue. Otherwise one
>>>>>> write
>>>>>> to CMDQ_PROD could run up to 2^19 commands inside Xen. Reads of
>>>>>> CMDQ_CONS should call arm_vsmmu_handle_cmds() too so that the queued
>>>>>> commands still make progress. See below.
>>>>>
>>>>> Can you explain how you came up with the budget? A lot of the
>>>>> commands will be
>>>>> forwarded to the physical SMMUs. From my experience, this can be quite
>>>>> expensive depending on how we emulate it (e.g. we may want to add a
>>>>> SYNC after
>>>>> each command). So preempting after 256 commands seems quite high to
>>>>> me. It
>>>>> might be better to preempt every 5 commands at most.
>>>>
>>>> Yes we can change the value. While reviewing, I have been running tests
>>>> on QEMU and managed to reproduce the issue I described above. The budget
>>>> fixes the issue but I have no frame of reference on real hardware and I
>>>> think you are right that it might be expensive. I am happy to go lower,
>>>> e.g. your 5.
>>>
>>> Thanks! While reviewing the vGIC ITS command queue patch from Mykola
>>> [1], it made me wonder why we need to keep the command process in both
>>> PROD and CONS? Wouldn't it be enough in just the CONS branch?
>>>
>>
>> Are we safe relying exclusively on ``CMDQ_CONS`` reads to trigger
>> command processing? Arm IHI 0070 H.a, Section 4.1.2 describes the
>> expected guest behavior when checking queue availability, but it does
>> not guarantee that the guest will read ``CMDQ_CONS`` after updating
>> ``CMDQ_PROD``.
> 
> Thanks for the pointers. I think the command completion is described in
> 4.1.4. You are right that there are other way to expecte the completion.
> For instance, CMD_SYNC can take a MSI doorbell so the OS doesn't have to
> poll. Looking at the implementation in this series, CMD_SYNC is a NOP.
> 
> For the SMMU, without the MSI support, I don't see how an OS can
> sensibly know when a command has completed without reading CMDQ_CONS. Do
> you have any pointer?
> 

Command completion is a separate issue that I hadn't taken into account 
in my previous explanation. You're right that, with the current 
implementation, the only way for the guest to observe command completion 
is by reading CMDQ_CONS.

I was referring specifically to using CMDQ_CONS reads as the sole 
trigger for command processing. I think this can be addressed by keeping 
command processing triggered by CMDQ_PROD writes and introducing 
deferred processing once the current processing budget is exhausted.

Regarding CMD_SYNC, standalone execution is currently treated as a NOP. 
For the commands we currently support, the required synchronization is 
handled as part of the corresponding command processing in the SMMU 
driver, which ensures that the physical operation completes before 
returning. Therefore, the subsequent guest CMD_SYNC is redundant for 
ordering purposes. The vIOMMU currently does not advertise MSI support, 
so the guest uses the regular synchronization mechanism.

Supporting standalone CMD_SYNC execution, including guest-requested 
MSI-based completion, could be a good candidate for a follow-up patch 
series, although I'll need to investigate the required handling further. 
More generally, proper CMD_SYNC support will likely be needed to handle 
additional operations that are not currently supported.

So, I would propose addressing deferred command processing and CMD_SYNC 
handling with MSI doorbell in a follow-up patch series, if you agree 
with this approach. For the current series, we could proceed with 
Stefano's approach.

> For the vGICv3 ITS, you could in theory wait for an interrupt. So I
> would agree we can't use the CMDQ_CONS approach.
> 
>>
>> My initial thought was to keep command processing triggered by
>> ``CMDQ_PROD`` writes and introduce deferred processing through a tasklet
>> once the current processing budget is exhausted. I was planning to
>> address this in a follow-up patch series, as outlined in the design and
>> cover letter.
> 
> Tasklets would be an option but it is tricky to use them in this
> context. From my understanding, they will run until completion. So if
> you need preemption, then you will need to set a timer and create a new
> one when the timer fires. We would also want to ensure the tasklet
> follows the vCPU so it doesn't take time from other domain.
> 
> Another option to consider is to add code in check_for_vcpu_work() for
> handling the command queue. This would still block a vCPU (not Xen) but
> I am not sure why a normal OS would queue a lot of command. So this
> might another acceptable option.
> 

Thanks for the explanation.
I've looked into the check_for_vcpu_work() approach, and it seems like a 
better fit than using tasklets for deferred command processing. As I 
understand it, this mechanism is already used for deferred vPCI mapping, 
so we could follow a similar approach for SMMU command queue processing.
I'll investigate this further and update the design document to reflect 
the proposed approach for addressing this issue.

Best regards,
Milan


