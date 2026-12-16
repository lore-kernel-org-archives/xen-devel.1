Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B545606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=c/bZuRjE;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=c/bZuRjE
Received: from list by lists.xenproject.org with outflank-mailman.1533893.1715517 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdjy6-0003VI-K6; Wed, 16 Dec 2026 08:02:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533893.1715517; Wed, 16 Dec 2026 08:02:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdjy6-0003VA-FF; Wed, 16 Dec 2026 08:02:34 +0000
Received: by outflank-mailman (input) for mailman id 1533893;
 Wed, 16 Dec 2026 08:02:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Bertrand.Marquis@arm.com>) id 1xdjy4-0003TL-1R
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 08:02:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdjy3-002PaQ-74
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:02:31 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Bertrand.Marquis@arm.com>)
 id 6b224594-bab6-0a2a0a5309dd-0a2a450497a6-14
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:02:30 +0100
Received: from [52.101.70.49]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Bertrand.Marquis@arm.com>)
 id 6b224596-b57f-0a2a45040019-34654631fffb-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:02:30 +0100
Received: from DB8P191CA0011.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:130::21)
 by AM9PR08MB6132.eurprd08.prod.outlook.com (2603:10a6:20b:2d7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 08:02:26 +0000
Received: from DB1PEPF000509E2.eurprd03.prod.outlook.com
 (2603:10a6:10:130:cafe::7) by DB8P191CA0011.outlook.office365.com
 (2603:10a6:10:130::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:02:25 +0000
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509E2.mail.protection.outlook.com (10.167.242.52) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 08:02:25 +0000
Received: from PAWPR08MB9518.eurprd08.prod.outlook.com (2603:10a6:102:2ed::19)
 by DB9PR08MB7745.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 08:01:52 +0000
Received: from PAWPR08MB9518.eurprd08.prod.outlook.com
 ([fe80::9494:f5fe:7804:ebe0]) by PAWPR08MB9518.eurprd08.prod.outlook.com
 ([fe80::9494:f5fe:7804:ebe0%3]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 08:01:51 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=arm.com header.i="@arm.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"; dkim=pass header.s=selector1 header.d=arm.com header.i="@arm.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=C8APsK84W1Y7vI9p/s6PuuI3CAIwS8UayeUBw3npvGOUrudnQBsASdeDiPcDpSj1IA+vxXE8L1//A3dq/jhE4L/VxbU7R+7ibSknOQJbNCXXhkcUf7yfVWM7QCYw9DD7iEElg7oTInI1xDHONWY33q3cxfrZIcub2BvQDzRjUd9anmrdCo7BkY6eXMPw2H00T0y/OLQ3hSMT+vuZ8WpxOEwXakBP5nrnoyVm8tBYCigV2R/TMvYO+R1XNjD4O5FwzrheOSxS2m+pT/AHxyk/JUfts4yDvrenYuIUDYAJ3cGs0D/BRthXZlPk0lNkHE36+WX0n5gZ2T3F1CLJ1gXdLw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2RDcEaeXCPkfvjAdoTQqJXSBBPSAMQL8/yC2PB8u/5Q=;
 b=njzR3VumPWuspWtmtB7usTyo89rRMwhMi8Wi3EsQUiaTTqWboa1Rq25RD71XwccFoBslZxc1aSQQHM2MrIYJjfPcabM7B1ijWEyS/YtRzRqzAUtseW17aHCswDqb1xTAONVON/r5achlPNP4TMT3npLlHB3e2Sezc9OAebS0ebvAEpB/Xv+Cf8Aqpz8Qs6i/PX/0uE65Fj57TGmYIc+Dan7xAryfoHdHd1UiR4j+9v9KaxTf7/p3lFuW9fjc4C3JRPAdYpPVQZ5FQwKQqyJHiIapZohziNPg3i+tHxz/DU9AFP8W5HoyRqDoB70blpMQJgrb3IJBBOphEu/JfK29ow==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=epam.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2RDcEaeXCPkfvjAdoTQqJXSBBPSAMQL8/yC2PB8u/5Q=;
 b=c/bZuRjEH7NLPMrOmpgSoM9Oh3EXU7uU7OmD0BKwxf6N9hQfiolPJP1lYhjtQh6AXS48/p1eMTCFP9foMMOx5zh71fwWdjaiLvzbP3OmNzsldfk76sYKHaMU0zreqCXoKdfIoDRWMbqFy4navYcvMrDk8/PRs7H9nE5EEC8fJ5E=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m+U3DgRgmim6NkgEUtMunxs4XeKc5Ch/P/cKWzNkS7HqqfnzlbAsv8GR8IvApd4f1sdqLVMyfS0/+BsEwkGadpX7Hvf8yyVadJ822+KqIeWUJ9LsNJHtX0ehvEPpF+5l6bNQ7BnQNDQuAjKiKLfHsdPwCwuKC6IKl1yfak/le+7p+WI3otgRdpyFPsVwdzV6xsVffGgfOQwsiO8T6N63cnNAzCdKYB4c6m9gMGG4+sP1rnTzH71Bq0JJ4bi4yqL8dp+XgyrW8m3sZKZTfQLhL/vJPmho6r2UMg0dvCq+yumbAdGN3cYdJfsBNkNfjdgeOozrf2o9+MKVXXuIe7QPAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2RDcEaeXCPkfvjAdoTQqJXSBBPSAMQL8/yC2PB8u/5Q=;
 b=xdK6PsEbD60v01bZezFSacQ8OSt4vfL2qtFu0MMruRxejwXw0J4E3r5QX19y+7TMN8EOjoSFE4Y/GlFGrRIUedV0SdEO0MqQjSaRIIGy/Mu0NjvnDpbYoKZVfr+vJu97kzKOKsjHdSWFDKmbEl8MqFwOzkcIAT55nsn2GDtiQ7TdoFesXCYr8Q9DRkm/+d9KxdV7/GHSBsOpXcyEjXlzt7Eg2ykdkk4JF5AC8GIsyzHX/bn1dwizls3qkGAVjmZTr6oYScEfI0rRsk1QpJS2a9sIu4bt9IXg6Eyr4VlJTmlO4RJKtoWyDKDv9gjrNtNGtXz3veL6sp/B8S60dEDsrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2RDcEaeXCPkfvjAdoTQqJXSBBPSAMQL8/yC2PB8u/5Q=;
 b=c/bZuRjEH7NLPMrOmpgSoM9Oh3EXU7uU7OmD0BKwxf6N9hQfiolPJP1lYhjtQh6AXS48/p1eMTCFP9foMMOx5zh71fwWdjaiLvzbP3OmNzsldfk76sYKHaMU0zreqCXoKdfIoDRWMbqFy4navYcvMrDk8/PRs7H9nE5EEC8fJ5E=
From: Bertrand Marquis <Bertrand.Marquis@arm.com>
To: Mykola Kvach <mykola_kvach@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul
 Singh <Rahul.Singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>, Michal Orzel <michal.orzel@amd.com>, Volodymyr
 Babchuk <Volodymyr_Babchuk@epam.com>, Oleksandr Tyshchenko
	<Oleksandr_Tyshchenko@epam.com>
Subject: Re: [PATCH v3] arm/smmuv3: clean stream tables for non-coherent
 hardware
Thread-Topic: [PATCH v3] arm/smmuv3: clean stream tables for non-coherent
 hardware
Thread-Index: AQHdgzQ1vuJGlfBptEy6U9vhdiiBPrdfYPWA
Date: Wed, 16 Dec 2026 08:01:51 +0000
Message-ID: <6B6EA393-297B-4BBF-9F14-D8D9AAE25BA5@arm.com>
References: <20261203144001.15642-1-mykola_kvach@epam.com>
In-Reply-To: <20261203144001.15642-1-mykola_kvach@epam.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: Apple Mail (2.3864.700.51.1.4)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	PAWPR08MB9518:EE_|DB9PR08MB7745:EE_|DB1PEPF000509E2:EE_|AM9PR08MB6132:EE_
client-request-id: a1e226f9-a1b8-4e6d-9591-e90ce83d751b
request-id: 02049392-1d8f-4b87-a7e9-08df5b4ad7f1
X-MS-Office365-Filtering-Correlation-Id: 42bdf355-8746-4abf-fd9b-08df5b4aebe3
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|22082099003|18002099003|38070700021|10067099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|261022075727099003|261028144727099003|261102123227099003|261102124527099003|6133799003|56012099006|11063799006|8096899003;
X-Microsoft-Antispam-Message-Info-Original:
 0X5Bh0O5fQ3x5yelLNvuDdrNVTJEvDr7lxV3/K40dbOaMVz+Eja0YDiAs/nsx4ce+Jl7lsAS45RbJ4Z/aq0BBoWef7pqE+eK7erZd6pD76IPMINJqfw3q1OH/Mz7v4wS7dSm+ah5rUzL4FsIxRnh7FPWsjw4z+6BHy7RUDtfEfGbWlVHPJW+gM2N1bGo4r53Hsb0VUeqbAB4izxE7sNgZ3WODPwEARpCfEjx3HeQhn72bMtko/1uxrpWHOgzflCemlo6lx0VKBmPqJqgCt5jjaq8tkmkadsegtj7LwAZwcVcv5YK1CPddVSDtNneadJz93vnkHCSFH+qX9EwlwypUckjgQCUVRQfm33CJWWJqCC7NX4h1WmwGukug3bEVaLryVDOgMHfrp4dvzxx8F3bp/C95uzCndCgOQkB9TNb7a++Y2NENdSuAgbkKu0EOYx7WJN5gpeafSjFp0T8TQyhzy32+Cqi/TLWZmGTa9BwESb496G4WvuByAkEX3gulyzmRuvIUhc9zkbW6r8ZRDqnQZv0uCT/oP4Qpr2qW1WNqm4FcjsgWlkbF9JOj7Tjw0Prf2o/idJ1Dx7xs6kfJMx8WoHHwluzToekwI1qBAyyAkCIPqJgA1PqpTTZezTejwdL1pUzPedJ6s3ShffFGjlh38fK7YuQOlO/NSOR0z2rFgUpVQke7CM/FdhIekb1KWoG7YqDF2R762VzHElT+pCzjFmEZwuCohOrzb+xQaT/F8M=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261102124527099003)(6133799003)(56012099006)(11063799006)(8096899003);DIR:OUT;SFP:1101;
Content-Type: multipart/alternative;
	boundary="_000_6B6EA393297B4BBF9F14D8D9AAE25BA5armcom_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 LhSfsPkKGqIRZpwwkhdT7Uz2vZm1nC0ViawAjvbUh8Es/PtbuwZs2GaWs9UmjN/ZpaKuVaYcVJ0fVLxW7W3m9hGL1FTgz1Zmups15+pardxB8CuzNopJJloA16ETimtDQD2vxOTUeBMfPjMsWNj+uyjc8THGkkrh43BsDkhCEQ8SMkERZLRJoqVSFRnJ/SwqUiETL/jaVuLiszYxF2BrfnGyKdhNUbOr0pPcKGGnKsHMbIhLbdmixwrqNrOcp1TOsLODT3RiAijYM+ccBn7oYfKHDpmqG+2DPwWpOXkzVSbkpjlSlK/Piy3bywGKDy99vKNgyyYAm9JQ3bH1PHyPwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB7745
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509E2.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	02049392-1d8f-4b87-a7e9-08df5b4ad7f1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|35042699022|1800799024|14060799003|376014|82310400026|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261102124527099003|261028144727099003|261021123027099003|261009223027099003|6133799003|11063799006|56012099006|8096899003;
X-Microsoft-Antispam-Message-Info:
	hcAfqB0vg+N3XywyFxpBDaopIdA7WXOBdgYP3+D3DUjFHlr4xiRfYehWfeIn6Ay5u4Rl2m+C3uyS6FQQMAuyhNwGfmML3XbBoPKddXHx8cdl+mlmS6wgk8I73sHEf7OlW9ubOcehYt5/L14tBCxMnMn3M+d2LMCc18Ul38gwgI6ZfMNgOOzEZI0HkXZ65ESzIYEvDp+4ftBhuharL1+ElJj4bw1Sc0x18zoB4yfyL4mJXPcMv9c3C1nj9ZmuBXU7O0oCT6/G9toxnrd9i0PO+s5OLGBfN19nnToMh4XIkotlwc8o6naNVo9KntkSrlPWPRaHOMbq6olOBNgZEQQQeBzU8vd5vnGO4LN56qttoGTH57NoUH6b4RSy9jFUSFRPKcdb+kanf9W7dsKrRgSbrskGRrBuMoJu+BBzTQNDcaZYfG0ppW7DAljxM7GG30HtsKyapaO+9jqDc1h39UEJ6XYJ4rZZaGw/jgdFllensBT/1mWUxD2reB8CZQW7w+AINnf+iZaMGTHE34+HpLZ2z3wXZrwcO4CVgUWcANaYJxTVKcwqzkHACHlJdRM8C51TrFpov7ORW3DKF40bfLqm5d94LZDcoiWntPY82ptMUXLjG75w6JOcsw0mCxEIii0qVR2jKVpMBg1Dv+RjnRBagRXkNkrCHqGQ+RyT8LehRdrJSd6esusC1ra5WVEoJ/9ElCmA6on34LyYqiLirOhFWA==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(35042699022)(1800799024)(14060799003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261102124527099003)(261028144727099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(8096899003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	q2PM70DDNN65RYC+I97EUufO17NjmAuVh30mqDDpkq4p06Dr+wth/T8cmahpdaa+iVxnPt58MURClK4AxD2avZtLXVC+Pq1bkEDKRBKEz0hbEXK5hJJ4IddVudhm+JuKEvfIAIBZz6XkPPDKpiMkSfYE1Wl1RGIO63zX0k9fqYD797vimWJmqsoaLLLd3Kd2neUSlJeBeW/8JP2Cm7PS+OPFDFT66Esi4vJCQ1dcwC79NW1epHP3+sibtAgR5T2Gzf+fKjsUcJPP8R36JLOBH2DGsUWiYcZGLb7WtH5YSh7wVaHi2w/Cyym34DL6U20YX4Ilm6AX3L55EjR8q5XsRvPtQ6y90RWbB+ci1QjuySttYW/nc/S0OOSM6FjOy3b+SqQRZjB3U3r8UWAeavEPMaPU1ExZNelPp9eiVmmZ+vEWkOv4Ogxx8n/zU2V7H23T
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:02:25.2058
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 42bdf355-8746-4abf-fd9b-08df5b4aebe3
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E2.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR08MB6132
X-purgate-ID: tlsNG-ebf023/1797408150-526CAB50-6E5FA113/0/0
X-purgate-type: clean
X-purgate-size: 17763
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_6B6EA393297B4BBF9F14D8D9AAE25BA5armcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi Mykola,

On 3 Dec 2026, at 15:40, Mykola Kvach <mykola_kvach@epam.com> wrote:

Xen's dmam_alloc_coherent() returns cacheable memory. A non-coherent
SMMU cannot see writes that remain in the CPU cache.

On Orange Pi 5 (RK3588S), NVMe initialization failed with C_BAD_STREAMID
for SID 0x4100 while the CPU saw a populated L1 descriptor.

Clean new stream tables before use. Clean updated STE data in
arm_smmu_sync_ste_for_sid() before issuing CFGI_STE and CMD_SYNC.
Keep both sync points around the dst[0] update.

Clean the L2 table before writing its L1 pointer, then clean the pointer.
Skip these cache operations on coherent SMMUs.

See Arm IHI 0070G.b, sections 3.15 and 3.21.3.1.

Fixes: 452ddbe3592b ("xen/arm: smmuv3: Add support for SMMUv3 driver")
Assisted-by: Codex:GPT-6.1
Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
Reviewed-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

Acked-by: Bertrand Marquis <bertrand.marquis@arm.com<mailto:bertrand.marqui=
s@arm.com>>

Cheers
Bertrand

---
Changes in v3:
- Reuse l1size in arm_smmu_init_strtab_2lvl() to clean the L1 table
 after arm_smmu_init_l1_strtab() succeeds.

Changes in v2:
- Rename arm_smmu_clean_strtab() to arm_smmu_clean_dcache().
- Pass the STE pointer and clean size to arm_smmu_sync_ste_for_sid().
 Clean the given range there before CFGI_STE and CMD_SYNC. Keep the
 original clean ranges, both sync points around dst[0], and the
 explicit cleaning during table initialisation.
---
xen/drivers/passthrough/arm/smmu-v3.c | 30 ++++++++++++++++++++++-----
1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthroug=
h/arm/smmu-v3.c
index 232df2421c..472dd96ada 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -637,6 +637,14 @@ static int arm_smmu_cmdq_issue_sync(struct arm_smmu_de=
vice *smmu)
}

/* Stream table manipulation functions */
+static void arm_smmu_clean_dcache(struct arm_smmu_device *smmu,
+ const void *ptr, size_t size)
+{
+ /* Xen's dmam_alloc_coherent() returns cacheable memory. */
+ if (!(smmu->features & ARM_SMMU_FEAT_COHERENCY))
+ (void)clean_dcache_va_range(ptr, size);
+}
+
static void
arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_smmu_strtab_l1_desc *=
desc)
{
@@ -649,7 +657,8 @@ arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_s=
mmu_strtab_l1_desc *desc)
write_atomic(dst, cpu_to_le64(val));
}

-static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 si=
d)
+static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 si=
d,
+      const __le64 *dst, size_t size)
{
struct arm_smmu_cmdq_ent cmd =3D {
.opcode =3D CMDQ_OP_CFGI_STE,
@@ -659,6 +668,7 @@ static void arm_smmu_sync_ste_for_sid(struct arm_smmu_d=
evice *smmu, u32 sid)
},
};

