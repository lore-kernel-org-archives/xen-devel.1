Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD47606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 13:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=a6NTPNfC
Received: from list by lists.xenproject.org with outflank-mailman.1553636.1724900 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjGTU-0002aF-K5; Thu, 31 Dec 2026 13:45:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553636.1724900; Thu, 31 Dec 2026 13:45:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjGTU-0002a6-GF; Thu, 31 Dec 2026 13:45:48 +0000
Received: by outflank-mailman (input) for mailman id 1553636;
 Thu, 31 Dec 2026 13:45:47 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc594d2f000f201@swg.vates.tech>)
 id 1xjGTT-0002Zz-HO
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 13:45:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjGTS-009cxC-Ey
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 14:45:46 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc594d2f000f201@swg.vates.tech>)
 id 6b365c59-2eae-0a2a0a5409dd-0a2a450783fe-36
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 14:45:46 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc594d2f000f201@swg.vates.tech>)
 id 6b365c85-b4ea-0a2a45070019-b9ff1c1292f1-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 14:45:42 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2cc594d2f000f201.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 13:45:34 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 2671492003E;
 Thu, 31 Dec 2026 13:45:33 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=G3NEG/6rVUgv5G7lTexS7/TEGCma1hPeC8PGuXmpngg=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=a6NTPNfCZiP2dfT3vmlb8ZerQFvISv5b7kdIvL0FDekOpZAZMAT8aOVsOPDJDnLlBL75dnyOY
 QL4iUofTfoHobq0PScA0PFIggup14pMF0FtTDsuoIFUt0MbEvkEywXMeCwCTbiEpp9YgPs7lP6b
 M48rCBZE8lWkKMEg1eNDtBpeJoa+zoo0si/1IOgpDexaIMUf299whDUbAJAzjRd34zAuVQ6Yio/
 KJb5p1wbXfUpS+o4a0VAO4EOiKO137k6wFmqg6LGM2sewb0fuUN9JalGZ7FxrWcnc1WT+PSCiy1
 O6Js+m165uFtF52zJVrEl5+Udx4b/XQDRCSYR3xRgjBQ==
X-Zone-Loop: 9715563a58bef6fe33572408449dcad77da5260fcea8
x-campaign-type: default
x-transaction-id: 36ce85b3-877f-495e-bdb5-b3e56c388ca3
x-swg-uid: 01-9c96a191-8ca7-4093-a779-94ecbd52c62f
X-Mailer: Sweego
Message-ID:
 <1798724734.8631fc262581453bbf619ec5b2062170.1a2cc594d2f000f201@vates.tech>
x-swg-bid: 1798724734.8631fc262581453bbf619ec5b2062170.1a2cc594d2f000f201
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 11/39] xen/riscv: extend exception tables with type
 and data fields
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Jan Beulich <jbeulich@aol.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
In-Reply-To: <7018c6ba-f400-45d6-9393-098bc69c634c@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <011ef2953423844965b8d83b36ce95c3370e3bff.1798106449.git.oleksii.kurochko@gmail.com>
 <caedab70-0169-4084-838b-ea5426ebffb8@aol.com>
 <7018c6ba-f400-45d6-9393-098bc69c634c@gmail.com>
Date: Thu, 31 Dec 2026 14:45:27 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798724727; l=652;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=Dgw2ZD865WkB2Oh8CLVXqwjdVVpt4jskyN0e3sgCWbc=;
 b=yTxpHdOJSCZGjgBf6W9Q0MQF4+/y+rXFcKeheDrf5Tv2+WKgW6pCf4c8Ipgo10vxlK794t7rT
 zVhgOnBIJIBBbwaX4LQ33Is98y27P4/L2MvL9QcuWdF19EZYoNG9fQO
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798724733366
X-purgate-ID: tlsNG-ef75cf/1798724746-A7CD7AE4-4DF2B269/0/0
X-purgate-type: clean
X-purgate-size: 652
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-31 12:03:29+01:00, Oleksii Kurochko wrote:
> [ ... 28 lines skipped ... ]
> but setting one bit per entry, rather than counting the entries, also 
> catches a GPR that is missing while another one is listed twice so I 
> will use the first option.
I'm okay with that.
> [ ... 25 lines skipped ... ]
> > Personally I think the two &-s read a little odd / confusingly. I'd
> > suggest
> > 
> >      return &regs->zero + array_index_nospec(num, NR_GPRS);
> > 
> > yet I won't insist.
> 
> Lets follow your suggestion, it looks fine to me.
It effectively read better, thanks.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

