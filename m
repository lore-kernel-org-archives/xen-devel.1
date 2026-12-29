Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722E6606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=nfoU/iTW
Received: from list by lists.xenproject.org with outflank-mailman.1552043.1723755 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiTeY-0004bq-JA; Tue, 29 Dec 2026 09:37:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552043.1723755; Tue, 29 Dec 2026 09:37:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiTeY-0004bj-GV; Tue, 29 Dec 2026 09:37:58 +0000
Received: by outflank-mailman (input) for mailman id 1552043;
 Tue, 29 Dec 2026 09:37:57 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c129cd19000ce5a@swg.vates.tech>)
 id 1xiTeX-0004bd-Kv
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 09:37:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiTeW-009Ngu-H6
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 10:37:56 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c129cd19000ce5a@swg.vates.tech>)
 id 6b337f4f-8faa-0a2a0a5109dd-0a2a4506c1a8-28
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 10:37:56 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c129cd19000ce5a@swg.vates.tech>)
 id 6b337f74-3eaf-0a2a45060019-b9ff1c22a6b7-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 10:37:56 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c129cd19000ce5a.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 09:37:51 +0000
Received: from pc-de-corentin.home (88-174-35-129.subs.proxad.net
 [88.174.35.129])
 (Authenticated sender: corentin.oparowski@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 2262F92003E;
 Tue, 29 Dec 2026 09:37:51 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=Qvs/0xaTxm47mVZXk9AQ1gzL+TfZfDCMSvfgf1uXSAk=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=nfoU/iTWfd7tIHchhP+7UoI89Wimmz26h+Cg+MNSBv1dvwjviSKIEbthm6ox3uvcTA+4aqhOt
 bnvEA186r+seQOMp6yR6W2J50K2QY0bXCIbhhp58ssVimcgcgLohzA1O9Yvv84e+E4ywY2mpsjn
 KKTq81srB5xS3IgclrRJUfhNLQeKnRbIQe85N7CIX2XIJ6w7hXdd+4Js739Q7X329wmqemXZUnt
 4SfielbR/diXgtKqk7XUCHqGeHdsRNDKzVGcwoIS5jOpGTdX6DDJVj6LfoyldWxMs6u48BbBZWe
 OI6tY2dNFKRIciIAjfmPwZd0CsxXaHa5zT3d5DCIIpDA==
X-Zone-Loop: e3677e39e742e7ded67f8ca0c13d6e5200791f6b0d90
x-campaign-type: default
x-transaction-id: 31549101-2ba9-4036-ae34-d7a11cbe2b1a
x-swg-uid: 01-2b16973d-0019-469a-a481-e08211009e2a
X-Mailer: Sweego
Message-ID:
 <1798537071.8631fc262581453bbf619ec5b2062170.1a2c129cd19000ce5a@vates.tech>
x-swg-bid: 1798537071.8631fc262581453bbf619ec5b2062170.1a2c129cd19000ce5a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Corentin Oparowski <corentin.oparowski@vates.tech>
To: andrew.cooper3@citrix.com
Cc: dpsmith@apertussolutions.com,
	marmarek@invisiblethingslab.com,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH] efi: Ignore authenticated-write attributes of the SecureBoot variable
Date: Tue, 29 Dec 2026 10:37:43 +0100
In-Reply-To: <aa9b3b9a-4297-49aa-acea-97d4dd5573b7@citrix.com>
References: <aa9b3b9a-4297-49aa-acea-97d4dd5573b7@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.165.ab6765672a9d04b9.1a2c129cac6.b1c2ced70fdcab82=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798537071303
X-purgate-ID: tlsNG-16d1c6/1798537076-FF354099-0F5B40B6/0/0
X-purgate-type: clean
X-purgate-size: 1862
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.165.ab6765672a9d04b9.1a2c129cac6.b1c2ced70fdcab82=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Monday, 12/28/2026, 12:15, Andrew Cooper wrote:
> You must CC the relevant maintainers=2E  See the MAINTAINERS file=2E

Sorry about that, and thanks for adding them=2E I'll Cc them properly
from v2 onwards=2E

> Linux doesn't do any attribute checks, and I can't find anything in the
> spec which makes such a requirement=2E  Indeed, the spec states that
> APPEND_WRITE is the only attribute which will never be returned in
> GetVariables()'s Attributes bitmap, meaning that all 3 of the
> AUTHENTICATED_* states might be=2E

Agreed=2E The strict attribute check comes from cb41b4ce14a9, and I tried
to keep the change minimal by only masking the authenticated-write bits=2E

If there is no objection, for v2 I'd rather drop the attribute check
and follow what Linux does:
 - SecureBoot not found, or a value other than 1: disabled
 - SetupMode =3D=3D 1: disabled
 - otherwise: enabled

> EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS needs a /* Depreciated, removed
> in v2=2E8 */ comment adding to it's definition=2E

Will do in xen/include/efi/efiapi=2Eh=2E

> Linux does check the SetupMode variable (which, confusingly, covers both
> Setup Mode and Audit Mode)=2E  In this mode, variables can be written
> without authentication=2E  SecureBoot mode should be considered off, and
> must not be suggested otherwise to the rest of the system=2E

Right, I'll add a SetupMode check in v2, so Setup Mode and Audit Mode
both report Secure Boot as off=2E

Thanks for the review,
Corentin


-- 
Corentin Oparowski | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - =
Vates solutions

web: https://vates=2Etech
---=Part.165.ab6765672a9d04b9.1a2c129cac6.b1c2ced70fdcab82=---

