Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96282606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:39:16 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1531608.1714099 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOzw-0006aD-C3; Tue, 15 Dec 2026 09:39:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531608.1714099; Tue, 15 Dec 2026 09:39:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOzw-0006a6-8P; Tue, 15 Dec 2026 09:39:04 +0000
Received: by outflank-mailman (input) for mailman id 1531608;
 Tue, 15 Dec 2026 09:39:02 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <john.ernberg@actia.se>) id 1xdOzu-0006Zh-Tn
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:39:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdOzu-00EVHs-AD
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 10:39:02 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <john.ernberg@actia.se>)
 id 6b210ab1-e002-0a2a0a5209dd-0a2a4509bc0e-14
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:39:02 +0100
Received: from [212.181.117.226] (helo=mail.actia.se)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <john.ernberg@actia.se>)
 id 6b210ab5-be1a-0a2a45090019-d4b575e299aa-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:39:02 +0100
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 10:39:01 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
Message-ID: <933022d2-cb27-428f-a6c4-bd97d3cb54db@actia.se>
Date: Tue, 15 Dec 2026 10:38:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drivers/char: imx-lpuart: add i.MX8ULP compatible
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <volodymyr_babchuk@epam.com>, Peng
 Fan <peng.fan@nxp.com>
References: <PN7PR01MB7910513B520F521E8315331EE5EC5F2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
Content-Language: en-US
From: John Ernberg <john.ernberg@actia.se>
In-Reply-To: <PN7PR01MB7910513B520F521E8315331EE5EC5F2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-purgate-ID: tlsNG-bad1c0/1797327542-3AAD8034-6F4C92DD/0/0
X-purgate-type: clean
X-purgate-size: 552
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Edwin,

On 15/12/2026 10:20, Edwin Thankachan wrote:
> The LPUART on i.MX8ULP, i.MX93, i.MX94 and i.MX95 uses the same
> registers as the one on i.MX8QXP for everything this driver does. Add
> "fsl,imx8ulp-lpuart", the compatible that their device trees list and
> that Linux binds through, so that the driver can be used on these SoCs.
> 
> Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>
> Reviewed-by: Michal Orzel <michal.orzel@amd.com>

Reviewed-by: John Ernberg <john.ernberg@actia.se>

Thanks! // John Ernberg

