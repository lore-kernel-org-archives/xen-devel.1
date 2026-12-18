Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBD1606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEmXbuEO
Received: from list by lists.xenproject.org with outflank-mailman.1540259.1718041 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeYoW-0004gx-8y; Fri, 18 Dec 2026 14:20:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540259.1718041; Fri, 18 Dec 2026 14:20:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeYoW-0004gS-5Y; Fri, 18 Dec 2026 14:20:04 +0000
Received: by outflank-mailman (input) for mailman id 1540259;
 Fri, 18 Dec 2026 14:12:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <onlywig@gmail.com>) id 1xeYgs-0002jH-Jy
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 14:12:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeYgs-00AHRy-0f
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 15:12:10 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <onlywig@gmail.com>)
 id 6b253f38-8faa-0a2a0a5109dd-0a2a450b9a9e-2
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:12:09 +0100
Received: from [209.85.216.47] (helo=mail-pj1-f47.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <onlywig@gmail.com>)
 id 6b253f38-b7e8-0a2a450b0019-d155d82fdd9f-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:12:09 +0100
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b40f4d4b5dso844436a91.1
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 06:12:09 -0800 (PST)
Received: from wig-Precision-3660.. (211-23-39-77.hinet-ip.hinet.net.
 [211.23.39.77]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4c75sm25812761a91.9.2026.12.18.06.12.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:12:07 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603128; x=1798207928; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=POaGogJpsPjRuEbFNOcWXpIi2RrX3471iGuzfNhNPHs=;
        b=ZEmXbuEODI8ojlTh7qW7lNGJ4wW+VZiOs+KQNnwTcFz6ATuSsu9HxmmRAo9qTcd5C0
         Q5fDgy7PtNdcDmeOPSCDnyyIVGcp43F3/+0NTHnP1t6mILOBqfjVQmrHMIIsrz3KsENp
         zYIF/O6GPdt0wk04JEE9kt3shtzbaMlOeLQxqzZ+sxqp9tHBaMLnpLcNUu9DDG+C/cTk
         Uf6BXXBPLhUtHPlAzkAgXYcTPTVxwy+0f9JddB3PGPyTLaHM3631BHu7U7UncLJtGfN4
         Dae5DA35tQn3oKGpnBF8H7PaJk8/I+3tbIFInnFG9MPGGgEPWiYN2HPjzo4s8n8mm0Of
         47pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603128; x=1798207928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=POaGogJpsPjRuEbFNOcWXpIi2RrX3471iGuzfNhNPHs=;
        b=Y/wcGVMWmROrXD6+oSTxgGWhsFm9XIcaCtAulrrF8yJKTOATzOdtElyzLRYKyK9zdA
         HbekD3vJhETGjAksK+P2aLZ+L6yEbXVPE17izRawSv7u6tXYrzl0Yfm1GD1OGe8YeEfe
         EpsGFUXuKivsh4vuY/ljALlTILYt/tAlIOoM5PO1KJvoU0YdQdeL8ZrXv1z+L8Ent8ZA
         vfo7bKNSG8epAp6cR5tjaWMKjXwkzxvpr6qyIOr2HIEP57kxb3lpCDAVEajt49fpnmjA
         Ln2CmUdjyp5uurlpoyyeJ/Of4tBWynMMDcRa1cItywL/KD84NiMy9zz1yQwu05mrIzXJ
         ob2w==
X-Gm-Message-State: AB4q+uH1KAx4LiDmsim8lQS/OlsjOTlUpSH4wktvQ8dTcvl+sQnSiYVS
	pBvXe8Ei9/RmlVixBZMeXI9myAPOaVYMUBHO0buWDHhhmJn72nLANwKK
X-Gm-Gg: AZFdTZfKyLNR21t7ln2QJD57fUJ1oxHaYhLfr7pCIA17fqxyj9eIeNzLkchyo1HS9I9
	eYZ3hLYxCbG32/KAMWfwcY8XbI5kx9y2p9jOzyFuPNODTSt7fzL7lzzPIVP0zG4nq7A15Gdlvy/
	wltg0iHjrCCzyRSkj82S73VUIzb58BWtoA+PNjerLyF+6tRbWjJoBx5gJ/CK0QDhXoLJGL24kM8
	fZQi/3kffSSHe8BsOO2QsyvrY/QzzpWQUaNaZQWNnl/pJf2tGFIwJpM/fp5qFwsj3PXbd951Gcw
	bqgRQitPX4f1RVkirlVD51iiUKUBpg8N2Wq1Zxo49ez3zpIvCEzRbhV5KaT9qWI2aFA1fQI++kD
	OTPGbIi6T8jODQM0f2homOKeOJPKsKi72t4eG7kC8WOCqjuUFcqsyu3fSJ0J3NDHOOJwTUc+QWA
	8rxzTRNMXPPpFjlGfMpDlAn00Ncjxffpu/vMu7to/cUmWYJuRlPDzOCsFdT+XlOKV/YJuxyBxBw
	sXtkyWp6QUexZv7E+4//KB5jC2nZRuGcFvvKquSTK4+pQVoTHaUHcY2yfgVdxlvKKnOwnlGlyRH
	wH5zOrNo4VqOFUsZmr65dO+eCIZ5JltRZO/P1xZi3xGm7mdJmUiqoXyUnj55LBaZVQlASbE0HfS
	zNM8M36oiyOBp
X-Received: by 2002:a17:90b:4d86:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b97013ddb2mr4508663a91.10.1797603127680;
        Fri, 18 Dec 2026 06:12:07 -0800 (PST)
From: Wig Cheng <onlywig@gmail.com>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: xen-devel@lists.xenproject.org,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Edwin Thankachan <Edwin.Thankachan@electrifex.com>
Subject: Re: [PATCH] drivers/char: imx-uart: use interrupt-driven transmit
Date: Fri, 18 Dec 2026 22:11:57 +0800
Message-ID: <20261218141157.1592271-1-onlywig@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <PN0PR01MB9221AF3861CCF77DCB6ED21CFD5C2@PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM>
References: <PN0PR01MB9221AF3861CCF77DCB6ED21CFD5C2@PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1797603129-ABCD79EA-06695E46/0/0
X-purgate-type: clean
X-purgate-size: 342
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 05:50, Anandu Padinhare wrote:
> Call serial_async_transmit() once the interrupt is set up, as was done
> for imx-lpuart in commit e1b61f9f54f7 ("drivers/char: imx-lpuart: use
> interrupt-driven transmit").  ->tx_ready() already returns 0 or 1, so
> no other change is needed.

Reviewed-by: Wig Cheng <onlywig@gmail.com>

