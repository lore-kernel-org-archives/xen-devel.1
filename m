Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75CE606A329
	for <xen-devel@archiver.kernel.org>; Sat, 26 Dec 2026 16:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=CGLXBohI
Received: from list by lists.xenproject.org with outflank-mailman.1550932.1723088 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhUle-0008Le-32; Sat, 26 Dec 2026 16:37:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1550932.1723088; Sat, 26 Dec 2026 16:37:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhUle-0008LW-03; Sat, 26 Dec 2026 16:37:14 +0000
Received: by outflank-mailman (input) for mailman id 1550932;
 Sat, 26 Dec 2026 16:37:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xhUld-0008LQ-6C
 for xen-devel@lists.xenproject.org; Sat, 26 Dec 2026 16:37:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhUlc-00AlV5-5m
 for xen-devel@lists.xenproject.org; Sat, 26 Dec 2026 17:37:12 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2fecf3-e002-0a2a0a5209dd-0a2a450ae210-20
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 17:37:12 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2fed37-f2d2-0a2a450a0019-d155dd2bcc7a-3
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 17:37:11 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4f154008758so1270231f8f.0
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 08:37:11 -0800 (PST)
Received: from localhost.localdomain ([84.64.189.253])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff6109d84sm32514684f8f.48.2026.12.26.08.37.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:37:10 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1798303031; x=1798907831; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYkinxBykpr7DQw9rlxxP5VkohEVqTVej1dh3eGolzM=;
        b=CGLXBohIgJjhspFYH8gAqjJBuG3la5olQ+wJ7LOlsOxCxKTD7RJL2jQufmZQ6uq2Bz
         eNhSmBHdY7/y+l9HPk4y7gV9Y7654XzcVY0IZMfuuhC5OliZDwD3NX6kiSVtMFL+w74s
         C0rtvHP675UBvC3Mk+IMeM86Z53UJSDSwe6GQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303031; x=1798907831;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IYkinxBykpr7DQw9rlxxP5VkohEVqTVej1dh3eGolzM=;
        b=HUSBv2bl8gtoSCjiLQFmQCr2IomoXqfYY6fRkUqefL6wTsMOod8yi+nVQTTw5kW+Ra
         ruK6dKQs4yFUPeKECI2A/wsJYWOCmtkAF7FmqoyfV2yv42Y6Ozc5NwGTOp53eXG4S/AA
         0rvngcKZ3E5hd5tF2n4BAY/NCYPhMQl0k7HOrqC0OGljtKXgq59eeyIcsIKytdv/2AMi
         FVAUcS2lR0AorwBfuTow4FpIa89tNber7mFgbOX9ZiFFPq6Uu2vrurOXd74GslsgNq1B
         Dpu8y3RiqYAhjlbVTI7VDUfZwOOJ16nykI405c7t78tcoZJb3CYL+xkkm0d4z8zrL7XV
         UpEw==
X-Gm-Message-State: AB4q+uF6VkYWqFxLhezgXnxl+UB1zTNUHfHpKRgGdHJfWSfg3e6IHBm7
	k2b/cMlCRbiL84zmurFx8ZImPeebOR5mGjDhEvy03yDjfo38B7gF6WDXkCI+DdPmYeqQKjd9/4q
	6apocdTw=
X-Gm-Gg: AZFdTZeTkl/TA1cfZ5HxSBudeawmOlUr3v5FLDWH6oaB6NYTEhuXBEBUpvCaJ6+6YBW
	R+DXN8/Yg61FxGKwrJZlHtPsDMQuaRLCgYRturlYhLnJN3oIaUUPi2/oDH7TelC/L6myUEpnEiQ
	uCAWI0vNlzZcaXenDrHQ/t+7Qyb6Fpgd2peGVYUmCSxDbx9IgFasmg8tVjzZt49ifWo1WevSLG3
	g3u7vI9YKVb1zGUmfw5K9qCn3SR21zMcrkN+mGGYGWMUIimlzmRaxLIVif0SwNmGRqucwHfc2R4
	SZ2d4q6Om9ivjZwIq0oro9ZMrW10ypM0hlSgWRlBQ3IMFJyBhuLWb3i//agtyGXOrrFRTH7guCP
	8QlTaZ4N9hfxIKkR7PqSrALROnwRkZrFKSikosQcDx8bIT/qsuMmiVDGCgLBliE5CCGGGCF6/sr
	z8gbR+861GCak2kPt5Yj/P0dZQusP8K6IavtMu22OcpeMIQWfCj7O+Wi2JrSe+nKKahuuglOgsT
	nVvo4AIuekFT6c3enp1lOtJJzpFXpMiR9lrqEZLVBMywYE/PRE3/crHSZgqouO3xJL9RjYENq1z
	VInckldEvMHL6r+c774h8JOyI7RNbeCBDO9hmpwY8Xy2Ks/54kGTHuA98BDQLqZnAwRe
X-Received: by 2002:a5d:5d86:0:b0:4f1:37a2:ce2 with SMTP id ffacd0b85a97d-4f137a20de6mr19721530f8f.40.1798303031253;
        Sat, 26 Dec 2026 08:37:11 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH] x86/cpuid: Fix XSAVES to depend on XSAVEC
Date: Sat, 26 Dec 2026 16:37:09 +0000
Message-Id: <20261226163709.304285-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1798303032-50CCBCFC-CFF458B2/0/0
X-purgate-type: clean
X-purgate-size: 1297
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

XSAVEC indicates support for the compressed xsave format, and supervisor
states do not exist in the uncompressed format.

Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jan@xenproject.org>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
---
 xen/tools/gen-cpuid.py | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/xen/tools/gen-cpuid.py b/xen/tools/gen-cpuid.py
index 749d3f4e0913..f9931d2dda8b 100755
--- a/xen/tools/gen-cpuid.py
+++ b/xen/tools/gen-cpuid.py
@@ -259,9 +259,12 @@ def crunch_numbers(state):
         # are instructions built on top of base XSAVE, while others are new
         # instruction groups which are specified to require XSAVE for state
         # management.
-        XSAVE: [XSAVEOPT, XSAVEC, XGETBV1, XSAVES,
+        XSAVE: [XSAVEOPT, XSAVEC, XGETBV1,
                 AVX, MPX, PKU, AMX_TILE, LWP],
 
+        # XSAVEC also indicates support for the compressed format.
+        XSAVEC: [XSAVES],
+
         # AVX is taken to mean hardware support for 256bit registers (which in
         # practice depends on the VEX prefix to encode), and the instructions
         # themselves.
-- 
2.39.5


