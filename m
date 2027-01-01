Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689BA606A31F
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f6RhPtIN
Received: from list by lists.xenproject.org with outflank-mailman.1553956.1725267 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjylN-0003x1-PD; Sat, 02 Jan 2027 13:03:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553956.1725267; Sat, 02 Jan 2027 13:03:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjylN-0003wu-Lc; Sat, 02 Jan 2027 13:03:13 +0000
Received: by outflank-mailman (input) for mailman id 1553956;
 Fri, 01 Jan 2027 00:15:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sariorkunemin@gmail.com>) id 1xjQIp-0008JV-PY
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 00:15:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjQIo-00CwiJ-Jy
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 01:15:26 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sariorkunemin@gmail.com>)
 id 6b36efd9-02d0-0a2a0a5309dd-0a2a450ad426-22
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 01:15:26 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sariorkunemin@gmail.com>)
 id 6b36f01e-f2d2-0a2a450a0019-d1558035e139-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 01:15:26 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bf4c2d96e1so2324965e9.3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:15:26 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ea99db3sm56732668f8f.45.2026.12.31.16.15.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:15:25 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798762526; x=1799367326; darn=lists.xenproject.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IDg5+kWVqSfutGFO06g1IvpHDT4qTI6MG4NauS0st+A=;
        b=f6RhPtINoxs7OPc5t/cZn5NTZ7HFHw0ZaVRNeJoKWjYdVDdx/fjmLdC2safKm36o5U
         Szz785Z/3JKyoA8aCnzrD/LLpwye++sNof1sjekEG73RnysDYHR1/SrQQbiduIByAnjU
         yjHXnaWTW5fLqn243siX2mlNEupe9w2ZDqOTOFHI4rVkBmTiq2cVqfbe0N97TlEZExqj
         SmEHP4YZjX+I5Gv/FXyMOVChBvNh/l2SDyA3jRjXo+vgrKMkJ9Fx64kkimP1EGPyODkd
         3MDATVZftSrWb+Btuhtw0KAZs77PNYEk5kTFb1VttkrQye9GReJfsArTVzwTd5umWAqz
         dw7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762526; x=1799367326;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IDg5+kWVqSfutGFO06g1IvpHDT4qTI6MG4NauS0st+A=;
        b=FDro36VVnkIqPE3YS8ThrTTEOT8r0tSulvujHXtlxo30kjtYM5Gw5Szl83wu5E7NF0
         oFegO+O8ssTci86ygtLu0woazD5qt2Key8ZwhuCt1s2g9aKo+JuE85Soev4Y5+Q6tS8d
         mL9VlDrHVq4vxhtxCBbXIC6SKzlufjYk95f1i5Is5i2V2I6KR5rkF42Iw8Jknq8dAITy
         UqzjpiUOd/YjtzZIo5KCDi6eBOrGiKD6xb0b1vs0t4+d7C/k75u/hdpLpRarq5ZW0ZUC
         sBwC+wq76maM6lodGqEL0UnA/4wT59ADJo1YMNiUouuOSuo7R0if7IsZU6CfF52OP60v
         liEw==
X-Forwarded-Encrypted: i=1; AL+hErEx/VpTb3vD0Yj60UOou106LQ1o169LrwS+iUiBOXa5BpYjMcQUCVFa9l9Xk5oJX5EPm8pjPFMa/Wk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGe98JMOYs5tFzPNQCJ8jzjNxlg/ku0vArMvmuFClCAXWd2QYzb
	gmm298IvZYrDU96K8rP/P8y4vlnKhsSM9Z1gZSiddS2MSwKhUzZiF0nO
