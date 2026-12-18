Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D251606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmOjjGrB
Received: from list by lists.xenproject.org with outflank-mailman.1540883.1718254 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeevq-0005qR-JO; Fri, 18 Dec 2026 20:52:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540883.1718254; Fri, 18 Dec 2026 20:52:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeevq-0005qK-GZ; Fri, 18 Dec 2026 20:52:02 +0000
Received: by outflank-mailman (input) for mailman id 1540883;
 Fri, 18 Dec 2026 20:52:01 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeevp-0005qD-Re
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 20:52:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeevp-009tH7-8k
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 21:52:01 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b259c9c-8faa-0a2a0a5109dd-0a2a4508cebc-48
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 21:52:01 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b259cf0-f659-0a2a45080019-ac6904feed60-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 21:52:01 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 643A7618D5;
 Fri, 18 Dec 2026 20:51:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A701F000DA;
 Fri, 18 Dec 2026 20:51:57 +0000 (UTC)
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
	s=k20260515; t=1797627119;
	bh=a2d+J9BtanQ6zFQeIHekTJY37hmr9+kgJgrJs9PU87s=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=KmOjjGrBInBb+TzaTt9AnzCkM3Jlz5cZJq/z8R1qe3bRZxXYI2DuJZFsyWLF7W3VH
	 yocBs65K8ILtWAzPAV93XKp1rOJiJef6HhaqXZJ+tjnZryMR4NldT2shzYyvVHY5uo
	 6CxvmHAnFP/L1op1HdFXg1QNQisogkwVSLFnmtjF+hCPbH0lgA4HwpEVJibeJgU8ok
	 rENePCH2D2EABPjuo29AZXOGz7TeAdtDHESp90FoyMaMbfDAGkuRn2n+Uq+ngmL8cb
	 ZEZzASlBGIBVogqrKP8M5AB0mILq8GVD6X2vzenqDKRLA+DY0tE9/MuK06jEwZ7HO3
	 ZPNd+zkMxioNw==
Date: Fri, 18 Dec 2026 12:51:56 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
cc: Anandu Padinhare <Anandu.Padinhare@electrifex.com>, 
    Xen-devel <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "Orzel, Michal" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <volodymyr_babchuk@epam.com>, 
    Wig Cheng <onlywig@gmail.com>
Subject: Re: [PATCH] drivers/char: imx-uart: use interrupt-driven transmit
In-Reply-To: <PN7PR01MB791051D115068258DF5691EB05EC5C2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
Message-ID: <93d51439-59ec-34f1-7aa7-f7c3878e48d9@kernel.org>
References: <PN0PR01MB9221AF3861CCF77DCB6ED21CFD5C2@PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM> <PN7PR01MB791051D115068258DF5691EB05EC5C2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797627121-CD14E87B-18CEC69E/0/0
X-purgate-type: clean
X-purgate-size: 504
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Edwin Thankachan wrote:
> On 18/12/2026 05:50, Anandu Padinhare wrote:
> > The driver handles the TX interrupt (start_tx/stop_tx and the TRDY check
> > in imx_uart_interrupt()) but never calls serial_async_transmit(), so the
> > console is always written synchronously.
> [...]
> > Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> 
> Reviewed-by: Edwin Thankachan <edwin.thankachan@electrifex.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>

