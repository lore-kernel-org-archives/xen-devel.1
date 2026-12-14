Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F668606A321
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=FB1/HJsn
Received: from list by lists.xenproject.org with outflank-mailman.1530665.1713326 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIG-000462-Hu; Mon, 14 Dec 2026 20:05:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530665.1713326; Mon, 14 Dec 2026 20:05:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIG-00042X-7u; Mon, 14 Dec 2026 20:05:08 +0000
Received: by outflank-mailman (input) for mailman id 1530665;
 Mon, 14 Dec 2026 20:05:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIF-0003ln-5D
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIE-000yAs-I2
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:06 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bed-bab6-0a2a0a5309dd-0a2a450ab880-8
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:06 +0100
Received: from [40.107.130.115]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bf2-f2d2-0a2a450a0019-286b827349e1-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:06 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by AM5PR03MB559118.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:04 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:05:04 +0000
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
 b=B6/ufQSOFs9QTk7LJxjhARxrlT9K97Dq8+3j3nytMODDNzaITmykPPw2npgyf2Rq72HLeOMC9S8JiFF6NKeXsDnbRFMvHNYCL7+KwWaP2OL2qO6jEEPC5ZKVeEcwa4lK9UEYer9NFQVG08d3k9wTRrOqiAbW1C0K5NskTcvbSXGxjGygSiBMt1GRltkDoxAXhqPIU7v/82f2I4ES+GJjLy9tKK6NaYr7IVhKvkennyDxvYl3o2g1Fhtz4azHYNEM8bcAWOEUoh2zA7ASkz+O0Yz36yipub/SPgiOrbPPvitdhiBS2hw8a5NSSnLHmWuSJuVwC4GCpcD6x+7wtEDMag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hCfFRuZ2LCYl3vIZpJc73QHksQmFsGqk+9jwYNaDUs4=;
 b=DjV8GMlo6nbmFTjY2EYPCsflqC7Xb0+FT+LxpzF+g0fXOt3w0cKkS22REBhpyVAdE80zUjSe0+hUwzl22OI2edKCDHUjuscFILJz6eIm6v33Wy1XcsUOm4kNbKyZr2R+YTSnpTX8hsQk1fDBifPzVlCiOLgmMzOYhN5WSx1U+0MWGdTLIR8MGPwZOqVu2keHNlC4vmP8/blCcSEdDFKLGRKued8BZdsOz/vxPRbkXLjcLvXb2Iw8BMqhwv9K8npIxN1tVnlLMrUmeXa9VAGp+7sSib9FSKENRko+APVtB/fTZNuoBmjLgdDaGli9pEwoWlcbgbxlRSYIBpKdKwBmmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hCfFRuZ2LCYl3vIZpJc73QHksQmFsGqk+9jwYNaDUs4=;
 b=FB1/HJsnQ5ybCDy6RzUWNn2CHQSejPdPcgECvEofC4OVtfUB/MDy1KnZNWU4iB7GFLv91KWMw+I1MtXFPEL+WHqihudYqzrmOJnDWIrt9AVzHfmNKbvkG+9vyGjYI718Fnr9z/XDPn93EpPFeMNR3xBr7zW9Z/OHBAORJr/xaPtr4tpX45iVID0JpdQyReGe4+wvMblMQbhw3Ac6s4arSkkS0o/bJCQnzS08OH3gDy8iKiXbIM3IlEugJ0tGK1Sg3qPnDtX1kMxEsxVmVSGbQSjcQncu76HsKRA8WVWyJuk/TFtkzD37M2JzZ4Xkb2zHLciVPXyoPClutZHeBlcFKA==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Dario Faggioli
	<dfaggioli@suse.com>, Juergen Gross <jgross@suse.com>, George Dunlap
	<gwd@xenproject.org>
Subject: [PATCH 12/21] sched: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 12/21] sched: address Misra C:2012 rule 13.1
Thread-Index: AQHdjAZovFNC5fi9YkeFX3tfECCNCA==
Date: Mon, 14 Dec 2026 20:05:03 +0000
Message-ID:
 <41f8230118ae3f22da6734f8d58fc703c216e214.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|AM5PR03MB559118:EE_
