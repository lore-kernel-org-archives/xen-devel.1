Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEFF606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=IHZUICUk
Received: from list by lists.xenproject.org with outflank-mailman.1551625.1723331 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi7Jy-000716-2Y; Mon, 28 Dec 2026 09:47:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551625.1723331; Mon, 28 Dec 2026 09:47:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi7Jx-00070z-WF; Mon, 28 Dec 2026 09:47:14 +0000
Received: by outflank-mailman (input) for mailman id 1551625;
 Mon, 28 Dec 2026 09:47:12 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc0becce0005ffa@swg.vates.tech>)
 id 1xi7Jv-00070t-NF
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 09:47:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi7Ju-001ish-0l
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:47:10 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc0becce0005ffa@swg.vates.tech>)
 id 6b322ffd-02d0-0a2a0a5309dd-0a2a450589ce-34
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 10:47:09 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc0becce0005ffa@swg.vates.tech>)
 id 6b32301d-6ecc-0a2a45050019-b9ff1c129acd-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 10:47:09 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bc0becce0005ffa.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 09:47:07 +0000
Received: from pc-de-corentin.home (88-174-35-129.subs.proxad.net
 [88.174.35.129])
 (Authenticated sender: corentin.oparowski@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id E0DC1920043;
 Mon, 28 Dec 2026 09:47:06 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=p7sVg2LjtC/8lqLukG6VjD1eWBfhV4ropsLNUcEKz3s=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=IHZUICUkNuYDrP2ZXhEetlNDj8KYRmvujsZtEjgxvpDtc/gMzuNrpIFPSLZKc7DPUbSAxj5xd
 6H4IMkbijO0+cVrtjlJttprs/jEJQvJ4TvA5iP+AreBFw1EhD+vr4NtOtPkmzH8i1uB8qA11qYK
 Jh2C4zkXnOWGoVGJpK7mJjwWQa45ZcDQqStn+fZuAwoElzfvr04XkhG0nkM4+fHbORdnkVqmJaz
 lOipKBjYvN3AKHJkICKbAuk00mcDWr6w2tOSqn9TOlgoV6L0XBxqqBPDfHH367sqEV8fSHjEwQG
 29z+vMxrGv3glu3MwR4JPgyM9HnY8wHJq7qqyL09YExw==
X-Zone-Loop: 17efa89801f542e427d27d3e9e0df5edbf4ced88dfa1
x-campaign-type: default
x-transaction-id: 9abe026a-7979-4065-9da4-46ba6bbdd5fe
x-swg-uid: 01-f482c009-3e77-46d0-941e-9f2b528563ab
X-Mailer: Sweego
Message-ID:
 <1798451227.8631fc262581453bbf619ec5b2062170.1a2bc0becce0005ffa@vates.tech>
x-swg-bid: 1798451227.8631fc262581453bbf619ec5b2062170.1a2bc0becce0005ffa
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Corentin Oparowski <corentin.oparowski@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Corentin Oparowski <corentin.oparowski@vates.tech>
Subject: [PATCH] efi: Ignore authenticated-write attributes of the SecureBoot variable
Date: Mon, 28 Dec 2026 10:46:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.135.9f7e85f7e0a45e9a.1a2bc0be9ab.ac6ad20df21de710=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798451227052
X-purgate-ID: tlsNG-c201ff/1798451229-0AD420FD-AF66673B/0/0
X-purgate-type: clean
X-purgate-size: 2795
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.135.9f7e85f7e0a45e9a.1a2bc0be9ab.ac6ad20df21de710=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The Secure Boot state is given by the value of the SecureBoot variable, but
init_secure_boot_mode() only trusts a value of 0 (disabled) if the
attributes are exactly BOOTSERVICE_ACCESS | RUNTIME_ACCESS, as listed in
the UEFI specification=2E  Otherwise it assumes Secure Boot is enabled=2E

Some old firmware additionally sets EFI_VARIABLE_AUTHENTICATED_WRITE_ACCES=
S
on SecureBoot, so Xen wrongly assumes that Secure Boot is enabled=2E  Test=
ed
on a Dell Latitude E6430 (attributes 0x16, size 1, value 0 with Secure Boo=
t
disabled in the firmware setup); other old firmware may be affected too=2E

The authenticated-write attributes only control who can write a variable:
they make it harder to forge, not easier, and say nothing about the Secure
Boot state=2E  Mask them before the check=2E  This covers both the
counter-based attribute seen here, which UEFI 2=2E7 (section 8=2E2) deprec=
ates,
and its time-based replacement, which has not been seen on SecureBoot but
is equally harmless=2E

Any other unexpected attribute still results in Secure Boot being assumed
enabled=2E  This includes NON_VOLATILE, as the firmware recreates SecureBo=
ot
on each boot and a persistent variable could have been planted=2E  A value=
 of
1 is still always treated as enabled=2E

Fixes: cb41b4ce14a9 ("efi: Add a function to check if Secure Boot mode is =
enabled")
Signed-off-by: Corentin Oparowski <corentin=2Eoparowski@vates=2Etech>
---
 xen/common/efi/boot=2Ec | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/xen/common/efi/boot=2Ec b/xen/common/efi/boot=2Ec
index 345dcc0bd4=2E=2E13e985e3d5 100644
--- a/xen/common/efi/boot=2Ec
+++ b/xen/common/efi/boot=2Ec
@@ -976,6 +976,15 @@ static void __init init_secure_boot_mode(void)
=20
     status =3D efi_rs->GetVariable(str_SecureBoot, &gv_uuid, &attr, &size=
, &data);
=20
+    /*
+     * Some old firmware (e=2Eg=2E Dell Latitude E6430, 2012) also set th=
e
+     * AUTHENTICATED_WRITE_ACCESS attribute on SecureBoot (deprecated,
+     * see UEFI 2=2E7 section 8=2E2): it only restricts writes, so ignore
+     * authenticated-write bits=2E
+     */
+    attr &=3D ~(EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS |
+              EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS);
+
     if ( status =3D=3D EFI_NOT_FOUND ||
          (status =3D=3D EFI_SUCCESS &&
           attr =3D=3D (EFI_VARIABLE_BOOTSERVICE_ACCESS |
--=20
2=2E47=2E3



-- 
Corentin Oparowski | Vates XCP-ng Intern

XCP-ng & Xen Orchestra - Vat=
es solutions

web: https://vates=2Etech
---=Part.135.9f7e85f7e0a45e9a.1a2bc0be9ab.ac6ad20df21de710=---

