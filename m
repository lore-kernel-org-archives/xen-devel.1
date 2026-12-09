Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DB7606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:12:48 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1519276.1707688 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFay-0006KU-Ay; Wed, 09 Dec 2026 11:12:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519276.1707688; Wed, 09 Dec 2026 11:12:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFay-0006KN-8O; Wed, 09 Dec 2026 11:12:24 +0000
Received: by outflank-mailman (input) for mailman id 1519276;
 Wed, 09 Dec 2026 11:12:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xbFaw-0006KB-Vm
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:12:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbFaw-00FB4V-CW
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 12:12:22 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b193796-2eae-0a2a0a5409dd-0a2a4506a2a8-0
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:12:22 +0100
Received: from [3.110.59.161] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b193794-195a-0a2a45060019-036e3ba1ba4b-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:12:21 +0100
Received: from 52.101.225.112_.trendmicro.com (unknown [172.26.63.112])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id A0E6FC000231;
 Wed, 09 Dec 2026 11:12:19 +0000 (UTC)
Received: from PNYPR01CU001.outbound.protection.outlook.com (unknown
 [52.101.225.112])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 E9B94C00042A; Wed, 09 Dec 2026 11:12:14 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN3PR01MB6179.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:89::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:12:13 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 11:12:13 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796814734.957000
X-TM-MAIL-UUID: 205e022d-fd19-41d7-8988-d29eeabff6fb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ruUWwkJ9iUTRXT4O2kG2tpnK7zppXLlF45ylYSFxYTCMG8xWOaMDl3aSt3julpghwBnfMOrhPRw68g0iIpzZPaDppiCI9RFxl5VMWJFF4XbGbuqqpctxxPL9VAutKM68Fv1Yvkg8E/3m3epuZXNRXA9IurwRWuA42LytBewB/Y0NSpZaI7KHWoc3z9HUcPCXqReYgEtz1bpgyGPuceVSXblBDgVIZMUH+ThHPKeWp9/IFeHqwXvm1/0ZcGgWvCGdK005qNO40vrE/0/t7oIZWFBNvElSE1IpZrABxvf28Fa25l0LdQBDaB8ZrEb2FJcyOS5hs2LxIvF7gpNGEVRwlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PrwdaX1fAbh5x0zy/lrmYDjCWvgWDhVWd3H1sm8yD4w=;
 b=YyeKIP1GF7sCFlKNd3axo+Ll5Kpb9C7WMXcap2yM+6xkNQVPH9QDBGzOvRmjon/wmGNiOmNRGoErmvt5AcVXM2HoVPgAQSDW1MSWNqHMlWR7ZqivLwXsJmKP/m31jyhh2p2wYP19kfQC5Xbg6KmbMo98w+XdEKURJx1d8fgPgNcHiLtNvgy/2ET3s6MPknGwcEj8FiFqp7HX9MH2ayZtde3itRFF7XKztJNwHz8AMXZGIuHp+2iCWTmtWIsRooozD4+vhwbVoztTANpwMwLLdDhA+tGhFPIlJSD2sKaWjmaKMJFlJwUL3AQf0YTKt19Dx4REJHjfPAKWeIaWb0ZIBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: Jan Beulich <jbeulich@suse.com>
CC: "andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	"roger@xenproject.org" <roger@xenproject.org>,
	"marmarek@invisiblethingslab.com" <marmarek@invisiblethingslab.com>,
	"dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>,
	"teddy.astie@vates.tech" <teddy.astie@vates.tech>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Subject: Re: [PATCH v2] x86/EFI: don't let the EDD disk counter wrap
Thread-Topic: [PATCH v2] x86/EFI: don't let the EDD disk counter wrap
Thread-Index: AQHdg8MZ6OMMNicX8kOapE6u5JZ6PrdTSK2AgAFLPFU=
Date: Wed, 9 Dec 2026 11:12:13 +0000
Message-ID:
 <MA0PR01MB9217C11A95B6ACBF29F9144AFD552@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB92174E07C8BDF0A035AB3AF1FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <83b69959-45c5-4d1e-b234-d1503ecae152@suse.com>
