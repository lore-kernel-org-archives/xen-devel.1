Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BFA606A685
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=I5CVRPCW
Received: from list by lists.xenproject.org with outflank-mailman.1540019.1717959 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeWCS-00042q-JZ; Fri, 18 Dec 2026 11:32:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540019.1717959; Fri, 18 Dec 2026 11:32:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeWCS-00042b-Gl; Fri, 18 Dec 2026 11:32:36 +0000
Received: by outflank-mailman (input) for mailman id 1540019;
 Fri, 18 Dec 2026 11:32:35 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a288ecd81c000ddb7@swg.vates.tech>)
 id 1xeWCR-00041L-Qy
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 11:32:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeWCR-0003Qk-5I
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 12:32:35 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a288ecd81c000ddb7@swg.vates.tech>)
 id 6b2519c9-2eae-0a2a0a5409dd-0a2a45039272-42
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 12:32:35 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a288ecd81c000ddb7@swg.vates.tech>)
 id 6b2519d2-fae8-0a2a45030019-b9ff1c23977f-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 12:32:35 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a288ecd81c000ddb7.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 11:32:32 +0000
Received: from localhost.localdomain (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 167479201DA;
 Fri, 18 Dec 2026 11:32:32 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=qFT2gZ+IOb+3nhS4JBNuwk3THZ9xPWTzJ58n6aOpUaI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=I5CVRPCWd20Jog+s101D43E34qTUZ3CY+V3mYeOckDrGzD8OCNWJon78dZHLWm4sEwqfY+WFN
 5yrWZE9DCgNjW18/kRm6u3lwLzpPu490mdZZCktTKUFuHkbwqUoxBe3nMjg9axhld/HHJgcO2Yh
 DRve11iZlsSevq8XE0ltJrzJLaHR2tXZKOxKKF51ekvWa3RgqMPJJaOz6K8SmvUwyJAXNYX7uYp
 7SOMYcZkWbU8yRbqWzDIldnBp14xM4bff8CICQlr7wJbr5OJbBI2xKv1qKA5Z8oJM8SXiZI3FgC
 ho3ibzYt7lUUltF4s1vOm7AJ+HAcWzxrBUpHNIpd/uIw==
X-Zone-Loop: 858553820a6df0b8a69a0b95398a80dff3773ec6285b
x-campaign-type: default
x-transaction-id: 027c6b8a-0bc0-4ee0-95ad-8a0ef39d1dd6
x-swg-uid: 01-db5651b1-e068-42eb-b514-6ec3c40016ac
X-Mailer: Sweego
Message-ID:
 <1797593552.8631fc262581453bbf619ec5b2062170.1a288ecd81c000ddb7@vates.tech>
x-swg-bid: 1797593552.8631fc262581453bbf619ec5b2062170.1a288ecd81c000ddb7
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>
Subject: [PATCH] tools/xl: Don't wait 1 second with "xl create -c"
Date: Fri, 18 Dec 2026 12:31:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.14b.6330a1dab36fd9f2.1a288ecd561.b0d8136d67869af7=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797593552236
X-purgate-ID: tlsNG-33051d/1797593555-6E2D04E9-470D89AE/0/0
X-purgate-type: clean
X-purgate-size: 2050
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.14b.6330a1dab36fd9f2.1a288ecd561.b0d8136d67869af7=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This sleep(1) was a hack meant to deal with cases when xenconsoled
wasn't ready yet, however we're already using another mecanism to wait
for the console to get ready since 373f99d2eaf
("tools/console: introduce --start-notify-fd option for console client")=
=2E

Drop this sleep(1) to reduce the delay to get the console, this effectivel=
y
makes guest started using `xl create -c` boot 1s faster (which can be very
significant on systems capable of launching guests in <1s)=2E

Fixes: 731df78226 ("libxl: libxl_{primary_,}console_exec now take notify_f=
d argument")
Fixes: e01988a3a3 ("xl: do not continue in the child and exec xenconsole i=
n the parent")=2E
Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
Wants backporting=2E

For us, it is related to fixing spurious failures in our CI around
XTF=2E Right now, XTF does xl create -p + xl console + xl unpause=2E
But we observed several cases of xl console to race with xenconsoled
failing the XTF test in the end=2E

One fix would be to use xl create -c instead of the combination of
the 3, but this artificial 1s delay makes each XTF test 1s longer=2E

 tools/xl/xl_vmcontrol=2Ec | 1 -
 1 file changed, 1 deletion(-)

diff --git a/tools/xl/xl_vmcontrol=2Ec b/tools/xl/xl_vmcontrol=2Ec
index 93766f631b=2E=2Ece9265dd7a 100644
--- a/tools/xl/xl_vmcontrol=2Ec
+++ b/tools/xl/xl_vmcontrol=2Ec
@@ -680,7 +680,6 @@ static void autoconnect_console(libxl_ctx *ctx_ignored=
,
=20
     postfork();
=20
-    sleep(1);
     libxl_primary_console_exec(ctx, bldomid, notify_fd, NULL);
     /* Do not return=2E xl continued in child process */
     perror("xl: unable to exec console client");
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.14b.6330a1dab36fd9f2.1a288ecd561.b0d8136d67869af7=---

