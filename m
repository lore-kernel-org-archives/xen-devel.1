Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB77606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=VuUChDoM
Received: from list by lists.xenproject.org with outflank-mailman.1530650.1713235 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI3-0001h7-Q2; Mon, 14 Dec 2026 20:04:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530650.1713235; Mon, 14 Dec 2026 20:04:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI3-0001h0-NB; Mon, 14 Dec 2026 20:04:55 +0000
Received: by outflank-mailman (input) for mailman id 1530650;
 Mon, 14 Dec 2026 20:04:54 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCI2-0001Y4-8C
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:04:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCI1-003m6S-Cr
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:04:53 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bd6-2eae-0a2a0a5409dd-0a2a450982d2-8
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:53 +0100
Received: from [52.101.69.114]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be5-be1a-0a2a45090019-3465457227ee-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:53 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by AS8PR03MB7537.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:04:51 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:04:51 +0000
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
 b=tjR3y3Tb6d6igL107QE9T5nCdkR6cmfgBc32/6K2eijlLEM7PDo12UHAqCE21hFnBL8lFg52fsvdxl3jQCfZEEp57KGYleHU2VC7/Q2U1ug1817Annd1w8eUAq/1rEskuvh4Q+D1u8SGyQA50xEuJss/DN8/zmGeHpatURxTc2NtK9WkYq2lwyCN3BLYGb+prr6pQ2W9Lt06mJXv3L5DjK2pjC09S71YkPjOB1F5xhTBa+ftfolpgSryN8PWPLQcry+BEsXISkOc5XQ0nfDnvoSimJ1wywAVmmRKV2rCdazssqOxP3XvMa6+V4B2SbXJSe7AKSXeIhyj88GanLdhiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wa3L2/2iby5BVaLy9hrEDYYMUzurUPJ3iFQwcLMD+rk=;
 b=ZVIsdYt/Ix6Af58VSH38VtUksW2ZozhZorfEfUYHmLXYokCcwzPs9WgMmZK4KXZ5R4bXtFmZrR9DqSPDbq3ZRW1NrNJaXRlmgp+kbNznowZi0N4xOIG3nmNYv6idf+hxw2QdwEeNDBzs/j0YbYde7PcFAFFo4d8dOo2oAy+9cYvXklUol8UCYS+lK01qFDTzP4qx4dA4VGiRcWwfae4oXWR1cmdvW6Ne9mijd6EUHmjmSkmx1pY0xMUJOTRf3E2kcEG4zgBog2WnAq4i3wIHdkw9PE0ELqiz4OkxLvGZqawPid0ujQfAhpcFnCxCszZU8tu3osFR5k/JL9xbguoJAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wa3L2/2iby5BVaLy9hrEDYYMUzurUPJ3iFQwcLMD+rk=;
 b=VuUChDoMW3DMS9J8WuyBoclrpopYkq/9wqu5WJ4mumxgjBnswE2who29bWgXtK0eY9GKYyDxT1t3lIC3e9MNJMyOiGMwNDGw/R/Poix1DPT3QE65qdq+fcfYQbETXp2vaYEd0LUfAqFyC8PJsqbAyzR6OmoaC8y4nrnUpZv4ZBWqs8FYybc1MeBGwSOab5zG2cXjrjLp5gdtufFfOlUMR409F4rgCIgOs5h5ePfrDyK8yigfyM0R/6muiLc5ZzadisfkGxLtLS45ytQ6fggwEt83i6kTj1cBQwKbOPM5fN0X/+Y7x3433Uegixdkvdhqze4u0JGgu7CZIZ7ycwywHg==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Nicola Vetrini <nicola.vetrini@bugseng.com>, Doug Goldstein
	<cardoe@cardoe.com>, Stefano Stabellini <sstabellini@kernel.org>, Baptiste Le
 Duc <baptiste.le-duc@vates.tech>, Dmytro Prokopchuk1
	<dmytro_prokopchuk1@epam.com>
