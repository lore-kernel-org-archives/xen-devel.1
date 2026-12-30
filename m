Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703EA606A688
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=ijziWy/u
Received: from list by lists.xenproject.org with outflank-mailman.1552833.1724308 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizSy-00025y-V0; Wed, 30 Dec 2026 19:36:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552833.1724308; Wed, 30 Dec 2026 19:36:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizSy-00025r-SO; Wed, 30 Dec 2026 19:36:08 +0000
Received: by outflank-mailman (input) for mailman id 1552833;
 Wed, 30 Dec 2026 19:36:08 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xizSy-00025l-6S
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 19:36:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizSx-000LVz-EJ
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:36:07 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b355ced-2eae-0a2a0a5409dd-0a2a4503a0ce-34
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:36:07 +0100
Received: from [209.85.222.175] (helo=mail-qk1-f175.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b355d26-b64b-0a2a45030019-d155deafa578-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:36:07 +0100
Received: by mail-qk1-f175.google.com with SMTP id
 af79cd13be357-952e66f8555so928963885a.1
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 11:36:06 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95262f128dasm2631686285a.31.2026.12.30.11.36.05
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 11:36:05 -0800 (PST)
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
        d=edera.dev; s=google; t=1798659366; x=1799264166; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o8flK/Yo6Aq4HJjCdxMkDSSFjHeczilhvxabFiexLBk=;
        b=ijziWy/u4Lo9ke3tfKgltuIZTDWdY2zd6P6zdRYIq1qcWfS7uPj8O1ukevULMlHtWV
         USoH4qey4UK1en7dV3HWNCXJGBb28fY6RB+qydsDIwsO8QRXbfLa9DPGVwruJc2MNo0r
         bXfgn7SIsxnJ9OHpcmOTGYlWHKH0ClZrTc079yZ8XapIjRN9MHnwVt57tP4h2efFo3je
         KEGHUUbjzWK732oXUPlGYqNiLC/TSXDqneJ+t12LjvKsvlmfZuYFdd0/0BLhp/66AuMI
         GB88SfkyMJVmnJpNG0dce4iI673SjzRahx6/ehD6PNGFTjMJHWS9msl9jxtFPTUm8fKd
         RkWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659366; x=1799264166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o8flK/Yo6Aq4HJjCdxMkDSSFjHeczilhvxabFiexLBk=;
        b=etxD2lyr91fxSBVxr3DLd+xFVSrlfGybkJVIgQlCmTuEBgayzGHP+j6teH5QAeXvCU
         smQADYGdthe9uQR/BHuevqCjtTK+liKvrY9R/w8cBWeGAloq14IMBr1rsXe2h/XSoBm0
         T7IFWhXEocpov8j+ESYLUHuum6Pdi+VT/+SgpgW0YLpzVpZSK5rKRfrXuTUYSPJbVYQd
         68oPNAvkKSiaWawn8bnJXq/qDJtfz+JHulKY/RxrcBalJ5JQD0QQtvv97UkY4QTVeN1m
         /HV2RaV/i0HgrW/MstvQdub4QaXntBqkF3k4ltcgeXDeh8122O0D6rFo4HbCLokyCCoq
         6sPA==
X-Gm-Message-State: AB4q+uHYN8zhPq13twlSjbeXlTd+cHM1IQ4jAtliCcEUvhiHVWl8o2lK
	l4+uELBXn9vQVEfIsh9TJa7ggHhIXxZ77yA04EcNpDHRrmo0hNH7oSzn1Hnu6WJQKvkWnyoGsoQ
	+IUkClCKWrQ==
X-Gm-Gg: AZFdTZdWGUWodryEMqg8KLABzfeE41m32zNAvYjCkAYRapS4lCHP4s0XXbTpxcFSNcf
	060TrrxI7VG9Z9BzigJnXhQ+LWjWdWiAi0pqqbh48zm3VGFtXMFzOpGdzDB01+4iqDfrsDiUojI
	BllDF74GFb3dKLg8XMPe1zpgdYPYC2qGnIdSPL6u96uc2OOSLQuaydLKS5c/hMALOsxobPR75X+
	pHZy/48VpK8Ndl6J141oFp6rphZmYLWP7Qawn6zTIy2b8FYEbQizaAwPpW9jf0waad/mXQC30A5
	1Er3vfSy73/PqIwufb5Z3RLCosDgKQJOxBuanSDWDiYKuOhKFoFRl8M53SrWvAwN9NDu+kPZV3Y
	Q1Hpa1NzanQH8Aulj6UzbKh4R4noe1sYNsViGbu7aYu5eY9xsCOcjPc63MwIMog0k9oBgkM84Xc
	AB/pNrCDW3FKWmrm7C//1I2OBJJ0vO+DbrbPmgE5UfnHNe9PgEjUpl9uiTT9b/17ASR5nEywkT4
	w/DlbsdxGoR2rA95VJge/LmhmxdKvE9P6Kla43IRBlsYDXPl9VXMVu0jlJzKW8H5wkX7Wd7wwwK
	YyeK8TwYxkTZtNB58XmWKz391YVp1loMwuxhOmtMTH5RxJXmfSfhwiQprea8Ovey1KHpxPfzEbV
	L3gqmeBt2OfSk
X-Received: by 2002:a05:620a:4712:b0:946:1dc:a276 with SMTP id af79cd13be357-955a1c826edmr4983112585a.18.1798659365624;
        Wed, 30 Dec 2026 11:36:05 -0800 (PST)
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
Subject: [PATCH] xen/pci: fix undefined shift in PCI_SBDF()
Date: Wed, 30 Dec 2026 14:36:04 -0500
Message-ID: <20261230193604.41007-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1798659367-3134C87D-C8E6B9D9/0/0
X-purgate-type: clean
X-purgate-size: 1927
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI_SBDF() masks the segment with 0xffff, which is a signed int, and then
shifts it left by 16. For segments 0x8000 and above the result doesn't fit
in an int, so the shift is undefined behavior.

The hardware domain can trigger it by passing such a segment to
PHYSDEVOP_pci_device_reset. With CONFIG_UBSAN=y, Xen reports:

  UBSAN: Undefined behaviour in drivers/pci/physdev.c:88:16
  left shift of 32768 by 16 places cannot be represented in type 'int'

Make the mask unsigned so that the shift is too.

Fixes: 956843811327 ("introduce XENMEM_reserved_device_memory_map")
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested by booting x86 UBSAN builds in QEMU with an emulated IOMMU, using a
    small XTF test as dom0 that calls PHYSDEVOP_pci_device_reset with segments 0,
    0x7fff, 0x8000 and 0xffff. Without the patch, UBSAN reports the shift above.
    With it, there are no UBSAN reports. The hypercall returns -ENODEV for all
    four segments either way, as none of the devices exist.

 xen/include/xen/pci.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/xen/include/xen/pci.h b/xen/include/xen/pci.h
index f7482112dfe..d5c4e8b73c3 100644
--- a/xen/include/xen/pci.h
+++ b/xen/include/xen/pci.h
@@ -33,10 +33,10 @@
 #define PCI_DEVFN1_(df)   ((df) & 0xff)
 #define PCI_DEVFN2_(d, f) ((((d) & 0x1f) << 3) | ((f) & 7))
 #define PCI_SBDF4_(s, b, d, f...) \
-    ((pci_sbdf_t){ .sbdf = (((s) & 0xffff) << 16) | PCI_BDF(b, d, ##f) })
+    ((pci_sbdf_t){ .sbdf = (((s) & 0xffffU) << 16) | PCI_BDF(b, d, ##f) })
 #define PCI_SBDF3_ PCI_SBDF4_
 #define PCI_SBDF2_(s, bdf) \
-    ((pci_sbdf_t){ .sbdf = (((s) & 0xffff) << 16) | ((bdf) & 0xffff) })
+    ((pci_sbdf_t){ .sbdf = (((s) & 0xffffU) << 16) | ((bdf) & 0xffff) })
 
 #define PCI__(what, nr) PCI_##what##nr##_
 #define PCI_(what, nr)  PCI__(what, nr)
-- 
2.50.1 (Apple Git-155)


