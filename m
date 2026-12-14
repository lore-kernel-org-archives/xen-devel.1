Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD390606A327
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYSd6g0g
Received: from list by lists.xenproject.org with outflank-mailman.1530443.1713083 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9os-0003tm-Cd; Mon, 14 Dec 2026 17:26:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530443.1713083; Mon, 14 Dec 2026 17:26:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9os-0003tf-A2; Mon, 14 Dec 2026 17:26:38 +0000
Received: by outflank-mailman (input) for mailman id 1530443;
 Mon, 14 Dec 2026 17:26:36 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9oq-0003tM-Ox
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:26:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9oq-00FLgP-1s
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:26:36 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026c3-e002-0a2a0a5209dd-0a2a4502ae06-22
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:26:36 +0100
Received: from [209.85.216.42] (helo=mail-pj1-f42.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2026ca-4900-0a2a45020019-d155d82ae80e-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:26:35 +0100
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso2124179a91.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:26:35 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5af653sm871682a91.17.2026.12.14.09.26.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:26:33 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797269194; x=1797873994; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FAhbckHLSaoekL6f2UVS0R3CJVyLi/Y47fW8Dta2+hs=;
        b=mYSd6g0gz9IhjHw7O9eesCl9n+KP1zhQS1BcIRnZRoY8ibLDbM0fM3U+D+xi2cGgzZ
         MB0auq5SjM9WR1wQB7iD4OL3noRojQy8ntX0RQEMijdKJmYoc3mzd5LmgmJ8WF8ddkuS
         hy+nBNLyzG0oVBgTuwXYuHXU9szugGtsJOQEZknruXhK/krsq8M9+JFTQGvMYUP5+4JN
         nHILZxVAwIe5SNWkNu3HC9co9fZo2mj2WCfXjq4wg7pGv4F6xEjTiFBFF/ZdPWdNornB
         qfcTLNALnJwAcvVNj/hE8HSZS5mX1mUQwPXxMYTvehUmQpsELfb1DQhpfaAtOvncHVi7
         c+iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269194; x=1797873994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAhbckHLSaoekL6f2UVS0R3CJVyLi/Y47fW8Dta2+hs=;
        b=NTYGck9OkqihuA51Y7eKWN1HZ6oK/OmPJhkyM3JIkQ4eJbjGwbd64tjHm4YTDdG7hB
         +2j2gVzA7I4d/MF1e/VhbWGPtkK9eysHMJPf9dmS6x0KmB7DbMx2zWhPA0t5qkbjB3kf
         69KfMAn6fyFxM/CKEjnrX9z+j2bV+OuZqslC3v2/MthOHOXsP5CruoprSUBbXC6rpP1/
         r64AnhfDqqE4DJXX8T1feeGUIObOwmI188zUq6H5g5T41tJgcuxHgNjNVbP7JvF4URfP
         gXtRg/27XGgeKhQg6NvKEWRTW+XNEQ8R4fgLLSAzjeMkbHk5gVlytSuBrQMn+bq3C5rY
         chrA==
X-Gm-Message-State: AB4q+uGYkObhpqwvvXlUm1oIOvD2mZfazVA3VCH6KogIjSIUJBFlPZO8
	z/gkjudwK8xYQZvOBhzjaJS1WkjV3bVifqvVKnlqoS0nO5bF5oS+tx27ETgwPA==
X-Gm-Gg: AZFdTZe3BK6LcBhMRAHDcpSMo/nid8sEgMNpaXwHhieGX0epo2zO2KBlEleSr/whvT9
	ixOhs/KWeOsGb4oIDVXXKYasztxPjsV+CZ9syralR2O1cQAvZhrPZWZKp02yerjSUhcrgcHvNZg
	1IXqZw2Ggl6qHH59+8Y7flGG5uPfGLeF+I/p/O7QYEtAe5JGXNSa3SXLJ56ZYHlsjrwh3h+BPBo
	aqWxNnN5PAS+n1An3gzlHhNiwW1PQBhtSXe8k/Ze8j/+RJrJHokv+tX90Q9b63vd9enFAChYVyi
	awMKTpkTjtItrRKD+iv9yw5vJi5JAwQjl7laH6ElAKbGh+P3lfFpPohxzNvWDFrEK5BhnTqoHAK
	x8e94WZCCQ3nunFeOR3pMOoTmYmi/g1vRiV32Cpba2tyFxxwlDOtB4Ybl0rHi6SbyAyScku/pE+
	wX3a5JtXEPHv4HgtAj2swxnaTFzgdOYXoAE9Go/qKlMSH3y4R0ew1CWphDYkg6NUHe6lplywk5L
	ldZwZn0pDX2sARTxm/FjDP0BFGqQw9lFbDZfSfED4GeX4EJvXKPmdCmmDdb05ob7iyq7wbYmShH
	YvZIIMTCO5FuOLqytEjcmTf4wB0yphBKDAUPgMK09tvfM03V+PA9Zl4EMYZlaelJh4QLHm85JOI
	clQTrkjAh6fbTpvupyznI//I=
X-Received: by 2002:a17:90b:1cc7:b0:3b4:ab19:ae08 with SMTP id 98e67ed59e1d1-3b8ea027f06mr6443853a91.57.1797269193843;
        Mon, 14 Dec 2026 09:26:33 -0800 (PST)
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
Subject: [PATCH 0/4] lib/list-sort: sync with Linux
Date: Mon, 14 Dec 2026 17:26:19 +0000
Message-ID: <20261214172623.1971161-1-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797269196-F83246C6-164138F2/0/0
X-purgate-type: clean
X-purgate-size: 1424
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sync Xen's list_sort() implementation with upstream Linux to pick up
the improvements accumulated since it was imported. This removes the
pending array and MAX_LIST_LENGTH_BITS, reduces cmp() calls with a 2:1
balanced merge strategy, documents the ordering requirements on cmp(),
and drops the dummy cmp() callback in merge_final() that could deadlock
vgic_irq_cmp().

Build tested per patch on x86, arm64, arm32, and riscv64.

On arm64 with -O2, list-sort.o .text shrank from 972 to 799 bytes.
Below are timing and comparison counts on arm64 hardware sorting 10000
elements:

  pattern      old us    new us   delta   old cmps   new cmps
  random       5789.8    5497.1   -5.1%     123630     120932
  sorted       2286.3    2018.4  -11.7%      71719      65344
  reverse      2017.9    2045.7   +1.4%      64640      68272
  equal        2259.4    2077.6   -8.0%      71719      65344

George Spelvin (2):
  lib/list-sort: simplify and remove MAX_LIST_LENGTH_BITS
  lib/list-sort: optimize number of calls to comparison function

Kuan-Wei Chiu (2):
  lib/list-sort: clarify comparison function requirements in list_sort()
  lib/list-sort: remove dummy cmp() calls to speed up merge_final()

 xen/include/xen/list_sort.h |   9 +-
 xen/lib/list-sort.c         | 254 +++++++++++++++++++++++++-----------
 2 files changed, 185 insertions(+), 78 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


