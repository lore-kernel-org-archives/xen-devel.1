Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65FF606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=imwKgtGi
Received: from list by lists.xenproject.org with outflank-mailman.1522717.1709792 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbjgZ-0001tJ-40; Thu, 10 Dec 2026 19:20:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522717.1709792; Thu, 10 Dec 2026 19:20:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbjgZ-0001tC-1E; Thu, 10 Dec 2026 19:20:11 +0000
Received: by outflank-mailman (input) for mailman id 1522717;
 Thu, 10 Dec 2026 19:20:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xbjgX-0001t6-S5
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 19:20:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbjgX-002uWP-1W
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 20:20:09 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1afb4d-8faa-0a2a0a5109dd-0a2a4501b1e8-14
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 20:20:09 +0100
Received: from [52.101.69.117]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1afb68-5bcc-0a2a45010019-346545750dfa-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 20:20:08 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by GV1PR03MB10678.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 19:20:05 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:20:05 +0000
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
 b=n51kl9rh73CS27B5tHBL7eDPnu3PzB4nsnFe06MyekOk0YDysFQpPhdBbQM9yH/9tlnr+lqZJLhHNMYgu8VNzaOM6mJiSYuIrlkUcMteVyxCV1Z+w9147+CwawBJhfbLKMUcd4+qQGlC5bN4iMgyMISpMhmFdiHhosncpuQpIWmL9bsokQRuvMpXl0oR9ruttxz9l8LjL1w8bxJevZXbbepnDL0mfcVwm6tt0MpNshE1PURK0O4XpFDacdfBgHOy3uH9gamAlW0tkkMEK7SytUVQ+jURzTq0Nn1sYVjwzYjSc8dADn7W0tOefDIqE9N9MbUud+Qu8KBt19+gE+7GeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7WwMBudMgKuJG3xFs3Dj0+Ad9LL81IfoCt5I1ctCjnY=;
 b=Uf2I6+AZoJ5Pm5AfxbrwFfFvjjqFAtX+KyuAwCdP2rTskqwyFOEfQpTTI04voQbEHhw3/CfRkeweWBK9JrqxVb33nVxenv+Idqa0P70h4wUV4MF9j9KX1XnpeWe/jz+fPzZcnFALd5VP5dZyKjLtV/OBUYIkqqp29yn9AmcJdjINJMsPcxlKbSwxN35NMB3XNpRzAIW2hlKkXhwKMs03wyfrAIn4TJJBtQyrcWzh9RMNjQ4SSNIbZ9keEzC/BI1F/lu+49dF4L5evIiPWLFgMTKiHOSJbgGKYu8ce3ACLNPdMLHpuXGhtcSNDlEmM1z1Ok9Pf0XkD9UBZ107tUo0SQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7WwMBudMgKuJG3xFs3Dj0+Ad9LL81IfoCt5I1ctCjnY=;
 b=imwKgtGiXU/WoGksnJXbBNBWC0Zhs0UQV/dBuhiElX1zNw2b/y9G7+Qms9RU3USfWF6Es39quHW90LSYUNd8bNk9F9nKNqmT9EV9n5U/JD+NGZ4JTh/UV5/cpNytnZiRyCwUCQGgayxHkVa2ZqSRGq9WmwM6Q5dJ3V/++jbVUo0hjzUHCzPTIc4H7+Og9TRoDYTHsyk1Km7HfSM7F89hpZx1HlbR0KMQZW4yfTAYiqBRdfbGgA6Y0bV+3lwAmpiVQRJIa5z7OVvOEBagN/4FfNCYHTCxOMBeTA9IL/+F2URdOzMy+QEf6n9e1JxgHLqJ2A2uBW2R4kAwhil+Rinupw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm: vITS: process queued commands when enabling the ITS
Thread-Topic: [PATCH] xen/arm: vITS: process queued commands when enabling the
 ITS