+ arm_smmu_clean_dcache(smmu, dst, size);
arm_smmu_cmdq_issue_cmd(smmu, &cmd);
arm_smmu_cmdq_issue_sync(smmu);
}
@@ -736,7 +746,8 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_m=
aster *master, u32 sid,
* the STE regardless of whether the old value was live.
*/
if (smmu)
- arm_smmu_sync_ste_for_sid(smmu, sid);
+ arm_smmu_sync_ste_for_sid(smmu, sid, dst,
+  STRTAB_STE_DWORDS << 3);
return;
}

@@ -762,9 +773,9 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_m=
aster *master, u32 sid,
dst[1] |=3D cpu_to_le64(FIELD_PREP(STRTAB_STE_1_EATS,
STRTAB_STE_1_EATS_TRANS));

- arm_smmu_sync_ste_for_sid(smmu, sid);
+ arm_smmu_sync_ste_for_sid(smmu, sid, dst, STRTAB_STE_DWORDS << 3);
write_atomic(&dst[0], cpu_to_le64(val));
- arm_smmu_sync_ste_for_sid(smmu, sid);
+ arm_smmu_sync_ste_for_sid(smmu, sid, dst, sizeof(*dst));

/* It's likely that we'll want to use the new STE soon */
if (!(smmu->options & ARM_SMMU_OPT_SKIP_PREFETCH))
@@ -805,7 +816,10 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_dev=
ice *smmu, u32 sid)
}

