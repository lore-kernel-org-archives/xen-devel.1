Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB03606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=pwY+Fojm
Received: from list by lists.xenproject.org with outflank-mailman.1540045.1717986 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeWbF-0001U5-SV; Fri, 18 Dec 2026 11:58:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540045.1717986; Fri, 18 Dec 2026 11:58:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeWbF-0001Tv-PG; Fri, 18 Dec 2026 11:58:13 +0000
Received: by outflank-mailman (input) for mailman id 1540045;
 Fri, 18 Dec 2026 11:58:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 1xeWbE-0001St-M2; Fri, 18 Dec 2026 11:58:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeWbD-0008n8-Ob; Fri, 18 Dec 2026 12:58:11 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b251fbc-e002-0a2a0a5209dd-0a2a4501e4dc-48
 for <multiple-recipients>; Fri, 18 Dec 2026 12:58:11 +0100
Received: from [52.101.84.93]
 (helo=DB3PR0202CU003.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b251fd3-5bcc-0a2a45010019-3465545d0bd9-3
 for <multiple-recipients>; Fri, 18 Dec 2026 12:58:11 +0100
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com (2603:10a6:10:471::7)
 by AM9PR03MB6708.eurprd03.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 11:58:09 +0000
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e]) by DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 11:58:09 +0000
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
 b=LfmGJwEkX1B0mrj+m7XgU/UwRlH2sBAd/J30Xg+MSfpwbnAaimrdbHuZ4ADWlRiFNvotcrLCLB+CHK2GcA/CGy6LJnRimf0EIha9mQzQjsDeMNr4qJnoVWvjjWwFKzXVGm5cSXiMtiDcFXh6YLjWMTO3OubznPkyawQuueWVdVOHB/1eJ7sQOR15/q2WocFLHoj/eCe1IDq7kR+gBJr8NVeb+x/Ep5U3y7Q/f7Z9KkYflkpjUsdsas+lE9SMRFAvwNv6G+wHVt4eMVg9WtynFd+yALEls6CoKanzYVchhgpszdkHeDNMR3AC3jUh1UU9oeekjm2v6fhgBDjM3FQSyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=928LCuXzILIcb0WvHnnlAMDL+XBZGsEHruUJao1GO+I=;
 b=l6AaHVsMEvlM84PFUv3U4KTAasPDNeSDlFmuFXVV32CMgaOgF2pIfC8EvdBTp5PD6gbX53n0U2IvrwBE3HCFDA5uAV1tICaeOXXkoF5pZveLbJ3dJc+Ff48Vtk+OVA/oSYdNNlhbECPA7HrWELgWmAKb2nBqrn/MyUIRFvz66Ij5NBKVaW/76/eGWeUPTFQY5sXxRjLTD3iYRWZJbiWKr82nUuTulLIJoBj760f5b7Wt6iBgxX9Z9axblagfDGomK1l0MvrKuBBaHm6/j5ti1P61znyU1ec3WpgPHJLWofC7K1TMW1zhE++F9ClE+QTNalYS1Ee+qZCxB7olgCQrew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=928LCuXzILIcb0WvHnnlAMDL+XBZGsEHruUJao1GO+I=;
 b=pwY+Fojmd0ai0B3oqx57aevFpkYLYcmelzY+TEnwXDAgkw3sPN+24zSD9SGTLr8Nyo7tAofjfjlM9HVIGYiUSmJl+wGqfu3f6D9lRN3nMZD71aBsMEc5ATV8TacPA+/dDDnz+PrX8zzo+I+aZYdfZcnTeViaFmMlVf1WdpfgT+utNNbVS4J8xqoZDf88V35ilzxKm9ANI+SsJUFdfb4Pm+gKAAwgOqXG1fPw0h+d6yTS1wsRPHO12pY/dtlaTg+LL+8sZrxg67Mu6IowDgrQ8TJPpJDLlqFR5YLJfU2PqnQOFzcXrqA8fzsDuEWzc+v10fT4qWw1tnVGyxsoYF9mvw==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Xen-devel
	<xen-devel-bounces@lists.xenproject.org>
