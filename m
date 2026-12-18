Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0B7606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 06:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGQTcrQe
Received: from list by lists.xenproject.org with outflank-mailman.1538922.1717761 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeR2s-0007i5-Cc; Fri, 18 Dec 2026 06:02:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538922.1717761; Fri, 18 Dec 2026 06:02:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeR2s-0007hx-8t; Fri, 18 Dec 2026 06:02:22 +0000
Received: by outflank-mailman (input) for mailman id 1538922;
 Fri, 18 Dec 2026 01:59:38 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <danielgabrielteodoro17@gmail.com>)
 id 1xeNFy-0002FP-9d
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 01:59:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeNFx-008AM1-5E
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 02:59:37 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <danielgabrielteodoro17@gmail.com>)
 id 6b249359-8faa-0a2a0a5109dd-0a2a450cce3a-20
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 02:59:37 +0100
Received: from [74.125.82.46] (helo=mail-dl1-f46.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <danielgabrielteodoro17@gmail.com>)
 id 6b249387-f479-0a2a450c0019-4a7d522edc44-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 02:59:36 +0100
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1b589050416so1981164c88.0
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:59:36 -0800 (PST)
Received: from ninhodevil-omarchy ([2804:d45:b02c:7700:d987:2f67:3580:4cec])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a6622fc84sm12075926eec.23.2026.12.17.17.59.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 17:59:34 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797559175; x=1798163975; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHTdKOfJ44N12/7x3uWXcfz4W4YvTFQpqeS85nJIblU=;
        b=LGQTcrQeay0bQozabtAjJyp6PO/MVnu6X9zsecTnh8/TghWuZfeWZTcjrpxIz4+S81
         uiTCOB07jaULqxY7CS5n+Sb1pBQJgdkyOxGBeNqK0+8Jnlb4odlCub9Hk1X2BrImmXnR
         JJ8S1IfexJvpvQylR59M/R0NF2Zj1e0R+b1CapAB3ZSWjL6Ycddius2JYQcsFP6lTsbG
         1bRPRv31JrpnvNynWn/QozZTFFwSyOzXccw8yr0AqAwTwIAwBv/6qhFcgqcixqtQiHdV
         bg5p3vJ+kTIDL4Lc41/UIXCov3QqhVEvpN0lIzjEmMbYBM3sC+8n/VP+Gmg7wKJew7PU
         Twig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559175; x=1798163975;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHTdKOfJ44N12/7x3uWXcfz4W4YvTFQpqeS85nJIblU=;
        b=jPrUvdWAfChsEJi7MHltbr0saN2PeRtuxJdXRGErjhknjSA46krnZG0KdMPhgLCvCn
         lrwS3rfrouVidV/kFYLAgwVApur8wpIY1NNEKMwNwqFHAU48AcjyGY0DV8XSvwTKUFBT
         SFcyhQtD5ppWuvKZ3aj8zfZccgodBWfdN2MqSfEuPhKEIzRiFBIkqGiscFrLKiqWSegn
         7P51kBmQTndOkbTAG820BiVluZ/TPvDZDoIXa9QExb7QBK79+sYaHoVXACbxTdtA1V3x
         G/lo74ZWoaoDhWP2CNjjX8GEhkbMsWJJOC2Lguqb+++vIYqykpkGUM+KyVe3s/3Lp4lb
         rMBw==
X-Forwarded-Encrypted: i=1; AL+hErEaoKr5s/pnyZPhWswgNFBYGFbXIm7ExzMXCoPnq4a0bqh56S7etiwOqnsV3PYdqiMih0LQmTYo9AY=@lists.xenproject.org
X-Gm-Message-State: AB4q+uE770LV3JquGfKP/PKE3qVloBBk1NyGXxMcipP4KcEtq2gmdATW
	oCHZkAo/Es0QV7/xvoI5wrmNeeG4M61ZOgpFLREAlmqsLU87FO3RKmI=
X-Gm-Gg: AZFdTZdHQkh148C9j6MJuqAOnfEGdiD1tvuc3qRr3iBldE6yk8M8E/xS8NUI3RxRdVw
	9OpsoV17BfsKYS2pB9/8RsiYKsQllJZqlmgjPokCKePuJ/iNIHwXv6rvA1Ge9mVmoNkRpS7s0tq
	YGMHFEXTk2Fbqs6wBzeSDz/l+c/adszYIvG2Kku1ZugL6DDir6lD05KOvC91D5NHW6iEdm7ZwEK
	SRZzmnKN/wbaS3gc+FHD5XjhWa2H/kr+oSpD0XCWGfNfXJCyT+k557lJs69NSFR/gjqj6ZauEih
	aLOF8NTg43dN7Be29k3Tdh6YfN6eX78pobkkci2r17Af0VL6nyWiSUyHMnNlGX98a/hvCEevyVA
	5iRz6TeBQQ5lRj2k1Suzt92hAf6Uvc4OROd3713+GLVCUfcUYJxvkGqyBnVth9oRUJot4B8Q8Df
	EknTBzs1JPR3yFm9C2w8LgNifAe/+GWTH6y6FYaio4S3pJfYi/bPtkBwUl66H08ZNIdAsXK0E5M
	3IgusvPh1p6qZ19dwQJhjv7Wnt3+UFhKlMTcaVfu/Pe7SNllPPL2txv5fMsqts2CMFBG8CX4sVH
	ig0B1+kd26zg+/cI7FOD3djsFU3AKeAuGwJvu5VJgdUyhTdh6XZEwSAor8bY2ttcr/U9wwQjWRG
	qvj1oHetL2B21oY1OH3bCfrY=
X-Received: by 2002:a05:7300:f60b:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38a725a0f93mr4634142eec.6.1797559174687;
        Thu, 17 Dec 2026 17:59:34 -0800 (PST)
From: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>,
	xen-devel@lists.xenproject.org,
	linux-arm-kernel@lists.infradead.org,
	Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
Subject: [PATCH] xen/arm: update reference to Xen DT binding
Date: Thu, 17 Dec 2026 22:59:03 -0300
Message-ID: <20261218015903.54667-1-danielgabrielteodoro17@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1797559177-020C1A5B-684A599E/0/0
X-purgate-type: clean
X-purgate-size: 930
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
converted Documentation/devicetree/bindings/arm/xen.txt to xen.yaml,
but missed updating the reference in a comment in
arch/arm/xen/enlighten.c.

Point the comment at the new file.

Signed-off-by: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
---
 arch/arm/xen/enlighten.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/xen/enlighten.c b/arch/arm/xen/enlighten.c
index 25a0ce3b45..0b7b7e3417 100644
--- a/arch/arm/xen/enlighten.c
+++ b/arch/arm/xen/enlighten.c
@@ -251,7 +251,7 @@ static int __init fdt_find_hyper_node(unsigned long node, const char *uname,
 }
 
 /*
- * see Documentation/devicetree/bindings/arm/xen.txt for the
+ * see Documentation/devicetree/bindings/arm/xen.yaml for the
  * documentation of the Xen Device Tree format.
  */
 void __init xen_early_init(void)
-- 
2.56.1


