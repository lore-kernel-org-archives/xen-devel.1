Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D082F606A323
	for <xen-devel@archiver.kernel.org>; Sun, 29 Nov 2026 08:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zk+eDdyG
Received: from list by lists.xenproject.org with outflank-mailman.1506974.1700251 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXaiA-0000gz-Gl; Sun, 29 Nov 2026 08:56:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1506974.1700251; Sun, 29 Nov 2026 08:56:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXaiA-0000gs-Dc; Sun, 29 Nov 2026 08:56:42 +0000
Received: by outflank-mailman (input) for mailman id 1506974;
 Sun, 29 Nov 2026 08:39:22 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <aleszlucero@gmail.com>) id 1xXaRO-00060Z-Eq
 for xen-devel@lists.xenproject.org; Sun, 29 Nov 2026 08:39:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXaRN-00G3Qk-DO
 for xen-devel@lists.xenproject.org; Sun, 29 Nov 2026 09:39:21 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <aleszlucero@gmail.com>)
 id 6b0be4b4-8faa-0a2a0a5109dd-0a2a4506c2b6-4
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 09:39:21 +0100
Received: from [209.85.214.178] (helo=mail-pl1-f178.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <aleszlucero@gmail.com>)
 id 6b0be4b7-195a-0a2a45060019-d155d6b2d162-3
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 09:39:21 +0100
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f03920c4a0so57622545ad.3
 for <xen-devel@lists.xenproject.org>; Sun, 29 Nov 2026 00:39:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f04913a77csm139361625ad.34.2026.11.29.00.39.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 00:39:18 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795941559; x=1796546359; darn=lists.xenproject.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6s8vkzlAT94NWW+dQrHqgv3b83RJMAy/cebOlzzpkSE=;
        b=Zk+eDdyGHMzuhoWrxrEyK6H0xb1wvfnoshs2dgH+rdDzZbgglrIDBeaeGnTBrVyE8K
         zQc0BfoG4hzgYwPszVvH8NKd/lhZRWZB2q61oQ+k2rMyJKtYlwsyTbGcnN3hCOzDDM53
         EyaMvJOirCP92kjEbUUZhxAuEpHemHHcYFPhxzPJGaMDLQdt4+SYN6fQ405oNSxpxMSu
         /8+SUlu98krU9negIU9rqY2xvSqgjiN3RgT2m9oBv2KiGk3cQj9SgnQcrrNHOWm1CZ5Z
         yw3EXeP/afwWcAfAnXe4Xrj+tpg1oHJ9NpO24W45HVoT9Ev6q9jFmMOcwKbkPkbt6Ds/
         gDpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795941559; x=1796546359;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6s8vkzlAT94NWW+dQrHqgv3b83RJMAy/cebOlzzpkSE=;
        b=IVGMoxa0rfy8EG3WyNbzE73XUeW438Ed0qqji3HzGC5WtnoRRradNIqqw2+OHwLJg1
         2e3uR0HIZ5kiu4Dy00Y+KC/vpCWmRmBKDhN7+Gop7Iwby6MWctTU+DNkv2aYGUL81PpW
         GvlFyqQGqx+NjKbSbIOz5FT/tcpv4W1/39hO8EPpMK3f41Gy8ndij2Zd26u3NdlnbUIp
         nrNAUkpCNawV6XpEvTOa75inOMuN/U/cviuDQd0gbb+408T/Vkgf2mvM2oLC1DbK7OAy
         JtBVA906h/VeAkvRedvhpZi5BUFEUMTgmqeDuidVP0hWWB8LaW0W/voKaWmngnuZPx/O
         yfcQ==
X-Forwarded-Encrypted: i=1; AL+hErGy55f/U+NCmeYn+Zxy7ioGX4OcibqcIdw3b+U40KaOBwTPCuCobj0VhZwHoZXSaqlw8QPIJJI8zNA=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9HnlU+aMN1fu8f8XJtaFcc2eu6SkwsTVPlJ62N2j1V3tItyhet
	d0d6vuqJGeZbHcKOC5BGG0WN3YGgpbnwytdVlThT2vZi1w7a3JJ/FY+9
