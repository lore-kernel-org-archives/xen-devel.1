Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5D2606A682
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=BXGlwFhl
Received: from list by lists.xenproject.org with outflank-mailman.1551715.1723481 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi9rW-0001Pq-W0; Mon, 28 Dec 2026 12:30:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551715.1723481; Mon, 28 Dec 2026 12:30:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi9rW-0001PF-Sl; Mon, 28 Dec 2026 12:30:02 +0000
Received: by outflank-mailman (input) for mailman id 1551715;
 Mon, 28 Dec 2026 12:30:01 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xi9rV-00011v-E1
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 12:30:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi9rU-002k0r-HU
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 13:30:00 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b32563c-e002-0a2a0a5209dd-0a2a4505de56-38
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 13:30:00 +0100
Received: from [40.107.201.63]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b325647-6ecc-0a2a45050019-286bc93f5162-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 13:30:00 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA1PR03MB989316.namprd03.prod.outlook.com (2603:10b6:806:4f6::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:29:56 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:29:56 +0000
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
 b=N9DlLyy2xwmzn4ThFHW7kUl+pUhXc5v6Rh3bbx7L2ej8kFDck62fCaVMVjLXZpJqm65JizJEkoOqWanEGx4pMhcmp+XSyIFlVGUvQ2E2/ji9lo2BmppslBGhPIhmkuTvAKaiEfblL9IXPrgF+BU83xPHJQEOGMPhYgjWje/eAUHVOtnOe1fnIU1kKHpQaQ7jOsSqeZBRE/xKuOYWfP6fBNXjoKxLq0vKIEMFo/QS8CdvERfpDGQR9Q1tfo74LSiUu88vxLnvl0W45k5UNjrlOvPr6qNGtkirYX0wjSUFe6YnIVx0KEDXt80uKI10VNyzLxqrPqZe8p3vvnGIoqZOUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/Uwgu2QmyIaR6QoyXNt6aDS7mHKbVuj+HIX2Wox7KZE=;
 b=GkqfbYTinRulkAThlVFc4FHHgssvIDXb6NDWc7ReTlq5t0LTkMce0u9x5LC/ofF1ZZZjiTKt2tkRAFxvED8u9nNN1+v9Ire8FQIoN7ObQwZXQM1vXKWJnyvcBYhyYGqFltdoJmxXMGMcBF5ud3rR9I2FeMajcBgCM+tB6ZQEj9iRFYIKXq1o4hVibUmZMP+L20XgwUEQ7oQKM7tlmIsoWVSaRTbxopA2F30pBu0NMmC5Ejq3RbjXzKnZEK4ggT2P67kUEXmPDdyYHZeoKMzOgwUV3fBTrO3Oa9giapRu2PmskDIiIDeEzVrfA7xPd0rPuovJSX9SVmcOXGXJLbOZuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/Uwgu2QmyIaR6QoyXNt6aDS7mHKbVuj+HIX2Wox7KZE=;
 b=BXGlwFhls3J+PN66FVUwqPLkOD0Oah4oh39+kN2CCm3Ejg7O/3JwK0FGYZ5siuIfz+XC9XzBRe2AjDBF5d2S0OuipYNPQRAwTOwkLb1VvlNhNFgO8MqYyELsKMj3ruJ+Tx8brwTIJqo6Z83zl17DvLdFLfJ1ZyqoTfNEjABFAZI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <ca29d551-3a39-46db-9fc7-a07174e343ed@citrix.com>
Date: Mon, 28 Dec 2026 12:29:52 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, jan@xenproject.org,
 roger.pau@amd.com, roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org
Subject: Re: [PATCH] x86/cpuid: Fix XSAVES to depend on XSAVEC
To: chunjie.zhu@citrix.com
References: <20261226163709.304285-1-andrew.cooper3@citrix.com>
 <20261228041659.11027-1-chunjie.zhu@citrix.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261228041659.11027-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0154.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c7::11) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA1PR03MB989316:EE_
