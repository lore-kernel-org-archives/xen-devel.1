Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34DF606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=dObxVO+9
Received: from list by lists.xenproject.org with outflank-mailman.1511633.1704047 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ14O-0006wN-Et; Thu, 03 Dec 2026 07:17:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511633.1704047; Thu, 03 Dec 2026 07:17:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ14O-0006uz-6U; Thu, 03 Dec 2026 07:17:32 +0000
Received: by outflank-mailman (input) for mailman id 1511633;
 Thu, 03 Dec 2026 07:17:31 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 1xZ14N-0006up-9c; Thu, 03 Dec 2026 07:17:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ14M-00DhC1-M4; Thu, 03 Dec 2026 08:17:30 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b111781-e002-0a2a0a5209dd-0a2a450bb206-32
 for <multiple-recipients>; Thu, 03 Dec 2026 08:17:30 +0100
Received: from [40.107.130.143]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b11178a-b7e8-0a2a450b0019-286b828f1f76-3
 for <multiple-recipients>; Thu, 03 Dec 2026 08:17:30 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by GV1PR03MB10426.eurprd03.prod.outlook.com (2603:10a6:150:169::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:17:27 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:17:27 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LpdztTtaL7C6tZ+2O4DEm8K1mcqOsU8598q0oHQgxDM3aqWDmizyFKj/Csqup/oObTcKPOlnJuyODCvv0b8QBrMP3/+fhswL9E6+bk2gwZ7F6XBTFmMh6kBzVF+BD4PDuG3W7AUYoOIaU8Bf327lz6l5wV9K3D11lyFJvF5w3gJjRVyu0Izw/K9kB0MX0rdLQzmwUU8sP02zVKZ0ZuAyaiiA8HZ71Q5PTnKY8sqwWHTkbPC6xDeiTsi+FpRWsyj+9NzfSOM9mWoLKPpBZOuRv2NK6c9EWhzJgjM1ZoJLb2F0CHyr9Ea2+xonYCLJG7R7ldKmiVBPRwP3WfRfeYXEPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JOiGZc3IfqfjXSJ4yLCKB0H0MulVKnExEU61K0CcfOg=;
 b=JduHA62gSt0tkcC4MU91HSPvnp7a+II0GZ0AoB6j9hM2XdbM5oMjS0PVaqxepdzNH6rfCGBrR5759L8YPxS5WLRpnW2gf2hNyNpCLoXIbsErSXFs9b4pVGPQBwgA7wZno3OmQRcXT+CK1SPA3nMoQJRED+v8DwJ40AZbG042uas2L/evMXfsLRi1cae0nqa0eY8f0npRTyfY6ifTi2ynunUdEtxtXbDs2GroQTrK6wFaCblZaQXG82xeRgt5jcE1PRVmlIWQ5w5EPS+tl2xCi1SbGglp2LpjDWtDUkg4uam4Yk2d0x97XKCKTbkI69wstY9FaxdvbBGn2lnANO/tOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JOiGZc3IfqfjXSJ4yLCKB0H0MulVKnExEU61K0CcfOg=;
 b=dObxVO+95rlVGkKRXoVZDg/foVjm7O0f1dKMtyOPLUXtuoo3HDf/rDEtnBKaHL2b0SUabBkeSMOo63hAkAIc8TM7sPIOeIcQg+IhB1lFQD28kZl6EP/liRYsIcuBNgctXmR/f7epm8/g1np8Mb54DAHuXh6d1zIGADkSo85jNYATBZ+2jWaDw7PVmKkA51meLolp+cnndiG5bIczxi2GqZMojXjM/BlItAF48AB7XoG/yILCLfKO/pC9ZziEVpwfnLcbwrKyx0WwhdhsQnB5pGZEGxnyzTA41AacUYT7vGtICko9kLEme90pgUN5eB8atIH6Ku+/36mxYr8nOP0Svw==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: Jan Beulich <jbeulich@suse.com>, Mykyta Poturai <Mykyta_Poturai@epam.com>
CC: =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Stewart
 Hildebrand <stewart.hildebrand@amd.com>, Jason Andryuk
	<jason.andryuk@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>, Xen-devel
	<xen-devel-bounces@lists.xenproject.org>
Subject: Re: [PATCH v5 2/5] vpci: use a local variable for the BAR rangeset
Thread-Topic: [PATCH v5 2/5] vpci: use a local variable for the BAR rangeset
Thread-Index: AQHdfM9tGJ58jvGGdE63jT6s/NMz7Lc+qZOAgAxJf4A=
Date: Thu, 3 Dec 2026 07:17:27 +0000
Message-ID: <DNAWWVPWDERF.2VK9TUGW64NTG@epam.com>
References: <cover.1795603723.git.mykyta_poturai@epam.com>
 <120db6e2975ba145cebfee8ac71d7e0c678ca621.1795603723.git.mykyta_poturai@epam.com>
 <fcbf4390-f373-4678-9591-442174879b2d@suse.com>
In-Reply-To: <fcbf4390-f373-4678-9591-442174879b2d@suse.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|GV1PR03MB10426:EE_
x-ms-office365-filtering-correlation-id: f8fa7fc1-3d07-423a-ae7d-08df510d7cab
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|38070700021|10067099003|261026121527099003|11063799006|56012099006|261022105027099003|261028144727099003|261026140227099003|261021135927099003|4143699003|22082099003|18002099003;
x-microsoft-antispam-message-info:
 DaSrC/CcthXX+Q1oQG9lDyV8Pl/3C+7Ki70/PHCaAiFqu6t+WLQGEspeMypHnYiAjpTtB8LmfSoIVAz95Tm08AJODJBvHYTObEdgLDbj8zqmDyDYzcY2AiyCc7WLXRTn4WgJ+wuGP2VOUMJm3aNyc7vrg2d5lB3ibgZCKax5Hm/LOhyI6GHMFXkKsRfmYeJxzyczA1lgk+XxzYMyyxPCN/JdMc/JTSzXhU4ZkbmSra1+dVNolWGbPVbPCriIziEbCqe+wPajb0b8tn70Rb5pYy70wMe6nHz0K4tBtVvAYiBFOLCVpmsNeMjN5q+mFmUQnCW/k4MZuvnsKcf67BlF0gRS5ig8jiTX2FUtSg6F3vw/UlX7jT34LR5bEAEkGuJPY2388HZFA8kfHsLDJ3TIP6dm2gPo0NkEjac/7MU/Fx82nu++SXxt3aEjcnL42qGDoclmXkgR1hoTYY2O4yDDzMQOB5HyIY5b0ZqrepMNEPkav5vBFcTW8n0kDBc+M3SG4W6jV4Tz+qbuMEMfVWpVAbRUCSkjq0VZgqpe+/wb7YKRbcimftt0gWuYeV7S8MLCrKLQVPI9I7OOxbNzkCA/Osygy23eXqStHBXf8VQ4lmT7UT6EUMF2wD/rlSLoN6R7Yi7HZBs/VgFvm4osS94+ha9NGf5rYdOiZxJzbmL/LO6F8t5v5G5ir+JSpCaimpBOKBJXidwHmE2i+7Q63yfbVL4KE5uq2qtsO9O/hTmqcpQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR03MB9076.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(38070700021)(10067099003)(261026121527099003)(11063799006)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(261021135927099003)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?b0JSUHlRNXUwd3JEazY5dkhBd3BkeS9reHN3bFlMOWROTm82L01saVdkbnV4?=
 =?utf-8?B?YXBzOWRDMVovbWkzeHNJaVZ1WnBMbnF6dGh6ZVJWOHpKZmRES2hmQW9pU3Zy?=
 =?utf-8?B?NWtVZE5JMkVCSURlcldJRVF5alkwQ2RPR29yU0NndncyOXFwUy9jTG90dUlT?=
 =?utf-8?B?b3d4Vms3RnV0RitaWDNzOWU4RGd2WXVDWjA1Z0pKcmJlRGNkQ3E5RkNvNHpH?=
 =?utf-8?B?dzFxWjZnVTMrT3Z5NWd5dWdGV3FYT3BTbm5ITmN2V2h2L2hXR2JsZE80ZVpI?=
 =?utf-8?B?Mzd0eXBYK2pPZkdsM05HUk1NSGd4TTViL1JBak5XcDhDNHVuZHZIUU1TL0RX?=
 =?utf-8?B?dWNLSzg4Ky9vUGQ1R21sYTZwcXhwdi9rS2VENlJNN2FEZndLYjZCenJSM1Ax?=
 =?utf-8?B?VTJrSDg0ZzB3U3VtUlYzVklIaEpuOFdlSGxJQTF0RXNLZVhGMHhMRjg1b0Nj?=
 =?utf-8?B?NDVoM1lGTW1UVVhnUWlVbE82a3FhWGFTT2FKc0VHWHRoWjFlK3hmS0l6ZlE0?=
 =?utf-8?B?RXlvT0JxQUFYZU9JZ2I1TEhMYWZYUjc2bk9rT1haWVovdVVTb2FqclBROXZ2?=
 =?utf-8?B?em9FekppZGxINWZXU1VmU2lZM0VSV1dHVWw3NklwZGUyTFFXVVBhZ25QTkpH?=
 =?utf-8?B?NEMvb3ZsNG5wWU1tZTNmRm8wSDRtcEtiSjVvay84ODVCUTNZK0xCVGNmRXdj?=
 =?utf-8?B?Y21XZzVkYXZpVmViRlF4Q2JQT2o2WlNEc0dGU3RDWTJXOUlZSTVSZmo0eWp6?=
 =?utf-8?B?VUxDWFpOUTVocUtmdm1ockJwQmxNQ2hkU2NXRVl0OExqa2lodnQ5OUpUaEVy?=
 =?utf-8?B?OTJiaFZSOVcwbEtHeTNwYVJRVnBtNDY1Qkt0Q2Y0c3Z5UE1lN0dkTEhrbmx5?=
 =?utf-8?B?MjB6QVVVY3JYOG1DQWgyYW9PVVhRL0pqMG5XSjloR0dWKzA2ZnNuYlgwdnhz?=
 =?utf-8?B?UC9FdlBVYWJxcDlWRGp4WCtFYmFTMzlRVWp4TVpTUTFtUXo3S1BWZDNCckRk?=
 =?utf-8?B?MnNNeHpnWHNxQlYyL0Y1SFFhLzEyNUxaUm1HZVhEbm9udUpGelpWRzczSkFE?=
 =?utf-8?B?OUo5VkxWYWtKckRNNkQvS3pDZFpFWlB5U1NTWlB6VkRhVVFnUGlYVmZLVUVP?=
 =?utf-8?B?dkEwb1hYcWs2UTN6enNFM2NzaDlQV1JKcTRiWjl5akN3MWFHejhuVTJnUHpN?=
 =?utf-8?B?VEQwMEV5WG4zRVRNNG9nUUl1a3E4SUMrV2xwR1pETExWa0t5RlVmelRYUnR2?=
 =?utf-8?B?NEZyWkNIYzcwNS9nUDZnZ1Q1dGxuK05paEdOYXVTUkNOWnlpSFM1YTVtN0VN?=
 =?utf-8?B?bGY4WThHQTBVbUs0ajBZV0VFV2ZxNEVvU1dCd1AxNXIrMnV4SnJJK0hLZU00?=
 =?utf-8?B?SncwWTlQTmpOSWhvenhoRFpjMHhOdTB4Z0tvRDVVREJ3MTRjY0hxdzc3TW9u?=
 =?utf-8?B?MFBUMmZXK3owMmtrWTB6UFJJbGY1TXcxSmRZNEVZY1RjZHZRdk5wSGxSRURz?=
 =?utf-8?B?b1UzUnBVdDlxeG80NjU1RDduc0NoTkNXaWdUZEJPZVlNNHRqSzZTSzExRGtN?=
 =?utf-8?B?KzFLR3BkTjd2azZmaWovWSsxTzB0NVlmUkl6R3NIQ3cwcnJVNDFOQ2xnZThW?=
 =?utf-8?B?YzM0alJudlZrckQyckY3WlhTd3JuZzljb0pUOHJHMkxWbFRNY2JKa2JXbjNO?=
 =?utf-8?B?UVRhUk55UE1lQ1IzZjJLRndaQmU3c0E0VkFQdnRXN2RVZzRwTkRjbVhiV2tG?=
 =?utf-8?B?R3d1T1N4TFJEZmk1bnh1QTZDb05ydlNlaU9rMnh0QXRaTERPUjhxcDBla0tw?=
 =?utf-8?B?UHJ5bWVKa0JvV0hOMU9xUi8zaWV6L0NFVTEzTkdNMXIxbDJ6ZCtqMlVCL1hP?=
 =?utf-8?B?Q2dKaHh6QjZZcXVzazEvU1M5QzJldkl5ZGlOTCtHYXhaSEQwQ1VJOUY0UE9W?=
 =?utf-8?B?eFhqTmk3Q1JoeEUvS05RV1ZJbGYyTFFuaGNTdDdyNU44WURISHZFYzQ0TmFt?=
 =?utf-8?B?WmxnbE1jUm1XdGJQay9CY2VLRUJtVThUeW5oMjZVSVNoK2VKd2MvUWQzUEg1?=
 =?utf-8?B?UjFzSlVvT05QQURpU25sc0NVMDk2RXJ0aHNSNU5IV0FseUozTXVBT1Byb1dZ?=
 =?utf-8?B?QVhYOUROZ29kb0tkK1BJSGZ2blVyWlBlVFU3USs4OC9jdGtoVU9EMFNZVCtr?=
 =?utf-8?B?bHlzT2tQM1k0WTFUNWljcVdRU0NHVVR3SDRsbnJTOTZHSm5UUkV4ZFBKVlVm?=
 =?utf-8?B?RDVrZ0puOHo4MGI1bUhnZjBHOU02VW5tTVppSCtWaktKeVlocDRrOUZKbEEw?=
 =?utf-8?B?MTRKQmwwQVBLMkZCTjFRMm9NbmZZZmlKOHNHSlNIQ09Jd3hJM09LZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B76E4540B6C79A4A9E059EBDECFD7550@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8fa7fc1-3d07-423a-ae7d-08df510d7cab
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 07:17:27.7603
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QzhbmYe+sbIrRiMyBZd3KzzXUJ+8/DvPDZncgBXGtcDQkph585YDt8gbDCGCIxdvot2dffWcVZPIuQ/HqTCRyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR03MB10426
X-purgate-ID: tlsNG-42698a/1796282250-18ECE9EA-2CF382F1/0/0
X-purgate-type: clean
X-purgate-size: 1410
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkIE5vdiAyNSwgMjAyNiBhdCAxOjM5IFBNIEVFVCwgSmFuIEJldWxpY2ggd3JvdGU6DQo+
IE9uIDI1LjExLjIwMjYgMTI6MjMsIE15a3l0YSBQb3R1cmFpIHdyb3RlOg0KPj4gRnJvbTogTXlr
eXRhIFBvdHVyYWkgPE15a3l0YV9Qb3R1cmFpQGVwYW0uY29tPg0KPj4gDQo+PiBJbiB0aGUgQkFS
ICh1biltYXBwaW5nIHBhdGhzIGxhdGNoIHRoZSByYW5nZXNldCBvZiB0aGUgQkFSIGJlaW5nDQo+
PiBwcm9jZXNzZWQgaW50byBhIGxvY2FsIHZhcmlhYmxlLCBpbnN0ZWFkIG9mIGRlcmVmZXJlbmNp
bmcgc3RydWN0DQo+PiB2cGNpX2JhciBvbiBldmVyeSB1c2UuIFByZXBhcmF0b3J5IHdvcmsgZm9y
IG1vdmluZyB0aGUgcmFuZ2VzZXRzIG91dA0KPj4gb2Ygc3RydWN0IHZwY2lfYmFyLg0KPj4gDQo+
PiBObyBmdW5jdGlvbmFsIGNoYW5nZS4NCj4+IA0KPj4gU2lnbmVkLW9mZi1ieTogU3Rld2FydCBI
aWxkZWJyYW5kIDxzdGV3YXJ0LmhpbGRlYnJhbmRAYW1kLmNvbT4NCj4+IFNpZ25lZC1vZmYtYnk6
IE15a3l0YSBQb3R1cmFpIDxteWt5dGFfcG90dXJhaUBlcGFtLmNvbT4NCj4+IFJldmlld2VkLWJ5
OiBKYXNvbiBBbmRyeXVrIDxqYXNvbi5hbmRyeXVrQGFtZC5jb20+DQo+PiAtLS0NCj4+IHY0LT52
NToNCj4+ICogY2hhbmdlIFNPQiBvcmRlcg0KPg0KPiBBbmQgbm93IEZyb206IGFuZCBmaXJzdCBT
LW8tYjogZG9uJ3QgbWF0Y2guIFdobydzIHRoZSBvcmlnaW5hbCBhdXRob3I/DQo+DQo+IEphbg0K
DQpIaSBKYW4sDQoNCkkgZ290IGNvbmZ1c2VkIGJ5IEphc29uJ3MgY29tbWVudCBvbiB2NC4gVGhl
IGhpc3RvcnkgaXMgYSBiaXQgb2RkIGhlcmU6DQp0aGUgb3JpZ2luYWwgYXV0aG9yIGlzIFN0ZXdh
cnQsIGJ1dCBJIGRpZCB0aGUgbWVjaGFuaWNhbCBzcGxpdCwgc28gSQ0KZW5kZWQgdXAgaW4gRnJv
bTouIFNob3VsZCBJIGtlZXAgRnJvbTogYXMgaXMgYW5kIGRvIFMtby1iIG1lIC8gU3Rld2FydCAv
DQptZSwgb3Igd291bGQgaXQgYmUgYmV0dGVyIHRvIGp1c3QgY2hhbmdlIEZyb206IHRvIFN0ZXdh
cnQ/