x-ms-publictraffictype: Email
client-request-id: de7b95ed-b665-4205-8edf-d864e447fa58
request-id: b6ee8b86-cc9c-413d-c861-08df5a1d8ade
x-ms-office365-filtering-correlation-id: b6ee8b86-cc9c-413d-c861-08df5a1d8ade
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|42112799006|23010399003|366016|1800799024|56012099006|11063799006|261009223027099003|6133799003|38070700021|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 287utDFcO9tjLOMruIWYX3BBoLxT8CM2QcDlz0sW61ZcVvG10v2Hei74+eJipqjhrBDsgjdXbt1YLDCq4BUrr1AS4IuIIcZ2e3AByF4i8RMLYquxGJTvGHd3YWaVQQNkvGBe+o0xLBC8CC0tFdf2anKbowS7+YvuLul9PzY9AmAAhCydYHogql/ksfWiW6Uyo/odJWBDSxFJKzB/HMBJjzPOO6LtA0I4596EVDIhJC25L58aLbK4KGWkEhyhYgwBZirnMmePO9SrJXVLGxd1qlGQtKrXheANwqDvLPJmebFaLdpPJrhDAC28sYBNNGBV1jmuOqjNh8qRgNZgofrGixXqxbDOiMWlNuy6UxUwk+2Muh8PAlvMPj/p0h8zbPSubvx8SSGvH8KfI1oD2d1K6YblVH+Ws33WCnoUnaCs3vj9qHmCpYwYMgaj6Yd9Ir060DtcEx1R/VRVNh1DuDtbg7GPw9YBSz+rIdWHBBsWPm1fAksrAKbdmzPHbz9wdx7zmL0gNq91uEBcONc9XMIWOTx5dsE9DIXI06QpgfYUjo7akt8hgFEV9jjnhvdm9Dkm1LCUHnCcqSnxH4qG2HHXhj8FZF6pZTPMVN0/z0umyf2E/egLau0DOnzIoWJGaFPwqEcMIRG562g2hRCS83qe7GF3gpY7tsgxbPW32WZQFEGJXIY7GwiCxXA26zL7gXi695+LOBlAg0WiRylRnLLTLat02VSpNpEt8eg6oCnv8U4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(42112799006)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZURrdGNWbGlPTys0YVBDRUNkbEFXV0kyWEVTVXRMQUsxRVBCU2NZQkZHWEdk?=
 =?utf-8?B?TDRDYVVFcVhUbnp1ME1MWlQ3aHJJbUx1U1RpWkU0a2V2S09INUlISkxTUkZR?=
 =?utf-8?B?aWVGVjVZb0NQYTBmdGl6dDhabERzNzZKSzVlcVlZNjJzRXlzUDVZYUwvaStD?=
 =?utf-8?B?MzJDV0M1UEQzOWdSeDlLa29ybFVETHI2ZmhabDFDSkR2RytaVTQ3dkV6U3lS?=
 =?utf-8?B?VmQvQ1hwNmxoUXRGdVB1TUszZWNibGlBYS9adHUrZ2QzbmppVVhRdmpUYnBs?=
 =?utf-8?B?WDYvOUV1azk4SDdVclZObGhVTFNPVGluWmRBMnFTa3ZYb3VkUXdSY2FWS1pi?=
 =?utf-8?B?SmhtRmJtbDEzajV4djM2MTNFNmZGdTJkWXltalErOVlVazBSQXhFMm55QW5t?=
 =?utf-8?B?R3VFeVRVTnFnV2lwYnFFaTBENVpLWWZic2x1a1BDbm50SHppZUVtZDQ5c3o4?=
 =?utf-8?B?YVhvVndFL3dxd1ZVb1djNHdjVzhQSXEyVytVaFlhV1pwTUM0TnlGV0RCa3pJ?=
 =?utf-8?B?VVcxVmNjSytyeUw3cDJhd05FaUIzdmQyaWI3VG5mczA0UmhRd2JibFpKUC95?=
 =?utf-8?B?UkkrMUNIWGZET1RDY1pOR1hhaHBmM2xmakRMT094eU43ODlJbnN0WXpGVG1z?=
 =?utf-8?B?UWNIZHN3ZURMdzlqSmZEam9sSFVSeUdTTUVZM3dYb0QzUHdhV21hNGRLa1o5?=
 =?utf-8?B?aXVvYkh1SXVGa3JtdWx1VGZpMHY3VmRtTmVQTTlEUmIyVzlTd1FEbmFLd2Q1?=
 =?utf-8?B?N1JLeVlwaFZSNVp5V3ltejBvMEQxSDkzZndQZC95YnR0N09QNXduZzFZR1l6?=
 =?utf-8?B?cVlrZDZaZE5ZbkU4Y1lteXB4UEMrS2o1SXMvNDkyVFZRcE8zRFZKdDlkNkFD?=
 =?utf-8?B?NWZGMkNVc3NSYlNIVHVIN1kzb1BCZG16TTVBb3cwa2hXMmpPb3lRd1JyeWRn?=
 =?utf-8?B?eVY1T2dYdEZHT2gwbFRWZDk1SEJYV1FNTlUzTEphU0o4N3JDTUN0VHE3VnNv?=
 =?utf-8?B?V3FzR2xWaGFyN1pXVyt2YzJIQlhHY2U2UUtnOWhLcGluVWJ5RjJXeG4xK3VL?=
 =?utf-8?B?RFp2RXpZdXE4endxSTlmUDNiVzNlaVU4eUt3ODI3d0Y1K2o3aWFzWEF2SVNn?=
 =?utf-8?B?K2hIaldnTW45NTVBSVZQMTVva1VldXArZzZKbG9DUjNRZUJ0THZPejh2Z1BC?=
 =?utf-8?B?bkh4bjF6a0V5OUxqaU5oUDRNazJXZzE4alFZbXlzczIxUTZKQ2hzNzd4ZXU0?=
 =?utf-8?B?ZDRNS2lUU2pxek82T3FKYnBZVFBVOWFTTlZnZkYvRTVHUHF0WnpsaGhvaHh1?=
 =?utf-8?B?dlpNODRFczBUZkgzM1pxdmsvNEgxalFvNUxPQU9KRkZDWnlsZFUyMWFZMml0?=
 =?utf-8?B?cm00NUlEOEsyT0JPdjdhQjNIY2QzNE9yckFZSVdreFg3dEVKZEZRRit4a0tS?=
 =?utf-8?B?NTVSZDk4V0h1RWNNVnBFT0lNbDdZaUhkUTM5UDltSExuTkIwOVVYclR3dlMx?=
 =?utf-8?B?MGRHaVVPcmkwRkJvR1hDUExsL0Jqdm41b0pXMjNzdktrZVNIdGpOQUR1NVZB?=
 =?utf-8?B?dmlyNTBJUEVXR3oraG80dmo3SVAvZ1NIdVpRdmlsNEs3QnhmR0xna3pEYVMx?=
 =?utf-8?B?eEkrS2F2Z2F1OE10S2hybnRJdjdtejV5WVZxc05CcDkvbHlxaDBhYjA4TEY2?=
 =?utf-8?B?clN4V3ltYWptRFM0MXpaTWdSV3pmaFczaGl6cE9nZlgvaDR0QlRUZWI3OG9N?=
 =?utf-8?B?Wm01YVZod1Fzbk1ldyt1U250Y3JSTjgrbXpDYzNpTldXaU1Yc2xxSkVYdWJx?=
 =?utf-8?B?cXU5bTdHTzBOdmlEZDZpOTdyNVdGR052VExqdHpuOFUvOWw5bXJBL0JqWVJV?=
 =?utf-8?B?QXl2OXhXVGZ2K2c0bVo2Y29wUGpsa2tiWkxvWUFKbUpYaHlkcFEyYnd3Rmkw?=
 =?utf-8?B?YTl6YkNXRTJMOWMwSThGZU5YT3ppcGo1bXAyTzJJcEtOVDdxMUdNWk1YMkRm?=
 =?utf-8?B?dG9zaXlQZzVRM2d6VlJwMkZEMkExcHZVTHdjeE5LRWNOYys1MkVVZkFuaFly?=
 =?utf-8?B?R3Izd0V5N3RXY2cxU09uTTFIQzhnczZIb2g5VFhzTlBCaGlPS0ZLRmo2QW9U?=
 =?utf-8?B?WWR0YTgzR0oyK0NITDN4Sy93dFR6Z3BkbnpVcW9PTVord2xRTFRwRzFnNTFl?=
 =?utf-8?B?REprbytHWW0vQnpITzloNE1IZlpTSFAxQTVJU05LOU9CM3hTQ2l1VU55K09u?=
 =?utf-8?B?WEU5SkhSZjNBblVOSHo4VzZQU0VlM0JDN2FsU2RtS1ZWWUFRTHcyaGk2ZStX?=
 =?utf-8?B?U25RZFNvcTZ3dHRlTlZMZFhwY0FNZGRjbC9veFJLTzBHKzF3eDJFQkh4VVpW?=
 =?utf-8?Q?ugb1Cd387ztWDAuk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6ee8b86-cc9c-413d-c861-08df5a1d8ade
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:03.9714
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SkCTUSSY1h8hT+9K3DJfvwYdhHp2Jxn73qLHMhCxl2SVpVKhryhjqR24ICoAG0MVMB2ek9iZKV03Xfq0SpAYm42Nqzb8ZWXNFjTQCJD6R2s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM5PR03MB559118
X-purgate-ID: tlsNG-4011c0/1797278706-4B0D9CFC-8449168D/0/0
X-purgate-type: clean
X-purgate-size: 6102
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U2V2ZXJhbCB0cmFjaW5nIGluaXRpYWxpemVyIGxpc3RzIGluIGNyZWRpdCwgbnVsbCBhbmQgcnQg
Y2FsbA0KZnVuY3Rpb25zIHN1Y2ggYXMgaGFzX2NhcCgpLCBjMnIoKSwgaXNfaWRsZV91bml0KCks
DQpjcHVtYXNrX3Rlc3RfY3B1KCksIGFuZCBzY2hlZF91bml0X21hc3RlcigpLCB3aGljaCBpcyBj
b3ZlcmVkIGJ5DQpNaXNyYSBDOjIwMTIgcnVsZSAxMy4xICgiSW5pdGlhbGl6ZXIgbGlzdHMgc2hh
bGwgbm90IGNvbnRhaW4NCnBlcnNpc3RlbnQgc2lkZSBlZmZlY3RzIikuIFVzZSBpbnRlcm1lZGlh
dGUgdmFyaWFibGVzIHRvIG92ZXJjb21lDQp0aGlzLg0KDQpObyBmdW5jdGlvbmFsIGNoYW5nZXMu
DQoNClNpZ25lZC1vZmYtYnk6IERteXRybyBQcm9rb3BjaHVrIDxkbXl0cm9fcHJva29wY2h1azFA
ZXBhbS5jb20+DQotLS0NCiB4ZW4vY29tbW9uL3NjaGVkL2NyZWRpdC5jICB8ICAzICsrLQ0KIHhl
bi9jb21tb24vc2NoZWQvY3JlZGl0Mi5jIHwgMTIgKysrKysrKystLS0tDQogeGVuL2NvbW1vbi9z
Y2hlZC9udWxsLmMgICAgfCAgMyArKy0NCiB4ZW4vY29tbW9uL3NjaGVkL3J0LmMgICAgICB8ICA2
ICsrKystLQ0KIDQgZmlsZXMgY2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMo
LSkNCg0KZGlmZiAtLWdpdCBhL3hlbi9jb21tb24vc2NoZWQvY3JlZGl0LmMgYi94ZW4vY29tbW9u
L3NjaGVkL2NyZWRpdC5jDQppbmRleCA4NDM1YzI0NDEwLi5jNDRkYTllMGVmIDEwMDY0NA0KLS0t
IGEveGVuL2NvbW1vbi9zY2hlZC9jcmVkaXQuYw0KKysrIGIveGVuL2NvbW1vbi9zY2hlZC9jcmVk
aXQuYw0KQEAgLTE4NjUsMTMgKzE4NjUsMTQgQEAgc3RhdGljIHZvaWQgY2ZfY2hlY2sgY3NjaGVk
X3NjaGVkdWxlKA0KIA0KICAgICBpZiAoIHVubGlrZWx5KHRiX2luaXRfZG9uZSkgKQ0KICAgICB7
DQorICAgICAgICBib29sIGlkbGUgPSBpc19pZGxlX3VuaXQodW5pdCk7DQogICAgICAgICBzdHJ1
Y3Qgew0KICAgICAgICAgICAgIHVpbnQxNl90IGNwdTsNCiAgICAgICAgICAgICB1aW50OF90IHRh
c2tsZXQsIGlkbGU7DQogICAgICAgICB9IGQgPSB7DQogICAgICAgICAgICAgLmNwdSAgICAgPSBj
dXJfY3B1LA0KICAgICAgICAgICAgIC50YXNrbGV0ID0gdGFza2xldF93b3JrX3NjaGVkdWxlZCwN
Ci0gICAgICAgICAgICAuaWRsZSAgICA9IGlzX2lkbGVfdW5pdCh1bml0KSwNCisgICAgICAgICAg
ICAuaWRsZSAgICA9IGlkbGUsDQogICAgICAgICB9Ow0KIA0KICAgICAgICAgdHJhY2VfdGltZShU
UkNfQ1NDSEVEX1NDSEVEVUxFLCBzaXplb2YoZCksICZkKTsNCmRpZmYgLS1naXQgYS94ZW4vY29t
bW9uL3NjaGVkL2NyZWRpdDIuYyBiL3hlbi9jb21tb24vc2NoZWQvY3JlZGl0Mi5jDQppbmRleCAw
Y2NkNDY5ZTBjLi4xOTE3NjFmMmZlIDEwMDY0NA0KLS0tIGEveGVuL2NvbW1vbi9zY2hlZC9jcmVk
aXQyLmMNCisrKyBiL3hlbi9jb21tb24vc2NoZWQvY3JlZGl0Mi5jDQpAQCAtMTg4NCw2ICsxODg0
LDcgQEAgc3RhdGljIHZvaWQgYnVybl9jcmVkaXRzKHN0cnVjdCBjc2NoZWQyX3J1bnF1ZXVlX2Rh
dGEgKnJxZCwNCiAgb3V0Og0KICAgICBpZiAoIHVubGlrZWx5KHRiX2luaXRfZG9uZSkgKQ0KICAg
ICB7DQorICAgICAgICBib29sIGNhcHBlZCA9IGhhc19jYXAoc3ZjKTsNCiAgICAgICAgIHN0cnVj
dCB7DQogICAgICAgICAgICAgdWludDE2X3QgdW5pdCwgZG9tOw0KICAgICAgICAgICAgIGludDMy
X3QgIGNyZWRpdCwgYnVkZ2V0LCBkZWx0YTsNCkBAIC0xODkxLDcgKzE4OTIsNyBAQCBzdGF0aWMg
dm9pZCBidXJuX2NyZWRpdHMoc3RydWN0IGNzY2hlZDJfcnVucXVldWVfZGF0YSAqcnFkLA0KICAg
ICAgICAgICAgIC51bml0ICAgPSBzdmMtPnVuaXQtPnVuaXRfaWQsDQogICAgICAgICAgICAgLmRv
bSAgICA9IHN2Yy0+dW5pdC0+ZG9tYWluLT5kb21haW5faWQsDQogICAgICAgICAgICAgLmNyZWRp
dCA9IHN2Yy0+Y3JlZGl0LA0KLSAgICAgICAgICAgIC5idWRnZXQgPSBoYXNfY2FwKHN2YykgPyBz
dmMtPmJ1ZGdldCA6IElOVF9NSU4sDQorICAgICAgICAgICAgLmJ1ZGdldCA9IGNhcHBlZCA/IHN2
Yy0+YnVkZ2V0IDogSU5UX01JTiwNCiAgICAgICAgICAgICAuZGVsdGEgID0gZGVsdGEsDQogICAg
ICAgICB9Ow0KIA0KQEAgLTM2MDIsMTUgKzM2MDMsMTggQEAgc3RhdGljIHZvaWQgY2ZfY2hlY2sg
Y3NjaGVkMl9zY2hlZHVsZSgNCiANCiAgICAgaWYgKCB1bmxpa2VseSh0Yl9pbml0X2RvbmUpICkN
CiAgICAgew0KKyAgICAgICAgdW5zaWduZWQgaW50IHJxX2lkID0gYzJyKHNjaGVkX2NwdSk7DQor
ICAgICAgICBib29sIGlkbGUgPSBpc19pZGxlX3VuaXQoY3VycnVuaXQpOw0KKyAgICAgICAgYm9v
bCBzbXRfaWRsZSA9IGNwdW1hc2tfdGVzdF9jcHUoc2NoZWRfY3B1LCAmcnFkLT5zbXRfaWRsZSk7
DQogICAgICAgICBzdHJ1Y3Qgew0KICAgICAgICAgICAgIHVpbnQxNl90IGNwdSwgcnFfaWQ7DQog
ICAgICAgICAgICAgdWludDhfdCB0YXNrbGV0LCBpZGxlLCBzbXRfaWRsZSwgdGlja2xlZDsNCiAg
ICAgICAgIH0gZCA9IHsNCiAgICAgICAgICAgICAuY3B1ICAgICAgPSBjdXJfY3B1LA0KLSAgICAg
ICAgICAgIC5ycV9pZCAgICA9IGMycihzY2hlZF9jcHUpLA0KKyAgICAgICAgICAgIC5ycV9pZCAg
ICA9IHJxX2lkLA0KICAgICAgICAgICAgIC50YXNrbGV0ICA9IHRhc2tsZXRfd29ya19zY2hlZHVs
ZWQsDQotICAgICAgICAgICAgLmlkbGUgICAgID0gaXNfaWRsZV91bml0KGN1cnJ1bml0KSwNCi0g
ICAgICAgICAgICAuc210X2lkbGUgPSBjcHVtYXNrX3Rlc3RfY3B1KHNjaGVkX2NwdSwgJnJxZC0+
c210X2lkbGUpLA0KKyAgICAgICAgICAgIC5pZGxlICAgICA9IGlkbGUsDQorICAgICAgICAgICAg
LnNtdF9pZGxlID0gc210X2lkbGUsDQogICAgICAgICAgICAgLnRpY2tsZWQgID0gdGlja2xlZCwN
CiAgICAgICAgIH07DQogDQpkaWZmIC0tZ2l0IGEveGVuL2NvbW1vbi9zY2hlZC9udWxsLmMgYi94
ZW4vY29tbW9uL3NjaGVkL251bGwuYw0KaW5kZXggMTA5OTA0MWMxMy4uNmFiM2VjN2I0NCAxMDA2
NDQNCi0tLSBhL3hlbi9jb21tb24vc2NoZWQvbnVsbC5jDQorKysgYi94ZW4vY29tbW9uL3NjaGVk
L251bGwuYw0KQEAgLTY5NiwxMyArNjk2LDE0IEBAIHN0YXRpYyB2b2lkIGNmX2NoZWNrIG51bGxf
dW5pdF9taWdyYXRlKA0KIA0KICAgICBpZiAoIHVubGlrZWx5KHRiX2luaXRfZG9uZSkgKQ0KICAg
ICB7DQorICAgICAgICB1bnNpZ25lZCBpbnQgY3B1ID0gc2NoZWRfdW5pdF9tYXN0ZXIodW5pdCk7
DQogICAgICAgICBzdHJ1Y3Qgew0KICAgICAgICAgICAgIHVpbnQxNl90IHVuaXQsIGRvbTsNCiAg
ICAgICAgICAgICB1aW50MTZfdCBjcHUsIG5ld19jcHU7DQogICAgICAgICB9IGQgPSB7DQogICAg
ICAgICAgICAgLnVuaXQgICAgPSB1bml0LT51bml0X2lkLA0KICAgICAgICAgICAgIC5kb20gICAg
ID0gdW5pdC0+ZG9tYWluLT5kb21haW5faWQsDQotICAgICAgICAgICAgLmNwdSAgICAgPSBzY2hl
ZF91bml0X21hc3Rlcih1bml0KSwNCisgICAgICAgICAgICAuY3B1ICAgICA9IGNwdSwNCiAgICAg
ICAgICAgICAubmV3X2NwdSA9IG5ld19jcHUsDQogICAgICAgICB9Ow0KIA0KZGlmZiAtLWdpdCBh
L3hlbi9jb21tb24vc2NoZWQvcnQuYyBiL3hlbi9jb21tb24vc2NoZWQvcnQuYw0KaW5kZXggZjNm
MWE3YzJiNi4uMWIxZjVmMTY5OCAxMDA2NDQNCi0tLSBhL3hlbi9jb21tb24vc2NoZWQvcnQuYw0K
KysrIGIveGVuL2NvbW1vbi9zY2hlZC9ydC5jDQpAQCAtMTIxMSwxNCArMTIxMSwxNiBAQCBydF9z
Y2hlZHVsZShjb25zdCBzdHJ1Y3Qgc2NoZWR1bGVyICpvcHMsIHN0cnVjdCBzY2hlZF91bml0ICpj
dXJydW5pdCwNCiANCiAgICAgaWYgKCB1bmxpa2VseSh0Yl9pbml0X2RvbmUpICkNCiAgICAgew0K
KyAgICAgICAgYm9vbCB0aWNrbGVkID0gY3B1bWFza190ZXN0X2NwdShzY2hlZF9jcHUsICZwcnYt
PnRpY2tsZWQpOw0KKyAgICAgICAgYm9vbCBpZGxlID0gaXNfaWRsZV91bml0KGN1cnJ1bml0KTsN
CiAgICAgICAgIHN0cnVjdCB7DQogICAgICAgICAgICAgdWludDE2X3QgY3B1Ow0KICAgICAgICAg
ICAgIHVpbnQ4X3QgdGFza2xldCwgdGlja2xlZDo0LCBpZGxlOjQ7DQogICAgICAgICB9IGQgPSB7
DQogICAgICAgICAgICAgLmNwdSAgICAgPSBjdXJfY3B1LA0KICAgICAgICAgICAgIC50YXNrbGV0
ID0gdGFza2xldF93b3JrX3NjaGVkdWxlZCwNCi0gICAgICAgICAgICAudGlja2xlZCA9IGNwdW1h
c2tfdGVzdF9jcHUoc2NoZWRfY3B1LCAmcHJ2LT50aWNrbGVkKSwNCi0gICAgICAgICAgICAuaWRs
ZSAgICA9IGlzX2lkbGVfdW5pdChjdXJydW5pdCksDQorICAgICAgICAgICAgLnRpY2tsZWQgPSB0
aWNrbGVkLA0KKyAgICAgICAgICAgIC5pZGxlICAgID0gaWRsZSwNCiAgICAgICAgIH07DQogDQog
ICAgICAgICB0cmFjZV90aW1lKFRSQ19SVERTX1NDSEVEVUxFLCBzaXplb2YoZCksICZkKTsNCi0t
IA0KMi40My4wDQo=