Subject: [PATCH 02/21] eclair: drop redundant mem* configurations
Thread-Topic: [PATCH 02/21] eclair: drop redundant mem* configurations
Thread-Index: AQHdjAZhAS3VQ9xNOUGb3rzGYyd0Qw==
Date: Mon, 14 Dec 2026 20:04:51 +0000
Message-ID:
 <fbf41167425f41152778330218cd7926ca9a456a.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|AS8PR03MB7537:EE_
x-ms-publictraffictype: Email
client-request-id: 1afdc450-1757-4eb3-8bd4-36da92c1da1a
request-id: 39a5b429-1110-4af1-a4c9-08df5a1d838e
x-ms-office365-filtering-correlation-id: 39a5b429-1110-4af1-a4c9-08df5a1d838e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|42112799006|366016|376014|1800799024|56012099006|11063799006|261009223027099003|261009221227099003|6133799003|38070700021|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021135927099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 61h37UffHYAWSIhIEK6sXt7QXP/czSyd5Bq+VexFhlGpWH3JSMpjUvLLJXbs13zsyXlhV0V7kURtpUde7T72J2CTc9+96aEZ6kesNwr8YwLX7arD8bNLBVpA7oGiEI8Q1ZxhqhNLa1/QkS4jLl5GdwmWHn165CXQOw79ViZOwwE352QJFGJ2VjDwiFoUJCbg9CXd0B0S/aZwaf1hlJeiESCf3wl4iZNQp+QyI+6gsNmqKnMyKGNt0J1PVNbnY7mGJQOrP9M4QvNLt1to4fq/x/HXdee0VKG+253/p4DLG9+XS81vFIAj9X0jX34Z9HifTgfDe97GidLoGqde0PLQuhvPLN5V3v4iGOOlq30lK6uqhoVI95GX6zMFj0cPS136IT+5JkTlrSmLe3QTNXqbW4R7vcaY6erBueIryo+TA8z4ZTKfQk8vCn44spr3KefYL5aKSUNpnO2wykf1yhOZJ+3evaGOzpT4RfyScEx1B3BKBgaVTZReTgHMAacW6BeJdxWMZtmTcOXAMHR7U2xGrqpndX+9DUDIp2S+OH+Rsw981DOMD2ptXNwsjjRyBylfOlu2YP718qZmQfPEzXo1ccCNvf4KuXFJ+Asr/bjFu4tHQet9MvblMczAPUdim62pnQSfPhyLqDfUorgLJfu8I+MnwltqvsM4wf5K9rODKQ/3UBUNY2n3ZRkjcn0kmKQJ3NCKkyojOAm+1rHLkkknqg==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(42112799006)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(261009221227099003)(6133799003)(38070700021)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021135927099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZjIrWURBU0pLaG5yNEhJVnRmdC96Wk9uUnBsWFRuRHl3ZDdCa0F5TUM0ZVk5?=
 =?utf-8?B?YWRXU2dzN01XSWJSenZEY2Y3dklnWTd0MDlVZUVaYXBwVVoxSVc1dTl2anNE?=
 =?utf-8?B?MFRrWTBGVThsR01wYVR3M040UEFEQkkvci9TY1UybHhnS1RqR0c3STFFYzhS?=
 =?utf-8?B?M24vcWQ1RTVWV3B5VzNRaWE5T1RYOFJRaXAwc3c4dVNsN0tuMlpNVjJBTVNn?=
 =?utf-8?B?bmZYRnFVbFFBdDNRLzZQREVYMStlVDJPMTBBM1picGVMdHlYSHdHbStZOUpi?=
 =?utf-8?B?NzFDTEt0Ym1DUS9yVXpmYVdvK1M5S1hIVlhEazJFYlN2TVVsRTFVeGYreTZF?=
 =?utf-8?B?cFFFVmN2cjZTZUNPdTlob0xuZG8vcEFPdUVsdlMwdTFWTG1NbG9CclFUM3JC?=
 =?utf-8?B?M2tKV21DUHFtODFTd1JYb2hBZmVWd2w5VWljN3NmUjFmc29jbkNnb1pqQmUv?=
 =?utf-8?B?cGtQdFBtVU5MTlQ3VkVOUVBRTXhXSmRoTGtDZk1seU03d1BPWXBjNlZieTA4?=
 =?utf-8?B?eG5UWWdsVGhjWGVYSGxZMUQzSTFrU3RjMGVuZHpmN0dLRGZOcmp2M0JUNmRq?=
 =?utf-8?B?ajZlQXA1V3FyRmdKNS9QMzFwZ1YzTW5xNjJjQXI0WlhEYkhhRk8xdGVicXdv?=
 =?utf-8?B?Q2h6Rkk1SlI1YmtCcjE0enFsVnFYam5vOTZCcjlEWDVuRlFUUHZULzNCRWwv?=
 =?utf-8?B?TGJhVjE0K0NRRW51MVNBTE5BSUxvN0VDMEc4Rk1yMFFESHp6YmhYdmdESmFV?=
 =?utf-8?B?M3JMd0I0aXhpWmc3U2QxVlJGeHRESWNZTE10a1dGeGFQS0lMQytYblFqbXVH?=
 =?utf-8?B?cTMxSitiN3FWMU00bk1aSUdkcTF5cW1zT0NUc25MU0ZyYUY3Q0M2T1Y2WkRu?=
 =?utf-8?B?N20rM3BXY2pjaWg3YU5yK0FlQWZFMFppb1M1N0ZCcUpBSlhaZ25HNW9XamNW?=
 =?utf-8?B?eDh4QXk0eE55MUxkaGJ5bHVBcnB4U2JBVStPMnZSbWhCNHZGYW1ER09jZEx4?=
 =?utf-8?B?Zm1pcUUyM0ZWU1lWVisrQkJqWm9vbHdES0RhY2d3WjZJRk45eFEvbHpmRWYx?=
 =?utf-8?B?NzgxYnJ2dXNmZWE1c25ndlNsaTNuc2FpZ1JsdFVJbHJDV2RkRDRUVGJsdjhT?=
 =?utf-8?B?NmdSMFE5a2RBQldkQXhHUGgvdzZERGJkaHJPWGNrUUhOSERWOHdjNS9ocVNQ?=
 =?utf-8?B?RG9NWWtxRlZzOVB2QVUyZVdJdmh3S1JtUmVQRGR4dmxOY2szK0pqNmt5US9G?=
 =?utf-8?B?bVJSd3JmZW5xSHpnUkNZYStTbTBEUytlVFlORG9DNVdvM2hJc2hNZUFadnZh?=
 =?utf-8?B?UjdONVhGZnNPWnNlZ003Ym1YQmZrV2NUTDVwaUV0MGQvdXF5TTFBNjFVUStv?=
 =?utf-8?B?aFA2TWtxcFdaZWoyekJpZDVqdkxBK1ZJL0ZmK3pkNktsWkFjM1RYaG5vZlBk?=
 =?utf-8?B?QUU0V25BMGpUazZLblpidnVoRzJzd2tEMjhWRTgwVEQzL3Q2ZnUwSmF1bmly?=
 =?utf-8?B?UHQyTFFodTVkeWhQNkQ2UlA1Vmw1YkpBaisrTG83SkpnR0tkbzEvOFFSUFlu?=
 =?utf-8?B?STRmcUd2MW9DdkRlMFUxRERuVWlRTzFmTHRQK1E5SEY4SW1Fd212R1FDK3NB?=
 =?utf-8?B?eU9rUFNESjVHYzVIQi90cnpaLy83TU1xZmFtMXlUUFk0R0pjNHV4aisyNXZm?=
 =?utf-8?B?T2hUQXNWVjBWSFFoMFREejF6b3FqSmplbmJYRG5BWGUzZnk5THI3OVVqN0Fr?=
 =?utf-8?B?dE5jQURwWVA3L3pMd1pEMGdhVXI0TzlaSFZMeG5USHBvQ1E0VW56UlZpajIx?=
 =?utf-8?B?VzZaWm05Lzg5NEFEV255SVlPRllDenBUQnd5N09OTk5ueXZpWXBkQytUZk5i?=
 =?utf-8?B?aE91YnZKNzlDMjZ1UHpEOHlESE5qOXRkN2hPViswSk5SWTI2ZHo2VUpzRzQw?=
 =?utf-8?B?em55elE4d2I2TGkreU5tZnV4RS9KUTFKK1hNQXBUZkgyNUhsSVBsNVFDNWdL?=
 =?utf-8?B?cTdZYWd1RE1jbHdyRG55Z2VrWTl6VkcrNHc4SjdybFRnVElrMFpSYlNmd3V3?=
 =?utf-8?B?djNrOG1qb040QzFyaXhzWGZVelhybTJqTTZ4V3k0N3lZRDZTQkoyMVBJYitU?=
 =?utf-8?B?WUovVlF2dHlwa2NDSWlSQlVVbzh5ZGFhcTZWa2RDcFlSTmhjLzc3VEdFTjZu?=
 =?utf-8?B?K1RsTm01bjFHYm1DMlZ5ang0d2ZHck1aVm5yaUFlaHhvOTVqNjY5dUJTMWFF?=
 =?utf-8?B?aVFzQUpzQnVhOVI5cXBGYWFMaThmczdHTXlmYWMxU3FSUnppMzNsaTNNUGJT?=
 =?utf-8?B?U3JjWGtWa3Fnc1ppeHVqcWlad3AxYmd2V2tOTzNuMmpnVVAvVGQzdDJ5aXAz?=
 =?utf-8?Q?mIZ8L6gAWTvcz04I=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39a5b429-1110-4af1-a4c9-08df5a1d838e
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:04:51.6979
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ax7itX6Smi2HE/MjdCPpJZbk9JutzOiGF8chAl76Eg+6ELnPuNMS+S/iZk/bZR8JiyrPWgcG6zCf6VIxMa7vPNgP6Hgsi/XqAf0gORjdHGE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB7537
X-purgate-ID: tlsNG-bad1c0/1797278693-BF4D3034-2C97A876/0/0
X-purgate-type: clean
X-purgate-size: 2492
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTmljb2xhIFZldHJpbmkgPG5pY29sYS52ZXRyaW5pQGJ1Z3NlbmcuY29tPg0KDQpEcm9w
IHRoZSBNQzNBMi5SMjEuMTQsIFIyMS4xNSBhbmQgUjIxLjE2IHNldHRpbmdzIHRoYXQgbWFwcGVk
IHRoZQ0KbWVtKiBtYWNyb3Mgb250byB0aGUgU3RhbmRhcmQgTGlicmFyeSBjaGVja3MuIEVDTEFJ
UiAzLjE1LjAgZG9lcw0Kbm90IG5lZWQgdGhlbS4NCg0KU2lnbmVkLW9mZi1ieTogTmljb2xhIFZl
dHJpbmkgPG5pY29sYS52ZXRyaW5pQGJ1Z3NlbmcuY29tPg0KU2lnbmVkLW9mZi1ieTogRG15dHJv
IFByb2tvcGNodWsgPGRteXRyb19wcm9rb3BjaHVrMUBlcGFtLmNvbT4NCi0tLQ0KIGF1dG9tYXRp
b24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi9hbmFseXNpcy5lY2wgfCAxNyAtLS0tLS0tLS0tLS0t
LS0tLQ0KIDEgZmlsZSBjaGFuZ2VkLCAxNyBkZWxldGlvbnMoLSkNCg0KZGlmZiAtLWdpdCBhL2F1
dG9tYXRpb24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi9hbmFseXNpcy5lY2wgYi9hdXRvbWF0aW9u
L2VjbGFpcl9hbmFseXNpcy9FQ0xBSVIvYW5hbHlzaXMuZWNsDQppbmRleCA2ZDUxY2IxNWE4Li40
MTMwZWJjMTU0IDEwMDY0NA0KLS0tIGEvYXV0b21hdGlvbi9lY2xhaXJfYW5hbHlzaXMvRUNMQUlS
L2FuYWx5c2lzLmVjbA0KKysrIGIvYXV0b21hdGlvbi9lY2xhaXJfYW5hbHlzaXMvRUNMQUlSL2Fu
YWx5c2lzLmVjbA0KQEAgLTE3LDIzICsxNyw2IEBAIHNldHEoYW5hbHlzaXNfa2luZCxnZXRlbnYo
IkFOQUxZU0lTX0tJTkQiKSkNCiANCiAtZW5hYmxlPUIuRVhQTEFJTg0KIA0KLS1kb2NfYmVnaW49
IlRoZXNlIGNvbmZpZ3VyYXRpb25zIHNlcnZlIHRoZSBwdXJwb3NlIG9mIHJlY29nbml6aW5nIHRo
ZSAnbWVtKicgbWFjcm9zIGFzDQotdGhlaXIgU3RhbmRhcmQgTGlicmFyeSBlcXVpdmFsZW50cy4i
DQotDQotLWNvbmZpZz1NQzNBMi5SMjEuMTQsY2FsbF9zZWxlY3QrPQ0KLXsibWFjcm8oXm1lbWNt
cCQpJiZhbnlfYXJnKDEuLjIsIHNraXAoX19ub25fc3ludGFjdGljX3BhcmVuX2Nhc3Rfc3RtdHMs
IG5vZGUoc3RyaW5nX2xpdGVyYWwpKSkiLA0KLSAiYW55KCkiLCB2aW9sYXRpb24sICIle19fY2Fs
bHNsY3RfYW55X2Jhc2VfZm10KCl9Iiwge3thcmcsICIle19fY2FsbHNsY3RfYXJnX2ZtdCgpfSJ9
fX0NCi0NCi0tY29uZmlnPU1DM0EyLlIyMS4xNSxjYWxsX2FyZ3MrPQ0KLXsibWFjcm8oXm1lbShj
bXB8bW92ZXxjcHkpJCkiLCB7MSwgMn0sICJ1bnF1YWxfcG9pbnRlZV9jb21wYXRpYmxlIiwNCi0g
IiV7X19hcmdzY21wcl9jdWxwcml0X2ZtdCgpfSIsICIle19fYXJnc2NtcHJfZXZpZGVuY2VfZm10
KCl9In0NCi0NCi0tY29uZmlnPU1DM0EyLlIyMS4xNixjYWxsX3NlbGVjdCs9DQoteyJtYWNybyhe
bWVtY21wJCkmJmFueV9hcmcoMS4uMiwgc2tpcChfX25vbl9zeW50YWN0aWNfcGFyZW5fc3RtdHMs
IHR5cGUoY2Fub25pY2FsKF9fbWVtY21wX3B0ZV90eXBlcykpKSkiLA0KLSAiYW55KCkiLCB2aW9s
YXRpb24sICIle19fY2FsbHNsY3RfYW55X2Jhc2VfZm10KCl9Iiwge3thcmcsIiV7X19jYWxsc2xj
dF9hcmdfdHlwZV9mbXQoKX0ifX19DQotDQotLWRvY19lbmQNCi0NCiAtZG9jX2JlZ2luPSJEbyBu
b3QgYW5hbHl6ZSBpbnRlcm1lZGlhdGUgbGlua2luZyBhcnRpZmFjdHMsIGFzIHRoZXkgZG8gbm90
IGRpZmZlciBmcm9tIHRoZWlyIGZpbmFsDQogY291bnRlcnBhcnRzIGZvciB0aGUgcHVycG9zZXMg
b2YgTUlTUkEgQyBzdGF0aWMgYW5hbHlzaXMuIg0KIC1maWxlX3RhZys9e3hlbl9lZmlfdG1wLCAi
Xnhlbi9cXC54ZW5cXC5lZmlcXC4oWzAxXXxhbHRcXC4uKikkIn0NCi0tIA0KMi40My4wDQo=

