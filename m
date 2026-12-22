Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CDF606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CngRzL0+
Received: from list by lists.xenproject.org with outflank-mailman.1544667.1719848 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfoQL-0004DX-Kq; Tue, 22 Dec 2026 01:12:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544667.1719848; Tue, 22 Dec 2026 01:12:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfoQL-0004DM-GZ; Tue, 22 Dec 2026 01:12:17 +0000
Received: by outflank-mailman (input) for mailman id 1544667;
 Tue, 22 Dec 2026 01:12:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oss.patchbox@gmail.com>) id 1xfoQK-0004DG-2D
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 01:12:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfoQH-0024C8-FC
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 02:12:13 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b29ce5a-8faa-0a2a0a5109dd-0a2a4504e35e-10
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:12:13 +0100
Received: from [209.85.210.51] (helo=mail-ot1-f51.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b29ce6c-b57f-0a2a45040019-d155d233b031-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:12:13 +0100
Received: by mail-ot1-f51.google.com with SMTP id
 46e09a7af769-865e37abe77so199984a34.2
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:12:13 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-587ffecfdc8sm2539684b6e.16.2026.12.21.17.12.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:12:11 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797901932; x=1798506732; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
        b=CngRzL0+e0xPmxVtT5Gq4zeuj2e8OFVpD9FWfK3JbThLCEhhTWK0BlkzSF7XcIPAGc
         SPBNUy4US9DrsfJh+HDbwBh6BH4bVlFc0M1YkiEMagCqcTDsGRqwtkwKSyDJber/Sd9h
         rEhwRry4ZyeIiwuL9PlIo/MB+h9mqX8z5DVHHywSNlv50IxdPC7/P7HL85tDFKc0bmN2
         gJYsJrF94wAfwHgM0akhQX/6ffMIrJHdUnbxEAZh0ELIlNAPsUh2UHTB7ajEqelRCFkM
         CgOs/kJ7EOCQfe3dt+57oa94mPtuGb1f7BimAlWMdlAn8w45e1UKkFG+WvdMOf6MX+94
         Kl6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901932; x=1798506732;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
        b=r+Q3H2ND7Pf3PpduBGHESU+Qq8sBoUVphmVJyb+oYsxjtHAi54eb/hnvW9CvMNmMhs
         3XkaOQljtkZeCZEpj5d9zgOhOpi4XDz8SHMsIHncvEM6IPGbwOMdSRM4zvtE/co56Rlb
         uk9Y2EMFWZ2qmiADn7gQaqMAzmlTxoLV11PGGhJJ7GG5RmaPey8lN6Zw4v2rB3h7MUcx
         0G986ONdvhvvfZ5r97FmaEmdNbJWz8XKKOgKViHNj81zwhSTa3aUH8U6lhOSXUD06UuI
         gN1Ocz/JAIum0QWCH6B/HIHcgjDO5wvLjQ7bAFn/lDe5DOkKcW7JlxXdH4jls+263TK6
         aeeA==
X-Forwarded-Encrypted: i=1; AL+hErF/EpzsTlohELiQVDXUkIzsSBr19lJb/Z/KUNqAOfgEFFLXl8dI2AZrZeqahsTcVtreR7GReuz0gqg=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFgocaJ21eiObsWXzTgnHIORKtXbxMiAvdlNBhAiq8nKWiE825H
	RcIuq2nW2g3dWcDitNFFdufi5grZfM2F33yBNg/jhzxYDUIqPfU+B16+
X-Gm-Gg: AZFdTZdjviYb4S8ThcHLKEsFnzbPmtwor4D5PJWk4tRBng/vpOb2FB4HcKZkASCwWlC
	IWBQmkcbkw7ET24Mutm1ErjfFIUzul8acAaXSrBO1Z3YtL91hDfozbjmA4zpuIxHScfSzI0bra5
	og6rexbWdaGjBEkSaPah8AFpwN1RNaFKkrgdAFYp/Llu0DhflU71AZhrvOQU5BzZ5BveOsihGuJ
	GRhXAjH0kFn8g7IWLsyyRZm4jM9qeWmp6dW6/QuVauSWy0Hwv0yUYTEWBhyJkaH2oDvyfoYAMkb
	RIN8n2ROVc+W+PEfC4yWtXi8SadBl9udd/WVUZ8RM4y1HYR5ygP4mGue4KGPREjgMhkeTSpmRek
	LBoYWfBVTTLkhQ/av92TlVxXVxikPMxhrxIxkNciKpPQisivJi3/RhvkWoGAK6kO563iD9R/v6H
	lg7nsucoKEmd7wXMgVS1+LGgETzJP8DdqYQJh5uPLaZkJRadTi15Nqim/dePkw8ADyqH8aSyEOi
	Ia5pBlWiB5TYrrotSWz0LK307tJ2YwUbgAMAtbSTKo5ojYnvU/2LGbIUVWp/S13PBfRRziTDf5C
	7yULPiXlht8vJQXQKoe5dhurTSy7jS7S32qMOMPDad+DW+VJbJz83xnEudUCrt5Y2LGJGe9BkEc
	q/eda5ftK1des6iiq75xVNsgb61G+UclmbXoIaPZM0/Oft0IVxwABnwyx2pGD1wqsrHDxO5lZ9o
	e1xDPFnApPFIIK
X-Received: by 2002:a05:6808:1305:b0:582:e503:915b with SMTP id 5614622812f47-589a3ea2974mr420837b6e.55.1797901931696;
        Mon, 21 Dec 2026 17:12:11 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-serial@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] hvc/xen: End foreign access to the ring page on disconnect
