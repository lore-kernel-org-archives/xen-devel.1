Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB88606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=Yyj950Kd
Received: from list by lists.xenproject.org with outflank-mailman.1546721.1721820 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgO74-0000eY-PC; Wed, 23 Dec 2026 15:18:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546721.1721820; Wed, 23 Dec 2026 15:18:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgO74-0000eR-LV; Wed, 23 Dec 2026 15:18:46 +0000
Received: by outflank-mailman (input) for mailman id 1546721;
 Wed, 23 Dec 2026 15:18:44 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xgO72-0000e9-LN
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 15:18:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgO71-00Cx1c-Nt
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 16:18:43 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2be64e-e002-0a2a0a5209dd-0a2a4504c69a-44
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 16:18:43 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2be653-b57f-0a2a45040019-d155802ea9c5-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 16:18:43 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so6608005e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 07:18:43 -0800 (PST)
Received: from localhost.localdomain ([84.64.189.253])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm349500025e9.14.2026.12.23.07.18.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:18:42 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1798039123; x=1798643923; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JHTfw1TgoG/NeSwGjlZSssqM6tXBLifd9vZizmkApJM=;
        b=Yyj950KdKx2/d/DOfqTTPvPeltGd1VhlF32VKbJnMh5LfMMDpSb2c47nWF8BaBS8tR
         LFjdM7uAuVex8n5fR28NMwijltYispvoCmRpW4V7ziKHn1iFhIrN1N3VrQcLipKPKVV+
         3QLJRiOu10E43YIgm5X0U0OJg54/7kKhO3ZuU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039123; x=1798643923;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JHTfw1TgoG/NeSwGjlZSssqM6tXBLifd9vZizmkApJM=;
        b=WF7vYwQmghmED1SxlbxK6Tzw+t1rJKmYIG4kfc8SuSozameAxbPcUjqBgC4VDiOeVH
         KtMxbVCMxN6Ubknk9S0iX1s4fdUtxSUiLfx7+ep68/ZgXB0btxTGwSv7Zi0nH3JTONUC
         oYgSkYNEM1YsdUTDuII7Vhxvu0Pz6kZSblRWxAoZtFaZEduy8c50DkdZ5JIY+NIDWrGZ
         Xidwr1dPbFLh/HYFmolx/NwhXh5pLRK3UG34AKTcJ1eht32+4wlew2ueVq8oFPShM6oo
         g3OwcoGV0DNcxK3Px2CNBAokej6AO4p8ULgz1mCtjNLU+Gj9EoKL/Ezzompn4Xe6VMZX
         Dnyg==
X-Gm-Message-State: AB4q+uG60yFeGVDWNdpOTUWI0YC0FqRnMULtG2917r/JtYEAXMXKepBz
	iIP4gHFR/yA8kwzzTbFqWYjaVrkAEf4iBo4EbIVgPn6QZ6hQ3wdGNCWJkR3kfwflmEIOaUagq+I
	FDlhr5ic=
X-Gm-Gg: AZFdTZdZkOJXviKlQA/T2hmt5lQQHiw4GVtzSDdsFrFf0+z1rxfGAnueDLD/KAt9mSl
	YgljAWVjinVx9IK/MQJYW23A3jatrQBtS46PqYvXxnET4yETrr48npTFUjYRztHY8QDQEDWlrTu
	0rhyGlbOjUaBFUZtEAqx0d2a+b11a+l7/W7DmiL6ApHIMVBpC26+wykd162xORHpVAFq7Ub/QC5
	sDH7uooN4xlRjuZ4Pkg7DMx9jrjgLQthDekWMQq28WBJhqkyk9unbN2amJB732qUPHDwc3iuw3z
	tAUMArH28vg9Cb6bq2lGgTppAgqdFNfcpqg+SVO73+scnvOaquxYlE81Ze0y/kDYJ0j5u2hhlUX
	JConXUZgFNsY0lrMIE5oKhmkvR0VrLnMUJUFk+H6IpXWY0VAqrxCBbA67q2GiOeG8wamesgjELV
	CXan//l1BhCayWsMz0DuhLTKaOKeYGBcQIh9/WVzTtOzKeDD7faIdjmzrBJOIIQHn8nAt01kUhn
	zvlxrbeWdLu/rDoTR4ygPeFn9CcSgKdwZ9d825/bNxKaOqbdsmb2ReHPEjlp8GG5zRLGP5TS+Yq
	+xo/ire3AZDLyocJnXazG0bx4WOMPrE0S2z9C6VJkNDPNjYq3/kcGFQzor3e31ApQJ28CA==
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr106338535e9.3.1798039122536;
        Wed, 23 Dec 2026 07:18:42 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	wangyang <wangyang25@otcaix.iscas.ac.cn>
Subject: [PATCH 0/2] x86/irqs: Fixes and improvements
Date: Wed, 23 Dec 2026 15:18:38 +0000
Message-Id: <20261223151840.155226-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1798039123-502E4B50-4F1F598A/0/0
X-purgate-type: clean
X-purgate-size: 525
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reposting after an awfully long time.

https://gitlab.com/xen-project/hardware/xen-staging/-/pipelines/3239437465

Andrew Cooper (2):
  x86/IO-APIC: Remove unsafe irqflags pattern in timer_irq_works()
  x86/irq: Improve local_irq_restore() code generation and performance

 xen/arch/x86/include/asm/system.h |  8 ++------
 xen/arch/x86/io_apic.c            | 25 +++++++++++++------------
 2 files changed, 15 insertions(+), 18 deletions(-)


base-commit: 6dbe0f67f1cb1df41c233e52881898d27c87eb39
-- 
2.39.5


