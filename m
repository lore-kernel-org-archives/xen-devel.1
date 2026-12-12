Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7F4606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 17:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8Dp7si5
Received: from list by lists.xenproject.org with outflank-mailman.1525815.1711889 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcRBr-0004yy-SW; Sat, 12 Dec 2026 17:47:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525815.1711889; Sat, 12 Dec 2026 17:47:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcRBr-0004yr-Pw; Sat, 12 Dec 2026 17:47:23 +0000
Received: by outflank-mailman (input) for mailman id 1525815;
 Sat, 12 Dec 2026 04:35:01 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ihar.hrachyshka@gmail.com>) id 1xcEp3-00017C-0f
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 04:35:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcEp2-0088O6-Dw
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 05:35:00 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ihar.hrachyshka@gmail.com>)
 id 6b1ccedc-2eae-0a2a0a5409dd-0a2a4507b14c-20
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:35:00 +0100
Received: from [209.85.219.46] (helo=mail-qv1-f46.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ihar.hrachyshka@gmail.com>)
 id 6b1ccef3-b4ea-0a2a45070019-d155db2ebd69-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:35:00 +0100
Received: by mail-qv1-f46.google.com with SMTP id
 6a1803df08f44-921df18a675so15412686d6.1
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 20:35:00 -0800 (PST)
Received: from mair.home.arpa ([65.187.96.176])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3dae4besm36306616d6.3.2026.12.11.20.34.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 20:34:58 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797050099; x=1797654899; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fphF2NukTlo3l6zgCYAeqP+O4we25UwL5TxZP5b6H2U=;
        b=d8Dp7si50MmUNKU9ON3guY4VDCaLhHEmxsXx+DtPINzLL1oGeZW3Y6ZUHOJHRENyzg
         Oeo7MahPbGo+0rNRFwuuOFWEkEtLjeSj7RBO29qcI4EDF46SA5nBr9FTHWaZgyh2LaBa
         ZIpR/o/6p7a+rqaBrCKTWIWnZ4XvCKGnKHWRCQxrT+ZWLvJIdPBJ7f4vTKO7Svty+SoJ
         YpCEsKAew99YNW1F+dHWVfcfcZC/4A/FBSQFgzN56VnzrHxQI/fdbcHMybILCEm0V95x
         PO4C4lEWtoxVQsU6K2L2WQfBFl7wWQ9dNKv4SB/C3w37SdAmVzmWfkdK07XxYKG62yEy
         dEgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050099; x=1797654899;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fphF2NukTlo3l6zgCYAeqP+O4we25UwL5TxZP5b6H2U=;
        b=Tw9guiaA6ferc2LgLlE8afW4YGas10x8dWwv1ciw/N+j8nVXIGaTM9D7UDJ/rIf8uQ
         ZOcaZXNcVyrP0D/xcsm/l7UpwL4hJSgjeVYjMNOL2lIMpCO8NfXJ7ggQ/0RdH1KVVPM3
         QMa+9XnRAglHtj7ohyl1bBh/J4IIi0HvKcHC2tttSjvhnlHNxCcrCW7XHz7RWKzp6DcH
         Q+TuI2fWKNJUFgyCTPkqdyH0CE423Fmpf5mUK6dE/SFT363LvjkXkEfDUhv/NBwZauB+
         RZQToNF9Lb4o1TBFjYpfYBYuxpH0laSim/OYhG3CKBX8HjRi38nlVUiZLwcA8WAaW+sa
         nLyw==
X-Gm-Message-State: AB4q+uGcV+HuJIekBbKnT4nSjCIPZOdTI4xsj/HsPG37ZLHnxXQhYckm
	U0DhrG1fzma3Az9jjUrGE7Div+bLVii8Lyi97kRk7/SRhcNCbRI4QhnUQdRNiQe2
X-Gm-Gg: AZFdTZeXDl7XgBrM+poI0d/7j52EI1QdvZCy0g077wQbVmABqQP7NUlmJVPAkfQsTPA
	fGhbz6C+dIgxPaA8qEk5RIlcDwJ6Ak2yFw8m+T11g5sVgOB3D3lCcOuU6oWXgYlkD+WAD3BRzUO
	UNtoH7X+nPunMQuZhzxTnfzvTaExWH2moQrffeJAljB8ZHGJCYnvodHQREmlrHpPY3XGR/BRT9t
	yFtmCG7jbOqUBa9iaEX6oNvzGELlNUctIlM5pc7rrz2E40Dj2I3BuUaQztz/XkLOxR+St9spd1S
	JJZffWPboEHxgnZy6l7PaZl3Omp2zIQURAepTiimW5OVc5PkAhI4aQAm0fd3vFQt5fgstQGJBVT
	nMcJgdLuAvrKgzXVgSqMWvYVZqi88nBcVkfVi+jF0+rGLLI7POjAtOuk75B4bu7NAp34Pvl2YK0
	gDXTuEOZV8qu5tvkiQvhcclNuiZ9CmtiTHCna5r0otvabgr9aNF8e0YgatXeOp4nFdRJEobZ8cz
	rbemwHcFsWOh1PgvSXAwo2+y8m0pIG6dThXkPKXLLOAO6nLP6W9LLMdFQ4ILruatqPYgiQQd6IJ
	4GCwXoUIuY/tyy6vHM6L4QntKN9ElVfo5bgi8TzZny19SaNOf0SrdeI=
X-Received: by 2002:a05:6214:3117:b0:921:deba:86bc with SMTP id 6a1803df08f44-923f5e53f2bmr11516886d6.47.1797050098963;
        Fri, 11 Dec 2026 20:34:58 -0800 (PST)
From: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: anthony.perard@vates.tech,
	Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
Subject: [XEN PATCH] tools/hotplug/Linux: fix bridge discovery in vif-bridge without brctl
Date: Fri, 11 Dec 2026 23:34:46 -0500
Message-ID: <20261212043446.44615-1-ihar.hrachyshka@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1797050100-3C610AE4-21475966/0/0
X-purgate-type: clean
X-purgate-size: 1131
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When no bridge is specified and brctl is unavailable, vif-bridge
uses "bridge link" to find a bridge. This lists one line per port,
so an empty bridge is invisible and multiple ports produce a list
of names that the script passes to ip as a single device name.

Use "ip -o link show type bridge" to list the bridges themselves
and select the first result.

Fixes: 0e7c69bd3c0b ("tools/hotplug: Use ip on systems where brctl is not available")
Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 tools/hotplug/Linux/vif-bridge | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/hotplug/Linux/vif-bridge b/tools/hotplug/Linux/vif-bridge
index 6164c7a52f..8cfcbf58c0 100644
--- a/tools/hotplug/Linux/vif-bridge
+++ b/tools/hotplug/Linux/vif-bridge
@@ -35,7 +35,7 @@ if [ -z "$bridge" ]; then
     if which brctl >&/dev/null; then
         bridge=$(brctl show | awk 'NR==2{print$1}')
     else
-        bridge=$(bridge link | cut -d" " -f7)
+        bridge=$(ip -o link show type bridge | awk -F': ' 'NR==1{print $2}')
     fi
   if [ -z "$bridge" ]
   then
-- 
2.56.1


