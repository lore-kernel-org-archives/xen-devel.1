Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F4B606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=dq283WuX
Received: from list by lists.xenproject.org with outflank-mailman.1537120.1716770 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAxE-0007Oo-IZ; Thu, 17 Dec 2026 12:51:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537120.1716770; Thu, 17 Dec 2026 12:51:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAxE-0007Og-Fq; Thu, 17 Dec 2026 12:51:28 +0000
Received: by outflank-mailman (input) for mailman id 1537120;
 Thu, 17 Dec 2026 12:51:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@swg.vates.tech>)
 id 1xeAxD-0007Oa-Rw
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:51:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAxD-000hlr-8Z
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:51:27 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@swg.vates.tech>)
 id 6b23dac7-2eae-0a2a0a5409dd-0a2a450abedc-18
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:51:27 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@swg.vates.tech>)
 id 6b23dace-f2d2-0a2a450a0019-b9ff1c23a255-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:51:27 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2840eab4a000b29b.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:51:23 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 73CD99201DA;
 Thu, 17 Dec 2026 12:51:22 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=aNYR2QV5WyRb0jKegPtGoX9r3nhfsTbW5JMAnGuf4V0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=dq283WuXTks8iaeiV1y8cPTVIfcgK6BWobvGlMv7f2Ac1lZ4Cy1+F1IF3EeoGN7ujH+VS9Q3B
 OYQxRb7FKh9NurLtTosJLRDwem0Bm3Fn/cKCE0EMwxWl2GfdmOpn6xjkMOXVNwlyiEFbT37v3Ep
 PN9OJKAvKewDzcD/oNMDmtNil8RYzPnFQxMLZSGTtmSCs783rDK4rq8Fgjx3P/w6KPYLJqOVJj0
 z64rw/H1++aV8d6TFtXiucx3hkwLzHFYqcsgJGsj2flgkc+PB/G4kV+4e+kE7uW3aYMVpXNksbQ
 JbFOtRBoozxaVM0D4rVK/5fOJFWinUCQZAkJQj6FfhDQ==
X-Zone-Loop: 4da2a36eca92d868aca1f0ef6478f44cacaeb03093b7
x-campaign-type: default
x-transaction-id: 1a7850b0-abd2-435b-9548-4e442830173e
x-swg-uid: 01-7b003071-d4d0-45fd-80d8-f83d950dfe05
X-Mailer: Sweego
Message-ID:
 <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
x-swg-bid: 1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>,
	Michal Orzel <michal.orzel@amd.com>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Tamas K Lengyel <tamas@tklengyel.com>
Subject: [PATCH v2 00/12] x86: Reorder CPU policy against max_vcpus + FPU improvements
Date: Thu, 17 Dec 2026 13:51:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.ea.798a3877c48894f3.1a2840ea80e.be999c360343cc87=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797511882773
X-purgate-ID: tlsNG-4011c0/1797511887-597C2CFC-981E5496/0/0
X-purgate-type: clean
X-purgate-size: 3684
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.ea.798a3877c48894f3.1a2840ea80e.be999c360343cc87=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

First patch amends 639de2aafa43 ("x86/fpu: Initialise FTW in
xstate_alloc_save_area()") to use the proper intended FTW state
for "initial state"=2E

Patches 2-8 makes CPU policy immutable once vCPUs are created (as
suggested by Andrew), along with related changes and simplifications
(like being able to size xstate per domain depending on CPU policy)=2E

Latest patches are around fixing some issues around xcr0 handling in Xen=
=2E
Among these is regarding having xcr0 =3D 0 in Xen causing several corner
cases that weren't properly handled=2E

Intel SDM and AMD APM both define xcr0=3D1 (X87) as reset values,
though, Xen was using xcr0=3D3 (X87 | SSE) instead=2E
This can cause issues in case the guest observe this inconsistency [1]=2E

Another issue is that if the guest hasn't done xsetbv yet, the xcr0
value returned by a emulated xgetbv is 0 (as it's a sentinel value for
"xcr0 hasn't been set yet", but is actually not a architecturally
valid one)=2E

There are also some other corner cases with some XCR0 transitions being
improperly handled (e=2Eg X87 | SSE -> X87 | PKRU), fortunately without
security implications=2E

Finally, use FXSAVE/FXRSTOR instead of XSAVE/XRSTOR whenever possible=2E

A open question is regarding whether or not we want to forbid xcr0 =3D=3D =
0
in Xen=2E By reordering the series, we can try to always have
(xcr0 =3D=3D 0) =3D=3D !guest_has_xsave, but that would invalidate some
simplifications=2E

[1] https://github=2Ecom/unikraft/unikraft/pull/2020

This series is significantly different from v1=2E
v1: https://lore=2Ekernel=2Eorg/xen-devel/1797263409=2E8631fc262581453bbf6=
19ec5b2062170=2E1a2753f41b4000a182@vates=2Etech/

Teddy Astie (12):
  x86/fpu: Correct FTW initial state
  tools/libxl: Set a new domain's CPU policy before creating its vCPUs
  libs/guest: Size the PV restore vCPU state once the vCPUs exist
  tools/libxl: Create a restored domain's vCPUs once its CPU policy is
    set
  x86/domctl: Refuse to change the CPU policy once vCPUs exist
  x86: Don't update existing vCPUs when the CPU policy is set
  x86/mem_sharing: Refuse to fork into a domain which already has vCPUs
  x86/xstate: Size a vCPU's XSAVE area from its domain's CPU policy
  x86/xstate: Save and reload the FPU state when XSETBV enables
    components
  x86/xstate: Start vCPUs with XCR0 at its #RESET value
  x86/xstate: Drop the fallbacks for a vCPU with xcr0 =3D=3D 0
  x86/i387: Use FXSAVE/FXRSTOR for vCPUs using only x87/SSE state

 CHANGELOG=2Emd                            |   2 +
 tools/libs/guest/xg_sr_restore_x86_pv=2Ec |  48 +++++--
 tools/libs/light/libxl_create=2Ec         |   9 +-
 tools/libs/light/libxl_dom=2Ec            | 167 ++++++++++++++----------
 tools/libs/light/libxl_internal=2Eh       |   6 +
 xen/arch/x86/domain=2Ec                   |  21 ++-
 xen/arch/x86/domctl=2Ec                   |  75 ++++++++---
 xen/arch/x86/hvm/hvm=2Ec                  |  33 ++++-
 xen/arch/x86/i387=2Ec                     |  76 +++++++++--
 xen/arch/x86/include/asm/xstate=2Eh       |  10 +-
 xen/arch/x86/mm/mem_sharing=2Ec           |   7 +
 xen/arch/x86/xstate=2Ec                   |  91 +++++++------
 xen/include/public/domctl=2Eh             |   3 +
 13 files changed, 369 insertions(+), 179 deletions(-)

--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.ea.798a3877c48894f3.1a2840ea80e.be999c360343cc87=---