X-MS-Office365-Filtering-Correlation-Id: 05c3e353-5280-4145-615f-08df64de47ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|4143699003|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261022115727099003|261022105027099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	e3RrnGMTKlWbl3PNsGKeGdn47kD29yAfwDbSQfenOqdLBpxADfbRsbXEP4kjI+jJCbkpc24sDaSVviwe6lxdBAj9xrO2mJacu5mjAkgA5IkyyQAL6IVOeCGjVCIPcGb4yqpZ/m8oA9vmrix85bs98r6pEHuhTzX21EMH1vbE4ht6wK3UJ+SNt4CTtnMgn6fYqE6Q+4/tx5xItIGqasQvdDW6uZZrt40a52EV0giSVF3UT/NFnhLx5rV6lAMdi1SY0U4jPX+ddHrwbL8ZnWDn2CDhFIxTTylA/WUHc70UXH1Z++dpGlzc7d56YZ3b4pxftRoPd6hdznoiVXX/rPtKRqjLS8uRb4dZreYm0bkHM94Xq9Mh48BUzY1xJMa4WY9qRBc/tXjelHBgPjFyB2AHtKbGjagsphPWzQdD+1Ls9xkJac7u6oWtWlqGE4AzTowl7Ys2+B+gD9gtklUm44rL7uCortwQ6mq5DjvZ78FD8RMWsXO2eKUEY4Vzb4KnOvXyWABELPbiW5Obmakl2TkElcm+kLFYVn8UfxS4vQGA4YziL67LfGitxbd1QV7P/wG8llZd0aVTGrfs+GHgFlWBJ/XgLgo1IHudZVeUFjfL8CKhvrtoTI4c/oNQ2eAk/dzvb7OofvrY+GDZPSh2RZ5rNd/60S0sVivJ4qH2iMSNi74=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022115727099003)(261022105027099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Vk44VnhwNGdIelJ5Qi9kVDBHZzJ2b0FNQllHVDRMdzlJb2kxRFhjNTluUFJ4?=
 =?utf-8?B?S21vblZCZGM1dk5GalNJdytqZGJBMERmOWhZR3hBRmZKSEpzM1VocklDc3F3?=
 =?utf-8?B?eHRGblVtQ2JWTHhtRDhFMFhvUkltbUhVclRsbUhsSytVaEk1Ly9YK001UmN2?=
 =?utf-8?B?QzZ6Zjdha2NxRHFMcDZjVFgxVjFwc0Q1bUJibXBLY1lLR3FrRjRSemwyR2Qx?=
 =?utf-8?B?eld0Vy8ySWhVWll5TW41dUZsN1N4WXZQNVZEVEpTMGpja0tIVUM4ekNoaUZP?=
 =?utf-8?B?MkJTby9nd1krYnBOKzQ4WmtLMHVNZVVMQ29zTWVCbWlwYmpSaXllRTJRNXhQ?=
 =?utf-8?B?RXo1QWQrcVYveEZOSGpQTjlJcUNnTEVZN205MEdrYjRlcnMwNzlGMlJENklX?=
 =?utf-8?B?MUdmMjhDditSUEY5ODE0M2Vqc2dHZ0I3VFhQMDVuMkpNVGlGb2x6L0Yxb3VW?=
 =?utf-8?B?RWx0MHpJVVZ3amtNZTE3VlhWMlR3aytHSDNPOUx2d3NmQzZXalZZTVcyZVFn?=
 =?utf-8?B?dDdqd1pmRTlTZzFOMFRLU3VNTlhxeHBMazlya3JteDMzR25URVRlWDBRamUy?=
 =?utf-8?B?WFNmcXJtQWRGVDhqaEd4YVBXYlptRytJNXpxalpuYUJ4ME1nUXlVbE9YV3JD?=
 =?utf-8?B?MzQvYmNOemh1RkFZWTVJOHdnR1BUSXVLb0syNW9QRU1idzg3YWpkVEt5UGQ0?=
 =?utf-8?B?ekdNM2MyellobDFpV01IVHRKRTA1czQ4Z2ZYQlZBRjQ2RlAwU0duakg5ekIr?=
 =?utf-8?B?YWs1S2NWeTk0SWFPVzVUbkR5WFkxS1c2ODBSOEJtTis0czlaT2NVQzk4cUxh?=
 =?utf-8?B?WjYwemdBYzhaWlh5K3R5NTFmejZuYkhCalZiaWxCYng4N2pjWHp4dE1jek1S?=
 =?utf-8?B?TmorZWRreTBYTHBBM0tWQS9QUDdLdlQvL3VtMDhMU3ZVemRjQnN4YmZpV3Q3?=
 =?utf-8?B?UHRkaGdoV0ptZHhpSnJiS3loVENmZnJlaUpoNkxSRnBoNTBJSlJGaEt3NStF?=
 =?utf-8?B?bER5SllWQndUSlVyaDJLQi8wYnVwS1N4L3VWYWRZcDRIdERPK2x0Q2NSOUd6?=
 =?utf-8?B?SDRGRUNtdW84QVN4dTBKTUhpdW9lbUg0ajBGTGdNS0VWQXF0RTVvYitGNm1V?=
 =?utf-8?B?RHJTV09ZM1ZMRng2SklCQ284dkhmNVZNUkdBb2g5NXRYU0VkV0FPTFFQQzNP?=
 =?utf-8?B?cU9KVi9ZR2YrUzRQK0lXb0ExVWhtQytFSktTMmNBTnZOL0MvR3lhZDc2T3FB?=
 =?utf-8?B?Mzdha2p4Ni9PS295M0t2Q2pBUXExSG4zTkVCVWtGMEcxQ3NZN09wQmRaZFR1?=
 =?utf-8?B?dEZmUHNsUnozdUpwc0hSZlBVdjJOOTJnc3oybmloZmlIdi9Vc2ZuNjRwSUk5?=
 =?utf-8?B?cG0yNTIrL1ZtcVZ0Q2xzRFJRZlViRFIzc1A2dkNKN1MwKzdtd0hRZG1sVUhJ?=
 =?utf-8?B?eWk5U2xYaXRHYmhxczNnM0pDcEJGbFJRWk1MMmFMU3R4ZWVoY0JseHFNL3lt?=
 =?utf-8?B?cnEwdGtjNHppMDM1TTlNOWtqOHVZM0NoSmlKREFmMGljT3NhUStYTzdjdmZr?=
 =?utf-8?B?REZidFZma0YzN0lHVmt4aW9OOEpucEczd2xhS3RXSzV5N3FSOEJzR0ZQeTBN?=
 =?utf-8?B?eXBVM0JxNXZIM3Y1VXZ4bmV0VVdPWEF0ZjJtU2dBNUxGcVEzbzFHOG5salFo?=
 =?utf-8?B?a1hMN0ZEVVpaZ215Sk41ZW5MeWRYSGg5NVpBQ2FLYTVHbVVBbXVPb1lMaEM0?=
 =?utf-8?B?ZlZuM2FJaWo0eXJ4Q2xMWlVEWk5aZzA1eTR1SWhTWS9EZzIyWFA5d0NXcENQ?=
 =?utf-8?B?WEhQMHAwM2NYdGpsNmpQQWQ2M014SUhxZWhYRnJNSXJOSjNqdER0RTJjN3Zj?=
 =?utf-8?B?MWQzN3plOWJhUHEzSTYvdWJlb09HbC9QYS9ualFSMmp0YU5hbGtFUXJ5a3F3?=
 =?utf-8?B?NkFSNEVYL0FIdmZKOENuZnV6RXBVYy9VbEdRWHk3MUNPeG9wakdDUTFuMC82?=
 =?utf-8?B?WEFQNEdCNW9HSlRtczBSWmdrY1hxeTdSYkFvaklIa3k0QkhkcHV1d1ZnVnFX?=
 =?utf-8?B?OVlBbXBWVjc4YUNkWWg4VEZlanBtcXJtVVRDQlFRRzdMZ294c0ZnQ0Q5eXhT?=
 =?utf-8?B?M0luV1ZySnlxRm40Ky9uRXNTY0l3eDV1YXJuem8zNVNzUDlqNFlOb3E3QnJ2?=
 =?utf-8?B?dS9icTR3MkVzQ2ZCK3VmKzc1eDg4SW85K2lhOGpXQ2JlTkwyK1dXSjdoV013?=
 =?utf-8?B?TTBwVFNSVk13Z2tYN3R0bHo4Y2wrL2ZKYUhPaW45Um1rMHlOei8xbWF1ZmJk?=
 =?utf-8?B?eURRNkxVSlFZUmJzMm9jdkpEdEErL3l2NFoyZWl0MXRwSnFvQmtWN0FYL2p2?=
 =?utf-8?Q?RM7yAN9Wq6vXxKMQ=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05c3e353-5280-4145-615f-08df64de47ee
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:29:56.2974
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: utqDkwWl3mIehQCgADff6FsGf/Rz5FBeFz3E3p/MQ+0SOxm4yyHiKQQ9TT+sMBMoXTsRWxF2gNS6EnqylP9brsLCYVVbQN5ytvwNd9aIgoU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB989316
X-purgate-ID: tlsNG-c201ff/1798461000-0A1580FD-2E78FADF/0/0
X-purgate-type: clean
X-purgate-size: 1672
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28/12/2026 4:16 am, chunjie.zhu@citrix.com wrote:
> On 26.12.2026 16:37, Andrew Cooper wrote:
>> XSAVEC indicates support for the compressed xsave format, and supervisor
>> states do not exist in the uncompressed format.
> Is there an architectural requirement that XSAVES implies XSAVEC?
> I couldn't find an explicit statement to that effect in the SDM.

See the top comment of this dictionary in gen-cpuid.py.  Most of what is
expressed here comes from unwritten rules.

These dependencies are present to give guests a coherent view, and to
simplify Xen's logic.  e.g. in this case it means we can check
cp->xstate.xsavec instead of "|| xsaves" in some places.

> I noticed that check_new_xstate() already warns if CPUID.0xD.1:EBX
> reports a non-zero compacted size when cpu_has_xsavec is false.

XSAVES and XRSTORS strictly use the compressed format.  XRSTORS will
fault on any image which is not compressed.  Therefore, supervisor
states do not exist in the uncompressed format.

Details about the compressed format are only exposed in CPUID based on
XSAVEC.  See SDM Table 21-35, which describes the XSAVEC CPUID bit as
"If 1, supports XSAVEC and the compacted form of XRSTOR."

In practice, all hardware with either has both.  However AMD have an
erratum whereby XSAVES is buggy in some cases, so we ignore XSAVES in
that case.  Under virt, it is common to advertise XSAVEC without XSAVES
(which we even did in Xen to fix HyperV).  In fact, we managed to get
Intel to retroactively clarify the spec when it came to
CPUID.0xd[ecx=1].ebx (the dynamic compressed size) in systems which had
XSAVEC but not XSAVES.

~Andrew

