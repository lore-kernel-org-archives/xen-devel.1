Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5017C606A31F
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 14:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=rRUhMo+3
Received: from list by lists.xenproject.org with outflank-mailman.1549844.1722987 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh60L-0001NM-AS; Fri, 25 Dec 2026 14:10:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549844.1722987; Fri, 25 Dec 2026 14:10:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh60L-0001NE-6C; Fri, 25 Dec 2026 14:10:45 +0000
Received: by outflank-mailman (input) for mailman id 1549844;
 Fri, 25 Dec 2026 14:10:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xh60I-0001N7-KF
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 14:10:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh60H-004RXn-Hx
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 15:10:41 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2e78cf-8faa-0a2a0a5109dd-0a2a4502a2f0-40
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 15:10:40 +0100
Received: from [52.101.229.85]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2e795d-4900-0a2a45020019-3465e5557466-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 15:10:39 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS3P286MB1470.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:17b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 14:10:34 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Fri, 25 Dec 2026
 14:10:34 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vviS6Ki6f4RfsZ8xj7Evk7phB6A0+utMYDmySshTmw0bojyUaxxr+eZUgrzvkFkPxn/jUPFCvfUJDPH64sVPuR/69UCqxKwknyYSNTCRFAYG5ZgYnzT5k31LTYNWIveCIthkJ4ryAd3HHEelTMGJ5ZRD6f3LMXgv8hfmjxjOg7DCoDFG6iIAn0klIH+biqUYJPUkBcMMTL2kWl7/F25B3XkNKpGlLhvPMvIbWDOacr/rDJg5vjSTfpZmop7GJRUj0tA5WDVYHtsMPv9SSTXG0tuTjlmde1Ce04ynvgItlWA9hcqZQGJiy0puymvmXA4BIiZY+NWzwDP7VulrYLlXTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RucgqnPFyXCxHf6nV40rUM4fatDEVb7Bhy9Tt40NShk=;
 b=TUq4qJa+MmGsLGRjz63nMJZayYdy4Tl6fgobBodwLGI9XhWhXNMmHi3auMQrLxpiavMZSLS5M6w5H2VaatLKi/qkMpvkBLnqoVUnULllMEjrm0Vi3RoX2L3XdVg5JqFnx5fwpgZvJcSZcpSpIwaFEHHNEqX4NcT8QU/k8DnUvY5QF2qrpAiOFqGC+w3bYh81+TBsXuvAzAAacvCnSbc0I5oe39CYwpFXAl1AeXqhhT8X/v2cVr88HXD4kw69ckKqd/TTdMQTBcJYqRfdQO+QOjp2x/VzR/qacig5QJYoyT1S4JMaSIEPOXvzfRaEf3L+39HLrLoq/UUA/qC/wP56rA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RucgqnPFyXCxHf6nV40rUM4fatDEVb7Bhy9Tt40NShk=;
 b=rRUhMo+38oFgiMK5wa9hwHmHONR/xzD/VjrhPVRbEIg2JoJjWyVeIB7EXd2wfPXCC4y6HrTEgygGMsRi8jxHdLBrV4soH/nMkLwQL9yoea94jbwPynjxSP5bmZMNEte4hNihhKv78/Fnhq6/5oV8BoCBQHvUPqjwXpiYktSAn6I=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: RE: [PATCH v4 16/30] xen/arm: acpi: Support PXM values in dom0_nodes
 parameter
Thread-Topic: [PATCH v4 16/30] xen/arm: acpi: Support PXM values in dom0_nodes
 parameter
Thread-Index: AQHdkT2AJmOwr2A1d0GTktnh/A+9l7dpw+SAgAQMigA=
Date: Fri, 25 Dec 2026 14:10:34 +0000
Message-ID:
 <OS9P286MB7222A76224072C96953DB4368225A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-17-taka@valinux.co.jp>
 <28040b85-b0b8-ec9e-20bb-a24eda9d49a7@kernel.org>
