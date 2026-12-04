Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0E9606A32D
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiqoilZ1
Received: from list by lists.xenproject.org with outflank-mailman.1514948.1705648 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZaF9-0004E8-E8; Fri, 04 Dec 2026 20:50:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514948.1705648; Fri, 04 Dec 2026 20:50:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZaF9-0004Dx-7q; Fri, 04 Dec 2026 20:50:59 +0000
Received: by outflank-mailman (input) for mailman id 1514948;
 Fri, 04 Dec 2026 20:50:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <freddy77@gmail.com>) id 1xZaF7-0003nN-SX
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 20:50:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZaF7-0016G1-9P
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 21:50:57 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <freddy77@gmail.com>)
 id 6b132757-e002-0a2a0a5209dd-0a2a45029618-42
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 21:50:57 +0100
Received: from [209.85.221.46] (helo=mail-wr1-f46.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <freddy77@gmail.com>)
 id 6b1327b1-4900-0a2a45020019-d155dd2ec001-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 21:50:57 +0100
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso819243f8f.2
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 12:50:57 -0800 (PST)
Received: from localhost.localdomain (89.246.200.146.dyn.plus.net.
 [146.200.246.89]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17426821asm6895228f8f.45.2026.12.04.12.50.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 12:50:56 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417457; x=1797022257; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBWaHggzRYR+rrimCCI+boq5fYE3/p9vpQpP0vPXyBo=;
        b=BiqoilZ1TMfqpIMQT3HrjqQdcok+lRl5pTP8/95TMbZZdL1gCn5iNL5qv3KTUg5Fz8
         zjCP1L1LO0XBzrAXURYGVWEo0ipcOw+PYLL610k010/Aj7AvaUc/GJgcJzlaBnMavoiT
         gPvfY9jbE0wjMXwjQcu1Sqr2nYcWrSsE2C+j+XWr4JgFCANyb+eeWbWLwE+t7V4mJJZQ
         ExSHwUCTeQDlro6Is+8mK9LtvOpZr5ptfeRobmQ8EuhnJTjWvVLjFjuh/GYqJqG1v82n
         V1sRl1yvS4zLIJUG6BlLfxiMInp7UNyTH9CtyGQOgJp359Gn+9YujIuMrLOeWya4mtFY
         Re4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417457; x=1797022257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBWaHggzRYR+rrimCCI+boq5fYE3/p9vpQpP0vPXyBo=;
        b=yIVRLCIg+CWwenToc80nzEhX+lWdPF211LHQW+RAJK4UG2YCMIj2NpGzukoHrpwaM3
         BMDP8o7IsaKv69+30gZHx2et+213h92Pc/F44nY5LMWklFb5cjYYblo+YxZsO3bJi+yg
         BOgGmn+nKuBtfOPMLipkR9HlX/VlJfi6RSeVFow8yK32P+zKNuaLIxX07VN6/9P5Z546
         Q0btBvys4AFsprfdoAZZSCxUzf+2xfb6Yd8MG9INRHoCvrJ8erwcfY6rlwpfp3wbPT9z
         zQhaWZeot2kvRINkZiId3pz4b+I2zHJZkpR5Jziwt6m+UN4youP6cLgUZbquPTo1zdeM
         Drbw==
X-Gm-Message-State: AB4q+uFswS5JindYLxKtqpFMtM6xnI8iN3DRSx1d3AfCgz59ra9ih5ht
	ZuBf2nKef4R9VpdejZUpi3d40gCloFlNHnXcYSG7ObKCC0ebo9csIJj/ES9fGqFZ
X-Gm-Gg: AZFdTZejUBEhyrkUuUPsk12mInGAuCtlqXyHh2XiPWHs8TDFFuZuGjqnIyI3DJm0OUp
	X1ZR2cn1MfZylXcH6GzTzrEpAk6ZQXGMWGgI4zFzGGw6hp+Ac4NYi8lFKJAFri1+aBWoCFQwzZJ
	SQw5JDBoGgh+sZ2aSSnbgvYUEeiCC4Fa+1Nt/zvHGuUev9V6v7D9gsbdY1tiT50jFrv5YXpu6HL
	c5DNPJPNr0IgCrVmNqZ0WfVuWA+OFFVY3eG4zSZKVQUm+GQEhC5EX9szi29Ik1Nr+ymJ0X/QaHa
	BznuIG3NDN1Ott2hi2BtjugKgD5JTla1XayBUg1Bi5pDhWJ0IKTw4jQl5kBMmKGCFDR8rFhuHHB
	FCvAMCrQa4Q43CgQQN94yuCQDiY64z25uFVo6T0fQFlVp61e1siYMLRLz6JUqodC+6oPrlIjfeg
	TgcnUnwScNQDMCvy0nvT5GKvRgcEoRSZYRlr1rMo/vz0vIQKtoAKOHFxro6HtFyxO/dEbYQYh47
	izb3pXhWwkQ8bhT4VlSJj17sXEmj2DzPuINRkEh/GmQ9gCT23TxKp6KHvjlQ1c+IM3kZht85I5T
	08L+iRsISrFJspYInaYS0QhsLXamDhWCI3Yi+K/8+/Ye4vj/SaeL3suYMGk6YjFL08xJJ2FSLI6
	myjOq/f44vz3GgcTSiPxZ4SX2bB88qUv3wHEo4Eeowlwn
X-Received: by 2002:adf:f0c7:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4d1ec81dc3emr5225084f8f.49.1796417456538;
        Fri, 04 Dec 2026 12:50:56 -0800 (PST)
Sender: Frediano Ziglio <frediano.ziglio@gmail.com>
From: Frediano Ziglio <freddy77@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Frediano Ziglio <freddy77@gmail.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	"Claude Opus 5 . 5" <noreply@anthropic.com>
Subject: [PATCH 03/11] x86/boot: Check at build time that the trampoline needs no relocations
Date: Fri,  4 Dec 2026 20:50:36 +0000
Message-ID: <20261204205045.596093-4-freddy77@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204205045.596093-1-freddy77@gmail.com>
References: <20261204205045.596093-1-freddy77@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1796417457-32B976C6-F0870345/0/0
X-purgate-type: clean
X-purgate-size: 7131
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The trampoline must not need relocations in the final binary.  For PE,
the loader applies base relocations to the whole image before any Xen
code runs, so relocations in the trampoline would have to be reverted
by hand when it is placed in low memory.  That means patching code,
which is unusual and unwanted on x86-64, where code is normally
%rip-relative.  The only relocations allowed are against the abs_*
symbols, which are absolute and so fully resolved at link time.

Add two checks:
- after assembling head.o, the trampoline section must have no
  relocations other than non PC-relative ones against abs_* symbols;
- after linking xen-syms and xen.efi, every abs_* symbol referenced by
  head.o must be present with absolute type.  Checking presence is
  needed for xen.efi, as ld silently drops non-absolute symbols with a
  value below the image base, while still emitting base relocations
  for their references.

Signed-off-by: Frediano Ziglio <freddy77@gmail.com>
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 xen/arch/x86/Makefile                |  5 ++-
 xen/arch/x86/boot/.gitignore         |  1 +
 xen/arch/x86/boot/Makefile           | 13 ++++++++
 xen/tools/check-abs-symbols.sh       | 50 ++++++++++++++++++++++++++++
 xen/tools/check-trampoline-relocs.sh | 47 ++++++++++++++++++++++++++
 5 files changed, 115 insertions(+), 1 deletion(-)
 create mode 100755 xen/tools/check-abs-symbols.sh
 create mode 100755 xen/tools/check-trampoline-relocs.sh

diff --git a/xen/arch/x86/Makefile b/xen/arch/x86/Makefile
index 320593a1e8..a90d15748d 100644
--- a/xen/arch/x86/Makefile
+++ b/xen/arch/x86/Makefile
@@ -115,7 +115,10 @@ CFLAGS-$(XEN_BUILD_EFI) += -DXEN_BUILD_EFI
 
 LAST_LINKING_PASS := 2
 
-final-image-check-$(CONFIG_XEN_IBT) = $(SHELL) $(srctree)/tools/check-endbr.sh $(1)
+# The trampoline relies on the abs_* symbols being absolute.
+final-image-check-y = \
+    $(SHELL) $(srctree)/tools/check-abs-symbols.sh $(1) $(obj)/boot/head.o
+final-image-check-$(CONFIG_XEN_IBT) += && $(SHELL) $(srctree)/tools/check-endbr.sh $(1)
 
 include scripts/Makefile.link
 
diff --git a/xen/arch/x86/boot/.gitignore b/xen/arch/x86/boot/.gitignore
index 595cef6a2c..fb669b2eae 100644
--- a/xen/arch/x86/boot/.gitignore
+++ b/xen/arch/x86/boot/.gitignore
@@ -3,3 +3,4 @@
 /built-in-32.*.bin
 /built-in-32.*.map
 /built-in-32.S
+/head.trampoline-checked
diff --git a/xen/arch/x86/boot/Makefile b/xen/arch/x86/boot/Makefile
index ff0d61d7ac..8411535397 100644
--- a/xen/arch/x86/boot/Makefile
+++ b/xen/arch/x86/boot/Makefile
@@ -14,6 +14,19 @@ targets   += $(obj32)
 
 obj32 := $(addprefix $(obj)/,$(obj32))
 
+# The trampoline must not contain relocations, apart from the ones against the
+# abs_* symbols, which are resolved at link time.
+quiet_cmd_check_trampoline = CHECK   $<
+cmd_check_trampoline = \
+    OBJDUMP="$(OBJDUMP)" $(SHELL) $(srctree)/tools/check-trampoline-relocs.sh $< && \
+    touch $@
+
+$(obj)/head.trampoline-checked: $(obj)/head.o \
+                                $(srctree)/tools/check-trampoline-relocs.sh FORCE
+	$(call if_changed,check_trampoline)
+
+extra-y += head.trampoline-checked
+
 CFLAGS_x86_32 := $(subst -m64,-m32 -march=i686,$(XEN_TREEWIDE_CFLAGS))
 $(call cc-options-add,CFLAGS_x86_32,CC,$(EMBEDDED_EXTRA_CFLAGS))
 CFLAGS_x86_32 += -Werror -fno-builtin -g0 -msoft-float -mregparm=3
diff --git a/xen/tools/check-abs-symbols.sh b/xen/tools/check-abs-symbols.sh
new file mode 100755
index 0000000000..3db5a8e01d
--- /dev/null
+++ b/xen/tools/check-abs-symbols.sh
@@ -0,0 +1,50 @@
+#!/bin/sh
+#
+# Usage ./$0 image head.o
+#
+# The trampoline references Xen symbols only through the abs_* symbols defined
+# in the linker script.  These must be ABSOLUTE symbols, so that references to
+# them are fully resolved at link time and don't produce base relocations in
+# xen.efi.
+#
+# Check that every abs_* symbol referenced by head.o is present in the final
+# image with absolute type.  Checking presence matters for PE images, where a
+# non-absolute symbol with a value below the image base isn't representable and
+# is silently dropped from the symbol table.
+#
+set -e
+
+# Pretty-print parameters a little for message
+MSG_PFX="${0##*/} ${1##*/}"
+
+NM="${NM:-nm}"
+AWK="${AWK:-awk}"
+
+error() {
+    printf '%s\n' "$MSG_PFX Error: $*" >&2
+    exit 1
+}
+
+# Undefined symbols are listed as "U name".
+NEEDED=$($NM -u "$2" | $AWK '$1 == "U" && $2 ~ /^abs_/ { print $2 }')
+[ -n "$NEEDED" ] || error "no abs_* symbols referenced by ${2##*/}"
+
+SYMS=$($NM -p "$1")
+
+# Defined symbols are listed as "value type name".
+BAD=$(printf '%s\n%s\n' "$NEEDED" "--" "$SYMS" | $AWK '
+    !syms && $0 == "--" { syms = 1; next }
+    !syms { needed[$1] = 1; next }
+    NF == 3 && $3 ~ /^abs_/ {
+        seen[$3] = 1
+        if ($2 != "A")
+            printf "  %s: type %s, not absolute\n", $3, $2
+    }
+    END {
+        for (s in needed)
+            if (!(s in seen))
+                printf "  %s: missing (not absolute?)\n", s
+    }')
+
+[ -z "$BAD" ] || error "bad abs_* symbols:
+$BAD"
diff --git a/xen/tools/check-trampoline-relocs.sh b/xen/tools/check-trampoline-relocs.sh
new file mode 100755
index 0000000000..5b79f88698
--- /dev/null
+++ b/xen/tools/check-trampoline-relocs.sh
@@ -0,0 +1,47 @@
+#!/bin/sh
+#
+# Usage ./$0 head.o
+#
+# The trampoline must not need relocations in the final binary.  For PE, the
+# loader applies base relocations to the whole image before any Xen code runs,
+# so relocations in the trampoline would have to be reverted by hand when it is
+# placed in low memory, which means patching code.  The only relocations
+# allowed are against the abs_* symbols, which are ABSOLUTE linker script
+# symbols and so are fully resolved at link time.
+#
+# Check that the trampoline section of the object file containing the
+# trampoline has no other relocations.
+#
+set -e
+
+# Pretty-print parameters a little for message
+MSG_PFX="${0##*/} ${1##*/}"
+
+OBJDUMP="${OBJDUMP:-objdump}"
+AWK="${AWK:-awk}"
+
+error() {
+    printf '%s\n' "$MSG_PFX Error: $*" >&2
+    exit 1
+}
+
+SECTION=.init.trampoline
+
+# Make sure the section exists, so a rename doesn't silently skip the check.
+$OBJDUMP -h "$1" | grep -qF " $SECTION " || error "section $SECTION not found"
+
+# Don't use -j, llvm-objdump doesn't apply it to relocations.
+RELOCS=$($OBJDUMP -r "$1")
+
+# Relocations are listed as "OFFSET TYPE SYMBOL[+-ADDEND]" after a
+# "RELOCATION RECORDS FOR [section]:" header.  PC-relative references are
+# wrong even against abs_* symbols, as the code is moved.
+BAD=$(echo "$RELOCS" | $AWK -v sect=$SECTION '
+    /^RELOCATION RECORDS FOR / { in_sect = ($4 == "[" sect "]:"); next }
+    in_sect && NF >= 3 && $1 ~ /^[0-9a-fA-F]+$/ {
+        if ($3 !~ /^abs_/ || $2 ~ /PC|PLT|GOT/)
+            printf "  %s+0x%s: %s %s\n", sect, $1, $2, $3
+    }')
+
+[ -z "$BAD" ] || error "unexpected relocations in the trampoline:
+$BAD"
-- 
2.43.0