Subject: Re: [PATCH 3/3] arm/pci: Unmap root ECAM window on child init failure
Thread-Topic: [PATCH 3/3] arm/pci: Unmap root ECAM window on child init
 failure
Thread-Index: AQHdi6v7yqUZyp2LdU2DMsBWFYni4Lditr8A
Date: Fri, 18 Dec 2026 11:58:09 +0000
Message-ID: <DNNU9ZFUZQE7.2E9V89K8C3YGD@epam.com>
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
 <20261214091715.2026622-4-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214091715.2026622-4-oleksandr_tyshchenko@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU0PR03MB9173:EE_|AM9PR03MB6708:EE_
x-ms-publictraffictype: Email
client-request-id: f03ab9df-9e2a-49e0-bed8-64c23ca2d754
request-id: ac01f534-e4ff-4c54-51fe-08df5cfe2f42
x-ms-office365-filtering-correlation-id: ac01f534-e4ff-4c54-51fe-08df5cfe2f42
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|4143699003|11063799006|38070700021|18002099003|22082099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 6Y0CdbL7XTggFp5iGlJG4QEhxrgQb5WIlSRJz3gjn/pMHqgmJnbOEbmlIzPY1jFXqVMbWOmbu+9cHdA08dTtGa5FsE57UUDbbwkC7+PIHzUtoYqZNZubuBtiLZ505dOdHnLFhuIe6/+DNTvVj/t2lZNDn/XvvvE9K/YnVfuhV2SbuPt9hG+phheW1cHFYEqy7mzqloTm7hgR/DnUdGcG900U5QZv00gTxvs8MPKL1EkHyxbTCGUQf2JztRfAoKZcc2THl0PpWQGNdyF+D96unFP9PtJARlXHRHdpvMOeaPrhhY3jru7OmjaT5mAzV3uBTiCI024wrtyOeGLDiMIYvc+UeOI5iWSYLADrvQXpQblO2JxU15KlcAqpYEBsDPwVCiWOWMnBDSid47TTCS3zlPxQVsHBzRv7LRwK3o70ZhRRVuq5/ldRK0octLylaFFGW74Ua3XgBByBTaK78iUUnZkglAJDAX8ng0WoXXnu8MRkCEUf2GGiyRvA92UUrqFygPid+p1H8+aJvT6MlhyqxBRjyHTN6z7y5wRuP3ukSPudnh+4SvBws6sp2lM5O2MDnU7lL3QNBT0CKnKEhbikXZ+Rfs83uznOUO01f02mGtOvPfx1OPe8ITfcvRTss6sfkd30pxsxXlFmmYkWKKhNKaL/hHkv67YLpm/fEI18Q0LKhC8PrnnAHi4YqZ/IHyHRLdYx4MLaaqOkuTrGRJsq9HzSlbo7LTePfWf2gP0s+dE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(38070700021)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UkwwN0JxbU11QVpaWU9pVFIzc1FvUVJVQmxLY3VsZXBxTjJ0YzdSNzl3clRV?=
 =?utf-8?B?bHFZd2ZuMzl1OXhhU0IwTkJPRVQvMlo2d3VYY3NrRm80ak5HOXcwS04xTzV6?=
 =?utf-8?B?ZXBIdmpvbjJtR2drOGMxSUE1aURHZE9tSFo4a1doek12aDdsSStyTFA1dVBE?=
 =?utf-8?B?aWgvZGRLa282VVRkeWJTQmZNUFRKSGFNOE8yQ3BYeXpBTnptbnZIanZ0QkFw?=
 =?utf-8?B?aks1WWdEODNkSzBSRWh5eGJzUVIxeE53bzV5L25kKzZQcm52dVpjbFlXcWQ1?=
 =?utf-8?B?N1lob04xTndoOXF4MVRhM1lzMEVSMHZMNDVLNHdVQ0R0TkwxSzV6UGJPMTNP?=
 =?utf-8?B?WmlQYjlxeG9WWVAxNVdXQjMwSGtOdVR4bjVkcjBtNkd5RjVnMXZ5NDUvQkMx?=
 =?utf-8?B?YysxZk1ncTIrWDlhVURZcXY5bkpNQ2tPdzdkZW03TVJ2Q3pibXBSV3RDVkJG?=
 =?utf-8?B?TFE3ZlVYUzdyL0htZVc4dG9xVVZveFZaZ1dGcTFxMUxLbVZOTVpoQ3pucmY1?=
 =?utf-8?B?SGZ0c1ZSTmNXM1E0WVk0dERPV0VZb0VCRnV4cEZwdmoxblJTNkpjNWpoSEp5?=
 =?utf-8?B?dFZ1bFdpZkNvZERwaTAzRzVuMTF4VFBPVzhNL0UxUmRhR1pzbFdxQnJqbGQ1?=
 =?utf-8?B?WW1FMVN4S0ZyQndYS29mUXo2eGthTEdvVFRDcFZBMmE5SEhINnVPcWcyaDZQ?=
 =?utf-8?B?U2ZyUXJiNTlQSWNualNuOVlFQ0JLRzc4eFZKNUk0Q2xuNDV1dTFYNzk4UUxz?=
 =?utf-8?B?cjRRY2gzWVBxd2llSmtaRVU3dFNTWC9RTU50SnhZLzFER1FiYzhmWVRYVG5D?=
 =?utf-8?B?QUhPZXMzckgwRTk4NGNkTkpvSVZINDQ1eEhHd0lGUjgzYTRRUndlU0t5WGFM?=
 =?utf-8?B?ZWlBVVhvVG9QRW1NWnAwZ0ovT25zN3QwdVFndGpJNmU2QjlwSzBIRlo0Vmpn?=
 =?utf-8?B?dlhKT0cwb1VRRjd5UzJHdHhQR1FGOXh5M0M4cC82bUlhZXF3eW8rZWNtdlh2?=
 =?utf-8?B?VFVFVjQxTWlaMzBBQ2h0T21uQ0Vla1l0aGNBeVRxS0d4YUw3b0FZN3JnQlpa?=
 =?utf-8?B?N2UvZldweTYyVHdaYXVMM2ZDZFpCTjdNWUd2K3BMTGxPdEU4UXhKMzNDdUF1?=
 =?utf-8?B?Q25yOFI1TTg0TlJCRURpWUF0QXl1bTk3MFROOVpzVFRJM0ZUR1FsNDZ0cTM3?=
 =?utf-8?B?eGNPSEd4dHZ1OVExSTZleUk5UUNCd1VXMTg4b1A3alBuc3NyVE5UUitxZWJp?=
 =?utf-8?B?c3hjMUVJMmJqS2ZwU3ArTnFSUDB1c0NVKzRRT3ErTS9nSXAzbXc0bnJCV2lG?=
 =?utf-8?B?UzRtSjM1emNGMU5va29BZjVPdnMzOEFwQ0JrRURYaTFSQ05McDExME5FZVNL?=
 =?utf-8?B?Wkk0eFlFeEFwTzdRNGlaT3pFVHJuRlJYUURNOVplL3Y3djIzc1hPbXErMTQ5?=
 =?utf-8?B?TzYyVCtrb2t2ZHVBNUMraWc0N1BMdlZVTjVjQ0x2WUtlZEFQZGxxSFVmSlZO?=
 =?utf-8?B?RE9XdkoraVNkeHF3Z0g2UllTODFldk9wKzBON2lFUmRKTHo4UGUxcXZmaW9M?=
 =?utf-8?B?L1AyZ3l3TlQwY0ZBb3piRmVEVTZxN3dnMHV0eFd3cHM1dUtNcU9jaDdrNzJq?=
 =?utf-8?B?SklDQVcvVEpDY2NLa2pmTjg3Z1cwYjE3d3hxME9FSDFZNHRjaVl1Mkp2aTkx?=
 =?utf-8?B?UGF5bXFZSkh0NUtYbGNidC81b0ppamlGeENWNUgySWxEc3ZNQ0xqUVFTdGpx?=
 =?utf-8?B?R2lQTjNKZHQvdjNKQ2ZBQzVSeG1UYlZxZTRwTkQvS3RaSlNqRTVmTVUrQUZR?=
 =?utf-8?B?WkZnUXEvd2V4L2FIVldZOURqYkNudGZMRDlLa3g5bGNIZnNGMWNxdUdlSFlE?=
 =?utf-8?B?djFwM1E4cG9mSTY3UWNmZ0dKZi84d2tDZ2o2Ymg0L0hmcGFYY0lqMkw4cmNx?=
 =?utf-8?B?VVluMXBuR1JhbUptSmpwczhnK2ZoL2hhWndKVHJWbkQzQmtjZlJMdFRYSDVS?=
 =?utf-8?B?anpndEszRWdEUlMyWm5kU0hSUFlhM2RlTzcvVEVFNnRFY1FkZUJaMFIzRmRC?=
 =?utf-8?B?V250UGNuUVdIbC9wL1BPeUY4cDhiUGRKTXR2eE1LTERlNUZNaTRUbWtmZkNF?=
 =?utf-8?B?c1BFVFVUU2xaR2J3WHdYS1VMV0FLUVlQVGptSm9vZ25ralkwRzVFaDFnSWRa?=
 =?utf-8?B?ak92K1FGSnNEaDJJZGlDcnBva1AyTGZDcFR1aFk3VEs0eGRVYWh2c2VSand4?=
 =?utf-8?B?UXBkR3JmUkMyVHd4azZ4SHJUWDNzYjhncWp1eGRjK3hGekc5MGxPSndTcEp0?=
 =?utf-8?B?bEtXTHVzbVJCbkdJVDlmMk03b0o1bkJUMmZtc2tGa1AwUCtOdURVUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <282305668453054B961C3588BBF7E658@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0PR03MB9173.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac01f534-e4ff-4c54-51fe-08df5cfe2f42
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 11:58:09.3630
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fmk5nykUI017roTauSm7vKvWLydKA3ViBQ66GPLRQJNyKjtbowNgkNcl3IK32ruqIsmR3gE3h6c9UkWXnrFILA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR03MB6708
X-purgate-ID: tlsNG-d62444/1797595091-4E15B5FD-C3F52345/0/0
X-purgate-type: clean
X-purgate-size: 686
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uIERlYyAxNCwgMjAyNiBhdCAxMToxNyBBTSBFRVQsIE9sZWtzYW5kciBUeXNoY2hlbmtv
IHdyb3RlOg0KPiBJZiBnZW5fcGNpX2luaXQoKSBmYWlscyBmb3IgdGhlIGNoaWxkIHdpbmRvdywg
aXQgZnJlZXMgdGhhdCB3aW5kb3cNCj4gaXRzZWxmLiBwY2lfaG9zdF9jb21tb25fcHJvYmUoKSB0
aGVuIHJlbGVhc2VzIHRoZSBhbHJlYWR5IG1hcHBlZCByb290DQo+IHdpbmRvdyB3aXRoIHhmcmVl
KCksIHdoaWNoIGxlYWtzIHRoZSBpb3JlbWFwLg0KPg0KPiBVc2UgcGNpX2VjYW1fZnJlZSgpLCB3
aGljaCBhbHNvIHVubWFwcyBpdC4NCj4NCj4gRml4ZXM6IGZlNGNhNTYzMGIxZiAoInhlbi9hcm06
IGFkZCBzdXBwb3J0IGZvciBQQ0kgY2hpbGQgYnVzIikNCj4gU2lnbmVkLW9mZi1ieTogT2xla3Nh
bmRyIFR5c2hjaGVua28gPG9sZWtzYW5kcl90eXNoY2hlbmtvQGVwYW0uY29tPg0KDQpBY2tlZC1i
eTogTXlreXRhIFBvdHVyYWkgPG15a3l0YV9wb3R1cmFpQGVwYW0uY29tPg==

