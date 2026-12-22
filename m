Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32990606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=syRXbC/k
Received: from list by lists.xenproject.org with outflank-mailman.1545559.1720536 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8MI-000822-AJ; Tue, 22 Dec 2026 22:29:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545559.1720536; Tue, 22 Dec 2026 22:29:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8MI-00081v-6a; Tue, 22 Dec 2026 22:29:26 +0000
Received: by outflank-mailman (input) for mailman id 1545559;
 Tue, 22 Dec 2026 22:29:25 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xg8MH-00081W-3z
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:29:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg8MF-000EP4-E0
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:29:23 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2af9a5-2eae-0a2a0a5409dd-0a2a4503bc0e-26
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:29:23 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2af9c3-fae8-0a2a45030019-d155802ad88d-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:29:23 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so9645105e9.2
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 14:29:23 -0800 (PST)
Received: from localhost.localdomain ([84.64.189.253])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm72383455e9.10.2026.12.22.14.29.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:29:22 -0800 (PST)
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
        d=citrix.com; s=google; t=1797978563; x=1798583363; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=64Pr3dy3hQK5XrHkLAOK6us/ZxT3ew+DXNCV3XXCKj8=;
        b=syRXbC/ktF/HnG56+0Lrqj6rMlJEr0uXB7izf87tr41SHZDBzLyUyfpyEX2Kp3oDwI
         MLsjEcq9dIXCFvHTGMLpf24XwOLbkMOvkGY1ERMMpfzsGxfx5G1HT70OtABXtrNsbwBU
         mXiubBzlhGpKiymYMAJg7X7cPp5zcTZNm1jk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797978563; x=1798583363;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=64Pr3dy3hQK5XrHkLAOK6us/ZxT3ew+DXNCV3XXCKj8=;
        b=kSPRTnPew1bOYzy0FxAYFom/MA1ylB+9BtSrG7sor2CT2CqeLpCynIPjeJPvjWrGAQ
         BGYWYUSaji2uwoVau+HrZAJsG98fwWBOcGoyCx9ryQyxhpcRrNVBz5gdKbJur3hz3nlr
         Ovd3DDDKDWlVo32KB9pD11bhYaPKJDlwRzAOQBzg3nOGcofpWV0cGNZNDKaMWqighbDU
         H5+TU38JwBrw0iqyZmpFyDWH8N6/6SpreqYsGX0xB2QJYbSK170JjWDp9CE1XSiKkisJ
         +7m72SRk8LLlsECGBXPDJe2gmU+bPWZO1W06skZ6ixI5MoI3kjwOzDR2CvTolJtf0T9e
         BwGA==
X-Gm-Message-State: AB4q+uFY0yWEI7uT+WdoMJXce0u4eJwZ8KQ70HdK5hwm1u48Fxf0jSFf
	2yndGXSQF/L4V44xNRmmcWdcG8Xd1U4MBdZCkt7fD2nJ7dG3TGiP4qaUPcTPyQaoMXjpUsnpY27
	7vMje66U=
X-Gm-Gg: AZFdTZd0ay0axeTwlJJ66lMkQ0toGP/4a02pkzF7bPzQb7Vfl/tM7De+GN3yGotshiN
	HjmfU4hvGE/GVqkJiTrXDQxc9mU3vHbC4wHtpkoV7SmNVzWzn5T1+Lz4sCqpLyekkrgYxpBmALM
	vmJc3QxgT9i484nC8J5PJD7A752/V29dILyerKyQ2Z2s1fUQURVvWRXIGYd5TpxBXxRinYmiHsW
	cQYZzFJtxvrqKkvTXSiByUKjAFlkcyaBu/aU2GtAsFR16Aw71bMvxi5QFWCF6ldANTUD0IUMkBp
	p2y4wl3Bc4/n8RkavPP3buq3HQWEZzWQ75/f5EG+yFEG8o77ejLwtvFe7v/C/rz4jO6SPP577H8
	dswzA3UU+5uLcZ04GSJ1vfn5lGnpW35VdtOeNmPvCa9m70WLijKtgEpBU+cMVyg7nlKncqpUQ2d
	gxlMkDBeh/0HmKOPMWn2RO5YdgccZ0zzgEcgXp/3+/VivePAa9r4QRkWWcaJvgMSWIIODcb5tdC
	9PnlnBbAdd2c9OtLRuu0skU2GbfwigrSv2pNWVKYxc4du1G4sr0/Gn4NajQqMfTEwJk+RBfAU2I
	YHJMZiMH2RIkAK2Glg0qWHzDG4BMi5ikfHaMZ3mqLofkR0XsFubaiDsDiGud3mi3phP0
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bdcf8b9130mr64788815e9.25.1797978562576;
        Tue, 22 Dec 2026 14:29:22 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v2 0/3] x86/asm: .byte removal
Date: Tue, 22 Dec 2026 22:29:10 +0000
Message-Id: <20261222222913.99730-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1797978563-6D2D84E9-2A31A803/0/0
X-purgate-type: clean
X-purgate-size: 622
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The remaining conversion of .byte to real instructions following the toolchain
upgrade.

https://gitlab.com/xen-project/hardware/xen-staging/-/pipelines/3236132239

Andrew Cooper (3):
  x86/xstate: Deindent the logic in xrstor()
  x86/xstate: Rework XSAVE/XRSTOR given a newer toolchain baseline
  x86/i387: Rework fpu_fxrstor() given a newer toolchain baseline

 xen/arch/x86/i387.c   |  67 ++++++++--------
 xen/arch/x86/xstate.c | 172 +++++++++++++++++++++---------------------
 2 files changed, 116 insertions(+), 123 deletions(-)


base-commit: db2861eb242f12191afb582bc7a56c6b0102aecf
-- 
2.39.5


