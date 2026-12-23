Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0434C606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pv2Z2spp
Received: from list by lists.xenproject.org with outflank-mailman.1546473.1721417 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgKkd-0001Rd-71; Wed, 23 Dec 2026 11:43:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546473.1721417; Wed, 23 Dec 2026 11:43:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgKkd-0001RW-3M; Wed, 23 Dec 2026 11:43:23 +0000
Received: by outflank-mailman (input) for mailman id 1546473;
 Wed, 23 Dec 2026 11:43:21 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xgKkb-0001RM-Gj
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 11:43:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgKka-00G7Iw-4W
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 12:43:20 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2bb3d0-e002-0a2a0a5209dd-0a2a45088a0e-4
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 12:43:19 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2bb3d7-f659-0a2a45080019-d155802bacba-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 12:43:19 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so13136255e9.0
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:43:19 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46c0163sm265932545e9.3.2026.12.23.03.43.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:43:19 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798026199; x=1798630999; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvyqfPaUObdHlpivtXIesOw1SR/cZ3+Qfq7bBw/ZOOE=;
        b=Pv2Z2spp2I7I+JqP6KmrYKaHWfjBV2+q1BYeAytCl9U8+iywPTNx5e74+uxl7foZ6X
         dJ2KX3S7mh10cfXVEkiUJqMGrxrjyCvpenZZIzar1FGA0qLmBpTjVI5s5qAzgUP/pEan
         yUeXEmrE21FeCRCmzW6JMFFnzqpkkE5JuXErjn03yoR68szz9H7zL1j/VG6D98Tocs0w
         31jipF8eJf7zGqHxpXDoUUYNETXad3W6TNQ3oHbnweb0yNwaCReiyYKsSqXt8MQ3q/Uq
         WnZ3KQqfTnBHoTsv8us4E/PdJb4erdD14eNgPFGdp4SPI+idzyFZJZTPs7EdKXJOUJ/o
         XQTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026199; x=1798630999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvyqfPaUObdHlpivtXIesOw1SR/cZ3+Qfq7bBw/ZOOE=;
        b=Z5b5M3qJzagLjaMj8w58QWXPp72zAjDFqPVwB5RPRDzN1nsfZxVa5ZcaOPNJuNQbQ7
         Ixv8+OYFrF5eEQ/I2oqOsJ1FwnT3QZ/iA07juzKaLiMAfuu3kt8d3VsnJZ912oyD/zT5
         j/dHWR17/u+EZ+7Wmb/2yhSr1qPjMgXz8vNH1twiWFNigv1NpUiTLDDQQeQm/G4fdD42
         8w5cBYxK4AGHgrHZa34xKUXZtNXEYtAigJgnOnHWeYbdsSqVJ7liQaY2yubD1zMDu3ZF
         no5OzMmnWjEjEZx8slEZ9kPB9NTxW+P5uJLO1SJfROIGmo05ZTwLKIb2NIUSxFEc9eWc
         ExeQ==
X-Gm-Message-State: AB4q+uGoSQ2rMoszvpQy3+m5vZw6IazCn4/djsYnAAa4ggrS+ZLw/srh
	Yp8Tw7T8MdLo7HZLDIND2TCmKjDlVIwcA9KWV0xMgjQw/nIMfeRA3FfhMepjYg==
X-Gm-Gg: AZFdTZcDr2ipT3C8BHDYYST6pScSRdZ9zPLnkoXqRVo2SdFVL2X5ip894wAFRnXxJ4z
	QSzKQ2gm/5r0Oo6SWPqq6upBetTQ4SFHtR9II/7cCIlURmeCWhNVZUEOvelNqf5uJ52glHsTXZ4
	bagad2R3dkV2wILQBIa3MDHklOFnoSAOgggRhTWFxDDiHv6RgjuuEcu6VVQBxHcDmEv8NPFlXQZ
	deJ5hqPylBRhKj+FQVCzuI5esYB4mDHl/UVEjDS/C5i6HTTLbJXphSdJMR+VfG619CCoT/0k4xz
	21XSoHYoBgCzl2Hp3DD5J3NFHbFtoX+IpcqtRNkzitqz6IxhrRNN85LyNiqtG+Vls890wkotnJg
	L6PymeJrK3WGWEnXYaXrOuePRiPLS87mxyDjS+Q1qwoYaMqxiTM59cwqvyEzcU8O/ezRgc+yFky
	2mEnXlvM8XqLdkfqpCS+c4D6ct/cb7dAJF+Nrdf67o1JVusjxOT2b1gGs3ZFx7uNPxxuCFGDE6R
	dCuT0izX8p8eeH+X97b+/RMdrELaiM6SbvAATk5seahzouqvwOkQfLg5V/wO4d9V3LlKy7HOuKT
	vdEIgmlV2dwqD3j1wRAvYObQ9HDvq4FNqbRVICGBLusXhL5QXEsVT0DfkYnMz4+lb8ICflmYFWT
	wt0GMnfXsio+8Xrg=
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr97493945e9.13.1798026199278;
        Wed, 23 Dec 2026 03:43:19 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] xen/riscv: default riscv,num-guest-ids to riscv,num-ids
Date: Wed, 23 Dec 2026 12:43:15 +0100
Message-ID: <20261223114315.65308-1-oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798026199-DFCD387B-F76FDB47/0/0
X-purgate-type: clean
X-purgate-size: 2101
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the host's IMSIC node has no riscv,num-guest-ids property, a guest
is told that its interrupt file implements GUEST_IMSIC_MAX_MSIS
identities. According to the DT binding, the guest interrupt files then
implement as many identities as riscv,num-ids says, which may be fewer.
An identity the file doesn't implement is ignored when an MSI is written
to it, so the guest would never receive the interrupts it uses such an
identity for.

So take the number from riscv,num-ids in that case, which is why
riscv,num-guest-ids is now read only once riscv,num-ids has been
validated. The guest is still told about at most GUEST_IMSIC_MAX_MSIS
identities.

Fixes: 3559e1258532 ("xen/riscv: generate IMSIC DT node for guest domains")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
 xen/arch/riscv/imsic.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 6cac9128586c..2289d2ec1a20 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -332,11 +332,6 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
         return -ENOENT;
     }
 
-    if ( dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
-        guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
-    else
-        guest_num_msis = GUEST_IMSIC_MAX_MSIS;
-
     if ( (imsic_cfg.nr_ids < IMSIC_MIN_ID) ||
          (imsic_cfg.nr_ids > IMSIC_MAX_ID) )
     {
@@ -345,6 +340,16 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
         return -ENOENT;
     }
 
+    /*
+     * A guest interrupt file implements as many identities as
+     * riscv,num-guest-ids says, or as many as the S-file does if it is
+     * absent.
+     */
+    if ( !dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
+        tmp = imsic_cfg.nr_ids;
+
+    guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
+
     /* Compute base address */
     *nr_mmios = 0;
     rc = dt_device_get_address(node, *nr_mmios, &base_addr, NULL);
-- 
2.56.1


