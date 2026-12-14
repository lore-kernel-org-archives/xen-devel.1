Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B25606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xoqamrjr
Received: from list by lists.xenproject.org with outflank-mailman.1530884.1713462 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdDvj-0007jM-EB; Mon, 14 Dec 2026 21:49:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530884.1713462; Mon, 14 Dec 2026 21:49:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdDvj-0007jF-A8; Mon, 14 Dec 2026 21:49:59 +0000
Received: by outflank-mailman (input) for mailman id 1530884;
 Mon, 14 Dec 2026 21:49:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdDvh-0007j6-JD
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:49:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdDvg-00E6h6-Ox
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 22:49:56 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b20642b-e002-0a2a0a5209dd-0a2a4504b1d2-48
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:49:56 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b206483-b57f-0a2a45040019-aceafc1fca1a-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:49:56 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 900FE43E32;
 Mon, 14 Dec 2026 21:49:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39C581F00936;
 Mon, 14 Dec 2026 21:49:53 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284994;
	bh=jgp8PiSGg3A3DqdSH0R2zUVDLRvyHNKdLhOGmBBXa+k=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=XoqamrjrHCzZnsQpkZrKlCET25JJQYpPCDbLsAybBJQirLDhuelTZdNASrlNQ67gP
	 9kqM2KY1oEitH9kYwuBo/WHK0CAVg2LPjYaRpr+ID1/fWRgP1Owa37m5T8G4a5zT8Z
	 JPTmNpMzGSIpc8Qj7Cv9VdLlhjpN2HBjDyd3dLpa6zh0/o/hzF5fbxi/0hnYnHxo/X
	 RUlXQfHObf7I1xjb0XspMFW63HsQT2qCQ/mi05dtz7nuRIHBpwdFWRbjWTN4WOk/jO
	 5IXudB6XVtsgx4V5P6OeZRiNqf00YhNzTO4lpeyJgoGlaPpo/p9IC3y1NGvM4XKSjq
	 31EyIGzuIr6Kw==
Date: Mon, 14 Dec 2026 13:49:52 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
cc: John Ernberg <john.ernberg@actia.se>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    "Volodymyr_Babchuk@epam.com" <volodymyr_babchuk@epam.com>
Subject: Re: [PATCH] drivers/char: imx-lpuart: use interrupt-driven
 transmit
In-Reply-To: <PN7PR01MB79105197AE7C516647D790893EEC502@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
Message-ID: <02e9897b-8153-0e85-5f4c-c8c8c9fd7f71@kernel.org>
References: <PN1PPFAD8E819240FB132FD32571E662DE3EC4B2@PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM> <200d8734-3d7b-4a5b-84d8-46d21555aa75@actia.se> <PN7PR01MB79105197AE7C516647D790893EEC502@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1433721911-1797284994=:1770038"
X-purgate-ID: tlsNG-ebf023/1797284996-C38C1B50-27709272/0/0
X-purgate-type: clean
X-purgate-size: 2795
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1433721911-1797284994=:1770038
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

Done!

On Mon, 14 Dec 2026, Edwin Thankachan wrote:
> Hi Stefano,
> John's Reviewed-by and Tested-by are in now. Could you ack and commit this when you get a chance?
> 
> Best Regards,
> 
> Edwin Thankachan
> Embedded Software Engineer
> 
> Electrifex Technologies Pvt. Ltd.,
> 
> Email: edwin.thankachan@electrifex.com
> Web: http://www.electrifex.com
> 
> ___________________________________________________________________________________________________________________________________________
> From: John Ernberg <john.ernberg@actia.se>
> Sent: 07 December 2026 19:57
> To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>; xen-devel@lists.xenproject.org <xen-devel@lists.xenproject.org>
> Cc: Stefano Stabellini <sstabellini@kernel.org>; Julien Grall <julien@xen.org>; Bertrand Marquis <bertrand.marquis@arm.com>; Michal Orzel
> <michal.orzel@amd.com>; Volodymyr_Babchuk@epam.com <volodymyr_babchuk@epam.com>
> Subject: Re: [PATCH] drivers/char: imx-lpuart: use interrupt-driven transmit  
> [You don't often get email from john.ernberg@actia.se. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Hi Edwin,
> 
> On 03/12/2026 07:45, Edwin Thankachan wrote:
> > The driver handles the TX interrupt but never calls
> > serial_async_transmit(), so every console character is written
> > synchronously. serial_puts() holds the port's tx_lock with interrupts
> > disabled meanwhile. Each console line therefore keeps a CPU spinning
> > with interrupts off until it has been transmitted, which takes about
> > 5 ms for a 60-character line at 115200 baud.
> >
> > Call serial_async_transmit() once the interrupt is set up, as ns16550
> > does, so printk() only queues characters and the TX interrupt drains
> > the buffer.
> >
> > This requires ->tx_ready() to return the number of characters the port
> > can accept, as the serial core expects. It returns the raw UARTSTAT_TC
> > bit instead, which serial_tx_interrupt() would take as a count of
> > 4194304 characters. Return 1 when TDRE is set, which is also what
> > ->putc() waits for.
> >
> > Fixes: 44e17aa60d47 ("xen/arm: Add i.MX lpuart driver")
> > Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>
> Looks correct to me, and works well on our imx8qxp boards.
> 
> Reviewed-by: John Ernberg <john.ernberg@actia.se>
> Tested-by: John Ernberg <john.ernberg@actia.se> # imx8qxp
> 
> Thanks! // John Ernberg
> 
> 
--8323329-1433721911-1797284994=:1770038--

