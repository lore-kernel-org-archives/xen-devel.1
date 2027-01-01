Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FD8606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=C+dgUkrT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3k3HfkK/
Received: from list by lists.xenproject.org with outflank-mailman.1554454.1725139 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjgiY-0000fO-Cc; Fri, 01 Jan 2027 17:47:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554454.1725139; Fri, 01 Jan 2027 17:47:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjgiY-0000fF-9Y; Fri, 01 Jan 2027 17:47:06 +0000
Received: by outflank-mailman (input) for mailman id 1554454;
 Fri, 01 Jan 2027 17:47:04 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <val@invisiblethingslab.com>) id 1xjgiW-0000cm-IU
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 17:47:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjgiV-00GZ0A-OB
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 18:47:03 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <val@invisiblethingslab.com>)
 id 6b37e690-e002-0a2a0a5209dd-0a2a4505c58e-8
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 18:47:03 +0100
Received: from [103.168.172.158] (helo=fhigh-a7-smtp.messagingengine.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <val@invisiblethingslab.com>)
 id 6b37e696-6ecc-0a2a45050019-67a8ac9ea475-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 18:47:03 +0100
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 9C03914001E3
 for <xen-devel@lists.xenproject.org>; Fri,  1 Jan 2027 12:47:02 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Fri, 01 Jan 2027 12:47:02 -0500
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:59 -0500 (EST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=fm1 header.d=invisiblethingslab.com header.i="@invisiblethingslab.com" header.h="Cc:Content-Transfer-Encoding:Date:From:In-Reply-To:Message-ID:MIME-Version:References:Subject:To"; dkim=pass header.s=fm1 header.d=messagingengine.com header.i="@messagingengine.com" header.h="Cc:Content-Transfer-Encoding:Date:Feedback-ID:From:In-Reply-To:Message-ID:MIME-Version:References:Subject:To:X-ME-Proxy:X-ME-Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to; s=fm1; t=1798825622; x=1798912022; bh=CIzIEnQ2ss10+cCaw0pk8
	TV1VkahdKsIkOmUHkyzKtk=; b=C+dgUkrTNTR/W2oFeu2aQ56QsGmuz2wIFCYsJ
	Jer2O9BSZ2+9Lxva1uBAXyJpRAqELRIOZ43QR1DNEEy/RU0Xj35iucYPCS0Auk+o
	TBwwYdmbm1oT/ZCMcVtqKXnH3mpWynUf4QOfqUsV8KiSCXnVypiP9jq8UEd3DuyD
	vHtatEC1X2X3G8gt4TJgfij2B+r3uv9jBy4FQo+xU1pl2wh7DVyADnEk/7dBY4+u
	Mayoirgt4ycjK0anym3JMeJS5L27TUgh+3GM1L2RjpRPoACanIx2yPr/swzCh3kl
	K17DfCsGW8pR/sy0Q3NSiHybI5i4SlNheqs0/rLb8lin+Zc7Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798825622; x=1798912022; bh=C
	IzIEnQ2ss10+cCaw0pk8TV1VkahdKsIkOmUHkyzKtk=; b=3k3HfkK/022OhxZJM
	jC7QWoV59Nbwi+oMljBEi7kvywh6poKMyfBMZEi6mvHFt4UWH9qQxP//HrYW3fBI
	p+bTLv5i+vOlmtsmxNJAH4loENW24/YE0Bp9ku7DDrUAOSZvU5BUJdYKwPQ3SBP7
	YfbTA95MhpBvPZf7gRePKlBHM+i1/rpZuyqETRXsmJXJEnWZHow1/Xi7u8/IRBAR
	dzpmWaOnIpD41SzDttp+lOIPhLgrBgyK7Qn5dEwfcmLpMEDtrBv1+PSSeRrZpE8t
	wrgVgUv0SKbtpK7tv2YWH4oylOrns66doyGXxmq2d0IvyZ08XjMnjuqgqgCRCIXl
	DniHA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825622; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHhlbi1kZXZlbEBsaXN0cy54ZW5wcm9qZWN0Lm9yZz4=;
	s=fm1:rsa-sha256:QFGxGFWm10yfieFsm2LJn9neLRY5PzrlzJzMx+Bbu9oZzZt
	3TqzriqnL9SjND7erjBXOcIIwDhvmihScTqQ54Yci0VCeo1XPKlE3Iyi/J4fGUO+
	c+ZOOvI3uxdZ6u4+DxV8jVH4VPncn+b3y6Uibp+tA6c7oYyrbzbWqN+mScMFXyIT
	dWse0kZxg1gCW06nEFSO/qk29v4ufphmWHHd83np65Xh5nDEe9Y3If5dmCBoQ1Ah
	OUrW6QlUmmdmUbRsRktVieGlqXmmS36wHFZ6brFt7M9k1mueGYXORZZI+9Y7BXMH
	iuSK/EMvK/pyZNl6mTkg7YhcdvS7/cFrlj3qYUg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:g+PXaMgouejBtv1vDZANSx4UnUMlGmyrqiHB66m0aMs=:QspLRb+9xITHY6PtG3nunagJaprsJhNZmWArtWU1+xc=;
X-ME-Sender: <xms:luY3a3-RRtL9jbFvpV-FrTZMKgyCGca16QhDwHUE7T3Ljh50Y32ShQ>
    <xme:luY3azRM9s8Qmt-fMH29ZUbw6uq-PXosgLwmvCwV_cdD12gmL8LnYPpw8R6ooKS45
    OJN05AmFp-bRFXhWwqnLBtW6OYJPlu_Q9jh1m5AmNJ9v0zz5qMX>
X-ME-Received: <xmr:luY3a5W9wA5yzsGVR-lWQvm7D_PFPzuNTQTobvs7y8ttsbB58Ymo0XtkYo5-8ptvhKf1AWdjp9c-rokUOdr_bQUUKc_ztA>
X-ME-Proxy-Cause: dmFkZTEMd7ry5D0gKZBVGGfzgkgEcS05UYEDvBt2Trwwg/486EHp8FYWfBDx06MNzjdokM
    Fv/2o/UDjPrEebQGkJ6mZCGvPiOeOtmcV9OqElcX+qwKsWMoFCETa/kYM8uv0xDsUkJbeL
    5ilooRVg/sEh5NvhWXuYkne71o996oGdwFSaWGQopumYGnOmiioqDGxUQmKqAD2lTds27F
    H//OFPYCrBNMhxK9n9bPiuLSHevlMce2sLj+mBvB0q7OENhb6f5H5h6OHtisBAtJW+jY/a
    nLvBnvagPLeVaHH+90ahiNc0hGA+aJkm9X9Q8mozwraapx+ahsBzxKOAcKgon1ro/bCUNj
    687RPOSDOAgOiH/5hQCNa5JH+Xobc0QATesr0KC6NgOP9VH7sgGS+n9QjopDrMDv0izLeD
    nfa2tyqsDKCQiTpUqmaBf3UUV5cb5QwNtJmrAPVOVQct3zw4Y8U4E7FIf+QZPs68YbhzlM
    BFgM3wdO5rhBbOgfgpcp1SZHTGB2aXIB1to7jkujxrZXe4vf8kQBCaQHpxzLbO1pD1cdn3
    YbBXoSn4aktJYceUVna6dzy4O1UuJ0nq316TFv1vM/n+uWTVx8rQM18slkYntw5I88yiZX
    c7H0IBa/aTK7Ub3QZsnThbe01FpzMDDuLCLapNkoAEa5OyeOFYzCNoj3S2Mw
X-ME-Proxy: <xmx:luY3a18Woa5O8A8Qw3mXpefYNg0tYpUFD0n8fxRQ32SQNXJ4jl8bqQ>
    <xmx:luY3a51x_1gkgrnjVS9u-Q5-xhu8_OYDj_s8aQVlAt2WBuL-u2Eltg>
    <xmx:luY3a6eCx86ktwHw4KFbQJG25AmGauMwXBbsyMgx6nZw-2SoU1Bm9A>
    <xmx:luY3awBLDzuw61ZBhFutSUjx6Xgt23wa9eNhdp3RTKN098wKSrBJVA>
    <xmx:luY3ayx3yJmP6LXsg5yl2nXnWOXrdJk9obkuQT4GRH7q2SEzfVd54l9i>
Feedback-ID: i001e48d0:Fastmail
From: Val Packett <val@invisiblethingslab.com>
To: 
Cc: Val Packett <val@invisiblethingslab.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>,
	Jiqian Chen <Jiqian.Chen@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	Jason Andryuk <jason.andryuk@amd.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 5/5] xen/pciback: Support devices without a legacy IRQ
