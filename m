Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB05606A683
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXraAK6m
Received: from list by lists.xenproject.org with outflank-mailman.1517118.1705883 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaVqr-0001Tu-9k; Mon, 07 Dec 2026 10:21:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517118.1705883; Mon, 07 Dec 2026 10:21:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaVqr-0001Tc-4s; Mon, 07 Dec 2026 10:21:45 +0000
Received: by outflank-mailman (input) for mailman id 1517118;
 Mon, 07 Dec 2026 10:21:44 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <freddy77@gmail.com>) id 1xaVqq-0001RP-GQ
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:21:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaVqp-008b0E-TI
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:21:43 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <freddy77@gmail.com>)
 id 6b1688b3-2eae-0a2a0a5409dd-0a2a4501ea80-26
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:21:43 +0100
Received: from [209.85.221.46] (helo=mail-wr1-f46.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <freddy77@gmail.com>)
 id 6b1688b7-5bcc-0a2a45010019-d155dd2ea43c-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:21:43 +0100
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo2176353f8f.0
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 02:21:43 -0800 (PST)
Received: from localhost.localdomain (89.246.200.146.dyn.plus.net.
 [146.200.246.89]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41d76sm21962443f8f.23.2026.12.07.02.21.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 02:21:42 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638903; x=1797243703; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n2OH6xCJ576RcB5T0g85gkKNA4oQLiNXnAWIO6XsdK0=;
        b=DXraAK6mIWmCs5pOw1iy4feSXX+38GAJBYsIFUTIl8I/ZDK+WMq6edLos7lPtsvZRn
         B6EDZrea8RTiCC+d6xT5RqnxoIxo0f6HlDVv+y17ZvrVHJCEcVOjW7Z/H/QuGss+mQ6m
         ReEJBQt2o7OKGpOayH31EoAtb+FAPWtZsEIDLNrAnwlR1deuuNEPvXsYtqb5IR6H0z9m
         jvD7MVPARNG8jqp6fghebcZSFfZ5X56P/HyB+NWoa0/yitdoxGUJSj6MP2lwJp/YmmJD
         +ia5bkSnk8XeSX1X/HFxvAwEgsgdCv7D+kk0QNRL1vOeUHx/6B6ezzvpmqPzNk8BQx5J
         OI8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638903; x=1797243703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2OH6xCJ576RcB5T0g85gkKNA4oQLiNXnAWIO6XsdK0=;
        b=x/zb1A+4sPDH89Z1vfaXxf8b4JUmLcO0ffauNzPp7NXebC+8WjF7y9ogI4Q1sP7twj
         Gdijf82IeWReePtXPFthk/CuybYBUqLNyaZP6rn8DfUFphuGA9Jfknh8DHXu6cVbaCIT
         nWyyGD3TOLkEoZMV7XordHHX4hmFoU5zDtlitim8dOHjVQOHmcMXtAHUkkYCqze2dd30
         ZGV3UWHD2PvuclUyHnsSfWumVSFzp66A8wXh5aHS+aZ8jqmHDBOtSjUdWcHp+d9EsXVV
         Oud/VQ5rlmYBh/iyTfdT8vYS6KEi14pecBqQmn2S0Ylknd49WKI7T8UV30yWRx5Domkb
         t9Jg==
X-Gm-Message-State: AB4q+uE0FRpP7OLUEYgxCAZsuAMkpSThV478Dx0i4InOViWxcqXAnJQs
	Ggn1SV9S7wWTHwpcitO9pDrAShsZZljGYSh1GshlEe0Yh5WfnUmJRie5gMg3Y5P9
X-Gm-Gg: AZFdTZdynO1aKsF462g0k/ljtWW9phnPGFkyd8IdAPuJBLkXCoEosrmtEEC8crje/pW
	2KP3meBqKiIeVRfyIzm+dPlEGJinCF+95oTg19g++9oJJPIWJj9so1cS9ZmDalLWRWkrH6Wt7+g
	tyJoeomsGOE0m5C7Xwo5FeL7Nr6+Lv/3KT7moYlUKqGFBivn8LH4jfJddT0jcE+0W4T4Umons0d
	9ZFp5KUtUERADSw3RlVhaXlzE29GlVNHPqkpORRd87cj0ratsIyU2cTB3QWxUd+oIailJH62mKI
	BUBOJbiyKKWFMXDLSJNLhQV1enUMfiBpxusWDyC3NfccfL2x4oQLQbR/FbBD7RpEYH+YHj2/h/Q
	uPYoIwYWA3HNjbOdMSbuEKPCFSl9kmL+AW00/3zqjSfDB6tEvtv19+oRTsX9NgI3lGdPjFVIzIN
	y7a+5+zxTNGqCvHE8AkAWl7Hof5Jk0hIt0JCyLdZNK9pVIEnNQYRTCe3E6gXZGUj0CF1tYxaIhD
	QxnsoxvGOQmoGUzuyKFBSX+Uyx6Paev3QQeeMLAc81CXHPJHf4KEo461LAww/NTDotowooVlOYe
	9JTcAL0yv5E2H6M8oX9Mg+B+/3g+/tzsHRk1v4+yagWe6WQKeqQ6LSbx2+IChwPTZOunUj8Iq3o
	ZvzwMb2in3xelTkroCKXGzVw=
X-Received: by 2002:adf:e00e:0:20b0:4a7:5eea:fd1a with SMTP id ffacd0b85a97d-4d1e2bfc5c0mr14787996f8f.1.1796638903059;
        Mon, 07 Dec 2026 02:21:43 -0800 (PST)
Sender: Frediano Ziglio <frediano.ziglio@gmail.com>
From: Frediano Ziglio <freddy77@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Frediano Ziglio <freddy77@gmail.com>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Stewart Hildebrand <stewart.hildebrand@amd.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>
Subject: [PATCH v11 1/2] Do not attempt to workaround older binutils
Date: Mon,  7 Dec 2026 10:21:29 +0000
Message-ID: <20261207102135.30148-2-freddy77@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207102135.30148-1-freddy77@gmail.com>
References: <20261207102135.30148-1-freddy77@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1796638903-BDEEA5FD-05BF8C20/0/0
X-purgate-type: clean
X-purgate-size: 1711
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frediano Ziglio <frediano.ziglio@cloud.com>

Older binutils versions do not handle correctly PE files.
It looks like they could work if they don't produce debug information
but they mess the PE file in other way like putting invalid
flags in sections.
For instance they set IMAGE_SCN_LNK_NRELOC_OVFL flag which should be
set only if the number of relocations are more than 64K and not on
executable (while xen.efi is an executable).
Although some UEFI implementation do not check for these minor flags
we should not allow building not working artifacts.
Also different tools will complain about the format (like
objdump and strip).

Signed-off-by: Frediano Ziglio <frediano.ziglio@cloud.com>
Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
Changes since v9:
- explain one of the broken flags.

Changes since v10:
- rebase on master.
---
 xen/arch/x86/arch.mk | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/xen/arch/x86/arch.mk b/xen/arch/x86/arch.mk
index cd0602a79a..199adc1a09 100644
--- a/xen/arch/x86/arch.mk
+++ b/xen/arch/x86/arch.mk
@@ -95,13 +95,6 @@ EFI_LDFLAGS := $(patsubst -m%,-mi386pep,$(LDFLAGS)) --subsystem=10 --enable-long
 LD_PE_check_cmd = $(call ld-option,$(EFI_LDFLAGS) --image-base=0x100000000 -o $(efi-check).efi $(efi-check).o)
 XEN_BUILD_PE := $(LD_PE_check_cmd)
 
-# If the above failed, it may be merely because of the linker not dealing well
-# with debug info. Try again with stripping it.
-ifeq ($(CONFIG_DEBUG_INFO)-$(XEN_BUILD_PE),y-n)
-EFI_LDFLAGS += --strip-debug
-XEN_BUILD_PE := $(LD_PE_check_cmd)
-endif
-
 ifeq ($(XEN_BUILD_PE),y)
 
 # Check if the linker produces fixups in PE by default
-- 
2.43.0


