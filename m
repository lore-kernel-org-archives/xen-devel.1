Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D89F606A322
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=ekPQmFu9
Received: from list by lists.xenproject.org with outflank-mailman.1534203.1715706 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdnsB-0006vd-Eo; Wed, 16 Dec 2026 12:12:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534203.1715706; Wed, 16 Dec 2026 12:12:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdnsB-0006up-9j; Wed, 16 Dec 2026 12:12:43 +0000
Received: by outflank-mailman (input) for mailman id 1534203;
 Wed, 16 Dec 2026 12:12:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>) id 1xdns9-0006X0-Lx
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 12:12:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdns9-003OCA-1M
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:12:41 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b228034-bab6-0a2a0a5309dd-0a2a45068506-20
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 13:12:41 +0100
Received: from [40.107.159.83]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b228033-195a-0a2a45060019-286b9f534a63-4
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 13:12:40 +0100
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com (2603:10a6:10:471::7)
 by AS2PR03MB9538.eurprd03.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 12:12:30 +0000
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e]) by DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 12:12:30 +0000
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
 b=I1rmRGlc8vbwPCdRK3510fnnxUZstzwvPWa5IN8yYfo8lQZ9dX3I03TU3T1SYWh47BOZ8A+yU1mDKijBJ2b63s6rnioV3Y879JhqaLNyDuVxrD5IOazkWSqkx7/aarQGXpyOMowcpG5QuKF3vh8XzpgEKRavBjx0YBy9slxuFezmKv1wqktswG7K3kU+wxdHM0CO4dycJIe+Yi8vlTaoeLdXeu1+F9QAEbptQBi2q7flUyWM/RUwewuwWzjMnNkKcwTjFZBbddJ0Oc11uUcBzUNJOl1UbiqaocOxT8gMS8S0zPThWKUc50nwqxT5CVJusK2/iSKOORO9EcVAq95mSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UbsGr8cE3LscZWqFjxpFIHICFc/c06IST3/6iQsoe5k=;
 b=qM933QqY2u2zPQ+E0S7MXKEUnkieYMaRkZzATxzSHPB3w5EVs7BGBxhKpXJW6RBj9V+9VIfYJ7gOYoDNbmO4s93/npSsgZxS8Hjbpdc0Epnm5W2K2oWPycuhzc1qoSo0cpH7E0Eo+mfI30T5ZVzMIGtUUn7BjSQZqGG0bNgemVDgoIDsyPZqWL3RkCg4aAqdmpF4inNQlN05u2dMGS128JvE+9XrjvWW0SuyXA7pU9eEIrwGzY7C7hpmjo+P7m6876gQuuG30lPJALxy5TvlNzqeK72YaXClgoS2lXTW6jXElWhRKt+GT9sn/9iq5nTPNKIVr5ha92T3C6QmdWsm6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UbsGr8cE3LscZWqFjxpFIHICFc/c06IST3/6iQsoe5k=;
 b=ekPQmFu9SDSio0TPgoIEI6F+lLTaFYLPUngshh/UpAvNNikjeItz4qx6lZZYyW4p7rKlb/ZMK/Jl7iXVIeuGs1J+xhe4LY6OwlboNRShg7xUpyUNWGUhVdn0nhiCfgnuSppukwtPJ7ISzTfV286hjCwlVDBNV+KASlOh+vSEd7gVMdEgSTmOWv6wpvo9SPuLaQtb5AQJLmDkwJFDu4uBeiw3SQt1UCGOkf9/7TZ2ZPjTXPGxj0sbQ7QpgwZxDfc8I8/nkbmYTH1VRAgvMYQMfCLb4olO9t1kVQgrIx1NaN/UKEjiRCKiQoKrD4WotbJKvXShI2ds+ZDLeg9hgul7GA==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykyta Poturai <Mykyta_Poturai@epam.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, "stewart.hildebrand
 | Guest" <stewart.hildebrand@amd.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Jan Beulich
	<jan@xenproject.org>, Julien Grall <julien@xen.org>, Stefano Stabellini
	<sstabellini@kernel.org>, Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>, "Daniel P. Smith"
	<dpsmith@apertussolutions.com>
