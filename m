Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06BD606A689
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ccXIUjKs
Received: from list by lists.xenproject.org with outflank-mailman.1537584.1717064 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeDcY-0004w5-U1; Thu, 17 Dec 2026 15:42:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537584.1717064; Thu, 17 Dec 2026 15:42:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeDcY-0004vy-Op; Thu, 17 Dec 2026 15:42:18 +0000
Received: by outflank-mailman (input) for mailman id 1537584;
 Thu, 17 Dec 2026 15:42:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xeDcX-0004vP-Lh
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:42:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeDcX-006uIK-2Z
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:42:17 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b2402d2-bab6-0a2a0a5309dd-0a2a4508c8c0-20
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 16:42:17 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b2402d8-f659-0a2a45080019-d155dd33e90a-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 16:42:16 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so598066f8f.3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 07:42:16 -0800 (PST)
Received: from bala-Latitude-5580.. ([129.0.189.179])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eade3d8b76sm11291182f8f.2.2026.12.17.07.42.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:42:15 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522136; x=1798126936; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UeHvG+sYSKcvqgejvHDxARJga2YBe38mn1rmclGZ4/o=;
        b=ccXIUjKs+IXeVUAxJ4PwafzzrVfxPSJw/C1xuyYpzO9AFxkYPeAMan0GcF1uOIVyVh
         QGmS3WjZP/WOHsMOvhbmBEHxPsEpGI8q+Xvrwf4FHxQhnFSZOUg/P+4SpRhAvfJhtbb2
         MxguJWcyAn0/SMxUKFuniL+Z90tAk932zoZurdaJ4VFx/ICNC4axjjf18gU7hgKNFtWP
         iSjLwjwlt8+JbVIpRRh9GgPZHSdsGOXmz8qPW3nZxmBVjnZjZQaixy4d31jGtnKQErnE
         8yDQ89Qt24vi50AKeND6sxngwD052QCk4hjSRztfO0gPn7HrjBOw7Xs2gcG2IWlXiFgF
         twFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522136; x=1798126936;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UeHvG+sYSKcvqgejvHDxARJga2YBe38mn1rmclGZ4/o=;
        b=yAIspixpeoH+W5l227zSZIRlhgm7wOPYQAXd2mNlrBMf8d9tNWN4GhqL3m04k3O/T7
         /C3PhczC+ShvjvljzNlKkA/0OqVmxiZCHni4Poz7kksMdAFOuQKHrOmaoJ1HJrbMpOC2
         wPdO5DTfykXmqGM7G25bnzAOJ7SFxCMU8jyjYZWnlU7ud8qE23YBFumQ58R3OEoy+vD2
         fe+/BzO/rvEn8JIz/Lx4idNmHoIOCnJx20AaklEZaT1R6U2kV1ahJA4SddrRFf9T9VV2
         6ml6uRBEnzBceE8QGNlUr25sOlF+Kb9PstHTBmKo8xXqm0yRjAFKKN1V+X5EcfRufHkH
         pSSA==
X-Gm-Message-State: AB4q+uHn733IxpHkybU9DgoyGRHrr+cpodf9IMOmLkrFy0e8IA75AqKN
	qps85FBhfLPq4P4DeEtRYHlz48KdOCIpOKl/WBpeZkb4S9gXUNNO3aWanZszbvi8
X-Gm-Gg: AZFdTZe8n4rPy80YtT45Q74Ps9K0Vz3UlT2HTqVbRXZiuGy71nZbyjrJt7Cj747FyXs
	miFrvZONOMk2YtccAeAinRnLAod/2s53oBbWXSMSqLRP0CL2nJByC4UauSeZLSixa0eMaYObHKg
	AB9TcD9mrhPqBwDsOacnMnzOhFATslLFCxsdC8up3wkUL73L//bxaAjtZcD43rDQlo3je2A4g4C
	HglKmKRQpax2xI6Clqr405R0sMW9PUuxpe8Wl5+5z7It2hZcICgRIkaWiC23X1m0BeXNKlhEHxI
	OJbrcf6oMZiNb+6VG91EjD7MQfmSEoinpy/1f4lvMsEsIpKgiMP03Duk42Gdv5LO4a1Venydy1F
	4VgwsTFeooji3vPeetMO1jgGDvsPfU3Fr/gjahOftdDkMVWwY03ZJrAYRGRNfWg9CVaUOjwX/EQ
	J+84PRdm5E8LZJMqjv3yBWL+Ojya0NaTf2TVfp6Ucq3xg1DnNdTzMpZHf70WUWCkKAlFbuHV74G
	6RMsvUWHGGMPfGg8SJEgm7CZJbXVuf/zngE0s5AJyqkt3gwcLhIxlxPtFLWHsdnvluQXcqs4a+4
	JqGa9ZzDzo93CdVV0qO4utj2PzzsDo0Z8pNylfg2U+4Af89AYtDdEZJVm92uBNdn8jGfSOnAn0a
	gVci5Uow=
X-Received: by 2002:a05:6000:2583:b0:4ec:2bfa:c4c6 with SMTP id ffacd0b85a97d-4ec2bfac7b7mr3694198f8f.3.1797522136069;
        Thu, 17 Dec 2026 07:42:16 -0800 (PST)
From: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>,
	Juergen Gross <jgross@suse.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH] tools/9pfsd: limit the size of a read to the response buffer
Date: Thu, 17 Dec 2026 16:41:44 +0100
Message-Id: <20261217154144.94616-1-balaandeguefrancoislionnel@gmail.com>
X-Mailer: git-send-email 2.39.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1797522136-D795A87B-E5C57977/0/0
X-purgate-type: clean
X-purgate-size: 1495
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

p9_read() uses the count field of a Tread request as the amount of data
to return, without checking it against the size of the buffer the
response is built in. A client asking for more than fits into the
buffer makes xen-9pfsd write past its end, both for files (via pread())
and for directories.

Reduce count to the space left after the response headers. A server is
allowed to return less data than requested, so a well-behaved client
isn't affected.

The subtraction can't underflow: ring->max_size starts at the ring size
and can only be lowered by a version request, which rejects values
below P9_MIN_MSIZE (2048 bytes).

Fixes: 78398afae10b ("tools/xen-9pfsd: add 9pfs read request support")
Signed-off-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
---
 tools/9pfsd/io.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/9pfsd/io.c b/tools/9pfsd/io.c
index a6487cf9399a..8a65f54f00bf 100644
--- a/tools/9pfsd/io.c
+++ b/tools/9pfsd/io.c
@@ -1296,6 +1296,10 @@ static void p9_read(struct ring *ring, struct p9_header *hdr)
         goto err;
     }
 
+    /* The response, including its headers, must fit into the buffer. */
+    if ( count > ring->max_size - sizeof(*hdr) - sizeof(uint32_t) )
+        count = ring->max_size - sizeof(*hdr) - sizeof(uint32_t);
+
     len = count;
     buf = ring->buffer + sizeof(*hdr) + sizeof(uint32_t);
 

base-commit: 5ff7769ab68d14a87e2d8362d9ca803f1aafa0e1
-- 
2.39.2