arm_smmu_init_bypass_stes(desc->l2ptr, 1 << STRTAB_SPLIT);
+ /* Clean the L2 table before writing the L1 pointer. */
+ arm_smmu_clean_dcache(smmu, desc->l2ptr, size);
arm_smmu_write_strtab_l1_desc(strtab, desc);
+ arm_smmu_clean_dcache(smmu, strtab, STRTAB_L1_DESC_DWORDS << 3);
return 0;
}

@@ -1765,6 +1779,7 @@ static int arm_smmu_init_strtab_2lvl(struct arm_smmu_=
device *smmu)
void *strtab;
u64 reg;
u32 size, l1size;
+ int ret;
struct arm_smmu_strtab_cfg *cfg =3D &smmu->strtab_cfg;

/* Calculate the L1 size, capped to the SIDSIZE. */
@@ -1795,7 +1810,11 @@ static int arm_smmu_init_strtab_2lvl(struct arm_smmu=
_device *smmu)
reg |=3D FIELD_PREP(STRTAB_BASE_CFG_SPLIT, STRTAB_SPLIT);
cfg->strtab_base_cfg =3D reg;

- return arm_smmu_init_l1_strtab(smmu);
+ ret =3D arm_smmu_init_l1_strtab(smmu);
+ if (!ret)
+ arm_smmu_clean_dcache(smmu, strtab, l1size);
+
+ return ret;
}

