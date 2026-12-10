Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47409606A325
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=QD/7Twtb
Received: from list by lists.xenproject.org with outflank-mailman.1521886.1709419 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgqK-0005Xz-S3; Thu, 10 Dec 2026 16:18:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521886.1709419; Thu, 10 Dec 2026 16:18:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgqK-0005Xm-MC; Thu, 10 Dec 2026 16:18:04 +0000
Received: by outflank-mailman (input) for mailman id 1521886;
 Thu, 10 Dec 2026 16:18:02 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Oleksii_Moisieiev@epam.com>) id 1xbgqI-000563-F9
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:18:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbgqH-006S99-KX
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:18:01 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Oleksii_Moisieiev@epam.com>)
 id 6b1ad0b6-bab6-0a2a0a5309dd-0a2a450cb9b0-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:18:01 +0100
Received: from [52.101.70.135]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Oleksii_Moisieiev@epam.com>)
 id 6b1ad0b9-f479-0a2a450c0019-346546874092-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:18:01 +0100
Received: from GVXPR03MB11113.eurprd03.prod.outlook.com
 (2603:10a6:150:2a9::22) by DBAPR03MB6487.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 16:17:59 +0000
Received: from GVXPR03MB11113.eurprd03.prod.outlook.com
 ([fe80::13a1:97f6:9d2b:f8cf]) by GVXPR03MB11113.eurprd03.prod.outlook.com
 ([fe80::13a1:97f6:9d2b:f8cf%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:17:58 +0000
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
 b=HJg8FZkvZM1TyLWHf2WAOUH8lCCxHRIaYQg9qCtrULN/sD+JN7gvRa43IsN/6fQLAbHTYWuwBAPywipphK+cFfYp8AMN59dYcowQq3I7tmibyYsdvcXAJJ3/tjrV7qd8SHuEoybYN6LgsEnjt5sC/f7/YihHhnVS6B7WZ9nQRQlW5MYX+g+9gu9y8ORP8FMXb0KpuwhbLHvIIpE46/diHjYX2is+aPlq5grZTaPNx2Ymd24g+S/jfqt/ykbv+iWJ5Bj8z/dHXJjahpuzkn86yTBRdiWl2WrZf5zwnAy91QUEKD0JnbC08+0mTfbkL5C63+o3m/ktuGGPmeLlU9AVKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L/x+NAj6yVydu0mZ7PONHU9Z8zn0wV4T6kJsgpPO1gs=;
 b=Ej3acjfiiEEMJRHIIjpMDDoWGUaxnt7xxLdYazN3rZRto9QCcThV+z6Hk/GNCG90uBt5Qx8PrLGiP7bt0ZgXwCSFCa1UanOn+KZAl9jAlTJCYBASPljafSL4OVSM8Aj6xdBTwJBO7pk9rPPYknhSaQ9i32l0B8VCrXrJ3ItFUhwsci/jo0C6XtusS6L72ur/RZ8eC2EKwbwypmmjmiut45UaWFz/JDqe8D2f7cwx9reb9m3FISHAlt7wrU6GsPxf6LrqWUPVGvj1v+GB08QbACMHbQo2ScXOZnv9qtb1exQBSPxB5fs7ucZ77iyWZXjZLRKmhDZPTFeF0PlwfEo7vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L/x+NAj6yVydu0mZ7PONHU9Z8zn0wV4T6kJsgpPO1gs=;
 b=QD/7Twtb8SQu6WKufYjdsrMwHZQHzHYmtDQHrD82UNuEk7VCTtdHw62L3OgSM5gO5iuVdw3E0W+hZAkINnl4sPaijJBDaD3/4PD+eXlnU+IXHJZvOH1QO73KHHbcoDN0Tsu1igKWa1v2WGeri31YoGJURkFpDRmVD6AuJxoJArUCr2gpE3a20ifxTjYThfKIO5qef4i6TrPuugnlHVlXduW7oYjvFPCORKKP8flY1OXgSH0H16gWypj3f1LWHxCtmvQJ5uV8WGkrVhuW8wAdQixLL9XKbZItvaFSqWLZ/L9zNzo1gQDc7ijsR08cv+/wLoufcw31mCLWgDG8ZCrf4g==
From: Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Bertrand Marquis <bertrand.marquis@arm.com>,
	George Dunlap <gwd@xenproject.org>, Jan Beulich <jbeulich@suse.com>, Juergen
 Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, "michal.orzel |
 Guest" <michal.orzel@amd.com>, Nick Rosbrook <enr0n@ubuntu.com>, Oleksii
 Moisieiev <Oleksii_Moisieiev@epam.com>, =?iso-8859-1?Q?Roger_Pau_Monn=E9?=
	<roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Grygorii Strashko
	<grygorii_strashko@epam.com>
Subject: [PATCH v17 5/6] tools/xl/libxl: wire up SCMI SMC multi-agent
 configuration
Thread-Topic: [PATCH v17 5/6] tools/xl/libxl: wire up SCMI SMC multi-agent
 configuration
Thread-Index: AQHdiMIFHvQZZqr+6UmzfF/GeNNGzw==
Date: Thu, 10 Dec 2026 16:17:58 +0000
Message-ID:
 <3489dcce2847425446cbae12f210b2e62f107420.1796919361.git.oleksii_moisieiev@epam.com>
References: <cover.1796919361.git.oleksii_moisieiev@epam.com>
In-Reply-To: <cover.1796919361.git.oleksii_moisieiev@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: GVXPR03MB11113:EE_|DBAPR03MB6487:EE_
x-ms-publictraffictype: Email
client-request-id: 0fe086de-bd71-474a-b627-27160c6c2a8f
request-id: d7dd1a53-5ae7-4db2-e03f-08df56d927f9
x-ms-office365-filtering-correlation-id: d7dd1a53-5ae7-4db2-e03f-08df56d927f9
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|11063799006|56012099006|18002099003|6133799003|38070700021|22082099003|261026140227099003|261021121427099003|10067099003|261026121527099003|261022105027099003|261028144727099003|261009223027099003|261021123027099003|261102123227099003|261022075727099003;
x-microsoft-antispam-message-info:
 M73lLEJc+ppPC39V++x/VJWIIrzo4aqODOjWYgmuLr4sVoV8FMrWEXd7xS/I0pzUarWGCP1I5ePkDfnuTMdF8ahRUrUzpSV4QrHbjuLQahzCdBr91F3rOYtAoTjI2nKpp41OBbHefHfNGCI30qJTivvaQ4SvH2tKnPFEgLr3OjSGXOAjnDC5LaNIgCmFJX3oomMi/4+JxtGGFCHqWdsHAVyk1SsLbhhGTvREP+5i0DlCSCoISsZfpvKeuAaFLGIJqrvFjh7/nVU38Ik6z14Nqc14cu+ysfhStqWngDiSgExpzBOZXvbiHLFEoG2fwNeqG7MP3U5GPIOZOQXeaHdS5DStU2n0jW5N5x9BxD2B2hhs6Cx6FAJotjsuTmXKHSuroywMj8ySWgJHtYkjix4p+TDu8Qi6fF6aHf/d2Nkl+riQiKLRkbG7oWcdXpRLUxuY8L/8x0BuDySPWOMDhdFFsIrmroDchmbfnK1Z2KMuQOYUzw/g5CIRD0rxv6RJDbEvcm75SavJJodrLvdDSBF+qGe2XJV+Jzf5uOZzjQTkPTSIsogWFFFjgQsqCG0knPxGh4C/RsGPxxxXfeTy9D+3rgYhSLVUC/aRrG0gLdlOYIyGbzNFMRT0rmqLgDQNJzSCJ82VcCjGfZGqyPuP1KsSjpZmY+QcRZwj860pujTP93TGIR7jyjj7TrYVuZNVirg71rQXpC5ZA4/G8UzQSCABJ6Lip2TqDaE1e7YHYic03Ck=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(11063799006)(56012099006)(18002099003)(6133799003)(38070700021)(22082099003)(261026140227099003)(261021121427099003)(10067099003)(261026121527099003)(261022105027099003)(261028144727099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?MbkeidJzp3oznpndvuOIxZa9xbdOzx4TX0XHgmJ/uCP+5Avrwj8O/Q4F96?=
 =?iso-8859-1?Q?QqJQA8uG0qmlTsvLRVfaowmZG3q9YUbqcN4hRDShPVVuBt07TJeE1ZLUcX?=
 =?iso-8859-1?Q?hh98uplrbzOaULl9XKNtYn1z+aluAhxL4oW1yJ+uCkIiBtVvgG9mAVotVu?=
 =?iso-8859-1?Q?XnM/wBGOh4RR3fosXuTtzt5uRclHRyowJmouqFYOXvflU6Su2WT6hlRiO6?=
 =?iso-8859-1?Q?IbpAPfn5x4+miyogni+UIfubOlvrYqz3sZBt5CyUxx1qxKxDRZ521TUz9R?=
 =?iso-8859-1?Q?IycpQB0vR4CKLQnRwHmRMx5u5ZKcHRSUgybZ9OZyrVqDRLY7VgDUJM/+JU?=
 =?iso-8859-1?Q?LP77Day/z4PK4j+hlLXOxCYtOEOd+C/sRNddQlAa4tuECT064rLaZLafFq?=
 =?iso-8859-1?Q?hho6IFK6ftB+qC6rvOhbYxruaI69COi1h/mvoE3XPx9Us4eYqa7h8KINvb?=
 =?iso-8859-1?Q?KxrReIO7of3FnxFAc+keFs1QhuR3Mh0JI1+PZm2PwhO2m4iSZat1OwINhn?=
 =?iso-8859-1?Q?BgNbedyl0wkSfqWT4J2xE4AvP9B/YgGJ9A502bGmR+UpjnpAKe/xW9XJ4t?=
 =?iso-8859-1?Q?5/dcK7dQ62ToPdaccV14rBLV60p97ngcr/8PwkgmHrnFA6wnHgpezcRjwX?=
 =?iso-8859-1?Q?CmNobWc2dJsM1BV71w64gga9CCAzMC3G5BxjyIjzPQYVJuPUDRFWQRoTwt?=
 =?iso-8859-1?Q?sjmeOBX0zm6RGYpIGPPg2x7ZnM0LM5mE5mI9QGMMaXDNWIHNXa80rirCHG?=
 =?iso-8859-1?Q?wKHfZJbZGGGFX1MJU8cq8IHAv7iq66jGJpYYhokjxmK4SjwXRGtlrxth8n?=
 =?iso-8859-1?Q?gLQP/ACADeMfPCa0yNxAOoiRzK1jzWrPdCPTqt9sHKRza2K4wxQDlFONd+?=
 =?iso-8859-1?Q?A9hO3J3sU6vkjU5zVwi/Y3UIDrHt9JWqY5WsifjXB4mheP8O1rM4h/6Wa2?=
 =?iso-8859-1?Q?CxRhwPscbqqu3qT2IWaGJVJeW0jDPyJGGFq98vZXACNPypGaxUJ/zyD3fk?=
 =?iso-8859-1?Q?nUEjXfZxf+26Vrehz4RHVyxhC0xtVvBsQZFGB0m0qIP2kgOj6E9eszNyvJ?=
 =?iso-8859-1?Q?OfvvrzCz8IdzjTrgkEa4+OSKFczT6V4QSwQW+kvYAfHUUDTJeg6Zvvayj0?=
 =?iso-8859-1?Q?BjjLYu1L1PfL/LOUcVVlZlU0VL7p4Bx4JScQSIF707txe0qHqaYpXTjFwq?=
 =?iso-8859-1?Q?d3C08lo6mnNDFNi1CwPsHgsJxTicj+19t37iFFebVig7yiAm92lGGtUCCE?=
 =?iso-8859-1?Q?2OkbjRcLy2ElSZrAW3Kzt+lDI0tVzy2N2NaJfR5uM3c5za7C8mcEfw7cK6?=
 =?iso-8859-1?Q?tytEUpY/bTroPtHxEdM/8+z3fEzF3pnaQQFUZJA24CkikMilC1TZ6W8BlC?=
 =?iso-8859-1?Q?s7xtGYyqAb0IWOEOlhLObUrn7YLQF2urfoFf6GiC1vyJm+T92Ml8WAQG8g?=
 =?iso-8859-1?Q?tFZn0Vn5TWvcIi7CwmOQ0PJfQOaTViZ5hMDlcn6+mJIBWwijGqOq/QE3GF?=
 =?iso-8859-1?Q?+z0rvgXAZeyJpGhsAihIxpzB9SLhpdj3YAV5E2nQtqNYymKh4jlt6X5kWT?=
 =?iso-8859-1?Q?0MYihE35ckcuGhdPALP8meroRT8Ll8kmI+tDKv6B7Hks6W7b8tAhHEAAxe?=
 =?iso-8859-1?Q?5y79thUzr7PucdOGHq/hC+4cRJs5qh/hvHnOzr18SZ6Y3aGfsqBT2nJnN5?=
 =?iso-8859-1?Q?KdWsZ1qEI0oXhMg83U4MuFggimg+qh0UJLuDvFWqxKGaOAbe8sfacssrAc?=
 =?iso-8859-1?Q?IEKt2RB8eY6vfZYMGb+ChfrQHiO6Me8i4e7gfeeP0g8njiXHrBpH4eQsbH?=
 =?iso-8859-1?Q?lHnmEBuubTMoiRxLGgMKNHK2w/a3zRQ=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GVXPR03MB11113.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7dd1a53-5ae7-4db2-e03f-08df56d927f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 16:17:58.7966
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EUYblR1EJBlRRlrSGrVRsPm4XxmD1HxQjxyLqNSvWIXe/JTuWFwsaXn5X+JgHbUlgVlbnQgRIvpjy5WqSK2bNM13OCfraLd0mlSXIzpRpsc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR03MB6487
X-purgate-ID: tlsNG-d25034/1796919481-026DEA5B-86C9FBDC/0/0
X-purgate-type: clean
X-purgate-size: 8803
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Plumb the SCMI SMC multi-agent type through the toolstack:

- Extend libxl_arm_sci_type enumeration with scmi_smc_multiagent (value 2)
- Add agent_id field to libxl_arm_sci structure for per-domain agent assign=
ment
- Update libxl_arm.c to translate libxl config to XEN_DOMCTL_CONFIG_ARM_SCI=
_SCMI_SMC_MA
  and pass agent_id to the hypervisor via xen_domctl_createdomain
- Add xl.cfg parsing for arm_sci=3D"type=3Dscmi_smc_multiagent,agent_id=3DN=
"
- Document the new xl.cfg options in xl.cfg.5.pod.in

This completes the userspace side of multi-agent SCMI, allowing xl create
and dom0less configurations to assign unique agent_id values to domains.

Signed-off-by: Grygorii Strashko <grygorii_strashko@epam.com>
Signed-off-by: Oleksii Moisieiev <oleksii_moisieiev@epam.com>
Reviewed-by: Anthony PERARD <anthony.perard@vates.tech>
---

Changes in v17:
- fix "Series-changes 12:" to "Series-changes: 12" so it is parsed as chang=
es
  and kept out of the commit message
- drop the spaces inside the parentheses of the agent_id range check
- regenerate the Go bindings for the IDL change
- add Anthony's R-b

Changes in v12:
- reject agent_id in xl.cfg when the ARM_SCI type is not
  scmi_smc_multiagent, instead of parsing it and discarding it
- perform the check after the option loop, as type and agent_id may be
  given in either order

Changes in v11:
- Fix agent_id documentation: clarify it applies to SCMI SMC
multi-agent support only, not plain SCMI SMC (reviewer feedback)
- Remove "non-zero" from agent_id description to match accepted
range [0..254]
- Remove "UINT8_MAX (255) is treated as invalid" from user
documentation as unnecessary implementation detail
- Add LIBXL_HAVE_SCMI_SMC_MULTIAGENT feature macro in libxl.h to
advertise the new scmi_smc_multiagent type and agent_id field
- Add agent_id validation in
libxl__arch_domain_build_info_setdefault() to reject invalid values at
the libxl level, not only in xl

Changes in v10:
- Split hypervisor and toolstack changes into separate commits

 docs/man/xl.cfg.5.pod.in             | 13 +++++++++++++
 tools/golang/xenlight/helpers.gen.go |  2 ++
 tools/golang/xenlight/types.gen.go   |  2 ++
 tools/include/libxl.h                |  8 ++++++++
 tools/libs/light/libxl_arm.c         | 13 +++++++++++++
 tools/libs/light/libxl_types.idl     |  4 +++-
 tools/xl/xl_parse.c                  | 27 +++++++++++++++++++++++++++
 7 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/docs/man/xl.cfg.5.pod.in b/docs/man/xl.cfg.5.pod.in
index f36288b907..158ffb3ec5 100644
--- a/docs/man/xl.cfg.5.pod.in
+++ b/docs/man/xl.cfg.5.pod.in
@@ -3184,8 +3184,21 @@ single SCMI OSPM agent support.
 Should be used together with B<scmi-smc-passthrough> Xen command line
 option.
=20
+=3Ditem B<scmi_smc_multiagent>
+
+Enables ARM SCMI SMC multi-agent support for the guest by enabling SCMI ov=
er
+SMC calls forwarding from domain to the EL3 firmware (like Trusted Firmwar=
e-A)
+with a multi SCMI OSPM agent support. The SCMI B<agent_id> should be
+specified for the guest.
+
 =3Dback
=20
+=3Ditem B<agent_id=3DNUMBER>
+
+Specifies an ARM SCI agent id for the guest. This option is mandatory
+if the SCMI SMC multi-agent support is enabled for the guest. The agent id=
s of
+domains existing on a single host must be unique and in the range [0..254]=
.
+
 =3Dback
=20
 =3Dback
diff --git a/tools/golang/xenlight/helpers.gen.go b/tools/golang/xenlight/h=
elpers.gen.go
index 6ab23a708f..64abd50cd7 100644
--- a/tools/golang/xenlight/helpers.gen.go
+++ b/tools/golang/xenlight/helpers.gen.go
@@ -954,6 +954,7 @@ return &x, nil}
=20
 func (x *ArmSci) fromC(xc *C.libxl_arm_sci) error {
  x.Type =3D ArmSciType(xc._type)
+x.AgentId =3D byte(xc.agent_id)
=20
  return nil}
=20
@@ -963,6 +964,7 @@ C.libxl_arm_sci_dispose(xc)}
 }()