Date: Fri,  1 Jan 2027 14:45:52 -0300
Message-ID: <20270101174635.42972-6-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101174635.42972-1-val@invisiblethingslab.com>
References: <20270101174635.42972-1-val@invisiblethingslab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1798825623-393290FD-F71E9D70/0/0
X-purgate-type: clean
X-purgate-size: 1581
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pciback under a PVH dom0 would unconditionally try to query GSI info for
all devices, but some (e.g. Intel Thunderbolt XHCI) do not have a legacy
IRQ pin. Skip GSI setup in that case.

Return -ENOENT to userspace when a device does not have a GSI assigned
to let it attach the device in that case.

Fixes: b166b8ab4189 ("xen/pvh: Setup gsi for passthrough device")
Cc: stable@vger.kernel.org
Signed-off-by: Val Packett <val@invisiblethingslab.com>
---

Previously:
https://lore.kernel.org/all/20250226200134.29759-1-jason.andryuk@amd.com/

However, instead of returning -ENOENT from xen_acpi_get_gsi_info it's much
simpler to just skip the call entirely if there's no pin.

---
 drivers/xen/xen-pciback/pci_stub.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/xen/xen-pciback/pci_stub.c b/drivers/xen/xen-pciback/pci_stub.c
index 9eba7a982300..c7eeb607d71e 100644
--- a/drivers/xen/xen-pciback/pci_stub.c
+++ b/drivers/xen/xen-pciback/pci_stub.c
@@ -243,7 +243,7 @@ static int pcistub_get_gsi_from_sbdf(unsigned int sbdf)
 	gsi = psdev->gsi;
 	pcistub_device_put(psdev);
 
-	return gsi;
+	return gsi == -1 ? -ENOENT : gsi;
 }
 #endif
 
@@ -456,7 +456,7 @@ static int pcistub_init_device(struct pcistub_device *psdev)
 	}
 
 #ifdef CONFIG_XEN_ACPI
-	if (xen_initial_domain() && xen_pvh_domain()) {
+	if (xen_initial_domain() && xen_pvh_domain() && dev->pin) {
 		err = xen_acpi_get_gsi_info(dev, &gsi, &trigger, &polarity);
 		if (err) {
 			dev_err(&dev->dev, "Fail to get gsi info!\n");
-- 
2.56.1


