Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AB3606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 04:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=afefbs6x2re67fwgwwtit75uzu.protonmail2 header.b=C6wa+ttW
Received: from list by lists.xenproject.org with outflank-mailman.1525865.1711609 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFB9-0006tM-H0; Sat, 12 Dec 2026 04:57:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525865.1711609; Sat, 12 Dec 2026 04:57:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFB9-0006t8-Cy; Sat, 12 Dec 2026 04:57:51 +0000
Received: by outflank-mailman (input) for mailman id 1525865;
 Sat, 12 Dec 2026 04:57:50 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcFB8-0006rw-Hn
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 04:57:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcFB7-006wZ3-TX
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 05:57:49 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd410-bab6-0a2a0a5309dd-0a2a450a9912-18
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:57:49 +0100
Received: from [79.135.106.99] (helo=mail-10699.protonmail.ch)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd44d-f2d2-0a2a450a0019-4f876a639fb1-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:57:49 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=afefbs6x2re67fwgwwtit75uzu.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=afefbs6x2re67fwgwwtit75uzu.protonmail2; t=1797051469;
	x=1797310669; bh=3ktgOLLQovD4fVBQvGhDP/vslEnXqnIU/e9mNdXagnw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=C6wa+ttWl7ocRKlf6LKU16Q5Xjm4RLHDKOrt7f1MCIqWKmrgOPvU8zrX2yLmCZ2ER
	 E0c0EsekT5SbKt9OBREVUwDfyNHJFweQEvKhXdR/KXIHBJdckU3s9YavXCODB0DOB3
	 cuoBglW2aQb9RBCt4eGgd1Nru9khn8vHDAol2qzcpG08bg98D29BbamTc9Z5Bj+aGF
	 e5UJ4fp+WfyEMGXhxU9mRUCrs+4DvqyQ86gv4Nb39lzubclp0+49y56JMHFeRwhvBC
	 ZhBh9F+uGhZjnw7rZGO+Yjt3vpn7Futatn5gN+sPITfqmO5Z/ORum/nvge9uOr7uPy
	 MOjCIajT0SHdg==
Date: Fri, 11 Dec 2026 20:47:22 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>
Subject: [RFC PATCH] tools/xenstored: fix NULL dereference for DOMID_ANY from socket clients
Message-ID: <179702203767.2146074.10639093054612052308@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 3312558634da2b3fb4b247e7f871a518d4b144e2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-4011c0/1797051469-518C5CFC-AD4C6877/0/0
X-purgate-type: clean
X-purgate-size: 1276
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

domain_alloc_permrefs() checks the DOMID_ANY feature via
conn->domain->features. Socket connections have no struct domain, so
any XS_SET_PERMS with a DOMID_ANY entry sent over the Unix socket
crashes xenstored. Use feature_available(), which handles socket
connections already.

Fixes: 42aeed3b533b ("tools/xenstored: add support for "all domains" node p=
ermission")
---
Note: anonymous RFC without a Signed-off-by: line, so it cannot be
applied as is. A maintainer is welcome to take it over under their own
sign-off.
 tools/xenstored/domain.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/xenstored/domain.c b/tools/xenstored/domain.c
index 372523a..421b7ab 100644
--- a/tools/xenstored/domain.c
+++ b/tools/xenstored/domain.c
@@ -1811,8 +1811,8 @@ int domain_alloc_permrefs(const struct connection *co=
nn,
 =09for (i =3D 0; i < perms->num; i++) {
 =09=09domid =3D perms->p[i].id;
 =09=09if (domid =3D=3D DOMID_ANY) {
-=09=09=09if (!(conn->domain->features &
-=09=09=09      XENSTORE_SERVER_FEATURE_DOMID_ANY))
+=09=09=09if (!feature_available(conn,
+=09=09=09=09=09       XENSTORE_SERVER_FEATURE_DOMID_ANY))
 =09=09=09=09perms->p[i].perms |=3D XS_PERM_IGNORE;
 =09=09=09continue;
 =09=09}
--=20
2.43.0