X-Gm-Gg: AZFdTZc5aR0HkE1oN9reK7/cvfirx0oIbnMrSdtd5tA8nCpV4jfDBn4K+ZqbEdV8Umf
	Q9clD2aeb8yf72o757cLYqo2RbJYE4zg+Og1JZ+UHS9Nldyy0AQNrR6+lVh7ghVxX85SLBWH3W/
	td0YeCrAOZ1vvDpazRXVw5SAQJJZRd0jXHNIjkThInYCpJB38v9WZZW2vWaM0RvWj6KNJ2gOenB
	1VXxtSR0SjdjHXEIIaWyvdKNkfpNnQRv8XLLJvzrUYgvKA86C9GFsERg0wkQH7uwcJ9d1aUBQ4T
	qKbCNRAka+VyMN4/w01wEwtrOQb2KP2t4EM6uPfbXyCruvUsaAxCjIi0UXfDftn8/R5mVSg7ltB
	AhW4dmHoy6VxyLZmsqYBXfnxGCLlKluJBKaShOgDffvaxw0998nV5dpvTXPeasnXZLf1XstHQ//
	SGEcaK4t4rpIIRYs5sSZJgyWU913hC3DIYu1d5ek3VhyT7YmT0azSK8I2a7pE2e1IGxSBMOOMTq
	4LnHXWznhSqE9CBJWVFx57ZMSMBK5br9nDB3aPBxFMCU9UKNIbWZ+GKhNvdgHG3BwMB+pgQfAdj
	yXrx8S/m8IYSvHubHFT+S2HtjaprxH9yC3g0KEePZbAmIa3STz17K8/mwb3ngTkKaFL/N381iQZ
	g6uB5mApj63LTQwtT0KkGkm2ruoPo6o4=
X-Received: by 2002:a17:903:2283:b0:2e2:f2f9:b1ef with SMTP id d9443c01a7336-2f03f1b9a56mr328339705ad.39.1795941559207;
        Sun, 29 Nov 2026 00:39:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Sun, 29 Nov 2026 08:39:16 +0000
Subject: [PATCH] hw/i386/xen/xen_platform: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-xen-platform-resettable-v1-1-6648ec2f0660@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMBCE4Vcpe3bBRBTqq4iHNJ3oSk3LbiqF0
 ndvVJjLd5h/JYMKjK7NSoqPmIy5wh0ais+QH2Dpq8kf/cU53/KCzNMQShr1zQpDKaEbwC1cqjt
 Ff05U35MiyfIr3+5/29y9EMs3R9u2A6qcSQR7AAAA
X-Change-ID: 20261129-xen-platform-resettable-9e1fe1f3c25f
To: qemu-devel@nongnu.org
Cc: Stefano Stabellini <sstabellini@kernel.org>, 
 Anthony PERARD <anthony@xenproject.org>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 xen-devel@lists.xenproject.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
X-purgate-ID: tlsNG-16d1c6/1795941561-F647377B-B70C670B/0/0
X-purgate-type: clean
X-purgate-size: 1823
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the three-phase ResettableClass interface by setting phases.hold directly, as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/xen/xen_platform.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/xen/xen_platform.c b/hw/i386/xen/xen_platform.c
index ec0084d..dd0ddc9 100644
--- a/hw/i386/xen/xen_platform.c
+++ b/hw/i386/xen/xen_platform.c
@@ -574,9 +574,9 @@ static void xen_platform_realize(PCIDevice *dev, Error **errp)
     platform_fixed_ioport_init(d);
 }
 
-static void platform_reset(DeviceState *dev)
+static void platform_reset_hold(Object *obj, ResetType type)
 {
-    PCIXenPlatformState *s = XEN_PLATFORM(dev);
+    PCIXenPlatformState *s = XEN_PLATFORM(obj);
 
     platform_fixed_ioport_reset(s);
 }
@@ -585,6 +585,7 @@ static void xen_platform_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = xen_platform_realize;
     k->vendor_id = PCI_VENDOR_ID_XEN;
@@ -595,7 +596,7 @@ static void xen_platform_class_init(ObjectClass *klass, const void *data)
     k->revision = 1;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     dc->desc = "XEN platform pci device";
-    device_class_set_legacy_reset(dc, platform_reset);
+    rc->phases.hold = platform_reset_hold;
     dc->vmsd = &vmstate_xen_platform;
 }
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261129-xen-platform-resettable-9e1fe1f3c25f

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


