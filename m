Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A241606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cPn5QJAm
Received: from list by lists.xenproject.org with outflank-mailman.1526839.1711852 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPxb-0008FG-PX; Sat, 12 Dec 2026 16:28:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526839.1711852; Sat, 12 Dec 2026 16:28:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPxb-0008F9-KM; Sat, 12 Dec 2026 16:28:35 +0000
Received: by outflank-mailman (input) for mailman id 1526839;
 Sat, 12 Dec 2026 16:28:34 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPxa-0008EF-Eg
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:28:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPxZ-009kGz-Rv
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:28:33 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d75c1-2eae-0a2a0a5409dd-0a2a450bb82e-42
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:28:33 +0100
Received: from [109.224.244.30] (helo=mail-24430.protonmail.ch)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d7631-b7e8-0a2a450b0019-6de0f41e4a6b-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:28:33 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797092913; x=1797352113;
	bh=45KeSkJfJ1CSeq28RlNWpdkdYC3C7pF2l3YI6lhzqrk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cPn5QJAmSSB/3LfX5KGBH9VEH6y9JlRuFHGNYbgYYOZqpvJTFw2ON7Wbvo7KPo6Kc
	 u5IbhQ3hrK48Rxcsx+sGeYmEiu3dat7kp+ZOt5vvYcTO2gNUt7Hm7dXcLsjznyhYpF
	 B8pqhmGCE9helYjIpHpxNMjcqHDvVTj0WQQ0wU9cjkmm+RI3NhAs8VMVoaCRSN6g2B
	 0ghmIragxIGm7P/w+T5dRdhbO7ETOQff1c8I/chk/L0HtRO0pgWKTGqcXXOTYqek2N
	 /nDlIic+lHXUCqGSa7OghtcgP3+zZGcwUD26uc2gtz8KL/LCR31Vff/jPObmb51Vw8
	 YWllGhlGueEcg==
Date: Sat, 12 Dec 2026 08:18:12 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>, security@xenproject.org
Subject: [RFC PATCH 2/2] tools/xenstored: clear conn->in in domain_conn_reset()
Message-ID: <179706346249.2832069.1753161368960051077@proton.me>
In-Reply-To: <179706346248.2832069.3370258683460011985@proton.me>
References: <179706346248.2832069.3370258683460011985@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: ab80b8730e6899d3e361f5c425b91b0aa18a95f1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1797092913-A84CB9EA-1A8FECAA/0/0
X-purgate-type: clean
X-purgate-size: 1592
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

domain_conn_reset() frees conn->in but leaves the pointer set. If the
domain had sent part of a request when it is introduced again,
handle_input() later sees a non-NULL conn->in and copies the next bytes
from the ring into the freed buffer. ignore_connection() already clears
the pointer after freeing it.

XS_INTRODUCE of an already introduced domain is privileged, so on its
own this needs the toolstack to re-introduce a live domain. Together
with the reference leak in do_release() fixed by the previous patch it
was reachable from a guest soft reset with a stubdomain attached.

Fixes: cc0612464896 ("xenstore: add small default data buffer to internal s=
truct")
---
This is an RFC without a Signed-off-by: line. It comes from a
pseudonymous contributor who can't certify the DCO, so it can't be
applied as is. If the fix looks right, could a maintainer please take it
over under their own name? An AI coding assistant prepared the patch and
the harness. The details are in the cover letter.

 tools/xenstored/domain.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/xenstored/domain.c b/tools/xenstored/domain.c
index 055d82140b..793605a42d 100644
--- a/tools/xenstored/domain.c
+++ b/tools/xenstored/domain.c
@@ -1071,6 +1071,7 @@ static void domain_conn_reset(struct domain *domain)
 =09conn_free_buffered_data(conn);
=20
 =09talloc_free(conn->in);
+=09conn->in =3D NULL;
=20
 =09domain->interface->req_cons =3D domain->interface->req_prod =3D 0;
 =09domain->interface->rsp_cons =3D domain->interface->rsp_prod =3D 0;
--=20
2.43.0