In-Reply-To: <83b69959-45c5-4d1e-b234-d1503ecae152@suse.com>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN3PR01MB6179:EE_
x-ms-office365-filtering-correlation-id: 7bda92dc-a940-4c08-9e02-08df55e546c6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|4143699003|22082099003|18002099003|10067099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info:
 M+dWg8+0QVfc5A2GcocTSzfQPMraY52XZssiQ0ITR/AYQKyetoO5RdEn+EKkbSaVZhe/OSFOriIgnpLEJViv01HeTSJZhiPDZKLb3kMoky0aaBz3M/O4efQxzk673Ecfx3Ofm68x+GpHEUnJNSy+EoBMm/acADk4iXaDX7PVmeE4IPU/Uzroey/+GnHxIURFrGKGlwFaUoNMvJhwSj7meqkh2qJ+CE44xWGSgqnBZf8QZKMRwqwg/oEHA+kDXDpjhNBjW09dA7BV09X9+LfKAWkQNixcMwJqJYabfibArcQBmbOsmlfM3d8CPwjdrrZPMQm14st0uWLK1mshjC1L0ixDiCgvvKBNn+MpBbk1GMv6wiUzPCb6osH1WHQxDLENgwpHgAuoprXaEgiBaNe+6aLp2yhdIhufFX4ydAd/+B5Ix3wGc3tqKCqw7STsCsd2WURtY9LZtMpSvHkpU9oMmDQGcFmoYzDVCChikHZKomy37d1glG+omgJ+X5DqIx4yL1+beIuwbell0023rjo0xjBQrbHBD1SIxCKlAY4n4AxXvgbU/hBkYWxTr6/Y+ORRZiS3Jp6qb75Rw030CCMTyU9DYPcVXuaLs8Xj/GnLuH2yT/TY0dIUSj8I1xlls2ozrZhOSZcZ9LG60MGfA/rmugJT8IiZFDAU2Toz8n0FJHJJk9H8mdD783ksCZybAS2MgfvsL3mcJv5Y7Ux6g5CDB/DKrS5uhc6kuVZuHtHRjkA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(4143699003)(22082099003)(18002099003)(10067099003)(261022075727099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?lt5KyiqO5KG3mM4f7lWFfLWB2cqRyoLL3zd0MOcIHXEOcFbpp6P+lu9e7/?=
 =?iso-8859-1?Q?Jx1NGMdlq2wm8a3tHqJetoMwzitdayN+PfFCfLPTVruHi9OzEst1Mo8gcG?=
 =?iso-8859-1?Q?DDCg5+BqRDxGKBCvzk37FIewrnnwveODKKd/8Wz709YO8iEnRK/5RM6VVK?=
 =?iso-8859-1?Q?JYPbqMo0Ic3mV6F8lwmDYHMH2S0OjOgLBGrr91Hsfvm/1a86Zh1X+eBCTN?=
 =?iso-8859-1?Q?70RgU3hb4I8M8K6p+QleqerqsBXAUGfypThCeOBK8zr+bMSDQ4CksuUnEY?=
 =?iso-8859-1?Q?N6k5NJNqDVIONT+KgfBUaXulHix0Ii+7cnfPQsw7WIcaRWirhJwJdjKHae?=
 =?iso-8859-1?Q?0dOMPGyMtK2eVMQBxOX8cVM/qgNcT3zNeh/c/Yew276fpf147IdGkjiZU5?=
 =?iso-8859-1?Q?/P6YGg3EvizypksuJn0gZoKW72asTPBWnatL0cP8ETd7tBgaIwKZPtN2rh?=
 =?iso-8859-1?Q?3VZI/EuI6QONglLjS3aSdoVBDqsyJ5Rlx713IIiACxklFI/V2g4a8Mf53f?=
 =?iso-8859-1?Q?9B6IqUSdK5L9KVbUt8JPaaMnUWObyF0AupGoeVIc+aC6IuPBsFbJhpUHbG?=
 =?iso-8859-1?Q?1jlBbcwufUAlPfV+HfAH81KqMY4tzjy+Dzdnk8Z5d715GfYTbNMs25VcNv?=
 =?iso-8859-1?Q?O5cPFgq4EgQjhk4gwXB8kPgUkD4/fiCxnGyXsjJED4vNrhwzB6gKM5k8Sb?=
 =?iso-8859-1?Q?NN9x2MhzuxEHuqujCXls6CIU7Y9AhXDMybnpC1I3tDUuXtY4XNr7FLOaNb?=
 =?iso-8859-1?Q?I8KrcFgRjpDHV5rx2yao/yRkl7PpvC0Ac/dXwZYIQYpgmWQ5wS1yjjOyix?=
 =?iso-8859-1?Q?gaUwYfzW+nATo0m2UQTL0eQrx2P33uleiww7frlDGcMqsSElpTs+nw56MT?=
 =?iso-8859-1?Q?2qnMuf8hW11laAfHDhaMdn7ryApQWbryHeS8wW1nmK+cJ1E2mjAmfOIIQm?=
 =?iso-8859-1?Q?qpqD4DcF5rMjZzd420lPZI8mQxJdNA96MdwVCij8NxY48IPg1mdFN3dOmM?=
 =?iso-8859-1?Q?0S6p9smtrf9pmS3Cc8cAUeQmJdv+UrCnlX+8t/+yfnQ4CufQn8lqVqJOBE?=
 =?iso-8859-1?Q?3OZgHjDCIjx9/OqG5P5LcFNztbIm6wLYL9ijrolj7ZV8SLgAG/nprRQOZq?=
 =?iso-8859-1?Q?ff/Ef2uNfXPWcHqI3uI6NqDE9ytflQCWnTgNlyPCH1Nwb1NpBpe7eV8BQQ?=
 =?iso-8859-1?Q?wy0FDHaFlZ6B2gQFwwPfMc3HhTNhFDeRaZGPUM+7MAj99UTxoBL/VF4WKO?=
 =?iso-8859-1?Q?izwevxmh8i4gCuMBJ8PTAscEOyTwnDbIyN2Cn1W8Pm0dfhunfYmD0uXH7I?=
 =?iso-8859-1?Q?rQf7+7QEGv10tkyXBN7tMpVQtoC/IZQBVpfdPU3IIoe8VOTzFcwZWrptXF?=
 =?iso-8859-1?Q?AJ6bTBeavxfjMtnRxDxOegQD28GUGIUdtTamapITbci7fxPjbwza1C4MNl?=
 =?iso-8859-1?Q?2YArj4XqP85o2jYE34bLds3HX/MB0UPOvKreCEs2ALIJeQjAEzit8zHLHY?=
 =?iso-8859-1?Q?sMChyyMOdOAGstnCVCis/hJ1D4qQ6BxKHz4BITbSEGch/LkA5s+XJldBE6?=
 =?iso-8859-1?Q?8jPsR+kSQDFt7xPksbHWYMQTNlbLfg6PGTC+hgL7nOM9ROGl/y24Pr1S7g?=
 =?iso-8859-1?Q?EIg8SLs1SThUdhGBv9/rMlgIXY1Md9eqONHHX7hRDGfXS1DgXDw9OlTKdx?=
 =?iso-8859-1?Q?9BBliM3k49vmq1FM50vVR33pH4AVv+vd4wYQY67nM7q5VZRAaMCw7JWxy3?=
 =?iso-8859-1?Q?nlE9uDU1dPwC6/YnbYxNf9cDrwM63amwby8H5MF0sOo5WEh7IHX3jEzZ1+?=
 =?iso-8859-1?Q?9B8DZpMGenXtOZLFqt0kIpm4+lJec8VRq6wx9bwuD6m3QSVttbWz?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	mskaW0B4ga8EnQ0aKGKGF780rV6zjFatSPwta+kHO+8HdsLhJZ9owwYEhhJoJOEbo4fVkjiBtJEXfuLXyljk4b7CLW+jxHwjOph4yAGOpgbXSYz3M49fGIDoxrX7fUp246dd3d+qV/MvmpRt+uIjMHD5UFAA9leokq/q9UTJaTu1tbhtOhX51bKpeER6X6u5POCGbNcoNkZFcXZkUJncwjMhwrt49N5u5xywrD21fkjBRCXJi3jfnRnBcbxYA9PoX0U1Ivn89uJuwHqEXjG6wFqn/pV85FP1xzc+MU9mYw89FAJIku5UFw9IU6zIxqjj2NS/JyF6D3Tcc8gueupuvA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	TpqM9n7jRFLhP1VCaQaKfp2S3V/o2Etrjy66hCvSuamWfRh7FhJVdIF0ANFrB+uBT8MLyNQHrpPP8dXx9aad+4gPOxtTvPcg4tDKxMVPIqJD9cjMPY9Wy096xg+YlbBMbSXokWAw1rvH/CGn3cgv7AJbyUh29rwrTVezdv8lpAsYPDgUNa7w2LmsPEt54h+TadARjZrvZvVIlTvhb0pmj2SrSUW5xMlALo/k5KoVOz+9/x6ucq9DHL4YWtHz5uR7UkVH+1R+ct4oje4OCOLp8ydX9Kqt8F734J4PCTBNeqCIRGHN6CkDTCe/avwS4sZLdmvKzFeqixjFV5Dx0q4LHHAmKWz7WZUEYA1pt+GgRkvBPd3PMGmH/3XNv3hxTo3UD4kOVTx/182+iSBY0OsqsBIUYJcbwG9sk+WPCqwuT7q24J0IFHeS09vi0Ry/3WKnh2RtBx9N1GxXg4KAxCb7lqxoUonJB7KDwdXfBbWsHtcAjLj4NzskPCLTZjICD0z6vAvJmnhpoorKK/9msJ40OVznPzNZ3J0sWrAwOzawvMwTf57mox+d0VO4KQx/bqLUto7PbOcdJfAuzm1WrASYHDyA68JuFiQOzlFluOXmw2M=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bda92dc-a940-4c08-9e02-08df55e546c6
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 11:12:13.2987
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8zNB7ek2ZDiYY+PyaCo5ysMSyQonoaAvGKoRtQgEb5HGYyt+bf+ba3hcvGzz1Y7PSPkyVGCAyyKxv3dn9JEmAmIx1NxPXuR3XWfUvdSiO50=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN3PR01MB6179
X-TM-AS-ERS: 52.101.225.112-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30370.007
X-TMASE-Result: 10--8.893200-7.000000
X-TMASE-MatchedRID: VPleTT1nwdTwAGMWCC+TMdPUb12Zh8gTjxjxbeVCrbXQYgjs5Qo1AN7J
	/tehwO83Uze75dG8zFjtD1hdjAO56ic2IvSTD6lxSIWxwjSbWagnfL6KqKSjb/lF5y0mGO2bNXz
	pViNo0pHWW5rWg0Bo2V+k//co3YBu6LWWRS861V9rAlSpuYY8HaODSWu0oxbK+NSUwWhyV5ss4p
	Tvlj5EMI3g/heSzGVXSJBI9n9la6FaOxpgjiWHdYsAMg/4cQi8Qx3de6OWdUJ1VtSo1nsXdPshR
	xpxj5HZ69FVMWcoXw3pANbyKc9tZA==
X-TMASE-XGENCLOUD: 57b71460-8fdc-4e20-8846-c3a94f549af5-0-0-200-0
X-TM-Addin-Auth: Ced/5h5dc2/9Z3ppj93El2omHdWzNOr9omzzK7AuDe3hcGHqgBdodvm7Ure
	XVdo43grUI2LyVDQkhZiY2gGxmtj0IkR4GKgpDjL8BazgXaoU8PzAR50QgI0mi7anKsOrV3qbr3
	HSMSBwLIkTOooOgP3lneco90/FHUXuvmSPCnprHXUuOY/oDu5pxZps1G5V/jrUMyAh20I5UV+7K
	I5BWaIXicjl/2rud+1A+LIh5dRK4P2BO4UqA6fDN7lpif6vJM9/hesPQfj/zdpDCJ+NklCq6tKY
	7hMgeqoJ+Mbakcpv7KW1O3QaFQVEeTJR3Sqb9nrIkpmQskZnG2RH7s9fxA==.0ULCqPdikPSPn4
	BqVtlgQxlLIOkiw/i8E/Jrdm+kavCELs8S2I5hQU3d0MT/yEGVpbqLXJNRdj60AxTR2gDebCnLn
	eCVieioYDIMvA9ZnR6/eUyjC9f+XQI2+rniUd84r9C5wwjdWMnhmsHAApltS/7eaIjsZ7HGAUm0
	+EeF12gf1hmcy/Ck1eTJby3ykVfCp1IVlQXqTRF1mHBad67+Yt8bIAKtEzbcxKWsskKhLQthMui
	Td6Z37otbEtmtCVL77lP+FOfx9ByY3TUthbGp9CI6wZOD30jmZLgVlfO9ZbiEn0uSoFrbakYbjr
	lH42UGNtWK82M1Tv/wzQTkdHLK7g==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: A7960159D0846C32E7F6C5ACB791D149
X-purgate-ID: tlsNG-16d1c6/1796814741-F6A7477B-839E7B49/0/0
X-purgate-type: clean
X-purgate-size: 665
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 16:23, Jan Beulich wrote:=0A=
> min_t() is only marginally better than an open-coded cast. An approach I=
=0A=
> commonly use in such a situation is=0A=
>=0A=
>     boot_edd_info_nr =3D min(nr, EDD_INFO_MAX + 0U);=0A=
>=0A=
> Alternatively we could change EDD_INFO_MAX to=0A=
>=0A=
> #define EDD_INFO_MAX _AC(6, U)=0A=
>=0A=
> The former adjustment I'd be happy to make while committing; for the latt=
er=0A=
> I'd prefer a v3.=0A=
=0A=
Thanks!  Please go ahead with the min() change while committing.  I=0A=
built it with gcc and clang without warnings, and the generated code is=0A=
the same as with min_t().=0A=
=0A=
Anandu=0A=

