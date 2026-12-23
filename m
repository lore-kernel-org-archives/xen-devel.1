Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75544606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=WjYAeBhf
Received: from list by lists.xenproject.org with outflank-mailman.1546774.1721856 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgOvx-0002f2-1p; Wed, 23 Dec 2026 16:11:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546774.1721856; Wed, 23 Dec 2026 16:11:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgOvw-0002eu-Uz; Wed, 23 Dec 2026 16:11:20 +0000
Received: by outflank-mailman (input) for mailman id 1546774;
 Wed, 23 Dec 2026 16:11:19 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xgOvv-0002em-9K
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 16:11:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgOvu-00BWt7-Bt
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:11:18 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2bf2a0-e002-0a2a0a5209dd-0a2a450cb258-12
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:11:18 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2bf2a6-f479-0a2a450c0019-d1558029a542-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:11:18 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so19050275e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:11:18 -0800 (PST)
Received: from localhost.localdomain ([84.64.189.253])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm146302925e9.0.2026.12.23.08.11.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:11:17 -0800 (PST)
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
        d=citrix.com; s=google; t=1798042278; x=1798647078; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jZKrKrtiLS1aWRe+T0SQOsJKF+66yWk1V+Y35iUrpdk=;
        b=WjYAeBhfskEdwROOvU6xXY6mcHp/rYjLH+LJlBlKECH4n0I5fC+uIXGm9nCj9LcI0h
         PmZCQjxmbnZNF614p5i7nab84thpjWwKb3LDs0kDt0lxEEjrSurZ7k/R4NM7f4XfuWCY
         3/J2FwLHDoS5siCLmHcyp+KfEm9rtTmyOmIqw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042278; x=1798647078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jZKrKrtiLS1aWRe+T0SQOsJKF+66yWk1V+Y35iUrpdk=;
        b=gXA2U6gcTYjlGsfbXfJJ0+k5Qx8KA7eXExFJEfP7KAOKYwwiLq9cCfWP4m0H2EU4Yh
         AaGHKcrcTR2jpAdi+SZ376H4lbLKj3ac4/BKIKDrCfg0yuCCnBiBwFDs/xZmGaZildn0
         eqFUByzay0wrkxx8Vq5AC+rOdHnR0jLhHyIfEkFcHL1wQK+oXPopr7tK8oxNKpUMedSn
         JhuUbxrc7DPx3opNfP2yZGmE8PrxWEUbYRTo50EHCuTj7MQcnNLvI3Sol6GWZ+r57MeP
         ORUSb8/lOOCtmSI5B98kkBXxRcPm4VYOWDRQt2rzVVDNrrOAG0We0OvYd6e45AB86D1Q
         jJew==
X-Gm-Message-State: AB4q+uElXyn2w1AaDiVb2b+n0PUTAXPPIX89O9VY60hSR9k34hKtQ9dX
	T0jYZP+MxRDE+FE8LUlryabNiuE6WW7AslY8GLNnib5OGKMqny55nCbCsCpkuaobzEq4uOltwwC
	ju7hvYzQ=
X-Gm-Gg: AZFdTZdnYTrwwqdfRY4iRrRYkNXQmaNqD72PDlk9ocoDjwVLDBFdTl1ptH6hKorZci9
	jCxDbcJbAxwn8zbOjnDPSe1zsENXdb9sNH5f7ZGi3z6t3wtG2Epiw9Kw8J3DOD+Byc0drZqGOgF
	LzalCv9mF1A3sCae6mMqwa4FDLunKq/I0oEuuxUC1ehczrG1/AmznTjbwo+mm0qXvoSduXPEty5
	HcAkN4YFxUSHhNtGpMikkL3TQpj2t4rb6AE+x2oU9pYDnwHLOQsWQzKjlbvrhsVD0er+gKRZMP/
	/pZboaq18Noyk9i2ejYozvRdoNsPcDLgO1cuPiCz9tSoNIhsVm/IxqBrbycZCrYVniKoO8Yrxs/
	SyNPMqYFoB3eSMG3rGLqTy76MCJBaNt07r5nkl1khqleRCdg6oT/Bv6imPxzPZbh0ADGi+4JtB7
	wJM3um5RcZokVBjoNzMFvMGPM00rgRgJA2tY9eQyy3YsrmZ4TNpMnCgQpvsoU9durspyZi4EA7p
	f2kiIl0T8Aks312SZas12u9CwYtB60vmLvyJ2OPp6tNTR209+hVnjphJJs+cREkqpiIwZReQOjP
	W7jEK2+RjIMupLR+AUv+8m6NZBKSr44EmgdXKGaWshHZb0E+kwaBGyjF/NnmtLO/mdRg
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr110259285e9.4.1798042277455;
        Wed, 23 Dec 2026 08:11:17 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>
Subject: [PATCH] riscv/irq: Avoid double CSR write in local_irq_save()
Date: Wed, 23 Dec 2026 16:11:15 +0000
Message-Id: <20261223161115.167989-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1798042278-50D3CA5B-5F1FF16D/0/0
X-purgate-type: clean
X-purgate-size: 1422
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The C:

    unsigned long foo(void)
    {
        unsigned long fl;
        local_irq_save(fl);
        return fl;
    }

compiles to:

    ffffffffc00029c0 <foo>:
    ffffffffc00029c0:       10017573                csrrc   a0,sstatus,2
    ffffffffc00029c4:       10017073                csrc    sstatus,2
    ffffffffc00029c8:       8082                    ret

CSRRC already reads and clears SIE in CSR_STATUS.  There's no need to clear
SIE a second time.

Fixes: 137c08aa07d5 ("xen/riscv: introduce system.h")
Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>
CC: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 xen/arch/riscv/include/asm/system.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/xen/arch/riscv/include/asm/system.h b/xen/arch/riscv/include/asm/system.h
index cb382487751c..83e22ab30423 100644
--- a/xen/arch/riscv/include/asm/system.h
+++ b/xen/arch/riscv/include/asm/system.h
@@ -59,7 +59,6 @@ static inline void local_irq_disable(void)
 #define local_irq_save(x)                           \
 ({                                                  \
     x = csr_read_clear(CSR_SSTATUS, SSTATUS_SIE);   \
-    local_irq_disable();                            \
 })
 
 static inline void local_irq_restore(unsigned long flags)

base-commit: 6dbe0f67f1cb1df41c233e52881898d27c87eb39
-- 
2.39.5


