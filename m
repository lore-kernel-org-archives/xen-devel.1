Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250EB606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:21:57 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1511791.1704172 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ24U-0008Fk-Dg; Thu, 03 Dec 2026 08:21:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511791.1704172; Thu, 03 Dec 2026 08:21:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ24U-0008Fd-As; Thu, 03 Dec 2026 08:21:42 +0000
Received: by outflank-mailman (input) for mailman id 1511791;
 Thu, 03 Dec 2026 08:21:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <john.ernberg@actia.se>) id 1xZ24S-0008FW-Or
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:21:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ24S-00CzeM-1J
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:21:40 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <john.ernberg@actia.se>)
 id 6b11267f-8faa-0a2a0a5109dd-0a2a4501d954-36
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:21:39 +0100
Received: from [212.181.117.226] (helo=mail.actia.se)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <john.ernberg@actia.se>)
 id 6b112693-5bcc-0a2a45010019-d4b575e2faea-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:21:39 +0100
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 09:21:39 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
Message-ID: <4761919c-cea4-4edc-8465-4afa04de4885@actia.se>
Date: Thu, 3 Dec 2026 09:21:32 +0100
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
X-EsetId: 37303A29379CA95B607C62
X-purgate-ID: tlsNG-d62444/1796286099-BE8D15FD-BA1FEC52/0/0
X-purgate-type: clean
X-purgate-size: 2772
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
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
> ---
> Tested on an i.MX95 board (Xen 4.21 based tree, which adds an i.MX95
> compatible entry): Xen, dom0 and three domUs boot.
> Build-tested on staging for arm64.
> 
> Example of the stall: with guest_loglvl=all, each
> XEN_DOMCTL_memory_mapping call logs one line. Timing the dom0 privcmd
> ioctl over 16 s, the call took 5.66 ms (median) before this patch and
> 0.071 ms after.
> 
> One interrupt per character is enough for a console; using the TX FIFO
> depth in ->tx_ready() could follow separately. When the transmit buffer
> overflows, characters are dropped instead of stalling the CPU, as with
> the other interrupt-driven UART drivers; "sync_console" keeps the old
> behaviour.
> 
>   xen/drivers/char/imx-lpuart.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/drivers/char/imx-lpuart.c b/xen/drivers/char/imx-lpuart.c
> index cf034d7ed062..469d791894bd 100644
> --- a/xen/drivers/char/imx-lpuart.c
> +++ b/xen/drivers/char/imx-lpuart.c
> @@ -98,13 +98,15 @@
>       temp |= (UARTCTRL_RIE | UARTCTRL_TIE);
>       temp |= UARTCTRL_ILIE;
>       imx_lpuart_write(uart, UARTCTRL, temp);
> +
> +    serial_async_transmit(port);
>   }
> 
>   static int imx_lpuart_tx_ready(struct serial_port *port)
>   {
>       struct imx_lpuart *uart = port->uart;
> 
> -    return imx_lpuart_read(uart, UARTSTAT) & UARTSTAT_TC;
> +    return !!(imx_lpuart_read(uart, UARTSTAT) & UARTSTAT_TDRE);
>   }
> 
>   static void imx_lpuart_putc(struct serial_port *port, char c)
> 
> base-commit: 0f5037b465b647428b66ba2d413f44315d5b97d0

I'm a bit short on time this week, I'll have a proper look at it early 
next week.

Thanks! // John Ernberg

