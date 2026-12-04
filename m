Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404BB606A322
	for <xen-devel@archiver.kernel.org>; Sat,  5 Dec 2026 06:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw+yn3qj
Received: from list by lists.xenproject.org with outflank-mailman.1514855.1705734 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZipk-0006Qt-5u; Sat, 05 Dec 2026 06:01:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514855.1705734; Sat, 05 Dec 2026 06:01:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZipk-0006Qg-0d; Sat, 05 Dec 2026 06:01:20 +0000
Received: by outflank-mailman (input) for mailman id 1514855;
 Fri, 04 Dec 2026 18:51:49 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <praneethb2002@gmail.com>) id 1xZYNp-0004gq-5O
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 18:51:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZYNo-008tA4-BW
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 19:51:48 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <praneethb2002@gmail.com>)
 id 6b130bc1-bab6-0a2a0a5309dd-0a2a450bb878-8
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 19:51:48 +0100
Received: from [74.125.82.41] (helo=mail-dl1-f41.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <praneethb2002@gmail.com>)
 id 6b130bc2-b7e8-0a2a450b0019-4a7d5229d587-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 19:51:48 +0100
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so1484763c88.1
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 10:51:47 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875220c35asm10316734eec.22.2026.12.04.10.51.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:51:45 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410306; x=1797015106; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wqGn20kEpY32cVm3p+z1vA6qYZCfH8pQYTrNh/8+AKo=;
        b=zw+yn3qj3TPcX/Yg2uf3MOwUu9D11RqcSvQT5Pv3SQv3CsJtC43YTxspu1Xm5J+vCv
         KTli2pkCmXYJtPpzn7fplFkVvB1RFlmYvbOVFHOniGOIc1G9QpVJ94ZMS27NmGTKy/45
         6lw2m5cw91u52U0PwEptzOrTmosnjuoSNa0Tfs9gRMrv/aSjW25A891O7QIGKFEKcvin
         pnANPFjayxvdHsnFzH7TVCcJwjmLvrLEa30+rYY8OFapJKkK1dA2DdNRPmN7ukj19ZI5
         9RgP9F1n8Rlf9ObcwwxeYRW6DXQsvU/IfMbfoDOh3V7Kznv/o5CD9A++xHj1RhgOnovR
         I2tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410306; x=1797015106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqGn20kEpY32cVm3p+z1vA6qYZCfH8pQYTrNh/8+AKo=;
        b=URJIUy1Slp7ZOrp/E0cgDH5WZ3dJwalwNZctnEcvFQYvA0Y4VkZGchqKYf0PWTJle4
         Ez2SSCh2DbEyl9jAAib1BdQNGU3HcuOn+umDprUM2up2lh7qZhUjr2cj39QLIcYRzHlb
         +PMbJod/SgVgKlW9BwOAr1nIb0zFXxCtMBLa6tSxHF2nfITx/nTxLh+iAoSdOlye1d6H
         7JJdEegzSSvu7uXntyEbiBPCsbd5TfZOYdUFeJHgGGoADiO3ri9OhieDSZc3gjv1Zvug
         i6IqTkE+aP8fOOGZSkYgxhhOLuJwlzrZuTeGkYGzwy/5peebmWhuL/OZ3FnCiHgZb+i8
         QMaw==
X-Forwarded-Encrypted: i=1; AL+hErHnACsNntVwK792URVU6OOX6gLap2fLv+XPjNUU2T9ZyrjX4xhl9FvgAQH30H9+HFmuXnSvbOzj4VY=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9jXkk+MutArNLssPwdYpIsgMMMuCdzxsn4hmxOVfEMhZMxww5t
	Kr33z5K9AMbxV2wxlPPUcBmxOft9uXzOvn16qVv4x2wj5T4W0Rfok7Bc
X-Gm-Gg: AZFdTZfK2myD0P54WnuQsp2mhIK0XV9zKm0OJGvUj5ooQDFPeb5JUcWAP5NYss4X0rw
	5o/+p9cbCAmPtF2t3yp0MTpbCvRVjaZLBewYtDolfwMyoecHG6xXl7seNIfW2Z8ChCA6nkr4JhI
	EiG5hqxBsR/xDaV6QFy/nQMOAQCOoJ7rZ6TwHzrU8lXIR2NDHcxIwV2bYAkSGF3kpO3z3yVqrIe
	eJPaJ/sFVz+6Alh+ubw7UIMlcGExo0XLrHwYG9PlMHyaUjL+Ak3nuxDpnwjai2EsJy4hLjibwnB
	hdmioozcvGCUV3CvT+TMJo7fTWEXZuxnQqlgizKXxAdUyhbilYBaODsIcGFXzespH+k9jMDKqso
	1qvE/RX3pW+GR5LIKnfI7ZXS47d65B/1qwkuEl3ZPGZeAOoTc0gLEj8YYQg9CFE50gRC3LgO3+Y
	ohAsCfw6vtXlO2CrYlJbJlOGiP6sxSRXH838BIJx8qlf1q8lWefMVC5J7nWYRFZqkCesvfX+kjt
	jKItOgBvHjZysHQZJwQ7ZuB8GDKlmdhLv9Dtf+4Ctn8a1ahZbTzj4HJRTbab7egvTmvXyqWr5sl
	iTTkuhZFzXuOSbl2v5B6hXp5V57T4thCTIrkW4cpUtTmbzR/El3sSfS/k64+yFBVCrA=
X-Received: by 2002:a05:7022:4583:b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5d711570dmr3717302c88.30.1796410306088;
        Fri, 04 Dec 2026 10:51:46 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] xen-pciback: Hold the device lock when initializing seized devices late
Date: Fri,  4 Dec 2026 10:51:43 -0800
Message-Id: <20261204185143.1688493-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1796410308-AA0C59EA-F1D7F7D2/0/0
X-purgate-type: clean
X-purgate-size: 2698
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcistub_init_device() resets the device through
pcistub_reset_device_state(), which calls __pci_reset_function_locked().
That function requires the device lock, and since commit f06e0ad226fd
("PCI: Use device_lock_assert() to verify device lock is held") it
asserts it.

When the driver is probed for a device after initialization, as for a
device bound through sysfs, pcistub_seize() runs pcistub_init_device()
from ->probe(), so the driver core holds the lock. Devices that are
seized while the driver registers, such as those listed in
xen-pciback.hide=, are initialized later by pcistub_init_devices_late(),
which does not take the lock. A dom0 kernel with lockdep warns once for
each such device at boot, and the reset is not serialized against other
users of the device lock.

Take the device lock around pcistub_init_device() in
pcistub_init_devices_late(), so it runs in the same context as on the
probe path.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers. Compile tested only.

Fixes: cd9db80e5257 ("xen/pciback: Support pci_reset_function, aka FLR or D3 support.")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested, and I have not observed the race
    myself.

 drivers/xen/xen-pciback/pci_stub.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/xen/xen-pciback/pci_stub.c b/drivers/xen/xen-pciback/pci_stub.c
index d1a335233aab..9eba7a982300 100644
--- a/drivers/xen/xen-pciback/pci_stub.c
+++ b/drivers/xen/xen-pciback/pci_stub.c
@@ -508,7 +508,9 @@ static int __init pcistub_init_devices_late(void)
 
 		spin_unlock_irqrestore(&pcistub_devices_lock, flags);
 
+		device_lock(&psdev->dev->dev);
 		err = pcistub_init_device(psdev);
+		device_unlock(&psdev->dev->dev);
 		if (err) {
 			dev_err(&psdev->dev->dev,
 				"error %d initializing device\n", err);
-- 
2.25.1


