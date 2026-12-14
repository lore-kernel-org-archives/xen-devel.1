Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA85606A329
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwL5I+8N
Received: from list by lists.xenproject.org with outflank-mailman.1530460.1713110 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pW-0005Ci-6F; Mon, 14 Dec 2026 17:27:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530460.1713110; Mon, 14 Dec 2026 17:27:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9pW-0005Cb-3L; Mon, 14 Dec 2026 17:27:18 +0000
Received: by outflank-mailman (input) for mailman id 1530460;
 Mon, 14 Dec 2026 17:27:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9pV-0005AX-9G
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:27:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9pU-007kth-M7
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:27:16 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026ee-2eae-0a2a0a5409dd-0a2a45088c24-18
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:16 +0100
Received: from [209.85.214.175] (helo=mail-pl1-f175.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026f3-f659-0a2a45080019-d155d6afc05a-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:27:16 +0100
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f0621eec70so33945455ad.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:27:16 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm50098365ad.15.2026.12.14.09.27.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:27:14 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269234; x=1797874034; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yyvq7V7NeJCXVSN8NlIuYhyWsLmOnOyNOzjaiQqF4RU=;
        b=IwL5I+8N3EfgDf0mmnhFVGVFfzKA0GjVzki8VONX+Dh+qHQe9R41EqLifixo4gvqjM
         zfwniHH8u/kTI2dQE+RQdwS8geXej8lBjx1ono8Y0i8iJuSx+MFGT9K5oClHrpoRtxlx
         +ucvDLnsxNV07nZVwKmS/OwiVlzixW/l/r6pUY+W0jRvSghthptzMNkwyKR0YR9xnzNT
         oUsfDOp01RvYsJ6feU2Us5SuVeVok8SgK2pQQHF3RXuZgi65T62V6VwcNDkYc/fLvd+v
         9QGRVAf/sTp94uuVIPIq9CgEMo7JejszpDrSraKOegkHzrLK4LfMIgW+W0LslumR++cg
         gCCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269235; x=1797874035;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yyvq7V7NeJCXVSN8NlIuYhyWsLmOnOyNOzjaiQqF4RU=;
        b=i1HxwEPz3HTfc62YFIBxOPVi++df4ggxGRqU9wv744pFQhwMiAdMOkK9BkotUb7Bji
         SCbeoaqt4ksnpxVrkIAAJ97PlqZW1J4pVMu6a3l2DG/M15e1iKVeGENOosWfYrfoYahG
         M4jTop5NN31Cpa7jmMQ2rMw7UxmlhVYYAIx+L7XicvNrKeH/DRlvuhZd6Nw2uoPDBZeR
         0HYrTNJW8dlfPlDLas4gr6L8fLnOK4M+i83m9pbeQa6KoX3ZKjSjW2oBv6xs7yEviPxa
         DGoyRgDwQEbPKZUWaxzoqj+ed001K8jbMcpjv9KDqiDpmXD1WqVrgZEgdOccnvB0ftx8
         zznA==
X-Gm-Message-State: AB4q+uFaSlSv4D6wZaZ+N2AyEvX2yLWoBjz8mbr9b0ZIiDeRGYDbSTxn
	CNdS4FYyp9K5vCVZDqo3aqB1eujkIDswZ6Z+222Iwnzq76bROU6CLuAdm4IEeg==
X-Gm-Gg: AZFdTZf1Nzmh/j35Q5z9hDpb353ms09dro0AIZzOQhC4ZXPvmaxq260rRVWPkB4WdKc
	yTlK4m4rJ8qqxu4Wx4KCWv2wiW1KFv9/oueJDh9cW22ESzPIEIMfX/TsefAbYf18tY8QVqs7Tyn
	0ho+Z02YgBt9JMa8Twham+AuO6SxVhRH1ob4T2p2t4iBB4xMpnlHDMK1GTEKWSs49ma2D6WZsHi
	FLcHm9HJG4R9pKxUOrfJ7diH9FpyUdyg7vpX7Lfakx+nPtuppj49PB9KmUt39Gk1tUZs0BzLFEJ
	R7QLZikGPOOn2m6Osl8c8EtJL3Q2ycOsMgLT679MC5vmjFnDcCMdWHF/Urc/zDdzp9FUQjWKkll
	w2UlKUKBrgPG8WIo6tN5h3PikIZ++jEm1kTrtWFO01YUgNwG0wxGjlnz8bSGB7MzIs7RcX3DVWJ
	KDMYv0rlrL9RZkKnL0IFkH4kolDNK05tdgLLm7WNTK8M7TEITqw21IV8xJzSicY0MVYmg8ew72o
	ZbbfuhsoHwaiVvbNCv4NGHvsJMRgte1tZQAKMqjm97wGwDCSomM+maN7788YI+ubs9VqZgECzQI
	7BGuatRwbP1vOUepW4xCfM6Cc9Qb28+y+2nr7eCg8fQL3p+zeB1MJ2lcKavv0o0VaB7cbNYClsU
	sWR8GAEJwhoMua+94p81bLV8=
X-Received: by 2002:a17:902:f606:b0:2ef:e25e:e13c with SMTP id d9443c01a7336-2f49f388e06mr64333885ad.5.1797269234502;
        Mon, 14 Dec 2026 09:27:14 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	michal.orzel@amd.com,
	jan@xenproject.org,
	julien@xen.org,
	roger.pau@amd.com,
	sstabellini@kernel.org,
	jserv@ccns.ncku.edu.tw,
	marscheng@google.com,
	eleanor15x@gmail.com,
	visitorckw@gmail.com
Subject: [PATCH 0/5] xen/sort: sync with Linux
Date: Mon, 14 Dec 2026 17:27:03 +0000
Message-ID: <20261214172708.1971765-1-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1797269236-CF35D87B-8BB78F95/0/0
X-purgate-type: clean
X-purgate-size: 1229
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sync Xen's sort() implementation with upstream Linux to pick up
bottom-up heapsort, the double-pop and final element optimizations, and
the comparison function documentation.

Build tested per patch on x86, arm64, arm32, and riscv64.

Below are comparison and swap counts sorting 10000 elements:

  pattern    old cmps   new cmps   delta   old swaps   new swaps   delta
  random       235468     136712  -41.9%      124239      119219   -4.0%
  sorted       244460     137425  -43.8%      131957      126872   -3.9%
  reverse      226682     140687  -37.9%      116697      112047   -4.0%

On arm64 hardware with -O2, calling sort() out of line on 10000 random
elements dropped from 7643.3 us to 6485.7 us, a 15.1% reduction.

George Spelvin (1):
  xen/sort: use more efficient bottom-up heapsort variant

Kuan-Wei Chiu (4):
  xen/sort: optimize heapsort for equal elements in sift-down path
  xen/sort: optimize heapsort with double-pop variation
  xen/sort: optimize heapsort for handling final 2 or 3 elements
  xen/sort: clarify comparison function requirements in sort()

 xen/include/xen/sort.h | 102 +++++++++++++++++++++++++++++++----------
 1 file changed, 77 insertions(+), 25 deletions(-)


