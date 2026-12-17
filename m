Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E2D606A32E
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xro2YWII
Received: from list by lists.xenproject.org with outflank-mailman.1537417.1716991 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCQT-000253-1M; Thu, 17 Dec 2026 14:25:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537417.1716991; Thu, 17 Dec 2026 14:25:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCQS-00024w-Us; Thu, 17 Dec 2026 14:25:44 +0000
Received: by outflank-mailman (input) for mailman id 1537417;
 Thu, 17 Dec 2026 14:25:43 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xeCQR-00024h-La
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:25:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeCQR-007jj8-26
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:25:43 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b23f0e4-e002-0a2a0a5209dd-0a2a450698ca-8
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:25:43 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b23f0e6-195a-0a2a45060019-d1558031a524-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:25:43 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so7041875e9.1
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 06:25:42 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec1eaea34bsm4825883f8f.21.2026.12.17.06.25.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 06:25:42 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797517542; x=1798122342; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5cDCYsabJl0JatPPxBes7ed05xQQ0VRUVgdYfqH14f4=;
        b=Xro2YWIIpANTxT01pUv2tYgkm9wUG4cCXlzA9hxI0XxkojD0202Q9+fhhd0+XIoO+R
         NosgB7WYuKfd2GZmTy6D2U102Vszb/xbgFII5ynNKZP52+EaYgTO/0FJ8a+BRM6KqubO
         3UejnPuqDGIDql1hdfLlQouw190edwhpX8GEMcHpVT+VlLb2L/lfgmokvIY1PtiWAR5/
         +busVadrsJnbGcWx4cgAMEbgv2yjMSIrzA7IPkOWkEqwJVSntCMdlAMvuvHdTSiLYGtk
         QBI9Ik0PdeTWA4LQm3oOPDHvb5sssUY2cLEedyH0bvhVTMtElVRj1mHMkrPlGKdKkDsf
         uAFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517542; x=1798122342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cDCYsabJl0JatPPxBes7ed05xQQ0VRUVgdYfqH14f4=;
        b=zy+BZaj9QSirWl8FaTp3o0HULdCN5C1BQOKHaZjzOlBnXOJx0rKxIi8v4NCgZTWLxe
         M6ckOWPaHNCyN8TxaZm4kYV8J30qASu45s2XhY0iy52NLSuQqmcfCGNl0UoMOGxIuqsu
         wFZkfM4s3/jD4jhyKNXV2QuQ2iASEUo4ZjAdBMWbyIu3wMKdL2hSvmOEnql7ofEZyzbF
         C7iAR1Gf2d3MMmqNr5cbSPWxtNd41uDg0zc5PTMBsFow8Y3xSV3cvFL7JbRU9CE/0aYN
         v3A64/nHLfIJbuchqozc+RptSs/fFQ2lMfMhzbuHmix83Jd7FXEzOb9PZ7Yn/Blm5FLj
         24/g==
X-Gm-Message-State: AB4q+uEhA6JdX6rzDwQJ4RY7EFbWqXVUV1Ro9Mw/rfht2uFkvVBeYzOe
	O7duZtKkgKFwm9TIKGAhs7hZQr2tv8w0xFaLlfoKJv1+qhjldKNyHBdGQvSHjg==
X-Gm-Gg: AZFdTZeLFj4bEsrfI8ki/N7zYqRy7hbuNiAePHUL+oi9MBY3pY+pXuatYa5GNYsEH7W
	GzeN+uWHlQ7F1hfb5l8AnGaxNItXNRuJmlPq05fBB8CAaGlA38lDkLzmrgvn2cdW+r+VG3kizJC
	l9JZguRBYTZsmGveJqzKg2pWC0fiqK3/9S2tVyWTUD2srfbfIqKixq069wezvOHtUwzedlg2k6I
	wcBwlMgukZOxK/SRJxU8BhTMPxCCE5VHCmHvnNPNvrS9ucxLF3q2VCUuYJAXV9SGWX40m7DzNZ3
	ugCPRJpRnjRuarRpGcVT98KCz4zniDuojeA7Nn21Z2HFfVnVk3UoXkjSHsZ7X01j0bx63iE2EKR
	mqD1/Dcm89njzGWMuWZUeKGmYgZCSxS2lgjwqU7wppJT7Tjm+6hv5b7UtdtyAAyhWvbqnFiwHJ9
	tY3ZVzNrTzy8DGrC4/LesQ0OkwOyw61Sbe2VPslUSVq9deod2Qt6chm/WwQtmqgsB1WfLa7yXAp
	TukXdu3CMeu5TjnIJ567qbUXAAmDbSOQRVfwRb8oWcJPcutEsonHL/suWzr1V12OPChn+XPiGIL
	Fkz/H9/TnFuxKgs7dHfGR700VP4hDsRjKs1TLiE4M+m7n7oWt1bXoc5lbvQ0EdtMV/rQ5PXosd7
	ViwdCcKGmqdMBgQ==
X-Received: by 2002:a7b:cd85:0:b0:4bd:9983:35ca with SMTP id 5b1f17b1804b1-4bd998335dfmr58931175e9.8.1797517542390;
        Thu, 17 Dec 2026 06:25:42 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Timothy Pearson <tpearson@raptorengineering.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] xen/ppc: Name the init data output section .init.data
Date: Thu, 17 Dec 2026 15:25:39 +0100
Message-ID: <20261217142539.357628-1-oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797517543-FEA7477B-BE5437C2/0/0
X-purgate-type: clean
X-purgate-size: 989
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the PPC linker script was switched to DECL_SECTION(), the leading
dot of the init data output section was lost, so the section has been
called "init.data" since.  All other architectures call it
".init.data", as did PPC before that change.

Restore the name.  Nothing refers to the output section by name, so
this only changes the section header of xen-syms.

Fixes: 97b90f9bf2e5 ("xen/ppc: Ensure ELF sections' physical load addresses start at 0x0")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
 xen/arch/ppc/xen.lds.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/ppc/xen.lds.S b/xen/arch/ppc/xen.lds.S
index 37256c8865a9..52f69b3fb638 100644
--- a/xen/arch/ppc/xen.lds.S
+++ b/xen/arch/ppc/xen.lds.S
@@ -103,7 +103,7 @@ SECTIONS
     } :text
 
     . = ALIGN(PAGE_SIZE);
-    DECL_SECTION(init.data) {
+    DECL_SECTION(.init.data) {
         *(.init.rodata)
         *(.init.rodata.*)
 
-- 
2.56.1


