Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BD4606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:10:26 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1537656.1717090 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeE3b-00040G-Bt; Thu, 17 Dec 2026 16:10:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537656.1717090; Thu, 17 Dec 2026 16:10:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeE3b-000403-8b; Thu, 17 Dec 2026 16:10:15 +0000
Received: by outflank-mailman (input) for mailman id 1537656;
 Thu, 17 Dec 2026 16:10:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xeE3a-0003zn-EJ
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:10:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeE3Z-0082f5-RX
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 17:10:13 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b240956-2eae-0a2a0a5409dd-0a2a450c9620-44
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:10:13 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b240965-f479-0a2a450c0019-c387df83a364-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:10:13 +0100
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 8DE3E1F793;
 Thu, 17 Dec 2026 16:10:13 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6682013408;
 Thu, 17 Dec 2026 16:10:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id dGpiFWUJJGtOBAAAD6G6ig
 (envelope-from <jgross@suse.com>); Thu, 17 Dec 2026 16:10:13 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
Authentication-Results: smtp-out2.suse.de;
	none
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH 1/3] tools/configure: make "--with-system-qemu" the default
Date: Thu, 17 Dec 2026 17:10:03 +0100
Message-ID: <20261217161005.2181458-2-jgross@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217161005.2181458-1-jgross@suse.com>
References: <20261217161005.2181458-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Spam-Score: -4.00
X-Spamd-Result: default: False [-4.00 / 50.00];
	REPLY(-4.00)[]
X-Rspamd-Queue-Id: 8DE3E1F793
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Level: 
X-purgate-ID: tlsNG-d25034/1797523813-772D8A5B-5213248A/0/0
X-purgate-type: clean
X-purgate-size: 1401
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of having the default to build qemu when building Xen, use the
system's qemu per default.

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 tools/configure    | 10 +++-------
 tools/configure.ac | 10 +++-------
 2 files changed, 6 insertions(+), 14 deletions(-)

diff --git a/tools/configure b/tools/configure
index cd989925ed..c7233fa5a1 100755
--- a/tools/configure
+++ b/tools/configure
@@ -5191,13 +5191,9 @@ then :
 
 else $as_nop
 
-    case "$host_cpu" in
-        i[3456]86|x86_64)
-           qemu_xen=y;;
-        arm*|aarch64)
-           qemu_xen=y;;
-        *) qemu_xen=n;;
-    esac
+    qemu_xen=n
+    qemu_xen_path="qemu-system-i386"
+    qemu_xen_systemd="/usr/bin/env $qemu_xen_path"
 
 fi
 
diff --git a/tools/configure.ac b/tools/configure.ac
index 74b9f56025..8bc02f2ea3 100644
--- a/tools/configure.ac
+++ b/tools/configure.ac
@@ -191,13 +191,9 @@ AC_ARG_WITH([system-qemu],
             qemu_xen_systemd="$qemu_xen_path" ;;
     esac
 ],[
-    case "$host_cpu" in
-        i[[3456]]86|x86_64)
-           qemu_xen=y;;
-        arm*|aarch64)
-           qemu_xen=y;;
-        *) qemu_xen=n;;
-    esac
+    qemu_xen=n
+    qemu_xen_path="qemu-system-i386"
+    qemu_xen_systemd="/usr/bin/env $qemu_xen_path"
 ])
 AS_IF([test "x$qemu_xen" = "xy"], [
     qemu_xen_path="$LIBEXEC_BIN/qemu-system-i386"
-- 
2.56.1


