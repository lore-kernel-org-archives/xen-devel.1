Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EF5606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=aOXdTXVb
Received: from list by lists.xenproject.org with outflank-mailman.1546722.1721825 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgO74-0000gf-Vm; Wed, 23 Dec 2026 15:18:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546722.1721825; Wed, 23 Dec 2026 15:18:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgO74-0000gW-S0; Wed, 23 Dec 2026 15:18:46 +0000
Received: by outflank-mailman (input) for mailman id 1546722;
 Wed, 23 Dec 2026 15:18:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xgO73-0000eG-3N
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 15:18:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgO72-002b7P-GA
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 16:18:44 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2be652-2eae-0a2a0a5409dd-0a2a4508c7de-24
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 16:18:44 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2be654-f659-0a2a45080019-d1558031d0f1-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 16:18:44 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so17938495e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 07:18:44 -0800 (PST)
Received: from localhost.localdomain ([84.64.189.253])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm349500025e9.14.2026.12.23.07.18.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:18:43 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1798039124; x=1798643924; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p3bcDuiDhDdi9gmILRryWdjU2sTLZDO+yub5KG4QYOM=;
        b=aOXdTXVbIqmbbhQ/AmktUmMpb3q0sLubL9wbzleRp+ZHCtDaAcrkkvE9QAzbr+luJE
         7g/FIQOz5mXQcHC/VVDkdLWRYfIYIXe+A8UQ7v2DvRA33ZBcwlgDZx5cf+iSDfbPWe8k
         CRT+Pq0o1hUVUbHK4u2Mk5nsPLKYjoJHJh/v4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039124; x=1798643924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p3bcDuiDhDdi9gmILRryWdjU2sTLZDO+yub5KG4QYOM=;
        b=1TJsSzQb7fvhfDFOzb077aHfIegEdgzqaSvgwSHO53PC17MDgpdyJ0A1uOrEp5Jhwu
         iPIOHpO1ooM1+OaODYS3s2vzp/mJgYJ4OeMnH+xihS6pN+ofjHU2+SJ2KW57jTGdxUae
         D2appB1c+Zz9CHF3STYVK/X3qMXNSl4Lsu9yko3uKUC7ItGlc/wSJdKVyPCp+AADl0iI
         8VC1azff2OxNjwcUqBG1Ki6fKG21w+l5UoUxKejjoIITLCfe4oYFC+kGwQxgdKXQPCjy
         C3zfLFR8JSy+ZbTzDv6fO5t8S4rO/TE6IwsGjr0hPQeHv4EcCMSMTYW1U6oB1JrS/cFW
         h6nw==
X-Gm-Message-State: AB4q+uFYytKQS3L4yG9K3VTHIlnBIIEy4J2Z2b1+5VdvrLYWb4nIFHHh
	SmersJ4V3eoy9y8uKU5M0mvufh2pH5gxToZdkmzjd38gWV1Zc/FvWvIwzofjWY7wRqbCOamUV5q
	kiUozmEI=
X-Gm-Gg: AZFdTZd5ZQAaxno4shFrl0KwEJpOgdXn6F5PrfRXdGl4NHSdWvSCjsoZcIZmIxBC4dl
	lLvCihbFumWmfp3xLitkLtmBAMPXSlNusCdIABrFCYyN+5lp3QVhqldS3Kar8QtutNdzQo3IYNo
	ljPn8Vcf9j5c6P/KnGCqyl/VegCunqSPV//M+S/i5v5L48Xd4X2+k3I3hutCS5oAxiwL1pYWlZK
	4EgBdZcEFR8BwmI7WAePp+rtFwhory5bsE5Nf5bFm9DbOnm6tiDZw0eKe7/U6oerzZCzRxWVO/y
	iIczpMQ5FKiMat1LGZeWHF2GLYB0tAVq4DZzwFqivCg8lNccUDfXwyR5w2d9MFWCxKw8wlAxd8x
	wmWHW5pULp+vm2CPLqQcmXrqkN7+sLaE6PNdaKlAuHR5mkf5nJJ+lflpQdYHo/kro4/sEDO4UOI
	AMO7M2MiJX6TJYGj/0ees6G1NQZjB+rKWJ2a2+qawLDfXhFTlrt7V3UPY7OH8uQcHA8qGYC+xZH
	CAu7M8UBFwplz3S9E1aAlsfXcB59bhk2cUZYm+Q24klTSj3TKShM/QmUb/0kTKWK+jjt3+Za4vH
	SSO9/ST+HP/j1OccmMBYkTQ6jg7X47DJT33jnv6duqmQJaJPMF8gihfbLwTsF7JavxWQ
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bdcf80cfe1mr114216435e9.0.1798039123800;
        Wed, 23 Dec 2026 07:18:43 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	wangyang <wangyang25@otcaix.iscas.ac.cn>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 2/2] x86/irq: Improve local_irq_restore() code generation and performance
Date: Wed, 23 Dec 2026 15:18:40 +0000
Message-Id: <20261223151840.155226-3-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261223151840.155226-1-andrew.cooper3@citrix.com>
References: <20261223151840.155226-1-andrew.cooper3@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798039124-CE74387B-9E23A03B/0/0
X-purgate-type: clean
X-purgate-size: 2323
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

POPF is a horribly expensive instruction, while STI is an optimised fastpath.

Switching POPF for a conditional branch and STI caused an 8% perf improvement
in various linux measurements.  While I don't expect the change to be that
dramatic in Xen, there will be an improvement.

This also fixes a reported bug that local_irq_restore() had no memory clobber.
The memory clobber was lost accidentally in commit e5fc6434d710 ("x86/irq:
local_irq_restore() should not blindly popf"), and replacing the asm()
statement with local_irq_enable() has the side effect of reintroducing it.

This does change the behaviour insofar as local_irq_restore() will now not
disable interrupts.  However, doing so was always a bogus and unsafe, which is
why it is strictly prohibited in Linux now.

Fixes: e5fc6434d710 ("x86/irq: local_irq_restore() should not blindly popf")
Reported-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jan@xenproject.org>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
---
 xen/arch/x86/include/asm/system.h | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/xen/arch/x86/include/asm/system.h b/xen/arch/x86/include/asm/system.h
index 6c2800d8158d..6b2b1ca58abd 100644
--- a/xen/arch/x86/include/asm/system.h
+++ b/xen/arch/x86/include/asm/system.h
@@ -238,12 +238,8 @@ static always_inline unsigned long __xadd(
 #define local_irq_restore(x)                                     \
 ({                                                               \
     BUILD_BUG_ON(sizeof(x) != sizeof(long));                     \
-    asm volatile ( "pushfq\n\t"                                  \
-                   "andq %0, (%%rsp)\n\t"                        \
-                   "orq  %1, (%%rsp)\n\t"                        \
-                   "popfq"                                       \
-                   : : "i?r" ( ~X86_EFLAGS_IF ),                 \
-                       "ri" ( (x) & X86_EFLAGS_IF ) );           \
+    if ( (x) & X86_EFLAGS_IF )                                   \
+        local_irq_enable();                                      \
 })
 
 static inline int local_irq_is_enabled(void)
-- 
2.39.5


