Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF68F606A32C
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctMeGQzW
Received: from list by lists.xenproject.org with outflank-mailman.1514945.1705626 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZaF7-0003nE-NM; Fri, 04 Dec 2026 20:50:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514945.1705626; Fri, 04 Dec 2026 20:50:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZaF7-0003mx-Ia; Fri, 04 Dec 2026 20:50:57 +0000
Received: by outflank-mailman (input) for mailman id 1514945;
 Fri, 04 Dec 2026 20:50:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <freddy77@gmail.com>) id 1xZaF6-0003ml-E4
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 20:50:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZaF5-0097Kn-RI
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 21:50:55 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <freddy77@gmail.com>)
 id 6b132799-2eae-0a2a0a5409dd-0a2a450ad3ca-10
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 21:50:55 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <freddy77@gmail.com>)
 id 6b1327af-f2d2-0a2a450a0019-d155dd32ed22-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 21:50:55 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1084742f8f.1
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 12:50:55 -0800 (PST)
Received: from localhost.localdomain (89.246.200.146.dyn.plus.net.
 [146.200.246.89]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17426821asm6895228f8f.45.2026.12.04.12.50.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 12:50:54 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417455; x=1797022255; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZJE/hdW2qVWdqIZmUb9zuVCc8IvUnaxxtPBqmDrnK28=;
        b=ctMeGQzW7dm8uBq9nx4d1uGVfnl7nyCWjgVTyky9J1rFni831wjMgLu7XRp+GTEleC
         2f4Klq3K7wACLWo8uYy41NUFeZQThnQ8Pput159piGyyNFu5KES9enwIqwCGe+qhRDE+
         62hL2haFGGRMLM77yW/8vBZHtGbRcGJxfgHmfmVBmdWCu6XEHZYPTHJdlJO+3WXISF5t
         /3RcO9fWORWuq0MKGD1g803OVEFlxMSBiFS8d8MzmzFamIN3fYV1GDqzBRtYzsqkKntT
         RMXQkKOaVGVW2SmVlXrM3mJOD9MR296Iat7Ahlu/RxIi9HQ1n/Gu9CfIOYrVt4wv5CDT
         lrpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417455; x=1797022255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJE/hdW2qVWdqIZmUb9zuVCc8IvUnaxxtPBqmDrnK28=;
        b=ztKz4HfF4AweF18UiIaIiPVuuZD1P/MOgUgi3oOiDLRcie+KAvmNfwUAOy8EIrTrKV
         VRCA16U4KtqrMGLZHENumEuGCF2AiHl05aeUsu30hYOkHlmXaCT1t/tyHC1wMPl7eibJ
         1JCzkXtr08D5T7D5SPnf5NTodCJHcycuUr6MRUjP1h+QPp5IzFlIxQEFX0icWrPk/QAV
         aFx8TWwSeuiie/SzWvgOJj8sOMeGIaSlD/4dhD1CDBLf1deIS8L4Fy5OpPsiu3/2XmQ2
         jBe8cEf3ziswYOF9UJf8/+XL5rk58b2P9FY0ZEPuKNdw07MVy/J9ymPAB38x92GTIhXf
         74Cw==
X-Gm-Message-State: APuU4Z8bQ8CEgv6WK3fAKdc/SIp2tXK445+pmKY8X6eTOmZTlYOX61QJ
	thZDpGnFvmDfHv3tuX67fKgxjaafpLrd5ufBNO9t5evKPtn87fAybrd0twvOfD7l
X-Gm-Gg: AZFdTZffgMN7IezaCH0H42fRohuul88HR4MnrNSvXXFexutQSCA6K4theF4eKZTPa1A
	OeIQULnG28OQqXjzHLmwnp1+vX87Cbi6ko8LnQSBKyz+3x9zot4WoebfvHfcpEkFrw2Co3wg4gM
	kCqdxFPIDmyJhTPVNarT+9xY2IJ8IV3is0Uk7lfKj4GyQC2ZXptvYM3cfTTpRlBrmvErqRDW9l7
	HQ44M5OGbWI5zjCWnIba6DtTRDoER4qTJM6Q6K6O8UBNp28ijuwIpyMS+n6Vu8AklfKrETrweRA
	XY1SAXAbMeoM2YdiD2ZjgrGKqXRfWxAgkDw2Pu37xYU+drXPff5EmrRUCknNMSqf1/TEQgJcJOX
	edgW8QiRfzo1AOh53F95aUzcCPX6eL+NxMyVZGjjwjjL7dlZU3GuAPAPrgaS6AYR+0oMJdyAxXU
	VEKFRRM5tVu5DUIPSeS/3l7Bu/PgzaCENSkhPHfeQ20wFGmCFv1ZiJ2q9dICYKYahUoCjaCtqh4
	4RkoEFkq8p4yTGdt6IZZsoDmWrTkM00MC5t4lD132dncYVlfz4ME0ay0Bt4cmItg9m8OeLoYQK4
	HvpA6KtfGCne9naBCaG4/BNqfGavvy7FnoGg2HB/fmUC4aA5H8oiXPbGr4qt+z8dwpGOgWCsv9k
	eFN1aefOTXs5BBy64vyYnH8c=
X-Received: by 2002:a05:600c:a16:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bbeb879e24mr62361955e9.13.1796417455216;
        Fri, 04 Dec 2026 12:50:55 -0800 (PST)
Sender: Frediano Ziglio <frediano.ziglio@gmail.com>
From: Frediano Ziglio <freddy77@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Frediano Ziglio <freddy77@gmail.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	"Claude Opus 5 . 5" <noreply@anthropic.com>
Subject: [PATCH 01/11] x86/boot: Prevent some possible firmware misbehaviour
Date: Fri,  4 Dec 2026 20:50:34 +0000
Message-ID: <20261204205045.596093-2-freddy77@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204205045.596093-1-freddy77@gmail.com>
References: <20261204205045.596093-1-freddy77@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1796417455-504CFCFC-9D28BFB8/0/0
X-purgate-type: clean
X-purgate-size: 1216
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check the option ROM has a valid header before calling it.
Reset flags after calling the option ROM.

These changes were made after talking with AI about 0xc000:3 address.

Signed-off-by: Frediano Ziglio <freddy77@gmail.com>
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 xen/arch/x86/boot/wakeup.S | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/xen/arch/x86/boot/wakeup.S b/xen/arch/x86/boot/wakeup.S
index 654e97005f..1f5af77745 100644
--- a/xen/arch/x86/boot/wakeup.S
+++ b/xen/arch/x86/boot/wakeup.S
@@ -39,11 +39,18 @@ ENTRY(entry_S3)
         # for acpi_sleep=s3_bios
         testb   $1, wakesym(video_flags)
         jz      1f
+        mov     $0xc000, %ax
+        mov     %ax, %fs
+        cmpw    $0xaa55, %fs:0  # check BIOS signature
+        jne     1f
         lcall   $0xc000, $3
         movw    %cs, %ax        # In case messed by BIOS
         movw    %ax, %ds
         movw    %ax, %ss        # Need this? How to ret if clobbered?
 
+        pushl   $0              # Flags may have been messed by BIOS too
+        popfl
+
 1:      # for acpi_sleep=s3_mode
         testb   $2, wakesym(video_flags)
         jz      1f
-- 
2.43.0