In-Reply-To: <28040b85-b0b8-ec9e-20bb-a24eda9d49a7@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS3P286MB1470:EE_
x-ms-office365-filtering-correlation-id: c4223d5c-9c79-4eed-5c83-08df6290d79b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|261223233116899003|18002099003|22082099003|38070700021|261028144727099003|10067099003|261022105027099003|261021135927099003|261009223027099003|261026121527099003|261026140227099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 W3uc6yyxUGOcK+HnFj7NdRsjk0AZpL0gMndptLMp14DxJbwAiQqvl4H1+D/IhIeYFe+r8TS28YwSS7HOyrlKtxmg8fzO6kdPO4u4QBmFkCOU1yH1qyKcIwkgFwYstdUkAj3qnxETFUHlh+D+G84WnVcD3+ngvlMjmCyvCAQjowCdUeQt6qtb61fVB8OeSAENr3Fg9SQUevoBKrrx8IopBtCDFwKK7biOEZaPpo7c3N1Vws83DCsgv42P/4mjbyCN2LvHbR0d0TsNQgqM0DJLyB552kbWLycXTZWBUeOl/Cc1JBYibX2AlYwc+7KIku62YI9F1gJF20antVbVIBF4GfamQnsG09SCkZro1JkZasxyK4ikLHFYtdPn621i/ER/bA//exdXw9Xo3svCkrSAek493+WmsMDCDZUNsc/ERga3XoPAJEDl9TwY+ZCFyfhVd8hRtADgEWq7FB0wCPUy6yEzE/Fz42PI+3UfDNTMoKr6R6L1AxHIKv6YoafLYGstKQC1p+MHxc8QNwB1umUwFU+a9PREihHJlrKIU0h85t4xr/sHtHMMkSm5zSt6U1cRwS8eITmlBYsHbaZpgSP7tbYgnV6DK1EDztvUVVKIFgxZkXwMzUhgfYX0J6S7K3XM+7eRf/YGCqer7ZY9eg2j+upM/gCOqBJrZT3HvBOCX6X+aIPOGVHNGj6vRjJwTMaolDmPJt8D/5oSoiWVz9DErJUHRiHEst8oDB/qhsc5DsM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(261028144727099003)(10067099003)(261022105027099003)(261021135927099003)(261009223027099003)(261026121527099003)(261026140227099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Pr+/09Gy7Va3z4WfZACZvpajhXPeosLZngNPu69WpxpMGYfTd28wUkprL1qK?=
 =?us-ascii?Q?zaBuArUyOZAD9MA3bFdA+piohqWah4LzI0vB56AuLs+TtedVRjiZl0ugWj8f?=
 =?us-ascii?Q?/YN0eiS3JoG70tA4L6xE2t+jolhUWXA9ASLO9fRcWg9oJmQlQjptePBdvNgW?=
 =?us-ascii?Q?ZeGcOGkPaQBEejz19ffx/RRwOiLyo8ohhPb1/cd2wjKxcuiVFFh9A9IChI+Z?=
 =?us-ascii?Q?Pg2n/Raqf7FxQWV00lMOk3saz62fMSdGhqFB14JOnG9Ke9mYbP86/irwP0Za?=
 =?us-ascii?Q?GkbQwVDrzjP4Tr2j6Vx7o4200RDdlDZgcfBYaUEF2O7z6R+azFpN8I8y1YNb?=
 =?us-ascii?Q?AkgSk1RoF6QXVD5pKac0tqU9oJ4QnAdKuetV9MHshxNtXhLM7eSeVgi+iHVD?=
 =?us-ascii?Q?OjoECrvg0S1rUZ73PhITlPHnHwlG99NXd2lhCY5gSgnYbmJRD654DwWgyH7/?=
 =?us-ascii?Q?2KTZjlT2wyJAQL2WRWEEzqQcaqdEr3gVsb1PrwzeEt+ndOntpqJEZ2QcTb3C?=
 =?us-ascii?Q?fMLVTHz1H7+D6ZmJ15YQADzGqo1hqHYOPtRVH+2QEIeYArQW5Hy2OxsJXci8?=
 =?us-ascii?Q?KlGR/uAXezMX+iJAL1tFv40dHquVh13vyzRL6XASBzVUMNqbj5pepgyp6for?=
 =?us-ascii?Q?91BEAZ2sncmVw8n0FSfdt7kKjZJmhAmTL+tj9MGA6bAKnTMCBn7ZfIBM/hm2?=
 =?us-ascii?Q?nSVDkWikyhsGCGPPvwY+FxyrTKUzQ29VJfpYY9t9HSE+wIZ3R67C4jh/97Uq?=
 =?us-ascii?Q?Fbe8Pm01wtGkodkEDrG8f1RNMJNX3vBEVU0vKMdh4Q9CB2vh7gyGDnFF/rd1?=
 =?us-ascii?Q?OrzvD8IPzOygs46+PxfxDxe6Fi3wWxHKbiPyGLKmFw1592y++8mD6NCC19hj?=
 =?us-ascii?Q?tNodFcqemIDLqDOJ+b4wM8brIK8iBViB6pChIfQfXNvHGN4aW7gL2KgF7o1i?=
 =?us-ascii?Q?bucmkviYfRYCTaTH+ZPT4zg1sMzY4OdljY0x/LKTc2CagnL4wo/noFbagmwE?=
 =?us-ascii?Q?pmaieLxw6CeMfIxbexZYUUlY07vlo3Rdup+GmS5bNNP15DgFoX8ndV1giKgz?=
 =?us-ascii?Q?GYzaqd3TXIUrSD5qa22SLID4wHkPBaF0EVWSRlWAB6RyeAKzBJL/ttRKrsSh?=
 =?us-ascii?Q?4AF2WkrDJQHXM3idj15TR+z7IOqWoAM7cwZ0j9pDNW3s1gQaBGuMRxnRvbd4?=
 =?us-ascii?Q?ldFt3I3T7FTb8yUYfdPvym2qPWwsjxO7tJKQoLfOcdWq8PsV7JlZJdNWxqUS?=
 =?us-ascii?Q?9Ava8jjTe1LBOUvGh1KnufAudMoPhrFKGWdYxBW4etW+ZSjGLaOLMN4NbwKm?=
 =?us-ascii?Q?VGpb1wE4RL1BpH29GynGT4mgeLL4TwEg3A5WMEDwQq74UPrN7quNL9z0rxSR?=
 =?us-ascii?Q?yQeNksfMQlznFrr0jFusHLwbKXxUYzHwemc07CyAljSAwGZCh/Ptc8OAIIuK?=
 =?us-ascii?Q?fZjrXKbKw6s6gKL6LaV1WszS4hoGMlgQOcTo9JjhwMb0pId21bA/3p1k+89C?=
 =?us-ascii?Q?1reN4GxoR9GpMiPIZ60W4rKQ0DRYqeObrRgycoY4WGUs48u6jjtWIjJC+ebE?=
 =?us-ascii?Q?5UKO2TH899OXPQ5YaCL7syTNsnhOdtcqWkSv3qolfelxNAQ9ISKfKJSrzBjm?=
 =?us-ascii?Q?pf4+pzDOmkztuhlOEYIDQ/+bcD1DEphSjjSnqZz6bQp2j34nOCJxdVp+5/QX?=
 =?us-ascii?Q?gzY6ubT/mqLfPI3jycw/gQOEhsyDVuCiSOhgzsoElVeaCvGS?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: c4223d5c-9c79-4eed-5c83-08df6290d79b
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 14:10:34.1644
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mCGK0H+71J8ThChXMmHDFYl/yvROKqXYCkqZCsW/zr1911vZHbz6OvPaOb2jgFfdh021rXDGk1nrZu4L81tn2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3P286MB1470
X-purgate-ID: tlsNG-720697/1798207840-F3B9F6C6-2088C920/0/0
X-purgate-type: clean
X-purgate-size: 1001
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > --- a/xen/arch/arm/domain_build.c
> > +++ b/xen/arch/arm/domain_build.c
> > @@ -2135,6 +2135,22 @@ void __init create_dom0(void)
> >      if ( llc_coloring_enabled && (rc =3D dom0_set_llc_colors(dom0)) )
> >          panic("Error initializing LLC coloring for %pd (rc =3D %d)\n",=
 dom0,
> rc);
> >
> > +#ifdef CONFIG_ACPI_NUMA
> > +    if ( !acpi_disabled )
> > +    {
> > +        nodemask_t dom0_pxms =3D dom0_nodes;
> > +        unsigned int pxm;
> > +
> > +        nodes_clear(dom0_nodes);
> > +        for_each_node_mask(pxm, dom0_pxms)
>=20
> pxm are 32-bit values and need not be below MAX_NUMNODES, but
> parse_dom0_nodes() rejects anything >=3D MAX_NUMNODES before they get
> here, so e.g. dom0_nodes=3D100 is refused although pxm 100 is valid.
>=20
> Please store the raw values in an array, as x86 does with
> dom0_pxms[], and convert them here: pxm_to_node() on ACPI, the
> number as a node ID on DT.

Okay.

Thank you,
Hirokazu Takahashi.

