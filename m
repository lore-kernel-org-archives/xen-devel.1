Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B7E606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=M53w/HD+
Received: from list by lists.xenproject.org with outflank-mailman.1552795.1724242 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizDN-0004RG-Ca; Wed, 30 Dec 2026 19:20:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552795.1724242; Wed, 30 Dec 2026 19:20:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizDN-0004Qz-7K; Wed, 30 Dec 2026 19:20:01 +0000
Received: by outflank-mailman (input) for mailman id 1552795;
 Wed, 30 Dec 2026 19:20:00 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xizDL-0004Qi-VG
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 19:20:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizDL-000KDw-4i
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:19:59 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b355902-e002-0a2a0a5209dd-0a2a45099826-26
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:19:59 +0100
Received: from [74.125.230.138] (helo=mail-qv2-f10.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b35595d-be1a-0a2a45090019-4a7de68aed90-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:19:58 +0100
Received: by mail-qv2-f10.google.com with SMTP id
 6a1803df08f44-9267e15a3e7so36302896d6.1
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 11:19:58 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68591fsm286057341cf.27.2026.12.30.11.19.56
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 11:19:56 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798658397; x=1799263197; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qNtwrY2M3VfYVzgfkF136ctw7dPvprnHk+PRPG0UebE=;
        b=M53w/HD+eFa9nARdAH+ss74omxatq3x+9yCFWNhveh2x62SZFLPpDn+om07noZ3ssw
         IImm2CB8oXsOnyqXIRK1mFwUVxzqx/V7pOiZgz7RwHZ27rVpnbfppPHbp0LvbEQxVZO/
         iML65TlJEYgDJDThzFpxL6KJhdo1zmbxWthJlcdDzudJrFyqMQNEq/SPwaFkVsehlX8C
         MS0dauwwkcSz4rYFBX8f4LMgDPw4rSSsq63WRXuNyuDnBZmBtmZb7YL6nD1oSGXws+q5
         +TF+6E6QL48hIYPyEXdUjhQZvy/+PLZ3s3tN1oECgldbdLafWc5WCyJkVCPdZfYfWl1K
         CQ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658397; x=1799263197;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qNtwrY2M3VfYVzgfkF136ctw7dPvprnHk+PRPG0UebE=;
        b=K47Izo02CmOCTxPjE26ob4hadQJKeVLSQytZu2RrVlU49+DkoIsYpB3ayvGHdbXU6F
         xfIoOrMRTyNJMSGQahWNiTUY1h8djNF0Mdjw6sESYL6vhOgnMB8mWOmHL7EMJmRV7/UV
         3A1j0UUqPm78cQlH/+fgSd+jYMdsjJls6+PbVbhQS7vO1+qqKoW3EtVXJfzUpF03jm0j
         Xkx0QGOjmEkWjcwjhj/lWhU3gRSWnyveKAd/lv8K8GcSzFujhJRrckEhcPuP5GH6IPQi
         x7iMymvLucWIxBMi8PkQPi81NNJAjOvbSXZav04sH9gdNALRN4IujjpSqk9k0L5Nw4sz
         LFJA==
X-Gm-Message-State: AB4q+uEdZQSF8nr0FvzSac2v3kSYw8nqeG51WTBEKbD7RjoamC/U3oiY
	O8hvUsZP0HETlLE+9EVrQ/ZnBCw19phxv+e92CGzz2z2XNzDF2nbotQbM3NabYVUk37Lj64HScL
	ORPXXeVfwnJyY
X-Gm-Gg: AZFdTZeckfuNFqFW6yBRG+cI0XiKYgo7F+tk2fxFG6vMUioNA7drUVHKb6CySJ/rwaj
	rDRhv1R5wEthmAjc92UEAYosvQc0YEHziMUylNmImXO7u9OQg8OJl2sbBsHRzpEWuQLWwSQJYQB
	mvHHUxYLa5nco5JtsEYBSKTwk5orGOMjTTGEVe5rIxCBV/FY8MIqGh/40dnHZYWxV16cbm1qTnZ
	giUWY0s5/4dQtFWOBT0bOrZC8AtUfYzMTL4ZGWX0HpFcTQj98GRqX/lnDb9EBOpI9DmUIcOEnVz
	BKCOzTxihOopEOFaHqqPHjIf1d1qa+CrCH3pVXkR2eG1aM3mOLv8PW/LrE/XB4XyczzxwP0gaK8
	v72mStdOSHiBOmh6O9qhmJvrcAWoVPHC0oNdG+pQ/saGLInno22hIuESXh+mQZ1CGtrkdl8YprQ
	G0ti7ZJdNp7lohTATmqf7yixJZICE6MmMutAXBYRUpXmLq3cMkuOIih0zaDLu60ihtJRq09GnRv
	nF0ZPuKK6y4gqvGl+SNQT4aXoh5jxguyB3r0gqeltFDBaQiicIGv4dVnuQm+bOb4lQh6HoGbCkv
	4HbDFiZTlM2U7PLJTO1+4kRvkaaRmOYaKJKmHh4OuadL4Z0e5drWjda3tDugGFk3vd6jH1ArX3X
	eHS5HMu8UQJnHoM4CZbHTDZNOsNti4ij4QQ==
X-Received: by 2002:a05:622a:414:b0:55f:117d:9994 with SMTP id d75a77b69052e-5608f5148f7mr477549281cf.75.1798658397225;
        Wed, 30 Dec 2026 11:19:57 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: Kavitha Daula <kavi@edera.dev>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] xen/domain: fix panic when domain_create() fails late