Subject: [PATCH v6 0/5] Implement SR-IOV support for PVH
Thread-Topic: [PATCH v6 0/5] Implement SR-IOV support for PVH
Thread-Index: AQHdjVa51JB6vo2Ifku6Bld3rVjcQA==
Date: Wed, 16 Dec 2026 12:12:30 +0000
Message-ID: <cover.1797418803.git.mykyta_poturai@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU0PR03MB9173:EE_|AS2PR03MB9538:EE_
x-ms-publictraffictype: Email
client-request-id: 578a2ad2-4026-4165-b765-94bd9ba0eed3
request-id: 4821ac3e-154a-41e2-ba05-08df5b6ddbb8
x-ms-office365-filtering-correlation-id: 4821ac3e-154a-41e2-ba05-08df5b6ddbb8
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|6133799003|261021121427099003|261021123027099003|38070700021|18002099003|261102123227099003|260925021911599003|260925022911599003|56012099006|260925021311599003|261022075727099003|261102130727099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 R/9xWghEUTzfv881hwP8yr+NRuZpeeRtessPcNOafvPfPDZd3ZEUvKYy74rkjnnkCy2bR9XwowzXEuHWBrF/nYutbz/KfLKC92S2akh9eqq3/+pJX+3wGwvG8osbNbgHxB1cyb951YdH6PlZ/wqvwKJS196l/Y7n0GmRqAPS8krLAB73Gqa0qM6Z6OB7ejhM2ohgRuyoxGyrlM+TCIyxW8sFW2aOCHsoJMX55JpIdKPoD/cIlRO2+gNN7ItQ++vfgA6NENckKGq69/8NE8dwRNqGUZ5rU+L9TwDBG9A5Tyvj8iAckf/XJbbnFv8pBUE12nt4LVK130QnJaIgPvaqdrq7OsbCbIW+gZ2c3gGwV8dHtv1xe4QjZJ2vuVpX81JNQWH6bBwcfgBXBRW6fKZXBHfCXb1/1s7J5yCjv9WJIlSbyDxnebJLPqgXMouVh4boKsY8Yxm0uMnSrqCxZzDeQrZnOgov0HuwptkM46fnuZC/G/k7MbFz5519EH+0HbrgGTsQHXW6UbETAkVKLsfYTs0/AvJaTLaT87wb4MAjd5RkqeEHTI9+3042M96XXCc6OneVsfvnhTKv8yB9aOWfmiWlV+lL5+/UyRCAwFzENicPb8xHhYTkU54JXcZpl2PYWWacOXGcd7IdIlGBSC1cKnoFpYlaas2x+YEegCrXhM0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(6133799003)(261021121427099003)(261021123027099003)(38070700021)(18002099003)(261102123227099003)(260925021911599003)(260925022911599003)(56012099006)(260925021311599003)(261022075727099003)(261102130727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Z2E2dmw2WVljdmhhcVRicUVweDFmMStKMWFiNkowMXgzcDdqTk14SHBNM0dv?=
 =?utf-8?B?RFNLQWl4R2ZJUjlBYXJhNlhzZXVpWlFSTXVYaFBMakxFd3p4Z0NIRk82N0RH?=
 =?utf-8?B?Q1AzNElpYmNxZGlTd2JpU0tPWk8zYWdvQmE3WDg5NDB3Ulp2RFkrNTR0Rkdw?=
 =?utf-8?B?bGFyQmVQMXVMRFhzR1RCa1lTS1RLVGVxREFYUVhyd1J3TytkTlIvSWZ6ZjRE?=
 =?utf-8?B?SWt0Skh4UURRMFBxVHJiTXVQbEdUQk9TeU5nUkZXMlBLNi9HVnN2YzduWDJx?=
 =?utf-8?B?MkY5SmE3dFlXWEYvWDNDQVp5SzRHdUtqazh0YlVMUXUreEhOcWF2aUhDRFFF?=
 =?utf-8?B?Rks5L0tVMXpjK1pKRDdydXRGRktpNUViVnhseWhXL1JBTHFCdCtMMDhBZXQw?=
 =?utf-8?B?VUJVcThqRDRkdEcxSkV5QTNrNzMva3FrVHI0eG5WREExQ2diVFE2WlF3V2Nv?=
 =?utf-8?B?dDUwbkJjQmQ4WDlibWpPYTRLQUNpNEtTWGlYZ1NxSVQ2M0M2VFZzbmFZQWtG?=
 =?utf-8?B?dGdEd0pIV0wxSmpnaS9WaXp6aVZRaXZuSHM4cGRhMmQxdnhKWVplcTlDMUph?=
 =?utf-8?B?NVFmT3R3bTdjaGVxOEZlOWVFR3dERkxkd0hqSkRvb2FYaE9Qamx3WXUwZkNV?=
 =?utf-8?B?RlVsbkhWUW1PS2dDb3Y1ZGlNL3FhOFhpYkVuWDZ0QmVNb3hXaldUckZNcTdE?=
 =?utf-8?B?TW53REdZTENhTHBEd1RQVVFjVmt4Qy9nV05JdDM5WU9HYVhZZzdOTDJRbGNT?=
 =?utf-8?B?WnNsWUNhNytGTlVIRlpabDZMdVJYTzJ0ZktkU0tQRExLTEc5R1FaRE9hVERm?=
 =?utf-8?B?Z2ZDYm1lVzhiWHZUclJleXkrZ1B0cCtVK1pIWFVLUmVZOCtvVjFYWWwxanBU?=
 =?utf-8?B?M2s2Sko3dDlOdnljU3J4T2pPd05qN0xNa2FoNHN3SkNZSCtDdVB3Q2pNR0k5?=
 =?utf-8?B?a2gycFkvd2Mza2xoSnYzSTdPVFpFVVRuQ09Gb0dFV0d2UC9YMmtCdk1BZC8z?=
 =?utf-8?B?dVQzazFXN0tnSHBrUFpxZHc0cmVXR05rYy9YNGdYeG5vaHg4a29JUHU4Ymwv?=
 =?utf-8?B?UDIwTzA3VmNFemIxaENYcmlWRllPeVZsYzBTNE5qK2RyODc5YzY4Z3YxU2kv?=
 =?utf-8?B?NFZpdzlNbERKZldrVTdER1lyM2IxckZJZkloWlZ4ajhHbnc4OFhwM3AyTWsy?=
 =?utf-8?B?S0ZIU0hlMVJQYzNPdVlyVTFoLzZETURxYVMrcjZRWXhBZlowMTR3b0Nxek9E?=
 =?utf-8?B?TDI5VTdaVjJOMitkVUxpdWhLYkJLZzJybnpXRlhPMjZSRDBXTU01OFlNdGp0?=
 =?utf-8?B?TGlnOExDSzhsb1BPZzF0SG4rUEJxaVZ5cFJVZ1FKUkJac2o4VHdkaWFBOC9l?=
 =?utf-8?B?QmNDdTBiVEJaQzA5ZjAvd0ZlejM1a3NoWVFvNWFFWW9LMHcrUVdJVFJNZEUw?=
 =?utf-8?B?bzZJbHlGbFU0Z1N0R2dJQkNTZ29CRG1FbjVhdWRYSVNSK2FMd3hDS2ZLU00v?=
 =?utf-8?B?RzVVeVpETjJ0TDhxYWhtODI1b2NLUWhEYTQ5NU1HamU0SllVV3Z5UEt6ZzJY?=
 =?utf-8?B?aXVrcGE2bWVOWktIeFRPVTliRnpJcW1LZ3lMMWdBQWdUQnJTVnoxYTY1YkpH?=
 =?utf-8?B?dXBFQzMwN2ZYd0ZXODhHZTdKY1FEdVI1emx0Um1BZnpyOTZuU0QrSmtDbFhZ?=
 =?utf-8?B?d29Hd1dMaWFqQ2UrMDU0TmZRUUZMWFAvOEdCKzYrbXpuTU9hUFovVGFQcGZT?=
 =?utf-8?B?ZjZncHNxZVVRL04xeUxDNmM4WE1VaGRNQ3R6dGtUa3M4TUtzN3hiVGpBMEdO?=
 =?utf-8?B?OW5vNjZ4c1JNSFY5cFJRb0ZkUkNHUUw3ZzJ4ZU5nTXJJdGZyNmxydmJhNU5V?=
 =?utf-8?B?YmNLSEJKb0d4OVY4NUNpa29kaUtTK2oxU0c2ejROSGdiT2ViOHp4N2lDNkZY?=
 =?utf-8?B?RWl3bEdoSmNlU0tNRmxQbkpHckhlbDJTZi9UWTRwQ1VmTk5jR3Jya1R3dzlr?=
 =?utf-8?B?eGpaYVYvSGJvRjRSd2ZVQ3BQU3VhUEdXMm9hUnFHb2I5RHJjNVhJMndZd3ZG?=
 =?utf-8?B?YUxEWEdDUGZjN1RieVBpM3VTbmJ0STVtQWxEV09JcllmMjBNbnBvRGNhMW1U?=
 =?utf-8?B?TVAzNktiWlRoUy9JK3pGdTJ0TFMzUEpHTGt3VkZEOFlNb2g0Y2M0OHRwdHlz?=
 =?utf-8?B?ZmV5b2VVV0NlUmhvQzdQRkorU2ZLdFhFZWJpdmg5dlBXUmxiUDBXdmVKM0Nq?=
 =?utf-8?B?cVpQaVdVaGpJSWdmZjVHZVhNTXhubGRGcVJ6d2hKMDRBckk4cDNCTWcxRHQ3?=
 =?utf-8?B?M0p5NitjWk5wNkZhOE90Z0lEU05yblJQTGhBeHo2bGp0aHcybUhwZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <92623F254BB5454EA5F0DD916FDBE257@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0PR03MB9173.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4821ac3e-154a-41e2-ba05-08df5b6ddbb8
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 12:12:30.5444
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8IBt80CfjrsQ7kPykMMWJpFp1YhVBopWb5Qat2L6hFHpW+M6Np+IsP+KcOesby2GVOtJIx0u4ILbwcXOtCYOKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR03MB9538
X-purgate-ID: tlsNG-16d1c6/1797423160-F500977B-F0B72303/0/0
X-purgate-type: clean
X-purgate-size: 4274
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBzZXJpZXMgZW5hYmxlcyBzdXBwb3J0IGZvciBQQ0kgU1ItSU9WIGNhcGFiaWxpdHkgZm9y
IFBWSCBkb21haW5zLg0KSXQgYWxsb3dzIERvbTAgdG8gZW5hYmxlIGFuZCB1c2UgU1ItSU9WIHZp
cnR1YWwgZnVuY3Rpb25zIGFuZCBmb3IgdGhlc2UNCmZ1bmN0aW9ucyB0byBiZSBwYXNzZWQgdG8g
Z3Vlc3RzLg0KDQpUbyBhY2hpZXZlIHRoaXMsIGFkZCBoYW5kbGVycyBmb3IgU1JJT1ZfQ09OVFJP
TCByZWdpc3RlcnMgYW5kIHNpbXBsaWZpZWQNCmhhbmRsZXJzIGZvciBWRiBoZWFkZXJzLiBEb20w
IGVuYWJsZXMgU1ItSU9WOyBYZW4gdGhlbiBkaXNjb3ZlcnMgdGhlIFZGcw0KaXRzZWxmLCB0ZXJt
aW5hdGluZyBjb25maWcgc3BhY2UgYWNjZXNzZXMgdG8gdGhlbSBmb3IgMTAwbXMgYXMgdGhlIHNw
ZWMNCnBlcm1pdHMsIGFuZCBhZGRpbmcgZWFjaCBWRiBvbiB0aGUgZmlyc3QgYWNjZXNzIHBhc3Qg
dGhhdCB3aW5kb3cuIE5vDQpoeXBlcmNhbGwgZnJvbSBkb20wIGlzIGludm9sdmVkLg0KDQpDb3Jl
IGZ1bmN0aW9uYWxpdHkgaXMgYmFzZWQgb24gcHJldmlvdXMgd29ya1sxXS4NCg0KVGVzdGVkIG9u
IFItQ2FyIFNwaWRlciBib2FyZCB3aXRoIFNhbXN1bmcgTlZNZSBTU0QgQ29udHJvbGxlciA5ODAg
YW5kIEludGVsDQpYNTUwVCBldGhlcm5ldCBjYXJkLg0KDQpbMV06IGh0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL3hlbi1kZXZlbC8yMDE4MDcxNzA5NDgzMC41NDgwNi0xLXJvZ2VyLnBhdUBjaXRyaXgu
Y29tLw0KDQp2NS0+djY6DQoqIGZyZWUgcXVldWVkIEJBUiBtYXAgdGFza3Mgb24gdkNQVSB0ZWFy
ZG93bg0KKiBmaXggdGhlIHRvb2xzL3Rlc3RzL3ZwY2kgYnVpbGQNCiogc2tpcCBWRnMgbm90IG93
bmVkIGJ5IHRoZSBQRidzIGRvbWFpbiB3aGVuICh1biltYXBwaW5nIFZGIEJBUnMNCiogZml4IGEg
ZGVhZGxvY2sgaW4gY2xlYW51cF9zcmlvdigpOiByZWZ1c2UgYXNzaWduaW5nIG9yIHJlc2V0dGlu
ZyBhIFBGDQogIHdpdGggVkZzIGluc3RlYWQgb2YgcmVtb3ZpbmcgdGhlIFZGcyB1bmRlciBwY2lf
bG9jaw0KDQp2NC0+djU6DQoqIHJlLWNoZWNrIHBlbmRpbmcgVkZzIHVuZGVyIHBjaWRldnNfbG9j
aygpDQoqIGtlZXAgUEhZU0RFVk9QX3BjaV9kZXZpY2VfYWRkIHdvcmtpbmcgZm9yIFZGcyBvbiBQ
ViBkb20wDQoqIGdhdGUgdGhlIFNSLUlPViBjYXBhYmlsaXR5IG9uIHRoZSBoYXJkd2FyZSBkb21h
aW4gaW5zdGVhZCBvZiBYU00NCiogZHJvcCB0aGUgY2xhc3MvcmV2aXNpb24gaGFuZGxlciBmcm9t
IHRoZSBEb21VIHBhdGNoDQoqIHNlZSBpbmRpdmlkdWFsIHBhdGNoZXMNCg0KdjMtPnY0Og0KKiBy
ZXdvcmsgdGhlIHNlcmllcyBmb3IgVkYgZGlzY292ZXJ5IGluIFhlbg0KKiBzcXVhc2ggZXhwb3J0
IHBhdGNoZXMNCiogZHJvcCAidnBjaTogVXNlIHBlcnZjcHUgcmFuZ2VzIGZvciBCQVIgbWFwcGlu
ZyI7IHJhbmdlc2V0cyBhcmUgbm93DQogIGFsbG9jYXRlZCBwZXIgbWFwcGluZyB0YXNrDQoqIHNw
bGl0IHRoZSBub24tZnVuY3Rpb25hbCBjaHVybiBpbnRvICJ2cGNpOiB1c2UgYSBsb2NhbCB2YXJp
YWJsZSBmb3INCiAgdGhlIEJBUiByYW5nZXNldCINCiogZm9sZCB0aGUgZG9jdW1lbnRhdGlvbiBw
YXRjaCBpbnRvICJhZGQgU1ItSU9WIHN1cHBvcnQgZm9yIFBWSCBEb20wIg0KKiBzZWUgaW5kaXZp
ZHVhbCBwYXRjaGVzDQoNCnYyLT52MzoNCiogcmV3b3JrIHRoZSBzZXJpZXMgZm9yIFZGIGRpc2Nv
dmVyeSBieSBEb20wDQoqIGRyb3AgcGNpL2lvbW11OiBDaGVjayB0aGF0IElPTU1VIHN1cHBvcnRz
IHJlbW92aW5nIGRldmljZXMsIHNlZSBbMl0NCiogZHJvcCB2cGNpOiBhZGQgYSB3YWl0IG9wZXJh
dGlvbiB0byB0aGUgdnBjaSB2Y3B1IHBlbmRpbmcgYWN0aW9ucw0KKiBhZGQgdnBjaTogYWxsb3cg
cXVldWVpbmcgb2YgbWFwcGluZyBvcGVyYXRpb25zDQoqIG1pbm9yIGNoYW5nZXMgaW4gaW5kaXZp
ZHVhbCBwYXRjaGVzDQoNClsyXTogaHR0cHM6Ly9wYXRjaGV3Lm9yZy9YZW4vYTU5YzJkYTBkNGM3
MmRlYjQyOTUwZTlhOGUzOTgyZmJkZWU2MDY2OC4xNzc1NTU1NzY2LmdpdC5teWt5dGEuXzVGcG90
dXJhaUBlcGFtLmNvbS8NCnYxLT52MjoNCiogcmV3b3JrIHRoZSBzZXJpZXMgZm9yIFZGIGRpc2Nv
dmVyeSBpbiBYZW4NCiogc2VwYXJhdGUgZG9jIGNoYW5nZXMgaW50byB0aGUgbGFzdCBwYXRjaA0K
DQpTdGV3YXJ0IEhpbGRlYnJhbmQgKDUpOg0KICB2cGNpOiBFeHBvcnQgZnVuY3Rpb25zIHJlcXVp
cmVkIGZvciBTUi1JT1Ygc3VwcG9ydA0KICB2cGNpOiB1c2UgYSBsb2NhbCB2YXJpYWJsZSBmb3Ig
dGhlIEJBUiByYW5nZXNldA0KICB2cGNpOiBhbGxvdyBxdWV1ZWluZyBvZiBtYXBwaW5nIG9wZXJh
dGlvbnMNCiAgdnBjaTogYWRkIFNSLUlPViBzdXBwb3J0IGZvciBQVkggRG9tMA0KICB2cGNpOiBh
ZGQgU1ItSU9WIHN1cHBvcnQgZm9yIERvbVVzDQoNCiBDSEFOR0VMT0cubWQgICAgICAgICAgICAg
ICAgICB8ICAgMiArDQogU1VQUE9SVC5tZCAgICAgICAgICAgICAgICAgICAgfCAgIDIgLQ0KIHRv
b2xzL3Rlc3RzL3ZwY2kvZW11bC5oICAgICAgIHwgICA2ICsNCiB4ZW4vY29tbW9uL2RvbWFpbi5j
ICAgICAgICAgICB8ICAgMyArDQogeGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvcGNpLmMgfCAgNTEg
KysrKw0KIHhlbi9kcml2ZXJzL3BjaS9waHlzZGV2LmMgICAgIHwgICA3ICsNCiB4ZW4vZHJpdmVy
cy92cGNpL01ha2VmaWxlICAgICB8ICAgMSArDQogeGVuL2RyaXZlcnMvdnBjaS9oZWFkZXIuYyAg
ICAgfCAzMTEgKysrKysrKysrKysrLS0tLS0tLQ0KIHhlbi9kcml2ZXJzL3ZwY2kvcHJpdmF0ZS5o
ICAgIHwgIDM2ICsrKw0KIHhlbi9kcml2ZXJzL3ZwY2kvc3Jpb3YuYyAgICAgIHwgNTUzICsrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysNCiB4ZW4vZHJpdmVycy92cGNpL3ZwY2kuYyAg
ICAgICB8ICA0NCArKy0NCiB4ZW4vaW5jbHVkZS94ZW4vcGNpLmggICAgICAgICB8ICAgMyArDQog
eGVuL2luY2x1ZGUveGVuL3ZwY2kuaCAgICAgICAgfCAgNDMgKystDQogMTMgZmlsZXMgY2hhbmdl
ZCwgOTM0IGluc2VydGlvbnMoKyksIDEyOCBkZWxldGlvbnMoLSkNCiBjcmVhdGUgbW9kZSAxMDA2
NDQgeGVuL2RyaXZlcnMvdnBjaS9zcmlvdi5jDQoNCi0tIA0KMi41Ni4xDQo=