X-Gm-Gg: AZFdTZcrn1mYZQ5p1DzQkNEOlLl1IyRNzJzkzqKH+a7j8HtmfdScpzE7tLSUdjcsN5Y
	Bkb97bwPfg+TvaP86vIL0XajwklQ/ASIla8A5EYLJxg54qRw/jmnNFCycQBCyj0fKJR86pvjtQG
	1pwHEgnUWje3xxHYzWIcFFZnqippfeokX/rBWBNSIrTb+BCdvHRVcCorO728HE3u2gHD8eETrGF
	6/SVoGkjUQjEkCZ7xw39mPtPgOUMEyNc0QmvF40Hgv6PILn6fSL5HV4hp6dLVxc30MmTvEs+DYx
	WDACO+wcQhPV4eMbcnEqOmbvzhMYu4jx1DeS7DwAJqgSmb8vxDF51qdIUz7M9dPp4TO/HzBJzeq
	5LNpuhz41YvM7g/wkGBja1ogcjejbEwTpOdt19X6Zpw/uJiyqbYZTznJLadIeHgrhLMwtsFa5cn
	ORJ0w2yI8WOeT1owMn89uSOP02VNet7xNMjylIbL51BJ7vEnj5B8MtxTG0V0WxPqZmTGlPSBnar
	TheJsgEjeTS56NJve6q00/UB49W3ikUZY3J+bQrivFGsCt/DonCuDdWEAAPTkoMwObAxgSwoTy2
	Al5rsz4pk1+sBJhScGTsNRHT7HTJsFdOqS14q7FQYPjS8pvrcv2BJx2E8Q==
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr496710525e9.21.1798762525859;
        Thu, 31 Dec 2026 16:15:25 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:15:19 +0300
Subject: [PATCH] xen/gntdev: hold priv->lock when dropping the export
 reference on -ENOMEM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-xen-gntdev-dmabuf-lock-v1-1-79192d4b1a96@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAxA0atI1ga0guBcRVy0TerE0SqtiiDe3
 Tou3+L/EyIH4Qif7ITAu0SZfUKZZ2C/2veMQsmgClWXqirwYI+9X4l3pEmbzeE42x9WVhtnGuU
 0EaR4Cezk+I/b7nXczMB2fW5wXTfZfKZtegAAAA==
X-Change-ID: 20261230-xen-gntdev-dmabuf-lock-3cabfb92fadd
To: Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: Wentao Liang <vulab@iscas.ac.cn>, xen-devel@lists.xenproject.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762524; l=1553;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=6As5XC/QjBtZKkdMVn2rwlgBiF7ndTITVQK2agfcqHI=;
 b=Uv8ZMYh0GpYoKjE+QRG++fsDjmn3qT08mpVuCr/BKSQT3JQPA2N48dK5PAXNRZX67vK8D5wcL
 tOM36zAGmEPAbGvXNya3ir6OXBdz/KZYrTNpudtGhSQo7tSoQ7PGAue
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-purgate-ID: tlsNG-4011c0/1798762526-530D9CFC-38B6782B/0/0
X-purgate-type: clean
X-purgate-size: 1555
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dmabuf_exp_release() removes the buffer from priv->exp_list and walks
priv->exp_wait_list, so it must run with priv->lock held. The error path
added to dmabuf_exp_wait_obj_new() drops the reference without the lock.
If the dma-buf was closed after the lookup, this is the last reference,
and the release then races with other users of both lists.

Take priv->lock around that kref_put(), as the other two callers do.

Fixes: 6f165abe2b40 ("xen/gntdev: Fix gntdev_dmabuf ref leak in dmabuf_exp_wait_released()")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Needs a failed small allocation during a concurrent last close, so the
practical impact is low. No reproducer was run. Build-tested with
LLVM=1 W=1 and XEN_GNTDEV_DMABUF=y.
---
 drivers/xen/gntdev-dmabuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/xen/gntdev-dmabuf.c b/drivers/xen/gntdev-dmabuf.c
index df1883aca8..f3584a3830 100644
--- a/drivers/xen/gntdev-dmabuf.c
+++ b/drivers/xen/gntdev-dmabuf.c
@@ -97,7 +97,9 @@ dmabuf_exp_wait_obj_new(struct gntdev_dmabuf_priv *priv,
 
 	obj = kzalloc_obj(*obj);
 	if (!obj) {
+		mutex_lock(&priv->lock);
 		kref_put(&gntdev_dmabuf->u.exp.refcount, dmabuf_exp_release);
+		mutex_unlock(&priv->lock);
 		return ERR_PTR(-ENOMEM);
 	}
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261230-xen-gntdev-dmabuf-lock-3cabfb92fadd

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>


