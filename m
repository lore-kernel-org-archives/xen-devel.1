Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADCF606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=qHBlOHvA
Received: from list by lists.xenproject.org with outflank-mailman.1525150.1711225 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc97Q-0005yl-Uh; Fri, 11 Dec 2026 22:29:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525150.1711225; Fri, 11 Dec 2026 22:29:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc97Q-0005yd-Rq; Fri, 11 Dec 2026 22:29:36 +0000
Received: by outflank-mailman (input) for mailman id 1525150;
 Fri, 11 Dec 2026 22:29:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a26739d37b0002dc8@swg.vates.tech>)
 id 1xc97P-0005yX-C4
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:29:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc97O-00HSLS-Lc
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 23:29:34 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a26739d37b0002dc8@swg.vates.tech>)
 id 6b1c78f7-8faa-0a2a0a5109dd-0a2a4508c320-30
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:29:34 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a26739d37b0002dc8@swg.vates.tech>)
 id 6b1c794e-f659-0a2a45080019-b9ff1c23959d-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:29:34 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a26739d37b0002dc8.00b for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 22:29:32 +0000
Received: from [100.68.94.6] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id A372E81E26;
 Fri, 11 Dec 2026 23:29:31 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=hdHikzTkCvGBkXH2konBqlXI2GujkUSGh0k0mzRh3fA=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=qHBlOHvAm4PuOJSrPDbyPj80klu3HVDnLyT1Bzrf8WseME7gQrhcBbLJGMcYizSVKmhFevxza
 QjkzSy5q/jDoJ5PaCx2PJizDX+yNEiw78/MRuYz9XudaBIo6xmIEltJgWw8BWJ10T/yXeQAdBv0
 b6bRXz1WDNJI9nhTTLpQ2Y8500Nyo6clPFbrs/fD05gsm1GRps8X0joJ09Rv+LLCbgh0ggfW0P2
 T3tXt+vqKZR1vNpeVrRpyavM7RmCo1KTieuALwAbHwrVshw5FbwyFtc5kuuxlunqyNJcMDWMrRQ
 tEo3dlyZNm4xqhSNza4a43XQCIbg2zgU+kqNO/C5+gsw==
X-Zone-Loop: 54e44e06cd8151c1c1d869c9317b35141ca80265ff48
x-campaign-type: default
x-transaction-id: dc869ed2-d905-46c8-9c03-452016f5ce1a
x-swg-uid: 01-5ce4fe1f-1c98-4636-906f-e0c3e9d63346
X-Mailer: Sweego
Message-ID:
 <1797028172.8631fc262581453bbf619ec5b2062170.1a26739d37b0002dc8@vates.tech>
x-swg-bid: 1797028172.8631fc262581453bbf619ec5b2062170.1a26739d37b0002dc8
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 3/7] automation/qtb: add the QTB machine for riscv64
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Alejandro Vallejo <alejandro.garciavallejo@amd.com>, 
 Zhang Zheng <zhangzheng@iscas.ac.cn>, Denis Mukhin <dmukhin@ford.com>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Hiago De Franco <hfranco@baylibre.com>
In-Reply-To: <6792b460-a778-a7da-28e8-9893671e8397@kernel.org>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
 <1796982377.8631fc262581453bbf619ec5b2062170.1a2647f0c7d000607d@vates.tech>
 <6792b460-a778-a7da-28e8-9893671e8397@kernel.org>
Date: Fri, 11 Dec 2026 23:29:26 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797028166; l=2019;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=4fGnUODUWMpKuMtCwbmPyzjJou7MpizAwYaELujIiCQ=;
 b=s2pgRaEtW3M/6WM/qb31IzjYucboHVgdvyX/V3Ji+7i86xtALE+HgogM0v/bLIngBEGyd63kj
 HFTBrJiGEc2DP8x9J3n8f7xAipOy7bTk+PGuqS7AvI0hKrytBTqAJhX
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797028171929
X-purgate-ID: tlsNG-c1860d/1797028174-D497287B-1437E542/0/0
X-purgate-type: clean
X-purgate-size: 2019
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 13:57:49-08:00, Stefano Stabellini wrote:
> On Fri, 11 Dec 2026, Baptiste Le Duc wrote:
> 
> > The QTB (QEMU Test Bench) Python package drives a QEMU process over QMP and
> > qtest through QtbMachine, which leaves the QEMU binary (_resolve_binary())
> > and the machine part of its command line (_machine_args()) to a subclass.
> > 
> > Add RiscvTestMachine, the riscv64 implementation of QtbMachine, with:
> >   - HostConfig, the test-agnostic description of the host (Xen) to boot:
> >     for now, the pCPU count and the RAM size.
> >   - The QEMU command line that boots Xen on the virt machine in
> >     aia=aplic-imsic mode, using the distribution's qemu-system-riscv64,
> >     found in PATH, and the OpenSBI it bundles. Xen is resolved from the
> >     binaries directory before QEMU starts, so a missing one fails the
> >     test without launching QEMU for nothing.
> >   - expect_console() waits for a string on a console and turns a timeout or
> >     a closed console into an AssertionError, which pytest reports as a test
> >     failure.
> >   - Xen's console is mirrored to stdout, so a failing test shows where Xen
> >     stopped without fetching its log from the artifacts.
> > 
> > QtbEnv (qtb/env.py) holds the directories shared by every test, and
> > qtb/utils.py holds the generic path helpers.
> > 
> > Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
> > Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> > Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
> 
> Acked-by: Stefano Stabellini <sstabellini@kernel.org>
Thanks!
> 
> with a couple of minor changes I can make on commit:
> 
> - env.py: drop "prepared by the launcher" from the docstrings
> - machine.py: the console parameter of expect_console() should be
>   "GuestConsoleSession | None"
> - machine.py, utils.py: wrap the three lines over 80 columns
I agree on these changes, thanks a lot for review.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

