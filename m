Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E423606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=WccKPLEV
Received: from list by lists.xenproject.org with outflank-mailman.1521888.1709432 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgqL-0005lM-Ri; Thu, 10 Dec 2026 16:18:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521888.1709432; Thu, 10 Dec 2026 16:18:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgqL-0005iu-J3; Thu, 10 Dec 2026 16:18:05 +0000
Received: by outflank-mailman (input) for mailman id 1521888;
 Thu, 10 Dec 2026 16:18:04 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Oleksii_Moisieiev@epam.com>) id 1xbgqK-0005WL-5Q
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:18:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbgqJ-006S7d-IN
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:18:03 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Oleksii_Moisieiev@epam.com>)
 id 6b1ad0b2-2eae-0a2a0a5409dd-0a2a450b8e08-20
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:18:03 +0100
Received: from [40.107.159.81]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Oleksii_Moisieiev@epam.com>)
 id 6b1ad0bb-b7e8-0a2a450b0019-286b9f51e184-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:18:03 +0100
Received: from GVXPR03MB11113.eurprd03.prod.outlook.com
 (2603:10a6:150:2a9::22) by DB4PR03MB9436.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 16:17:56 +0000
Received: from GVXPR03MB11113.eurprd03.prod.outlook.com
 ([fe80::13a1:97f6:9d2b:f8cf]) by GVXPR03MB11113.eurprd03.prod.outlook.com
 ([fe80::13a1:97f6:9d2b:f8cf%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:17:56 +0000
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
 b=aYZtBQdVpBq2lUHCHJFfvz09eMjk3WocIRpKSsHJz3VBXCILuGnMrKuzdxoqeQ+PSGgsc/BT25idreJRNec2rVxfnClFNn2d4rp4yZ6mytQVCal06WSZTH5j3ySisjPsli2L361eku3bWvKV06oZiwZiY0fEnABtt3gqtU2YxuLxwyrbYNXF1htENnONu9D29ik1aH407tpMUn2IwQY5U//NIP4aARRhMXqmxTfnZnW25gwsOkrN9nFRRE8qrSrEa4tECpo7lEmvhdja1ppmXsFQ7qbaAl2fKVp08cKH9ICWkjGzg1o3JK45eev6ofEx8fzN+ZsTmf8SZQrit47VYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HaPlyiQF1WAzVJ67Z+NxO+5WCG19GCRvpAl3HPh9kPA=;
 b=Q9jsDSOp4KHT5l2JZqdpLIYm/6rED81oTtKI3UpXL9jAUZNsFQ/THxPKDb8LEW936dkVo6mPViihqF8/yC86SLOeaS24JxmAcN8co5oLkZo8lzhy64H4TrKP6NxZ8WB6LVA1SdfVay+2FSDnWgMDntQMtHD8A0ba0mcEE1ESrfx9+KXWRH0tXom3T14mSNW3ZySGQiK757zBXBrpLuQnVvvTrsDzBaix5GTWfe9yGqwjEoj1MtsNiJ+ut1mKycRk4JWcyxv2HgCmv8wKvSXnc+GoYi6C+XnWeWGtHdCDlu3yJE6Ommqejan62LyRxBd6r1jx5PIuAXxIuS05Mb7aqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HaPlyiQF1WAzVJ67Z+NxO+5WCG19GCRvpAl3HPh9kPA=;
 b=WccKPLEVoi6ffMWT7XL8qr5fs4vgjEDbVtXW+wBvxRKAaIA52APDXOxst6ZwizSkn2A8GkNiQBvN+We0pSznph1mTwLzcHA5qoRezBWWLBmQs0U6yvn+WaN+gNkYX78szzs5oKvXnxgqg74veWMWCsLq6zha8y+xfE6614mrRxbYIhRvzo7+NHs6IdK27dtut6LZEUu/oEpZJXizG79cNPSzN6yiHrZ2MCSBrrn305Ce2IETvJk17RL9Fchr0JVqZtZsRz72jMVoAjXLZYDYfcExPXaoEqFfXTUhEPJsC71VoStJkYtMXR3+6V9wHhUcg1JuGCCg5v/ye/X8qeCHgw==
From: Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Bertrand Marquis <bertrand.marquis@arm.com>,
	George Dunlap <gwd@xenproject.org>, Jan Beulich <jbeulich@suse.com>, Juergen
 Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, "michal.orzel |
 Guest" <michal.orzel@amd.com>, Nick Rosbrook <enr0n@ubuntu.com>, Oleksii
 Moisieiev <Oleksii_Moisieiev@epam.com>, =?iso-8859-1?Q?Roger_Pau_Monn=E9?=
	<roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v17 2/6] xen: arm: smccc: add INVALID_PARAMETER error code
Thread-Topic: [PATCH v17 2/6] xen: arm: smccc: add INVALID_PARAMETER error
 code
Thread-Index: AQHdiMIEjvcea0j8cU6N68mT3eJHHg==
Date: Thu, 10 Dec 2026 16:17:56 +0000
Message-ID:
 <12ac8cfab2ac3686877a0eeadc40582a8d2d04c7.1796919361.git.oleksii_moisieiev@epam.com>
References: <cover.1796919361.git.oleksii_moisieiev@epam.com>
In-Reply-To: <cover.1796919361.git.oleksii_moisieiev@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: GVXPR03MB11113:EE_|DB4PR03MB9436:EE_
x-ms-publictraffictype: Email
client-request-id: db2f8be4-9468-48ce-9105-57efe41cf475
request-id: 7cb9d9d5-efd1-4417-3ea4-08df56d9269a
x-ms-office365-filtering-correlation-id: 7cb9d9d5-efd1-4417-3ea4-08df56d9269a
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|38070700021|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261009223027099003|11063799006|3023799007;
x-microsoft-antispam-message-info:
 WO04ZajrLF7mzKtd5eYnugW3NgchMgR8ecxDpY2tRs9RJAsS0xvhZ/SYkgAoORbzJwD4b8UHgi2auU9t/Nz1Lm5OqfWABp5AY2sipCYifwOuA97SMiY55nWLkUWyc1PifV9oQs544QKlR4E9ssJndtF6CsmBFoCIjaHRXiQbUZ85eougAHM5dqv54qOD6DZNwL/yG2Dm5kVSjEE/9o0XceAEBf4hsphRcmQ/CS3+iESYnoJQJV3D0+T0D0f7vXsFkyeS2XTuoiCFAN3kW8wuNWZEGX+Hnshcmd/kq116i8gZkCJrBU3pVcUUsi8kq+H93vDdqrpdpxhEqJME+koDeVqKPPuVVKPPei1d8fSoHLfNSdLxF7OpmPSupsjfwO3ekPkuA499XwEh5OdKgz39wOc4p25YCZWW7QwuoCOphQiGiRvRobMsOaCYgnNadJCs95tiaCGymqBA2vM1f3C6KQzD1jiMRIl0L2LXwSszP01I5yW/uI5jJrDxZaMp9t9HwffBHWcverL0BHzEKH1vQeay+QSEUnY6TxO1L+PG4oShRlsiJ4CUW2Z0w1fcqLzqFWa6aN201opWa/a7Jr2XuVKrIW6Nv1DtmhKXtAWTq0jSyfl6J2/p5/W9bVfaQt6r8sYHC1TBpXf3vDuR1i2jcgBO1IcsCumX/FpUvxonTAU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(38070700021)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ftvZ3Ajsufj5o+3gftpRmR+40b8j+DhjRNyCI9oQO592c/xgKF3bViMlAo?=
 =?iso-8859-1?Q?qNZ43lt7A4PeOyUnipRORgLOYef8wRWXIvBvvBUMttEK1rwchaOlgvLq2m?=
 =?iso-8859-1?Q?LFqStLDGF+LIM7UgBmuaNkX3ROKWo4a/DVaACIoftFW/70qByr3pRyl0cD?=
 =?iso-8859-1?Q?NKn6rffCBwjdVRhovTtfuffyQEoDTj+fhNEZHYbmoX2DuAhkE4Qh5YchvS?=
 =?iso-8859-1?Q?e8HcfnuM0SzsJpO/2qEe0j7Ebw9Bf9Y6Xka6sy7jjPtmMDN7OFS1lLoWNv?=
 =?iso-8859-1?Q?Ed3THNcdPUDyBYYPGc4kpG4XfxW9wyPvndCIJ8RLXlzC6zu8yBF5IBKYi0?=
 =?iso-8859-1?Q?hg8NGc5df+dph2z0s1XjYAgzVNUGj/O/GqlU9563e7iOuhjvApJ8yeAegy?=
 =?iso-8859-1?Q?iDaQpsnVCf8Sq+BMkymuwOQnTBcd6bKpHQv2O0Niasc3AeoVM6P0wp7967?=
 =?iso-8859-1?Q?LGe4Jb/mtHlpI89appxaRfmQMZtXm27DTVsBmonx3bh3jxOv+m6X6C6cDB?=
 =?iso-8859-1?Q?ESF9h9IvhFlLru4NapJh1W1a3A5Ube63wiF3/VL2TizdNXQLcrYY5g7ogR?=
 =?iso-8859-1?Q?Mzj6YZoVfa7SNGYZd8rqfHNV1h07BAPQOYh81RjufnPmOZcfTcxkAZUEei?=
 =?iso-8859-1?Q?Czrz0LfK1laQ833eHDF1+YXAZ5CB6Stu8a3dWB04YAI0n4ewcKzhRsCfp9?=
 =?iso-8859-1?Q?013jTFqOZ6xNKhkiXrXpoV+loc6FSreOZXYSYErQoeo7WtEoIuwnkAjStv?=
 =?iso-8859-1?Q?6jyIpGAenAPcVjmQMVRFgPuPqaTqBRRuC4ymi7HoxIiYzrSFge8PAe45KT?=
 =?iso-8859-1?Q?fW5PVLnGx7+q3BwxW7F4//XQj5ZBr2FCJzI3KF6YLSDF5EWoXZHh+upkHS?=
 =?iso-8859-1?Q?A2MRUJrg2jojmYq/DzxcrpkaKz3I0Me1FOVhmUtIf44pL1LTnNhn8plTG5?=
 =?iso-8859-1?Q?MV2zZeJdcNktOB8d9pRP55RGWoteptWfZejAa0uDhvHWBJsQ7nqbHU3Soq?=
 =?iso-8859-1?Q?C6RojT7WaTkzkwJrCofkI/MpPKK3q1a2FHmyqQpRocc955M/cujZpVdiiH?=
 =?iso-8859-1?Q?VWIEsLjmoqHzepDvs93JRPrsiQO85bcM3gctXbaUu69TGo3ogJMYxl59Gw?=
 =?iso-8859-1?Q?0iACDXeiwUKo6x+JxRaWOaVwIrf0sUitbeozTf4igK2kBN4Y6ZsYvwBAiQ?=
 =?iso-8859-1?Q?84mLzjGTne+wJxIafA3MoIKfv6YMYPC+Tej2sPwCQC5s+54RxEu/T+h1rX?=
 =?iso-8859-1?Q?7jmxbrGX+1YQO6El+dEBTzDUEzIECsnYWsHapuKa9am1oBhqVaMppO1kT4?=
 =?iso-8859-1?Q?5AjeruvoH0XJfF3p2G85AUkfARWcfrwScKkRWOhmDItKvbSH3Ff9BpKcGV?=
 =?iso-8859-1?Q?wGcasOd3UBaOGJom8seUiTDoP3feMC+0e3YlhOZi0+dfjtlNtAJI3TKWnI?=
 =?iso-8859-1?Q?vV73d5Ui4ihTAFbJRRcYB7DMLKZJkTGLXv4efs9a5GCmn86Ss3YmjwetWZ?=
 =?iso-8859-1?Q?oK7Yj9i+t/eUMPIJUd70dEt960BYyz+agTBT2BuK+H/9HNa69/oeN2Inw3?=
 =?iso-8859-1?Q?cgbsRy0SspXDnpF4UKXJMsLJK3TYoDR10S+11n1moxO5a1HVt6+ogiyE3k?=
 =?iso-8859-1?Q?+srnysaaacwEh1LaHna+NdPsuNNhQqwUmvEaWXZPlolWDHvjUYhHvCSNr5?=
 =?iso-8859-1?Q?RP/vxbcRyWiLYHo97InPGYeGY5BcUTDF8BIKN5OrO5lXyqBlFxC53UvpJ1?=
 =?iso-8859-1?Q?62NG6YyNi+RfrTaGO6u8IgvaPn4jJmYnoxDfxRiCAJfDQMj9mOYN8bg1wy?=
 =?iso-8859-1?Q?/XqQxP0D1vaVrvDfk7sQNSv8Ty/E4QM=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GVXPR03MB11113.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cb9d9d5-efd1-4417-3ea4-08df56d9269a
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 16:17:56.4231
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: r2J8faSRppROooMe1w3K85Fo7WksWAWf4XU74ONq1XqI8I1HIIOoiUrfhnr2cf3TJxiYGxdOavEKpmXBfFCajsnJMH12IMVo1i9VjW4R494=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR03MB9436
X-purgate-ID: tlsNG-42698a/1796919483-A98C19EA-6B7823EE/0/0
X-purgate-type: clean
X-purgate-size: 1118
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to the "7.1 Return Codes" section of DEN0028 [1]
INVALID_PARAMETER code (-3) is returned when one of the call
parameters has a non-supported value.
Adding this error code to the common smccc header file.

[1]: https://documentation-service.arm.com/static/5f8edaeff86e16515cdbe4c6

Signed-off-by: Oleksii Moisieiev <oleksii_moisieiev@epam.com>
Acked-by: Stefano Stabellini <sstabellini@kernel.org>
---

(no changes since v12)

Changes in v12:
- add missed Ack.

 xen/arch/arm/include/asm/smccc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/xen/arch/arm/include/asm/smccc.h b/xen/arch/arm/include/asm/sm=
ccc.h
index c7763acd7f..91c9bc1186 100644
--- a/xen/arch/arm/include/asm/smccc.h
+++ b/xen/arch/arm/include/asm/smccc.h
@@ -381,6 +381,7 @@ void arm_smccc_1_2_smc(const struct arm_smccc_1_2_regs =
*args,
                        0x3FFF)
=20
 /* SMCCC error codes */
+#define ARM_SMCCC_INVALID_PARAMETER     (-3)
 #define ARM_SMCCC_NOT_REQUIRED          (-2)
 #define ARM_SMCCC_ERR_UNKNOWN_FUNCTION  (-1)
 #define ARM_SMCCC_NOT_SUPPORTED         (-1)
--=20
2.43.0

