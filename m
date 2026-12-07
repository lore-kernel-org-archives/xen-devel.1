Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45EE606A31F
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:27:50 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1517541.1706373 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaZgh-0004H1-GO; Mon, 07 Dec 2026 14:27:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517541.1706373; Mon, 07 Dec 2026 14:27:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaZgh-0004Gu-Cq; Mon, 07 Dec 2026 14:27:31 +0000
Received: by outflank-mailman (input) for mailman id 1517541;
 Mon, 07 Dec 2026 14:27:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <john.ernberg@actia.se>) id 1xaZgf-0004Go-DQ
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 14:27:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaZge-002efg-NI
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 15:27:28 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <john.ernberg@actia.se>)
 id 6b16c24d-bab6-0a2a0a5309dd-0a2a4506a7fa-4
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 15:27:28 +0100
Received: from [212.181.117.226] (helo=mail.actia.se)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <john.ernberg@actia.se>)
 id 6b16c250-195a-0a2a45060019-d4b575e2b0ef-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 15:27:28 +0100
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 15:27:27 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
Message-ID: <200d8734-3d7b-4a5b-84d8-46d21555aa75@actia.se>
Date: Mon, 7 Dec 2026 15:27:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drivers/char: imx-lpuart: use interrupt-driven transmit
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, "Volodymyr_Babchuk@epam.com"
	<volodymyr_babchuk@epam.com>
References: <PN1PPFAD8E819240FB132FD32571E662DE3EC4B2@PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM>
Content-Language: en-US
From: John Ernberg <john.ernberg@actia.se>
In-Reply-To: <PN1PPFAD8E819240FB132FD32571E662DE3EC4B2@PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-EsetResult: clean, is OK
X-EsetId: 37303A29379CA95B637666
X-purgate-ID: tlsNG-16d1c6/1796653648-FCE0677B-C1DFB5A6/0/0
X-purgate-type: clean
X-purgate-size: 1253
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Edwin,

On 03/12/2026 07:45, Edwin Thankachan wrote:
> The driver handles the TX interrupt but never calls
> serial_async_transmit(), so every console character is written
> synchronously. serial_puts() holds the port's tx_lock with interrupts
> disabled meanwhile. Each console line therefore keeps a CPU spinning
> with interrupts off until it has been transmitted, which takes about
> 5 ms for a 60-character line at 115200 baud.
> 
> Call serial_async_transmit() once the interrupt is set up, as ns16550
> does, so printk() only queues characters and the TX interrupt drains
> the buffer.
> 
> This requires ->tx_ready() to return the number of characters the port
> can accept, as the serial core expects. It returns the raw UARTSTAT_TC
> bit instead, which serial_tx_interrupt() would take as a count of
> 4194304 characters. Return 1 when TDRE is set, which is also what
> ->putc() waits for.
> 
> Fixes: 44e17aa60d47 ("xen/arm: Add i.MX lpuart driver")
> Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>
Looks correct to me, and works well on our imx8qxp boards.

Reviewed-by: John Ernberg <john.ernberg@actia.se>
Tested-by: John Ernberg <john.ernberg@actia.se> # imx8qxp

Thanks! // John Ernberg