static int arm_smmu_init_strtab_linear(struct arm_smmu_device *smmu)
@@ -1823,6 +1842,7 @@ static int arm_smmu_init_strtab_linear(struct arm_smm=
u_device *smmu)
cfg->strtab_base_cfg =3D reg;

arm_smmu_init_bypass_stes(strtab, cfg->num_l1_ents);
+ arm_smmu_clean_dcache(smmu, strtab, size);
return 0;
}

--
2.53.0


--_000_6B6EA393297B4BBF9F14D8D9AAE25BA5armcom_
Content-Type: text/html; charset="us-ascii"
Content-ID: <95B72DED9ECA514A9A3CBE3AF694703F@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable

<html aria-label=3D"message body">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; line-br=
eak: after-white-space;">
Hi Mykola,<br id=3D"lineBreakAtBeginningOfMessage">
<div><br>
<blockquote type=3D"cite">
<div>On 3 Dec 2026, at 15:40, Mykola Kvach &lt;mykola_kvach@epam.com&gt; wr=
ote:</div>
<br class=3D"Apple-interchange-newline">
<div>
<div>Xen's dmam_alloc_coherent() returns cacheable memory. A non-coherent<b=
r>
SMMU cannot see writes that remain in the CPU cache.<br>
<br>
On Orange Pi 5 (RK3588S), NVMe initialization failed with C_BAD_STREAMID<br=
>
for SID 0x4100 while the CPU saw a populated L1 descriptor.<br>
<br>
Clean new stream tables before use. Clean updated STE data in<br>
arm_smmu_sync_ste_for_sid() before issuing CFGI_STE and CMD_SYNC.<br>
Keep both sync points around the dst[0] update.<br>
<br>
Clean the L2 table before writing its L1 pointer, then clean the pointer.<b=
r>
Skip these cache operations on coherent SMMUs.<br>
<br>
See Arm IHI 0070G.b, sections 3.15 and 3.21.3.1.<br>
<br>
Fixes: 452ddbe3592b (&quot;xen/arm: smmuv3: Add support for SMMUv3 driver&q=
uot;)<br>
Assisted-by: Codex:GPT-6.1<br>
Signed-off-by: Mykola Kvach &lt;mykola_kvach@epam.com&gt;<br>
Reviewed-by: Oleksandr Tyshchenko &lt;oleksandr_tyshchenko@epam.com&gt;<br>
</div>
</div>
</blockquote>
<div><br>
</div>
<div>Acked-by: Bertrand Marquis &lt;<a href=3D"mailto:bertrand.marquis@arm.=
com">bertrand.marquis@arm.com</a>&gt;</div>
<div><br>
</div>
<div>Cheers</div>
<div>Bertrand</div>
<br>
<blockquote type=3D"cite">
<div>
<div>---<br>
Changes in v3:<br>
- Reuse l1size in arm_smmu_init_strtab_2lvl() to clean the L1 table<br>
&nbsp;after arm_smmu_init_l1_strtab() succeeds.<br>
<br>
Changes in v2:<br>
- Rename arm_smmu_clean_strtab() to arm_smmu_clean_dcache().<br>
- Pass the STE pointer and clean size to arm_smmu_sync_ste_for_sid().<br>
&nbsp;Clean the given range there before CFGI_STE and CMD_SYNC. Keep the<br=
>
&nbsp;original clean ranges, both sync points around dst[0], and the<br>
&nbsp;explicit cleaning during table initialisation.<br>
---<br>
xen/drivers/passthrough/arm/smmu-v3.c | 30 ++++++++++++++++++++++-----<br>
1 file changed, 25 insertions(+), 5 deletions(-)<br>
<br>
diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthroug=
h/arm/smmu-v3.c<br>
index 232df2421c..472dd96ada 100644<br>
--- a/xen/drivers/passthrough/arm/smmu-v3.c<br>
+++ b/xen/drivers/passthrough/arm/smmu-v3.c<br>
@@ -637,6 +637,14 @@ static int arm_smmu_cmdq_issue_sync(struct arm_smmu_de=
vice *smmu)<br>
}<br>
<br>
/* Stream table manipulation functions */<br>
+static void arm_smmu_clean_dcache(struct arm_smmu_device *smmu,<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre"></span>const void *ptr,
 size_t size)<br>
