Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45432606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 17:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfE75vly
Received: from list by lists.xenproject.org with outflank-mailman.1527018.1711926 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcRDF-0006v8-0E; Sat, 12 Dec 2026 17:48:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1527018.1711926; Sat, 12 Dec 2026 17:48:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcRDE-0006v1-Tl; Sat, 12 Dec 2026 17:48:48 +0000
Received: by outflank-mailman (input) for mailman id 1527018;
 Sat, 12 Dec 2026 17:48:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oss.patchbox@gmail.com>) id 1xcRDD-0006uh-VZ
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:48:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcRDD-008FWr-Ci
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 18:48:47 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b1d88f8-2eae-0a2a0a5409dd-0a2a4502917c-8
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 18:48:47 +0100
Received: from [209.85.167.169] (helo=mail-oi1-f169.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b1d88fe-4900-0a2a45020019-d155a7a9b0d1-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 18:48:47 +0100
Received: by mail-oi1-f169.google.com with SMTP id
 5614622812f47-4d198f1a591so2414894b6e.2
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 09:48:46 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fe70ba26esm1732314b6e.5.2026.12.12.09.48.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 09:48:45 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797097726; x=1797702526; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmC1OmUtEaxnZqk7MsVAuPEi4EKjbobFzfaYjEmlVvg=;
        b=dfE75vly7gVDtzISFhdw/f/I5AS5+An1VFvfdR7HbhV4i3KdVG/5ZGV7iPDOQFeOPa
         YF1ZTgzwUPus9sVJDCRajwAY/D2IEmM4U9EKIBAuu9xuqL7XDLnP7gQWDj2hPcAaf/Ur
         jAPs9udDebuX7kpo0ZtQig1FhQ/n/rI6yVuPylMSHfg7JNa6BnWJbFGeWOFvl0K8Jsgs
         5/59WguqIk2UQIAZnVjiexX41v9Xrb9xbrNyGWq0jwafwy1SRVtl1JCCVcqCHDNEIGjr
         2gDo7zIikDFgJCWsMX7VaZkwdexYu58097H+zSc2Tn9NOEByCjqpXa3kC73JhnhkYUO7
         qVBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097726; x=1797702526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmC1OmUtEaxnZqk7MsVAuPEi4EKjbobFzfaYjEmlVvg=;
        b=swW2/37IuSXbf+d7k/1oEj7xyZ6ArKlvq1m/IlCv8rw8JPHceO8u21L7ynUbfzjfLy
         N5Lt6eNXCeesK12wBQoNNinq3Fvrr+MBoCO7014S8v9Pzmj9O26S8iDTN7dfhqRgJG3E
         Id7cwZnl5SMtnegg07i3DTVapSIRMxr9x81zRLuPPkfoQ5sJGvUbVzLvQiM7VIdaU8wY
         hj7YxHfMCNxIoDNZXvf2FqlkgGX+vPgGb5muq4uZzFgj+kV8lxrsLWR5/fS/wS5gQYuo
         U7ehV6YXkyvCOKkprc11NMuWLX5fQZWMY4NE8/GNxvqot+wKwPzRrHs7XsCUcZzW44r5
         zXVA==
X-Forwarded-Encrypted: i=1; AL+hErHPnIINDXj/Ymu0JuKr8XiyBGqm4gFPVslet7UH0PAtTTA4lXnPG6Vy52j2a9aggrNC5jsLZe90KHw=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8xIFKDBfyH5vpU8HfxXCXYK2nAhmthv/R6Ku9twzneNwDE1nbJ
	3smckBEXZP05a7V5pFA6XZKDhymoMu5HbayfT0/LDS9KNif1AHKtdDQh
X-Gm-Gg: AZFdTZdDq6IcWamCtWl7KB7UoAXhYPzPDkqIr/f4rgbcYBfu2PZ6DtjDuf93RN8K/tR
	HsrEqvXfQPgyJb2/ZcrA2HyXbu3RynitV2N4MXegkzV/mxJA7WD+urUxRSkMwV34mM26y2rZc9T
	SXd0jveks1aKay6K7zoqTyh+irYQKla5VNiQzXMoN4TwTVPknimvdYAlMMUgs96HI2QebpR4UER
	7eyUkOyFMZFQhELNVD4Y6xVWSHRv4s5lgm49cweQ/hVCrNGwMx87tbHB06PLlsEpsNSOPRdK/gx
	BiOp2YDID3OGrcbeYXn48BjtzuNKEuvuME5ZNVzyw9+0COSRJRpYpdsQys+N1H+vVmYRtTxI0q0
	cP8rbjixLm8tkcSDn6ta6zo8JR5egnof59fhKvv9HmGXrdHo6KTRfepW8LMyHfmVWAHlVVdotEw
	QwsIdLve6fvYyLGUFQc63GzoOtn3W9GzXeVDJP1FVMhEvSXFAjRcWZdirdVVvgId3ApvfKjVy1b
	ua/KWiPyg576dZjWJ4s6PiZan/KHTL0jTotB6cn+Ox+7cfxZqbt65RX9gbzUrlnQifPG0jdPwjV
	TnGLP7rKSFZ++rYnp/wGBp7Ct/jOiT2B+fcQJPDMfW0zCcTe7QTJNlG/qqqDGxX8xX3b3DoBiYT
	C/Od8lS7yTK1O7vy3J1uq7OL8VrZ/hd5Jc6ad9ef+Qf8V1aa0N8zDvKa05KUlUAm9nvF1
X-Received: by 2002:a05:6808:16a6:b0:57f:5bae:3ca0 with SMTP id 5614622812f47-57fe99b7532mr2365142b6e.21.1797097725680;
        Sat, 12 Dec 2026 09:48:45 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/pvcalls: end the ring grants when create_active() fails
Date: Sat, 12 Dec 2026 17:48:36 +0000
Message-ID: <20261212174841.1056612-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797097727-F85256C6-1B384A5D/0/0
X-purgate-type: clean
X-purgate-size: 1935
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

create_active() grants the 16 data pages and the interface page to the
backend before it sets up the event channel. If that fails, it frees
only the event channel, and the callers then free the pages with all 17
grants still active: the refs leak, and the backend can still map the
pages after they are reused. End the grants as
pvcalls_front_destroy_active() does.

Fixes: cb1c7d9bbc87 ("xen/pvcalls: implement connect command")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write this patch and the reproduction test, and run
the test.

This applies with or without my earlier patch for this file [1].

Tested on xen/tip for-linus-7.4a 2b66f2cc7532, as an HVM guest under
QEMU's KVM Xen emulation with a local, test-only pvcalls backend. A test
module took all free event channels, so pvcalls_front_connect() failed
in create_active() with -ENOSPC. Two seconds later the backend could map
17 refs it had never been given, and wrote into them. Without this patch
(3/3), page_poison=1 then reported "pagealloc: memory corruption" 10
times. With it (3/3), no new ref could be mapped and nothing was reported.

[1] https://lore.kernel.org/r/20261212155943.905304-2-oss.patchbox@gmail.com

 drivers/xen/pvcalls-front.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/xen/pvcalls-front.c b/drivers/xen/pvcalls-front.c
index 3e7aa807c317..4c2471f6cb00 100644
--- a/drivers/xen/pvcalls-front.c
+++ b/drivers/xen/pvcalls-front.c
@@ -455,6 +455,9 @@ static int create_active(struct sock_mapping *map, evtchn_port_t *evtchn)
 out_error:
 	if (*evtchn > 0)
 		xenbus_free_evtchn(pvcalls_front_dev, *evtchn);
+	for (i = 0; i < (1 << PVCALLS_RING_ORDER); i++)
+		gnttab_end_foreign_access(map->active.ring->ref[i], NULL);
+	gnttab_end_foreign_access(map->active.ref, NULL);
 	return ret;
 }
 

base-commit: 2b66f2cc753243a6adb3e9a5c038b0fc59ba7ec9
-- 
2.56.1