Thread-Index: AQHdiNt2ktRkVKMYHEWk+DLjQ0ceyg==
Date: Thu, 10 Dec 2026 19:20:05 +0000
Message-ID: <20261210191952.382937-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|GV1PR03MB10678:EE_
x-ms-publictraffictype: Email
client-request-id: f124c7f0-4e09-4839-ab9b-8bf839cf2070
request-id: 43f8e023-4bbd-400e-bab7-08df56f298cb
x-ms-office365-filtering-correlation-id: 43f8e023-4bbd-400e-bab7-08df56f298cb
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|11063799006|6133799003|56012099006|261009223027099003|3023799007|18002099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261021123027099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 6rvMbLJKmdTw2iIVn4EifQV6Y/P7Gz9fL0TMMwSnPaNbNXa3Dfmsku+stpEy0ztJDpfMt4y5sqsiEqbgP5tnw0jE8kl3sKAp1FLJtQYKL99gKfMLAUD4xycacQH9rffRVcIaeX2n1JDeAJvq+98sgq2lhqYu0KGjtYognE5dykagkT7mS6OFd3X61SS2VWLTfXzZBr+CbieUHUKqYGxI6jCpK8FVNEvwK1ZW+fPvc987Cnrott3WCIH6iCiT68h24kieNFgMw9ROjCpWdkseRZqU6yx8rmxZGJmdbWm3ukbvyFjWLGkcJEB5uTyyFGgJNiRJAKlc39SY4qLwtW+affpHi0lFiWUJvROhtkNJ7jb/isIWHvssCrXpP+oVi7+iTQdjLVWaxmoQhmToUovXGUVYHh9NcAmRTIx2EYNyb57bWVlniZLT1iiO5wnykyteeRWMlO2WLUOCs9dBFYCna98RbpHE+Na63rEyqbDRH971BU8QiaF/TJrUrfNYfOi5as1OEAK6LhfR7ijUmVX0Zgy0wo2XqcWwaK+LF3BNj0Gh8OvRAscjjaA81cLz/obqqVL8iC0TNhDXLoNxZJZnLU97O186T+2KPDHcsgdNg6paObLtTlX3DJdg/ZNkZEOo4uNhdHanU3EeRqgu2P51IYkYjCBYhXvko7moeqClaZDzR2Kh2s990kVurSMQaejqkS7Y7txXq+raYJhrEvHE6PsIwhE0vlz6L8iglZFER1U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(6133799003)(56012099006)(261009223027099003)(3023799007)(18002099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261021123027099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ejk5b2xRM1o5NUFxWktvbE5JR085MEp5SXk2S1lKWGpiQ0NZdUlrcXVUMzQ3?=
 =?utf-8?B?Z2VCUXQ2Qm42alJRR2w5bDdKQUI1bFZEY0pOQWdabk95bUZaOWU3QjNQdDYr?=
 =?utf-8?B?eTFLajhPMWoxTzU2SVVrOC9zRDZmejg2QndBUEk0ZUNNdlpCUk10Y0R3RWJZ?=
 =?utf-8?B?NVVxZER3VzZJbDdSbmN4TnN3cG9xYkE4KzcveExRbXdQSUJERUpQM295aDNa?=
 =?utf-8?B?QkNycTJMQlJaZldLUTFEL2FHYXhQR0tuYXhCSnd3U0NDcG9oOUFxb3ZWYzNm?=
 =?utf-8?B?K1p6anV6STRpR3Y1L3pwMFpIUGNPZllLTm90Y3J6YVZQNjQyamUxZ2piekRo?=
 =?utf-8?B?QkpBbllCdzVUZHliUGduMW13QjB2dWROeEhyUWNsaWdBbXcza2tzUkVqeHFS?=
 =?utf-8?B?dVlpa0hydzRoOWRwcmdmMjZFazVjVDVZVk5SaUFzVTdnZDA3OERWU2tXU3lw?=
 =?utf-8?B?UWZ1OHlMQ1R3Uk5VTHFKWk9YOVVUa3pzNE1LTEgvSGJ2M0xlWU90UGFQdEVZ?=
 =?utf-8?B?RVduenIvU0dsSTBjbkdkbzdSSlRBZ2FiWlhBeXZhWjRLRVVKWU43ZTBrOHJW?=
 =?utf-8?B?UzliK1A1NFErT3pjZmY2QTdRdU8zdGcrcitNemM3eTRXSWVJNWkzUVJGU0l1?=
 =?utf-8?B?OU0ya2dQQXNZSVdYUDV3S2hnSjVIYWFxU21UMnBhVXhiZERJUzl6S1RMOWl6?=
 =?utf-8?B?YVZCUTZSQ1gwQTV5QXBBb0FqWDVEbkVBMEh6Y3VCKzZ5L3dsZnJGSCswR3Av?=
 =?utf-8?B?Q3dkQVVORmRvL01FWWJQUzlQUmJlREtkNTVkd1E2VmNZRktQMVNzdWN1UHV1?=
 =?utf-8?B?SjdvcHkzekxIMEkrVm9kdjBOb0NWV0d0dXFhdGU4Sk9nckhFWDU1aVorOFB5?=
 =?utf-8?B?QzVZVUNWZVdFaHhLNWh3RWswQURLUFhNemRFaUs0aTNNSlJxd2VUZmlZdlR1?=
 =?utf-8?B?WDl2b3JoL0FkelVEbXMzckoxMHVtVkR4d1A1Ti9sYzN3bVBvSEc1Rm5OVU1i?=
 =?utf-8?B?MUpSN3NEdFBuWTR6U1M4am1pS0ViRFM2cXRGWlJNelpXZzBZSWtPS1UxYVJm?=
 =?utf-8?B?ZlRsQ25EK1l3bmx2amY3S0JwVHJzRzFUcWhHWkFhZkZicjd6NjFjUUNGNmVR?=
 =?utf-8?B?aGQ5aFpxem5uS01nR0szcmM2NXBwNHlhbUhCbWFWb3dLMkloS0N2TmRmR2x4?=
 =?utf-8?B?YXU4WGV3eFRBQm9HbTRyLy8wL3FXSlZ3MHd5Z2dLYjJaTWhDSzdJV3VCd0dN?=
 =?utf-8?B?Wi9FS1Z4MUtBZVNzdWNlZ1hCdUI0U1ZVb1NBQ0xlcEdrWW5VdjlMMGZaWm14?=
 =?utf-8?B?NW5OR1BVbU9nSEhTa2VtaTZ6MU1OV0dKRzAyMnVaeTBqdmQycm1xZXROQity?=
 =?utf-8?B?Ykx5T1dQZEt4MWdmbHJVTERCQ2IzMURleFdObzUyUmtZbEMyaC9wdlNYaDJQ?=
 =?utf-8?B?d1IvaGtEQVJnVE5ad3FDTks4WlAxZEUrZHR6MWZNd3ZsYk1UVVBFMnFjZ1lN?=
 =?utf-8?B?aWMvekpQY3RLczlsSkE5WVlWWFJVNE5xTmF2M0w5MlZuWU95ZG13MG5wRHdU?=
 =?utf-8?B?QllmNHVNMkVWVjczMnlSdzhqaXFMY0VMVWNSeEd4dEpEMy9BQmsrM3ZJOVd5?=
 =?utf-8?B?Y2J5cVd0YXJ5N29GeUwvWGd2cUJFUVBhRWhIN3pjaSsxSGxRTi9RRXRZNERr?=
 =?utf-8?B?M1NuOEEvTjhwTTRyNDhZejJxT1ZyQVlxV3RtL3dzSlZyMGZDdW9TTUIzUmk0?=
 =?utf-8?B?U2ZjTTEyZmF1Q2JJUUhIWUw4WE53VnFTN0Z4QjBJaWdzMkt4ZkNBZFB0bFJj?=
 =?utf-8?B?WUNZZEVmRklZbHF0RmVkRVJVQ0R2eXhISWxOa3ovWi9ZWFNVRlJnd1ZRWUJ1?=
 =?utf-8?B?SnQ3d0FhTktPdUVGYytLejdCbzZMZVkyRk96SElBbEpneVd2MldyY3BJcmJs?=
 =?utf-8?B?MC92RlVJOU9tUlpVbnRseGRHZ2hOdkM2aG8zVEh3MHI3cTFNRmtwcEVTZFRp?=
 =?utf-8?B?eEExTHJyNk1VZTMwa1RPYXNzTEJiMzQyc0VwVVY5eEZXaXBpS2kxYVhrQS9I?=
 =?utf-8?B?c1UrNFhjamFnbFh3a0JGTTVja0xBMzJCMldIWmtVYWRxTjhmZXh1QWgxSWlw?=
 =?utf-8?B?aWZoSzF3V1J4aFF6REU2b3pBSUtueTg3Mng0VmQ2TUc4YzN6RzNPMjlaa1dj?=
 =?utf-8?B?elB1UFZvY2gvam9MOUJTUy82dnFKYU0vZ0ltYm45QjVPOEhWNU5LcUhuYWVN?=
 =?utf-8?B?ajVQWUN6SnJsc3JCVklSRHNsWjUwR21lN0tXYWQrQmZ6VzZXdDkwQmNWMExw?=
 =?utf-8?Q?lE6bcfQ6MsIZKaBlgE?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43f8e023-4bbd-400e-bab7-08df56f298cb
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 19:20:05.5237
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bM+AxURJPO5B/B999tuHe6e7J4aV7s1fuOg2NRswxsqmsdCNXE3F2vm47tAtVlpu1UgolXK1QSLtGv+WdJaeGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR03MB10678
X-purgate-ID: tlsNG-d62444/1796930409-BEAD05FD-B47B44EA/0/0
X-purgate-type: clean
X-purgate-size: 3424
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U29mdHdhcmUgbWF5IHByb2dyYW0gQ1dSSVRFUiB3aGlsZSB0aGUgSVRTIGlzIGRpc2FibGVkLiBV
bmRlciBBcm0gSUhJDQowMDY5SC5iIHNlY3Rpb24gMTIuMTkuNCwgc2V0dGluZyBHSVRTX0NUTFIu
RW5hYmxlZCB0byAxIG1lYW5zICJ0aGUNCmNvbW1hbmQgcXVldWUgaXMgcHJvY2Vzc2VkIi4gUHJl
dmlvdXNseSwgdHdvIGlzc3VlcyBicm9rZSB0aGlzIGZsb3c6DQoNCi0gR0lUU19DVExSIHJlYWRz
IG9ubHkgc2V0IFF1aWVzY2VudCB3aGVuIENXUklURVIgPT0gQ1JFQURSLiBXaXRoIHF1ZXVlZA0K
ICBjb21tYW5kcyBpbiBhIGRpc2FibGVkIElUUywgUXVpZXNjZW50IHN0YXllZCAwIGluZGVmaW5p
dGVseSwgZXZlbg0KICB0aG91Z2ggc2VjdGlvbiAxMi4xOS40IHJlcXVpcmVzIFF1aWVzY2VudCA9
PSAxIGJlZm9yZSBjaGFuZ2luZyBFbmFibGVkDQogIGZyb20gMCB0byAxLiBTZWN0aW9ucyAxMi4x
OS4xLzEyLjE5LjIgYWxzbyBtYWtlIEdJVFNfQkFTRVI8bj4gYW5kDQogIEdJVFNfQ0JBU0VSIHdy
aXRlcyBVTlBSRURJQ1RBQkxFIHdoaWxlIFF1aWVzY2VudCA9PSAwLCB3aGljaCBicmVha3MNCiAg
cmUtcHJvdmlzaW9uaW5nIHRoZSBJVFMsIGZvciBleGFtcGxlIG9uIHJlc3VtZS4NCi0gRW5hYmxp
bmcgdGhlIElUUyBkaWQgbm90IGRyYWluIGFscmVhZHktcXVldWVkIGNvbW1hbmRzLCBsZWF2aW5n
IENSRUFEUg0KICB1bmNoYW5nZWQgdW50aWwgYSBmdXJ0aGVyIENXUklURVIgd3JpdGUuDQoNClJl
cG9ydCBRdWllc2NlbnQgd2hlbiB2Y21kX2xvY2sgaXMgZnJlZSBhbmQgdGhlIElUUyBpcyBkaXNh
YmxlZCAobm8NCmNvbW1hbmQgcHJvY2Vzc2luZyBpcyBhY3RpdmUpLCBhbmQgcHJvY2VzcyB0aGUg
Y29tbWFuZCBxdWV1ZSB1bmRlcg0KdmNtZF9sb2NrIG9uIGEgc3VjY2Vzc2Z1bCBkaXNhYmxlZC10
by1lbmFibGVkIHRyYW5zaXRpb24gYWZ0ZXIgcmVsZWFzaW5nDQppdHNfbG9jay4gV3JpdGVzIHRo
YXQgbGVhdmUgR0lUU19DVExSLkVuYWJsZWQgdW5jaGFuZ2VkIGRvIG5vdCBzdGFydA0KYW5vdGhl
ciBjb21tYW5kLXByb2Nlc3NpbmcgcGFzcy4NCg0KRml4ZXM6IDRhYTJlNDI0MDYxYSAoIkFSTTog
dklUUzogYWRkIGNvbW1hbmQgaGFuZGxpbmcgc3R1YiBhbmQgTU1JTyBlbXVsYXRpb24iKQ0KU2ln
bmVkLW9mZi1ieTogTXlrb2xhIEt2YWNoIDxteWtvbGFfa3ZhY2hAZXBhbS5jb20+DQotLS0NCiB4
ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYyB8IDggKysrKysrKy0NCiAxIGZpbGUgY2hhbmdlZCwg
NyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQoNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC9h
cm0vdmdpYy12My1pdHMuYyBiL3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0cy5jDQppbmRleCBiMjEw
M2Q4MjBkLi40ZWVlZjVlNzA2IDEwMDY0NA0KLS0tIGEveGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRz
LmMNCisrKyBiL3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0cy5jDQpAQCAtMTAwMyw3ICsxMDAzLDcg
QEAgc3RhdGljIGludCB2Z2ljX3YzX2l0c19tbWlvX3JlYWQoc3RydWN0IHZjcHUgKnYsIG1taW9f
aW5mb190ICppbmZvLA0KICAgICAgICAgaGF2ZV9jbWRfbG9jayA9IHNwaW5fdHJ5bG9jaygmaXRz
LT52Y21kX2xvY2spOw0KICAgICAgICAgcmVnID0gaXRzLT5lbmFibGVkID8gR0lUU19DVExSX0VO
QUJMRSA6IDA7DQogDQotICAgICAgICBpZiAoIGhhdmVfY21kX2xvY2sgJiYgaXRzLT5jd3JpdGVy
ID09IGl0cy0+Y3JlYWRyICkNCisgICAgICAgIGlmICggaGF2ZV9jbWRfbG9jayAmJiAoIWl0cy0+
ZW5hYmxlZCB8fCBpdHMtPmN3cml0ZXIgPT0gaXRzLT5jcmVhZHIpICkNCiAgICAgICAgICAgICBy
ZWcgfD0gR0lUU19DVExSX1FVSUVTQ0VOVDsNCiANCiAgICAgICAgIGlmICggaGF2ZV9jbWRfbG9j
ayApDQpAQCAtMTI1Nyw2ICsxMjU3LDEyIEBAIHN0YXRpYyBpbnQgdmdpY192M19pdHNfbW1pb193
cml0ZShzdHJ1Y3QgdmNwdSAqdiwgbW1pb19pbmZvX3QgKmluZm8sDQogICAgICAgICAgICAgaXRz
LT5lbmFibGVkID0gdmdpY192M192ZXJpZnlfaXRzX3N0YXR1cyhpdHMsDQogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZWczMiAmIEdJVFNfQ1RM
Ul9FTkFCTEUpOw0KICAgICAgICAgc3Bpbl91bmxvY2soJml0cy0+aXRzX2xvY2spOw0KKw0KKyAg
ICAgICAgLyogQ29tbWFuZHMgcXVldWVkIHdoaWxlIGRpc2FibGVkIGJlY29tZSBlbGlnaWJsZSBv
biBlbmFibGUuICovDQorICAgICAgICBpZiAoICEoY3RsciAmIEdJVFNfQ1RMUl9FTkFCTEUpICYm
IGl0cy0+ZW5hYmxlZCAmJg0KKyAgICAgICAgICAgICB2Z2ljX2l0c19oYW5kbGVfY21kcyhkLCBp
dHMpICkNCisgICAgICAgICAgICBnZHByaW50ayhYRU5MT0dfV0FSTklORywgImVycm9yIGhhbmRs
aW5nIElUUyBjb21tYW5kc1xuIik7DQorDQogICAgICAgICBzcGluX3VubG9jaygmaXRzLT52Y21k
X2xvY2spOw0KICAgICAgICAgcmV0dXJuIDE7DQogICAgIH0NCi0tIA0KMi41My4wDQo=

