Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F02606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=jnw96MF7
Received: from list by lists.xenproject.org with outflank-mailman.1525156.1711234 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc98V-0007bZ-7R; Fri, 11 Dec 2026 22:30:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525156.1711234; Fri, 11 Dec 2026 22:30:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc98V-0007bS-3g; Fri, 11 Dec 2026 22:30:43 +0000
Received: by outflank-mailman (input) for mailman id 1525156;
 Fri, 11 Dec 2026 22:30:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2673acaa90002dc8@swg.vates.tech>)
 id 1xc98U-0007a8-2H
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:30:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc98T-00HSY4-FP
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 23:30:41 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2673acaa90002dc8@swg.vates.tech>)
 id 6b1c7967-8faa-0a2a0a5109dd-0a2a450ba33a-22
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:30:41 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2673acaa90002dc8@swg.vates.tech>)
 id 6b1c7991-b7e8-0a2a450b0019-b9ff1c12afe9-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:30:41 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2673acaa90002dc8.00b for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 22:30:35 +0000
Received: from [100.68.94.6] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 323B081CAF;
 Fri, 11 Dec 2026 23:30:34 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=d+vRivWZaf7teVTuRreNJ8ZvG3AyTO9J7+QEpXpsHvc=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=jnw96MF78SwpUHgAckAn+7M8j7yEITKhQCKd14ekTzSGP0lrEkiAtlW/lEPFXW5Z3U+uTYp0N
 twgBAwgA9oaoxp/h5Sj+iug8soZkAdsAOTqCP364q5symv+v+LTpDdRf9xZvrzLqMxRZ17lnp3M
 3yDcFXKTDhe5L7Z9GPzpgFv2DYwak5y7whr1hdJD5EgD6jEtJDU96Csi4zMTr9LJS+jhjQ00Xse
 avoS20EVC5ysk5GsGbDtDuXlCHLqjDxeWcwqhMAZfsBZvFGlol052jQgUKPqbqYYhF/n+PXfrFQ
 dDrVHf+2ZktCveZpQF/G585S1Lr+CdhKRW5TeP9z0z/w==
X-Zone-Loop: bb22ffba3dda3c4f8ce126156d8a9735fde1641ec417
x-campaign-type: default
x-transaction-id: cbacd879-4e98-43db-8b58-38d4f36a388a
x-swg-uid: 01-62c4aa11-6e6d-4a56-893e-5d56a22759fc
X-Mailer: Sweego
Message-ID:
 <1797028236.8631fc262581453bbf619ec5b2062170.1a2673acaa90002dc8@vates.tech>
x-swg-bid: 1797028236.8631fc262581453bbf619ec5b2062170.1a2673acaa90002dc8
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 5/7] automation/qtb: add QTB framework README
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
In-Reply-To: <839d734d-5dfd-6877-dacb-4cc438df0cc5@kernel.org>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
 <1796982378.8631fc262581453bbf619ec5b2062170.1a2647f111e000607d@vates.tech>
 <839d734d-5dfd-6877-dacb-4cc438df0cc5@kernel.org>
Date: Fri, 11 Dec 2026 23:30:28 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797028228; l=1090;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=8kYuYElJrfQpqOVWE/zHG91CMoFAQcx84sMgRtMwQvE=;
 b=r7O1N0Rp1PmzZgUTxLImZq63184/Vwfe5txZKsKYCvlfkNjgkvmXZQMoq6U3mCJjEb4wQLcT5
 Hmfy1FP/7oTAyKgDH4FG6LwgZN5BuZ4mllKiIGnPQySQrnopljZ7+Ve
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797028234465
X-purgate-ID: tlsNG-42698a/1797028241-ABAD09EA-F382A674/0/0
X-purgate-type: clean
X-purgate-size: 1090
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 14:09:54-08:00, Stefano Stabellini wrote:
> On Fri, 11 Dec 2026, Baptiste Le Duc wrote:
> 
> > Document the qtb riscv64 test framework in a README.
> > 
> > It covers:
> >   - the core concepts: a test type is a pytest module under tests/, a test
> >     is a function parametrizing the `machine` fixture with what it boots
> >   - the source files layout
> >   - the prerequisites and how to run the tests with pytest, with logs and
> >     a JUnit report as CI does
> >   - how to run them in the CI container
> >   - how to add a test and how to add a new test type.
> > 
> > Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> > Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
> 
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> 
> with a couple of minor changes I'll make on commit:
> 
> - pass -p no:cacheprovider in the "what CI does" command, as the CI
>   job does, so that no .pytest_cache is left in the tree
> - wrap the lines over 80 columns
I agree, thanks!

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

