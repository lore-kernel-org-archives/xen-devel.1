Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5AA606A685
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=I9kBUYH9
Received: from list by lists.xenproject.org with outflank-mailman.1530304.1712975 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9Ck-0000bK-Sm; Mon, 14 Dec 2026 16:47:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530304.1712975; Mon, 14 Dec 2026 16:47:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9Ck-0000bD-PV; Mon, 14 Dec 2026 16:47:14 +0000
Received: by outflank-mailman (input) for mailman id 1530304;
 Mon, 14 Dec 2026 16:47:13 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xd9Cj-0000b1-Hu
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:47:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9Ci-00FFcN-Bm
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:47:12 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b201d6c-2eae-0a2a0a5409dd-0a2a450baa3a-38
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:47:12 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b201d90-b7e8-0a2a450b0019-d1558035ac6f-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:47:12 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so9345905e9.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 08:47:12 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm11515465e9.7.2026.12.14.08.47.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:47:11 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1797266832; x=1797871632; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4wuvw/174xCAI+OO06TM7wPf0r0p59BEi4XBH3uFRCs=;
        b=I9kBUYH9IX+QRfwSM6yf4mBlGZOS5TOSSsR7hDXxTyyQOfHyf6tkxlqkDAww1oxo+e
         LYCl1ZWYtJtPaG4kRzP2tl2431bBkt6ZO42TqeFcDQPaJtuY1A5OkRTFS23ht7KrKRKM
         Glb1qLqZlo5Cevk0AWnVuu+wyOs+c8AgD9qUI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266832; x=1797871632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4wuvw/174xCAI+OO06TM7wPf0r0p59BEi4XBH3uFRCs=;
        b=t4AoBPtAjsqlec+9kuACeYi5M3/pkBESCabP0wG40orjnuFw1o+lWU2Ew1RCZXYbrI
         52h50qDs2PXSsOBtnaIX/7mr1V/nf8QJusxashQv6y//Hld6t1DGmNDP1VeE4ls9Ti89
         TsvJTGzMgIiO25nx8PGioXmk+RCnXv3LdD32JxOaibGrR0JKKsmTLtKTRn+e6zaxrV7Y
         0ytrNC9OK+SkcxewVjp2qWmmuMQJey0tb0ehqs4FoRit1VADL5bO2kEWMCF04KG5lkfJ
         rBEmovfGHNLLMDpTATtCgxsg1qsRkuxpyabE7QKd+E5Cuy/S2uhklRBtlf374p/xHivE
         0F+Q==
X-Gm-Message-State: APuU4Z//90d6qARG3bGGaMeYYOkSi88gZes6LELxQPbRcQSwxmSIw40O
	BNncqeBn38KCjkeSVGjEzjGW4eeboFVQOzl5N9uJUinfxucUwW6PkuNmzA8ykEppHX6yOZM1CQd
	nPfgTNto=
X-Gm-Gg: AZFdTZfBw0SK7Wdlpr7ukGh+wZyxi58C0RFmIE/U0Dkp0xbLc6REEOMRoHC6jZrP9Cp
	QL9q4TwiQJp1fagpQE1B1+Fs80mRmErtYLyU4X022s9bYlInsfmjC+0wvdPaMKewGdbeSdOyV6A
	xX5klYbw83Ds1qhwnWFSisi/XOEVsmIvzHP2/Cz+XZVxfA0MP+s+CohAHFHP61oz3LpJg9HeOgw
	MWUXULT8zIE7PvoOcWo3zBdySlPcuvU/DGIM+5MyKIossXh+E0Rhde39R6KWpOlF2/AVJHpIjIF
	x2MKK4YUchpaXa6g95scfqD0vNVg5w+Z3qsTv2eQOSOn5zObLoq9eU+0CPAeNyPitPeq06QiWAN
	meYW4NbPEQAfjotFrzPrnU+H3mptiGGoc0rR8KDOMXnMdpdAyv/2ukoLQYdES+6VwOpjpQduRzI
	CK7xtoyYMeh4IiSi3mqlFkhnoQ2B/qz1w0Zvu/HHTY8eJAK13XX4No2zmtAcBsMOdssA6myaOhl
	1w9b0pTMCk4D8oN7D+0S8tpPAjV12WuoRN6B2yuyScVdYtNfCY1a/WV97HfOcZwGy/gY1ZnBYrP
	fU6ZjZs5rzbVipFsHP4mgzXGEcS9jVarUtWhTnHP5tC493V3kWJCawmiEvcplvGzbRKN3dbK3tC
	ug84=
X-Received: by 2002:a05:600c:4704:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bc34d696f7mr140787005e9.27.1797266831591;
        Mon, 14 Dec 2026 08:47:11 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>
Subject: [PATCH] RISCV/extable: Correct swap_ex() section
Date: Mon, 14 Dec 2026 16:47:09 +0000
Message-Id: <20261214164709.1487135-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1797266832-A8AC89EA-A775C882/0/0
X-purgate-type: clean
X-purgate-size: 916
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

swap_ex()'s single user, sort_exception_table(), is init_or_livepatch.

Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>
CC: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 xen/arch/riscv/extable.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/riscv/extable.c b/xen/arch/riscv/extable.c
index 916f6e33feef..9b596208495f 100644
--- a/xen/arch/riscv/extable.c
+++ b/xen/arch/riscv/extable.c
@@ -21,7 +21,7 @@ static inline unsigned long ex_fixup(const struct exception_table_entry *ex)
     return EX_FIELD(ex, fixup);
 }
 
-static void __init cf_check swap_ex(void *a, void *b)
+static void init_or_livepatch cf_check swap_ex(void *a, void *b)
 {
     struct exception_table_entry *x = a, *y = b, tmp;
     long delta = b - a;

base-commit: 8deb1ca947a01c1c2117a6a5736efb4e29046ac7
-- 
2.39.5


