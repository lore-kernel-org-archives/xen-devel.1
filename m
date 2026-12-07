Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6757606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmogGoKn
Received: from list by lists.xenproject.org with outflank-mailman.1517117.1705879 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaVqr-0001Rh-2x; Mon, 07 Dec 2026 10:21:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517117.1705879; Mon, 07 Dec 2026 10:21:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaVqq-0001Ra-Vq; Mon, 07 Dec 2026 10:21:44 +0000
Received: by outflank-mailman (input) for mailman id 1517117;
 Mon, 07 Dec 2026 10:21:44 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <freddy77@gmail.com>) id 1xaVqq-0001RO-A2
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:21:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaVqp-008b0E-8S
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:21:43 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <freddy77@gmail.com>)
 id 6b1688b3-2eae-0a2a0a5409dd-0a2a4501ea80-22
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:21:43 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <freddy77@gmail.com>)
 id 6b1688b6-5bcc-0a2a45010019-d155dd32f17e-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:21:43 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so2613928f8f.3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 02:21:42 -0800 (PST)
Received: from localhost.localdomain (89.246.200.146.dyn.plus.net.
 [146.200.246.89]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41d76sm21962443f8f.23.2026.12.07.02.21.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 02:21:41 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638902; x=1797243702; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M28vMK6oVZmLVJIIZVMx3O8W++xcIrcK7WUgLHbN9mU=;
        b=cmogGoKn2Z2g4DbB91xc+Y9TgxN4HYiba4rJDqrUmYeSCQ4n9WYauc8CJqHQm3gfwA
         dz5d+SO1CJKNEuX/xJsrCPjBL99Bs4s7vo3WInB0wo0cxC+pMCAJKG+EjUJgT5Aw4Vpa
         VKvVZZbiHuOP1dwE5WamgYbpdYFnXzfAtUV1B7WGSfII3nQbil0yBj4hSu/6we4U8V05
         NHPdYyVJMLMcPD9Mz9wYeBU/Gdw5jU7bWondTOd23ZPwJz2CIiRzBbYsGaHgprpjOCTg
         qMEHI0I+YlPNGJibx8si0E4ZQ/zOLsAYSMkwbPhYWBNGHOsL6hToVXwsnIM2fb+CXsYw
         a41A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638902; x=1797243702;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M28vMK6oVZmLVJIIZVMx3O8W++xcIrcK7WUgLHbN9mU=;
        b=L/M3KkVB6qY5MeTKbbv/VDasDGhy8B5H8zAc0Z8GU/cK3yuyWbSrDT3ZnNLIOiAGFX
         lZ21hubp5poUs+TghIihuRtP+nbKVyzHS2vgMZscqNjqLOHP09ljo0PoLFIsbT3a7y8p
         CzvLjNn1SzgqE+ZdX2KixtJ7qhD3/s44caYl163nO89gB742vHuXDiQH35Bzk8E+Ujc8
         j5hfjQo4Jpn8Vg2SGpPCOuIkeicmsNMB2mAQmIN4xe2RiR7AyuhJW9S7npQ/felR0ip0
         fIiHiCY3LuEn/APNpJbgfJGuR3yKJRP8Dk5DA4T83+af0bp8g1grFTH/Im7MweZgSYC2
         cCtQ==
X-Gm-Message-State: AB4q+uG7fHH5/vzfLMLCZ6H/ZBn6ig9J6j8owg/6Dyro+r3Lqdxg1xf/
	u4Dpe078Ne+YMGwrW+sxLj5hSiioaqVCP49QIhVa5hXI7hcid34XLTw+pm0LIcqm
X-Gm-Gg: AZFdTZfnWZMzaCh9PvdnkjoJdJkf404Ug8VS46aEFm1KUIMAdHQkxba8WWsy0QUbA1X
	zxJligYgRihgQVzIuaD3dn5kq0zvs9xsf+Iy+2ho1uRgSqvwuPdhrVdZOW1/ZsG5C85kfnYtjDM
	YEq2jY+a1uZ6laAN1Qi9z8R0M2n/aRxun2CUFA72a2qElHLw5HUoahwA5z9WScJcasL51YfxJxU
	+htRN5n/BklxJJ2MnOHUHth+4QHeOhNvTzXtLHIl6GXsrrGJ5Ge0gQ9CvIpkCub9/YRzvVAxOUw
	TqBGgFgbk+wbLCVbN5tXjEP3rEnI1bry/hoeND6CgUcIX2xrl05R4/TOidquJrI2DrtcPo87yXt
	yMvqGaPK/tkkaeRdEp+CpbyRRK401IH6diFqG5zIFGKeZI8ok9K2nTAkMd9MdQSZiOyRxTjmeAT
	lkM5IWlEyNPHdVOqWn63NBhaCNKQzq2crk2lKoXQp0wuhHFifCFudmGYaLgS8whNEPrEbxj60zr
	YBaVMNo3kvf4fWjMgYRsUkwzLBpj2mMBQefQIPxpVYoJRoMSkl2pqAkjvqE9bLOY8HML82ZtwRX
	B9OBySCfuUGy7FnAvPE0TTjjQwZ4YQbo/XsKGwDgZrgU9/OTSiZRNGDnJrealKyMDSP9A8ukoPB
	hcdoM1GIqC3+Y5H4PfDIrqcHdA//b4vpOZzQSn5GRzFpf
X-Received: by 2002:a05:6000:2483:b0:4a8:eed3:760 with SMTP id ffacd0b85a97d-4d1ea97db89mr19962531f8f.31.1796638902279;
        Mon, 07 Dec 2026 02:21:42 -0800 (PST)
Sender: Frediano Ziglio <frediano.ziglio@gmail.com>
From: Frediano Ziglio <freddy77@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Frediano Ziglio <freddy77@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Stewart Hildebrand <stewart.hildebrand@amd.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>
Subject: [PATCH v11 0/2] xen: Strip xen.efi by default
Date: Mon,  7 Dec 2026 10:21:28 +0000
Message-ID: <20261207102135.30148-1-freddy77@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1796638903-4E35A5FD-63BCE703/0/0
X-purgate-type: clean
X-purgate-size: 686
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The main purpose of this series is to strip xen.efi file.

First patch disable the build of the file on systems having broken toolstack.
Second patch strip the wanted file.

Changes since v10:
- rebased on master (conflicts found).

Frediano Ziglio (2):
  Do not attempt to workaround older binutils
  xen: Strip xen.efi by default

 .gitignore            |  1 +
 CHANGELOG.md          |  3 +++
 docs/misc/efi.pandoc  |  8 +-------
 xen/Kconfig.debug     |  9 ++-------
 xen/Makefile          | 25 +++----------------------
 xen/arch/x86/Makefile |  8 +++++++-
 xen/arch/x86/arch.mk  |  7 -------
 7 files changed, 17 insertions(+), 44 deletions(-)

-- 
2.43.0