+{<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>/* Xen's =
dmam_alloc_coherent() returns cacheable memory. */<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>if (!(smm=
u-&gt;features &amp; ARM_SMMU_FEAT_COHERENCY))<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span>(void)clean_dcache_v=
a_range(ptr, size);<br>
+}<br>
+<br>
static void<br>
arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_smmu_strtab_l1_desc *=
desc)<br>
{<br>
@@ -649,7 +657,8 @@ arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_s=
mmu_strtab_l1_desc *desc)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>write_atomi=
c(dst, cpu_to_le64(val));<br>
}<br>
<br>
-static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 si=
d)<br>
+static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 si=
d,<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre"></span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;const __le64
 *dst, size_t size)<br>
{<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>struct arm_=
smmu_cmdq_ent cmd =3D {<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>.opcode<span class=3D"=
Apple-tab-span" style=3D"white-space:pre">
</span>=3D CMDQ_OP_CFGI_STE,<br>
@@ -659,6 +668,7 @@ static void arm_smmu_sync_ste_for_sid(struct arm_smmu_d=
evice *smmu, u32 sid)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>},<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>};<br>
<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
clean_dcache(smmu, dst, size);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_cm=
dq_issue_cmd(smmu, &amp;cmd);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_cm=
dq_issue_sync(smmu);<br>
}<br>
@@ -736,7 +746,8 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_m=
aster *master, u32 sid,<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>* the STE regardless o=
f whether the old value was live.<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>*/<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>if (smmu)<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span>arm_smmu_sync_ste_for_sid(smmu,=
 sid);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span>arm_smmu_sync_ste_for_sid(smmu,=
 sid, dst,<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" style=3D"wh=
ite-space:pre"></span><span class=3D"Apple-tab-span" style=3D"white-space:p=
re"></span>&nbsp;STRTAB_STE_DWORDS
 &lt;&lt; 3);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>return;<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>}<br>
