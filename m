Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8868606A691
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=J+KQ3PuY
Received: from list by lists.xenproject.org with outflank-mailman.1552887.1724387 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj0SL-0006w2-W9; Wed, 30 Dec 2026 20:39:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552887.1724387; Wed, 30 Dec 2026 20:39:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj0SL-0006vv-T9; Wed, 30 Dec 2026 20:39:33 +0000
Received: by outflank-mailman (input) for mailman id 1552887;
 Wed, 30 Dec 2026 20:39:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xj0SK-0006vp-B4
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:39:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj0SJ-0042m1-57
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 21:39:31 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b356bce-2eae-0a2a0a5409dd-0a2a45088bc4-16
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:39:31 +0100
Received: from [209.85.160.177] (helo=mail-qt1-f177.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b356c02-f659-0a2a45080019-d155a0b1b59c-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:39:30 +0100
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-5603e0fe3bcso86969701cf.1
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 12:39:30 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246edc58a6sm288337016d6.5.2026.12.30.12.39.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 12:39:29 -0800 (PST)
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
        d=edera.dev; s=google; t=1798663169; x=1799267969; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8ukMIt39J3S/Q37gQ2o8ckeWjJXprHL/TZygd3JWwJc=;
        b=J+KQ3PuYEybvJVwCbVbbrfnTAFPTWLkTN0mVpAuOCu+B717D90J2eTatQvaGE9AKn4
         GRH05lVRpq3IvSzkfCZH+VKYSJyQ5FcNB5JvqwSJTc89IilEIBbplvwz8xDcZTeIwTcY
         EhFL7SV2YgylV9Rx3T7Fqi7C2ckVE73ql91tcR0g0nrH1/ORw+iugxDSYreGuEICRGPy
         Ec9aEMoreOvFEbliBvvWUgktAxmLX4aLnGf5yWtlRRRX2CK5LwX191MgCn2lHDlwz8/Y
         kT+d2sgdexHRAcVBg8bXjwBji+vWWjMz8Cwo5WY+0jI+a39xk9mICBhAJDuD3WdqBPu9
         aJCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798663169; x=1799267969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ukMIt39J3S/Q37gQ2o8ckeWjJXprHL/TZygd3JWwJc=;
        b=AfKjy+ls4/KCwb2wawp8eM1ZOHXaz22qiIsRmG0uQ3caTp1qZoLVgMFabIb9jOmqwI
         LT5GY5r46VHQQo6BnqUHmkfWgZxvbT9gOVbHVcjvcL1eVvoUwjmezBgmtJRYJ4tpPftz
         +W4K5ZgaB69nxz/suw6w6xgpM7a2g3bbYxecCtKIsc61tkUPZorD1dmZf2RQjvP3bhMa
         Zm5+MMdHs6Prh7i9/U0Dp9ZO/zMh/W0Ywi3PeP4tDhbQYBfxw1LXWnlSLwZT+EMSqiSl
         VphWIoq0WrKB5OR/kYGWG39uxt7rZJr093JyIMiwQf4LLWR4bD9SQnMnJWOBP3pjdcWU
         Oglg==
X-Forwarded-Encrypted: i=1; AL+hErE8Ko7Eqr4Zh39yIEWxQ1q/XxdyUfv7+24SVmoDKUdGyXwHZE/h5wS6v8AR2yceT2zLlP6OdWAayzE=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGuSdWlSIZyUbxezNgkg28j60odh5/KiQn0Ja5Vxi1G8cjZvScG
	NGehvKGbg6fYlm7mcgpmh90RGkT9nS8TJKWVcMSKm1kMquZiyEk0hkw7b00lhWQSz/M=
X-Gm-Gg: AZFdTZcEOkxnAYgd8Q9DcB+bGDxdZJzG4HM/BNMOqk0ZL2ZfG0factisEYvzpBqaNqc
	DbuJ/hFtXYbai7Hq0wuhBCbK4+EYZp5HGcpdGPi7aEqUuw/aNV4kXMyCmu0tQKdtIxn2fQvTdcu
	c0NgzE2oWxQgM5z2Xm0RenT06Jrcsj5yInLC9FyuMnHUr60tdddyG+uhPlSNVaWDS2Kjb8E09z8
	Ry5iRQxXZzc/CGu8WUkEUcWVFYAyjiG2ee8/5bHA5o4wSZmNMXBEyaTv9Ddpw0+sbnEAZp54eb3
	WJ6arOwcoY7DhYYud1F4BzIhVmHoGqpD3X3dvB3BJlRLI+rg5C8DderlV8qq4cTCH/8A/1HScJN
	s739wqU+cwFyP7UugYSwbG4xlETcpPvDxRqJonqb0k94BCd/d8InzsgTg7aLkF2fz/gvIWXHk6q
	XBRZcXwHE+RifQeWzjzUuTGFqmJBUHusJmaJhW2nX/Cv7cB3W8O6xPPNLRit3p7Jls8iD3rslcf
	954EgrOaAJ+m9kviesBfwbqcH8x1gKf+FYxioRSnJwYdD0AfPSUxn88KcrpVpCiKUsYaijYM8CR
	WsQM3jHV0dYervLVvEvlOvpfvGry9A0MyxANBK74qFh0Bf5E58MOepOmABG1WlWMBxZIQx2NxEn
	K4kTwVRpf/Q9P
X-Received: by 2002:ac8:5e52:0:b0:55e:299d:411b with SMTP id d75a77b69052e-5608f47e2b8mr535768501cf.43.1798663169443;
        Wed, 30 Dec 2026 12:39:29 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] xen/pciback: fix memory leak when a device is released