=20
 xc._type =3D C.libxl_arm_sci_type(x.Type)
+xc.agent_id =3D C.uint8_t(x.AgentId)
=20
  return nil
  }
diff --git a/tools/golang/xenlight/types.gen.go b/tools/golang/xenlight/typ=
es.gen.go
index 39bf9962d1..702e302e9a 100644
--- a/tools/golang/xenlight/types.gen.go
+++ b/tools/golang/xenlight/types.gen.go
@@ -525,10 +525,12 @@ type ArmSciType int
 const(
 ArmSciTypeNone ArmSciType =3D 0
 ArmSciTypeScmiSmc ArmSciType =3D 1
+ArmSciTypeScmiSmcMultiagent ArmSciType =3D 2
 )
=20
 type ArmSci struct {
 Type ArmSciType
+AgentId byte
 }
=20
 type RdmReserve struct {
diff --git a/tools/include/libxl.h b/tools/include/libxl.h
index d294fb36bd..be25f23288 100644
--- a/tools/include/libxl.h
+++ b/tools/include/libxl.h
@@ -326,6 +326,14 @@
  */
 #define LIBXL_HAVE_BUILDINFO_ARCH_ARM_SCI 1
=20
+/*
+ * LIBXL_HAVE_SCMI_SMC_MULTIAGENT indicates that the
+ * LIBXL_ARM_SCI_TYPE_SCMI_SMC_MULTIAGENT value is available in the
+ * libxl_arm_sci_type enumeration and the agent_id field is available
+ * in the libxl_arm_sci structure.
+ */
+#define LIBXL_HAVE_SCMI_SMC_MULTIAGENT 1
+
 /*
  * LIBXL_HAVE_SOFT_RESET indicates that libxl supports performing
  * 'soft reset' for domains and there is 'soft_reset' shutdown reason
diff --git a/tools/libs/light/libxl_arm.c b/tools/libs/light/libxl_arm.c
index aa8fa852fc..f92922abea 100644
--- a/tools/libs/light/libxl_arm.c
+++ b/tools/libs/light/libxl_arm.c
@@ -237,6 +237,10 @@ int libxl__arch_domain_prepare_config(libxl__gc *gc,
     case LIBXL_ARM_SCI_TYPE_SCMI_SMC:
         config->arch.arm_sci_type =3D XEN_DOMCTL_CONFIG_ARM_SCI_SCMI_SMC;
         break;
+    case LIBXL_ARM_SCI_TYPE_SCMI_SMC_MULTIAGENT:
+        config->arch.arm_sci_type =3D XEN_DOMCTL_CONFIG_ARM_SCI_SCMI_SMC_M=
A;
+        config->arch.arm_sci_agent_id =3D d_config->b_info.arch_arm.arm_sc=
i.agent_id;
+        break;
     default:
         LOG(ERROR, "Unknown ARM_SCI type %d",
             d_config->b_info.arch_arm.arm_sci.type);
@@ -1897,6 +1901,15 @@ int libxl__arch_domain_build_info_setdefault(libxl__=
gc *gc,
         }
     }
=20
+    /* Sanitise ARM SCI agent_id parameter */
+    if (b_info->arch_arm.arm_sci.type =3D=3D LIBXL_ARM_SCI_TYPE_SCMI_SMC_M=
ULTIAGENT &&
+        b_info->arch_arm.arm_sci.agent_id >=3D UINT8_MAX) {
+        LOG(ERROR,
+            "Invalid ARM SCI agent_id: %u. Valid range is [0..254]",
+            b_info->arch_arm.arm_sci.agent_id);
+        return ERROR_FAIL;
+    }
+
     if (b_info->type !=3D LIBXL_DOMAIN_TYPE_PV)
         return 0;
=20
diff --git a/tools/libs/light/libxl_types.idl b/tools/libs/light/libxl_type=
s.idl
index d819955108..9b38c8f6de 100644
--- a/tools/libs/light/libxl_types.idl
+++ b/tools/libs/light/libxl_types.idl
@@ -555,11 +555,13 @@ libxl_sve_type =3D Enumeration("sve_type", [
=20
 libxl_arm_sci_type =3D Enumeration("arm_sci_type", [
     (0, "none"),
-    (1, "scmi_smc")
+    (1, "scmi_smc"),
+    (2, "scmi_smc_multiagent")
     ], init_val =3D "LIBXL_ARM_SCI_TYPE_NONE")
=20
 libxl_arm_sci =3D Struct("arm_sci", [
     ("type", libxl_arm_sci_type),
+    ("agent_id", uint8)
     ])
=20
 libxl_rdm_reserve =3D Struct("rdm_reserve", [
diff --git a/tools/xl/xl_parse.c b/tools/xl/xl_parse.c
index 01783731b5..8ed2b4d6da 100644
--- a/tools/xl/xl_parse.c
+++ b/tools/xl/xl_parse.c
@@ -1290,6 +1290,7 @@ static int parse_arm_sci_config(XLU_Config *cfg, libx=
l_arm_sci *arm_sci,
                                 const char *str)
 {
     int ret =3D 0;
+    int agent_id_set =3D 0;
     char *buf2, *ptr;
     char *oparg;
=20
@@ -1308,9 +1309,35 @@ static int parse_arm_sci_config(XLU_Config *cfg, lib=
xl_arm_sci *arm_sci,
             }
         }
=20
+        if (MATCH_OPTION("agent_id", ptr, oparg)) {
+            unsigned long val =3D parse_ulong(oparg);
+
+            if (val >=3D UINT8_MAX) {
+                fprintf(stderr, "An invalid ARM_SCI agent_id specified (%l=
u). Valid range [0..254]\n",
+                        val);
+                ret =3D ERROR_INVAL;
+                goto out;
+            }
+            arm_sci->agent_id =3D val;
+            agent_id_set =3D 1;
+        }
+
         ptr =3D strtok(NULL, ",");
     }
=20
+    /*
+     * agent_id only means something to the multi-agent driver, and
+     * libxl__arch_domain_prepare_config() only reads it for that type.
+     * Reject it elsewhere instead of silently dropping it. The check is d=
one
+     * after the loop because the options may be given in any order.
+     */
+    if (agent_id_set &&
+        arm_sci->type !=3D LIBXL_ARM_SCI_TYPE_SCMI_SMC_MULTIAGENT) {
+        fprintf(stderr,
+                "ARM_SCI agent_id is only supported with type=3Dscmi_smc_m=
ultiagent\n");
+        ret =3D ERROR_INVAL;
+    }
+
 out:
     free(buf2);
     return ret;
--=20
2.43.0