<br>
@@ -762,9 +773,9 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_m=
aster *master, u32 sid,<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>dst[1] |=3D cpu_to_le6=
4(FIELD_PREP(STRTAB_STE_1_EATS,<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-t=
ab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" st=
yle=3D"white-space:pre"></span><span class=3D"Apple-tab-span" style=3D"whit=
e-space:pre"></span><span class=3D"Apple-tab-span" style=3D"white-space:pre=
"></span>STRTAB_STE_1_EATS_TRANS));<br>
<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid, dst, STRTAB_STE_DWORDS &lt;&lt; 3);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>write_atomi=
c(&amp;dst[0], cpu_to_le64(val));<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid, dst, sizeof(*dst));<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>/* It's lik=
ely that we'll want to use the new STE soon */<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>if (!(smmu-=
&gt;options &amp; ARM_SMMU_OPT_SKIP_PREFETCH))<br>
@@ -805,7 +816,10 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_dev=
ice *smmu, u32 sid)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>}<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_in=
it_bypass_stes(desc-&gt;l2ptr, 1 &lt;&lt; STRTAB_SPLIT);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>/* Clean =
the L2 table before writing the L1 pointer. */<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
clean_dcache(smmu, desc-&gt;l2ptr, size);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_wr=
ite_strtab_l1_desc(strtab, desc);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
clean_dcache(smmu, strtab, STRTAB_L1_DESC_DWORDS &lt;&lt; 3);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>return 0;<b=
r>
}<br>
<br>
@@ -1765,6 +1779,7 @@ static int arm_smmu_init_strtab_2lvl(struct arm_smmu_=
device *smmu)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>void *strta=
b;<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>u64 reg;<br=
>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>u32 size, l=
1size;<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>int ret;<=
br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>struct arm_=
smmu_strtab_cfg *cfg =3D &amp;smmu-&gt;strtab_cfg;<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>/* Calculat=
e the L1 size, capped to the SIDSIZE. */<br>
@@ -1795,7 +1810,11 @@ static int arm_smmu_init_strtab_2lvl(struct arm_smmu=
_device *smmu)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>reg |=3D FI=
ELD_PREP(STRTAB_BASE_CFG_SPLIT, STRTAB_SPLIT);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>cfg-&gt;str=
tab_base_cfg =3D reg;<br>
<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>return ar=
m_smmu_init_l1_strtab(smmu);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>ret =3D a=
rm_smmu_init_l1_strtab(smmu);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>if (!ret)=
<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_clean_dcach=
e(smmu, strtab, l1size);<br>
+<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>return re=
t;<br>
}<br>
<br>
static int arm_smmu_init_strtab_linear(struct arm_smmu_device *smmu)<br>
@@ -1823,6 +1842,7 @@ static int arm_smmu_init_strtab_linear(struct arm_smm=
u_device *smmu)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>cfg-&gt;str=
tab_base_cfg =3D reg;<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_in=
it_bypass_stes(strtab, cfg-&gt;num_l1_ents);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
clean_dcache(smmu, strtab, size);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>return 0;<b=
r>
}<br>
<br>
-- <br>
2.53.0<br>
</div>
</div>
</blockquote>
</div>
<br>
</body>
</html>

--_000_6B6EA393297B4BBF9F14D8D9AAE25BA5armcom_--