Date: Wed, 30 Dec 2026 15:39:22 -0500
Message-ID: <20261230203922.50076-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798663171-CC37587B-F8B147ED/0/0
X-purgate-type: clean
X-purgate-size: 2301
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcistub_device_release() frees dev_data and clears the device's drvdata
before it calls xen_pcibk_config_free_dyn_fields() and
xen_pcibk_config_free_dev(). Both find the config space fields through
drvdata, so they return without freeing anything, and the fields and
their data are leaked each time a device is released from pciback.

For an e1000e NIC, that is 32 small allocations per release:

  unreferenced object 0xffff888102c24240 (size 64):
    backtrace:
      __kmalloc_cache_noprof+0x304/0x370
      xen_pcibk_config_add_field_offset+0x31/0xd0 [xen_pciback]
      xen_pcibk_config_header_add_fields+0x3f/0x110 [xen_pciback]
      xen_pcibk_config_init_dev+0x1b/0x40 [xen_pciback]
      pcistub_init_device+0xc0/0x270 [xen_pciback]
      pcistub_probe+0x1ff/0x2e0 [xen_pciback]

Free the fields before dev_data, as was done before the commit below.

Fixes: cd9db80e5257 ("xen/pciback: Support pci_reset_function, aka FLR or D3 support.")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 as a PV dom0 under Edera's Xen 4.22 tree (in
    QEMU), binding an emulated e1000e NIC to pciback and releasing it 50
    times. Without this patch, the number of live small slab objects grows by
    about 1590 and kmemleak reports the fields. With it, the number stays the
    same apart from background noise, and kmemleak reports nothing.

 drivers/xen/xen-pciback/pci_stub.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/xen/xen-pciback/pci_stub.c b/drivers/xen/xen-pciback/pci_stub.c
index 9eba7a982..f8f0d141d 100644
--- a/drivers/xen/xen-pciback/pci_stub.c
+++ b/drivers/xen/xen-pciback/pci_stub.c
@@ -150,13 +150,13 @@ static void pcistub_device_release(struct kref *kref)
 	/* Disable the device */
 	xen_pcibk_reset_device(dev);
 
-	kfree(dev_data);
-	pci_set_drvdata(dev, NULL);
-
-	/* Clean-up the device */
+	/* Clean-up the device. Both functions need drvdata. */
 	xen_pcibk_config_free_dyn_fields(dev);
 	xen_pcibk_config_free_dev(dev);
 
+	kfree(dev_data);
+	pci_set_drvdata(dev, NULL);
+
 	pci_clear_dev_assigned(dev);
 	pci_dev_put(dev);
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)