Date: Tue, 22 Dec 2026 01:10:34 +0000
Message-ID: <20261222011206.1115572-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797901933-506DAB50-395D6FD2/0/0
X-purgate-type: clean
X-purgate-size: 2095
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xencons_disconnect_backend() puts the ring grant reference back on the
free list with gnttab_free_grant_references() but never revokes it. The
backend keeps access to the page after xencons_free() frees it, and a
sysfs unbind frees the page while the backend still has it mapped.

Use gnttab_end_foreign_access(), which revokes the grant and, if the
backend still maps the page, keeps a page reference until it unmaps.

Fixes: 02e19f9c7cac ("hvc_xen: implement multiconsole support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run the reproduction test.

Tested on mainline f0457033b41d (x86_64, KASAN), HVM guest under
QEMU's KVM Xen emulation with a second xen-console. A test-only QEMU
change maps the old ring grant again 2 s after the frontend closes and,
if that works, writes a marker into the page. The guest unbinds
console-1 via sysfs, then allocates memory. Without the patch, 3/3 runs
crash once the freed page is reused (R13 is "XENCONS-", the marker):
    Oops: general protection fault, probably for non-canonical address 0xdffffc0000000005: 0000 [#1] SMP KASAN PTI
    KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
    RIP: 0010:free_percpu+0x42a/0x870
    R13: 2d534e4f434e4558 R14: ffff88802fe39000 R15: ffff8880311da5c0
With the patch, 3/3 runs: the grant can no longer be mapped, no
reports. make W=1 drivers/tty/hvc/hvc_xen.o: no new warnings.

 drivers/tty/hvc/hvc_xen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/hvc/hvc_xen.c b/drivers/tty/hvc/hvc_xen.c
index c407592442cd..06494274a083 100644
--- a/drivers/tty/hvc/hvc_xen.c
+++ b/drivers/tty/hvc/hvc_xen.c
@@ -410,7 +410,7 @@ static void xencons_disconnect_backend(struct xencons_info *info)
 		xenbus_free_evtchn(info->xbdev, info->evtchn);
 	info->evtchn = 0;
 	if (info->gntref > 0)
-		gnttab_free_grant_references(info->gntref);
+		gnttab_end_foreign_access(info->gntref, NULL);
 	info->gntref = 0;
 }
 

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.56.1


