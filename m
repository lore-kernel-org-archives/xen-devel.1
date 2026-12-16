Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8F3606A324
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=ayYd8B/p
Received: from list by lists.xenproject.org with outflank-mailman.1534548.1715867 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdqFl-0003jC-Iv; Wed, 16 Dec 2026 14:45:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534548.1715867; Wed, 16 Dec 2026 14:45:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdqFl-0003j3-D6; Wed, 16 Dec 2026 14:45:13 +0000
Received: by outflank-mailman (input) for mailman id 1534548;
 Wed, 16 Dec 2026 14:45:11 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xdqFj-0003iv-JF
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:45:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdqFi-005b7g-SV
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:45:10 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b22a3f1-8faa-0a2a0a5109dd-0a2a4502c6a8-28
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:45:10 +0100
Received: from [40.93.201.65]
 (helo=CY3PR05CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b22a3f5-4900-0a2a45020019-285dc941b213-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:45:10 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by PH8PR03MB989579.namprd03.prod.outlook.com (2603:10b6:510:40c::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 14:45:06 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 14:45:06 +0000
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
 b=x1W5my38qdBN84u/Y9vyx2JsMNXzJ3yomTnhtvKuqdkQtgyZFCoJcGF+XUweJehpkr8cVJhxgsFC3/7bLuYFqwnY1J9UViTm4WDfh2SjXQAkXgO60InKj4cb8epprDJD6Zumw8XNRE8GRsscP/C2ZZXAT3knL6YXGyxU2iw53VmyD2vpJ7U10+TIYPndClDdmExKHdjamZxUlPRllnPYNeSn0TAgPyUBgfJOMs3mNO+HRPPt8krbOhmAjxLPidUvn1OdpB9IlZFGG0tv9Z32Ck0aym8qTNoZ8EdlKH3HRZ4CPIbADI1FGIdJ+rX6B50qvz4qmq8KmcFr8Hk4xMFU4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q0eCEFVAFeNjy+3fHXlBWtsiZSIlWTlF5tivzRqzxiE=;
 b=PBvZLWMmxpPSyKrSLkfysgPzCqir7VofG0NntPP7mXSyfWwg7kI/abkq8iqg6GRuYg4ADZFbuWE4KKhqDGz7zgBCK5JbmU9Ze1iNkvivfBPG4dwfrcStsxgBkbRtcDiaGEBNob6e1YBO9GsJSG/MaSwbxzBJ8l7+IKYuh0AORiR2AKo5G9fjmN4PIZPYyGJmApr76fSN7ehHKwXplcbsg+selaRYNBJM1+RkaA6rtDa1oFqkDaIMnUn+HF+OnXbsRvATlaUl1F+mvxPlPygl0Ad9dARd+XG9mlZ04w4cnzjUe06e3JL7Ql2UR8y1khlqQQeqsJLK1S6hNYn4reWFCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q0eCEFVAFeNjy+3fHXlBWtsiZSIlWTlF5tivzRqzxiE=;
 b=ayYd8B/pye62+uAz5wu2Fiph/M5K5P5rCX4YqUM3+UPqH0fjaZgTsI++ZPnZERZN0EctwyNpESQdCB8ucI81qUhW41E0C1llooD/G/fpwq7Vgk52mlMwL2p7nOKTpmQh9cm+867//eD/5L5SZZvGElfMUqJIgfudCh5Xn5gnBFY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <f3cfa99f-c2fe-44cb-972b-75395e1a0dc5@citrix.com>
Date: Wed, 16 Dec 2026 14:45:02 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, anthony.perard@vates.tech,
 michal.orzel@amd.com, jan@xenproject.org, julien@xen.org, roger.pau@amd.com,
 sstabellini@kernel.org, jserv@ccns.ncku.edu.tw, marscheng@google.com,
 eleanor15x@gmail.com
Subject: Re: [PATCH 1/5] xen/sort: use more efficient bottom-up heapsort
 variant
To: Kuan-Wei Chiu <visitorckw@gmail.com>, xen-devel@lists.xenproject.org
References: <20261214172708.1971765-1-visitorckw@gmail.com>
 <20261214172708.1971765-2-visitorckw@gmail.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261214172708.1971765-2-visitorckw@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0200.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:318::15) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|PH8PR03MB989579:EE_
X-MS-Office365-Filtering-Correlation-Id: 07b355b2-431e-4f0f-b1f6-08df5b832cd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|4143699003|11063799006|56012099006|22082099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RHBBpmZKBctsADEGi5yijEZQGeYyYDmEKg5OWFMKCUPmAoSlwpvdKcY5JxpaIP041GnvJd1HlBccVr0vxPrGwgoIiLG74CpPD2ezHh/afMaretk7zmiJaqV1wjmbmgzZxvzO4gQ4P5fYB5CFs5sJYKzD/BQ0cdb6n/3eDcRSD/pYDcnix4kNplduwuNuNPHofVD+gSAj1JhbhXcQDov/vY82WIiuiie0RkCmy+Uslcw3/5HjhzOD3E/CXZZcKiSufdMGsT5939dZtxu7iqtDLgRCc7r6XhJfT6J9gxZ7z7ajaimYKGjdhJc/Lq3gf1Hxzu2ksUJwA36Gy1AYP1N2mCBursXzl57ZJWl/UDsg+EbxC2XIcj2gzxKhVc1hgCt/4AAKRarUQtr82m3GhAfnpg2BQLGz8Qwnbc/ynOcTNoxAs5wbKFRE+f/Ku6tA8c8+dLauv9vEcFjiVwp4SsGHvlOma8L+fhEkNH7SLygdjCs92QwjPvAVUFgMdVejLlQ5qPHAmpoOHJJXnfQ64B04BHvQ7JyYaJADGFRc1XIAGxpI64eoWPiOb78HfznyC9AELBKceIpma2bTpFg1u/7E3LCOUS5f+ZENUtjTCUzOzC2sLVCMUEXip8nDdcc/BqDtrxy0/jyHRtUizX/UMQRh6HhlmmXg60miNoWT7Mdpgx4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y3ZIamJzZXlUTUJBL280YkltcE52UkMxRWdPR01IZWVoWldJcmpab0xEeWh6?=
 =?utf-8?B?dnhuTVRzemUyRWlkMC83OWpTSnNlSGxVZlFYTW1mK2VzejFySTlTN2N0dVVF?=
 =?utf-8?B?SFBIakxkVEkxWlpybE5YVURTZnNhMHVTQlhCUTFZMXlqYU94ZXlVV2phUVhx?=
 =?utf-8?B?eGdVSXMyQkQ4TjJRTXJIQXYxRXhNZS9VNmlXMW1RNEdHUjJpbUZra2xtNFRk?=
 =?utf-8?B?WDBkbDgzWU5qQTFEcXJwaVdMQWZ1dnBSOGlwNG9vQnlmMHZvYSswRXczQTRP?=
 =?utf-8?B?VUdkZVU4djJORVdzZXIrV2RkWE5rSjFVTld0TEVEendjWUNFUkgrY0VtNWpF?=
 =?utf-8?B?dzNnemkzOUNlMnFsbytHc0plMmV6Z0pQWnM2NEF5dzc2SlN6c2dtSWE5NCth?=
 =?utf-8?B?L21RMjNOTDcxZXRtRjY1cjhWMitjdmFiTGlzQ0xpTEZrVW5NNnhPU1F1ZFVl?=
 =?utf-8?B?QkJaY0FKMmhNTGZ6MDVTWEhzMitpWDBNdHhoQTlNL2Q0aGRYbTR2bjgxOW1I?=
 =?utf-8?B?c00wZ0NyUzgzdjR6TzVNM1FWK3FiVDJTeDQ3ME4zZThaZFdsTG9DNzFWMWM1?=
 =?utf-8?B?V0ZVTHhlWFdFK0M5NjhJL005UUtqUFVWdmFTa2EzNmJadXNlbFF2Tlk3SmZU?=
 =?utf-8?B?bzhPeTNTV0x2SU1HcURXQ0Jpdm5OSzdwaFJOVm5qWDQ5OHlLVlZKWlJ6cFBo?=
 =?utf-8?B?MVh5QzkzVmt1RWVoa1pzZ05kTnAvS2pZK0dITzdzc3pRLzZiZlNGcGUrZ093?=
 =?utf-8?B?a2xJK1NjUWI4STBNRkUyVVNGckc5Z3RCYjF0WFd1YTVUZnlBTmN5elFkMWkv?=
 =?utf-8?B?YjhUZlo3cWJaTnlNbzFML0hMYWVHTU5nU25oKzAwYWJRQUtPYnFqb1hOVCs3?=
 =?utf-8?B?RWdvbHNqd1VLeis5Y0dTeVNjbjdwenM3R0YwOWtDaFdrUC93aEk1Rm5FZmdt?=
 =?utf-8?B?Z1pNVVFaVlBubnl6VGgxc3BqcnpXazdhWmxGVWgyUEFwVWpzSTI2VTVHZUUy?=
 =?utf-8?B?Wmswek54bER2b3daYTg0SnB6V3RmQ0xTbzMzeGRYUk5JOHNocXhaUTNsUHRw?=
 =?utf-8?B?TFlBLzh6MlVSTlVSTlJhT2tDc3plekpqZGk2L2FIZjhvSXF1UkxrenE1THhP?=
 =?utf-8?B?NlVPRlpPb2N5K0U4M1JxazlQcmJncnF1YXhMM0wzSEhQblNhbEttd0YvOFVM?=
 =?utf-8?B?RHN3MHVrMWZGY0RsSUhvUnk4UnVKTUV5ZDRpano5TnlqZ0N4U053U3JSaS9W?=
 =?utf-8?B?RjZ0eklSN0NrUWF5amFyVU5OMlUxMW4zK0lEaGk5bkU0YUduZEJOTmJQMHk2?=
 =?utf-8?B?SUs3QS9QRnRPckN0VzJKeFd5OHdxQVd1R2lCbW9ESGpxZGl4TFhqYk00UDRw?=
 =?utf-8?B?VlVRdGM3bDg4cnFmbDJValp1Sm9rSVMzTGVYMGVxM0dDZm5ZQXJVaHhpTzZv?=
 =?utf-8?B?OU1wK2tVR21mMTQvcE5CYmtxOWc0aHg3Z0hpTi84Ukw0WERLZzRiRVZLeFQ1?=
 =?utf-8?B?S0x0NjdlT1MxYThaYUlzZWtaVWxFRHE2OHB0NmtaZ3V1TlYzSkZzQURyQWQv?=
 =?utf-8?B?WUtGa0N6bTJaSGh1N2p6WVNmK3pRZU42VDVEN1RmOEMrR0ZJL21MeG1zTEJj?=
 =?utf-8?B?VUt0aTVPNitmL1k0bWwzbS9MajBjdC8yc01KMThtd0hmd3U0a2VqcFVSYWJH?=
 =?utf-8?B?STRkenQ4Mlo2VXRwRHNQM080b0gwVFZKOTdxTWEvOEtnM1N6ME42VzY3Rkpr?=
 =?utf-8?B?cjJyUkhkeU5ER2VWaGphTWZ2aThZTHpBTjRYSS9ZSDRGak4xUUtYV3JDRkVj?=
 =?utf-8?B?NEhDeHJtcjhjTmlhN1NXclYyQmkwdWhjZmJSM0tBUjBIdEZMSmd5ejI4SUZo?=
 =?utf-8?B?ZHVmZkV1bmNoR0hkWks0bEh1TVlLZytRUU9hSTM2Y3d6aTEzOFk5c0R1Q0tK?=
 =?utf-8?B?TUJqcXUxbDhHdlI3M3ZUaFQrRjQxenl4WkdIRWpYdU03N012MDJXRmJTSzFI?=
 =?utf-8?B?VStMaWtXYkN1NXVEeXZIaXVKOUF0ZmZTUnZyRFVwQWZ2YldIOGd0aXdlejN6?=
 =?utf-8?B?L1N6Ryt4TTREYnU4anYrM05nUnY2aTRGWWlZcTVPeDAzTUJ2UFJDL0dRQndX?=
 =?utf-8?B?dU9xbTB2Z0FEZ0hGNXVab2Rld3N0dUNxN1lnT2Zhc080bmNLTGwwOXlOb0hG?=
 =?utf-8?B?QmxSd0RnM3hzVEJXdjg2K2dvenJRM1dSKzI2TldWNGMvbVUvcS9VbHEwTEJE?=
 =?utf-8?B?ZUxidExSekZuOHZKekF1cVY5NnI2MElQUWU5djgzM1hBWEowVi9KVTBCeHcz?=
 =?utf-8?B?WE5RZkwvdWVGU1lrd3p3S1R6bXNTWnM0OXhxRmxYR04xd0lDaVZvUT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07b355b2-431e-4f0f-b1f6-08df5b832cd9
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:45:06.2916
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PbENyQe8T+MvT3kQJhB1lReFquS1J+ADV9hQ2N7NOT5R7WkWvRSQjirGtTGAMRzsQbK2Y9XLX7f4/fgJd31zrOTTbis0E6Y+Kd+ZwNZiXeY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR03MB989579
X-purgate-ID: tlsNG-720697/1797432310-F158C6C6-3C093D89/0/0
X-purgate-type: clean
X-purgate-size: 424
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 5:27 pm, Kuan-Wei Chiu wrote:
> Open-code the parent calculation inside sort() because an extern inline
> function cannot call a static helper in C99.

True, but macros are still fine.

I've put this back in as a macro called PARENT().  (caps, to avoid a
MISRA collusion with various variables/fields we've got named parent).

This makes the patch more closely resemble the Linux form.

~Andrew


