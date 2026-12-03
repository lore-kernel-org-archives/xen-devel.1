Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE745606A686
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=HTYw2xiw
Received: from list by lists.xenproject.org with outflank-mailman.1512755.1704691 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZA4B-0002cJ-GC; Thu, 03 Dec 2026 16:53:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512755.1704691; Thu, 03 Dec 2026 16:53:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZA4B-0002cC-DO; Thu, 03 Dec 2026 16:53:55 +0000
Received: by outflank-mailman (input) for mailman id 1512755;
 Thu, 03 Dec 2026 16:53:54 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23cd39eb6000c7df@swg.vates.tech>)
 id 1xZA49-0002bu-RO
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:53:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZA49-00DBER-6O
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 17:53:53 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23cd39eb6000c7df@swg.vates.tech>)
 id 6b119ea0-bab6-0a2a0a5309dd-0a2a450ce6ce-2
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:53:53 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23cd39eb6000c7df@swg.vates.tech>)
 id 6b119ea0-f479-0a2a450c0019-b9ff1c23b0a5-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:53:52 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23cd39eb6000c7df.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 16:53:51 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 603E683368;
 Thu,  3 Dec 2026 17:53:50 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=sWk1FDuucMF/JMqQZ0wvEUyDNMMtWh7JUgFixoAGOgM=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=HTYw2xiwQAyJey1jNW7ca4zxhMKMXjk1QUGWTUCpge2QZ39TjSVrCrZhNiTGQwIF9hvDCCqCc
 Zn7VbGc1RwDKAB1xGMSA5I3BFwyaN+U55P3EuF+oK0V35k3Xg473B+knPKOiMyseX+NXUYyyL+7
 KZ4W6Pe3F8+Q2rMBtjWvwr/G9xRyWh90p6mR1CrkruvM90YqKUNn0yWSTm00HGswRzGzon4BTCs
 SRnpkWai5Xyk3lIog4a0kQesK6lRN5wxqZBXazQNd0/NWYqGPel67cUPbkk5J7XwHf1saknPo67
 TPEx/GHAPpZVhdGeh/zubGm8KgvnerLjNCcboKeLJsmQ==
X-Zone-Loop: d7879b79ead816c02f8ae7c360269c9b17c4866f3ed1
x-campaign-type: default
x-transaction-id: 4d6f1c60-d29b-4a4d-948d-f81e4abca616
x-swg-uid: 01-dc4f67df-8f08-4e13-ba98-8836c8ae204e
X-Mailer: Sweego
Message-ID:
 <1796316831.8631fc262581453bbf619ec5b2062170.1a23cd39eb6000c7df@vates.tech>
x-swg-bid: 1796316831.8631fc262581453bbf619ec5b2062170.1a23cd39eb6000c7df
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 0/4] libxl TPM emulator support
From: Anthony PERARD <anthony.perard@vates.tech>
To: Jason Andryuk <jason.andryuk@amd.com>
Cc: xen-devel@lists.xenproject.org, Jan Beulich <jbeulich@suse.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>, 
 Julien Grall <julien@xen.org>, Andrew Cooper <andrew.cooper3@citrix.com>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Teddy Astie <teddy.astie@vates.tech>, Nick Rosbrook <enr0n@ubuntu.com>, 
 George Dunlap <gwd@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Bertrand Marquis <bertrand.marquis@arm.com>, 
 Michal Orzel <michal.orzel@amd.com>, 
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
In-Reply-To: <20261106231526.482418-1-jason.andryuk@amd.com>
References: <20261106231526.482418-1-jason.andryuk@amd.com>
Date: Thu, 03 Dec 2026 17:53:44 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3a7.94f40277b4c559c6.1a23cd39b98.52f0a5be6671c765=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796316830621
X-purgate-ID: tlsNG-d25034/1796316833-51339A5B-61E8F002/0/0
X-purgate-type: clean
X-purgate-size: 1172
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3a7.94f40277b4c559c6.1a23cd39b98.52f0a5be6671c765=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Jason,

> This patch series adds support to libxl for QEMU to emulate a TPM with
> swtpm as a backend=2E
>=20
> It reworks some ARM TPM support from Stefano to use the auto-started
> swtpm=2E
>=20
> Since ARM uses the TIS interface, I expanded x86 to use either TIS or
> CRB for TPM 2=2E0=2E
>=20
> On Ubuntu 22=2E04 (and probably others), swtpm has an AppArmor policy th=
at
> restricts access to specific paths=2E  Those don't include /var/run/xen=
=2E
> I disabled AppArmor with `sudo aa-complain swtpm`=2E

`swtpm` have options to pass all files as file descriptor, maybe that's
an option to use? Or it's possible that's not going to work on Ubuntu
22=2E04 since you said the option to pass a file for the statefile appear
only in 0=2E7=2E0 (that version of ubuntu seems to have 0=2E6=2E3)=2E

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.3a7.94f40277b4c559c6.1a23cd39b98.52f0a5be6671c765=---