Date: Wed, 30 Dec 2026 14:19:55 -0500
Message-ID: <20261230191955.39564-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1798658398-FDC6D034-BCEC179B/0/0
X-purgate-type: clean
X-purgate-size: 2389
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If domain_create() fails after arch_domain_create() has succeeded, creating
an HVM domain on VMX can hit this check in _domain_destroy():

  BUG_ON(atomic_read(&d->refcnt) != DOMAIN_DESTROYED);

One way to get there is to ask for a cpupool that doesn't exist.

The error path sets the refcount to DOMAIN_DESTROYED and then calls
arch_domain_destroy(), which frees the APIC access page. That is the last
page counted in d->tot_pages, so freeing it drops the domain reference
taken by assign_pages(), and the refcount is no longer DOMAIN_DESTROYED.

Set DOMAIN_DESTROYED after the teardown instead. The reference taken at
creation is still held until then, so put_domain() can't bring the count
to zero.

Fixes: 3b5beaf49033 ("x86/vmx: Revert "VMX: use a single, global APIC access page"")
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Andrew reported the same BUG_ON() in 2021:
    https://lists.xen.org/archives/html/xen-devel/2021-02/msg01352.html
    
    He suggested subtracting from the refcount rather than overwriting it.
    That also needs the error path to drop the reference taken for shared_info,
    which free_xenheap_page() doesn't do. This patch only fixes the panic.
    
    Tested on staging with an XTF PV dom0 that creates HVM domains in a
    nonexistent cpupool, on Bochs emulating a Haswell CPU with VMX. Without the
    patch, the first attempt panics Xen. With it, ten attempts in a row return
    -ESRCH, and creating a domain normally still works afterwards. Not tested
    on real hardware.

 xen/common/domain.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/xen/common/domain.c b/xen/common/domain.c
index 62c05f26624..a2f8f98324c 100644
--- a/xen/common/domain.c
+++ b/xen/common/domain.c
@@ -1091,7 +1091,6 @@ struct domain *domain_create(domid_t domid,
             old_hwdom->cdf |= CDF_hardware;
         hardware_domain = old_hwdom;
     }
-    atomic_set(&d->refcnt, DOMAIN_DESTROYED);
 
     sched_destroy_domain(d);
 
@@ -1119,6 +1118,8 @@ struct domain *domain_create(domid_t domid,
     if ( domain_teardown(d) )
         ASSERT_UNREACHABLE();
 
+    /* Freeing the domain's pages above may have dropped references. */
+    atomic_set(&d->refcnt, DOMAIN_DESTROYED);
     _domain_destroy(d);
 
     return ERR_PTR(err);
-- 
2.50.1 (Apple Git-155)


