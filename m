Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E668606A687
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bQykF0hW
Received: from list by lists.xenproject.org with outflank-mailman.1535173.1716205 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdvYi-0000dj-4G; Wed, 16 Dec 2026 20:25:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535173.1716205; Wed, 16 Dec 2026 20:25:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdvYi-0000dc-1d; Wed, 16 Dec 2026 20:25:08 +0000
Received: by outflank-mailman (input) for mailman id 1535173;
 Wed, 16 Dec 2026 20:25:06 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bp@alien8.de>) id 1xdvYf-0000dW-Ry
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 20:25:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdvYf-002Uon-7T
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 21:25:05 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bp@alien8.de>)
 id 6b22f354-8faa-0a2a0a5109dd-0a2a4501c8e0-34
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 21:25:05 +0100
Received: from [65.109.113.108] (helo=mail.alien8.de)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bp@alien8.de>)
 id 6b22f3a0-5bcc-0a2a45010019-416d716ccfd8-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 21:25:05 +0100
Received: from localhost (localhost.localdomain [127.0.0.1])
 by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0C9A240E01B4; 
 Wed, 16 Dec 2026 20:25:04 +0000 (UTC)
Received: from mail.alien8.de ([127.0.0.1])
 by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id UNUHZ9G92FbN; Wed, 16 Dec 2026 20:25:01 +0000 (UTC)
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
 id 00BA840E021D; Wed, 16 Dec 2026 20:25:00 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=alien8 header.d=alien8.de header.i="@alien8.de" header.h="Date:From:To:Cc:Subject:References:In-Reply-To"
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797452701; bh=URVNjfsls3XjTxIp1pnnRZ+pLrdUPwcc5tJ5h1ix+3Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bQykF0hWMtUegribgsqZrxKqbr0ESks+9puDTCKcu0K4RVYtpDn6EY/Hjnp5Ktf40
	 iLiKRrZSkZ0q9RyyOHDqtt3Jjl3irAyv0iMW/Y+rBXLdnYQbMFzzjf6OGwr1V9t78Z
	 nN37rQkZeXc8YbzyEuBJ7aB2FjEZzJtBzgl/WE07oxOeye+Q7xhPhUxDfColMAW6Qm
	 DInZ7AcS+w3UX0NKit4gQVmONNaAXfPEt+wQ2bru6a1UQ1Q3qRaqUtZ7vdxm4WPPCb
	 KGq581bAaIpMFHwXW8TJnfnj0l2CQxyEXeEkrdw2ZjAiwRkvaq1pYPUPcIFrFonUHt
	 lcHBnD89UIuNUWbPLtF72tYnkZF69/H3rSD3N21/ILX+dFtpj2PrPUBtWiw0CuNYIm
	 CnECfrTyrIvM2rYRQ7+pCZuANOgdLWedU4PjNrf9/LwhuHdZPzbig6fGjcLW9TasgV
	 f8ig+hfMuDlbWUzp7m4qHKuTZQ52L/C1oVl67K6CsqTyBoRqqFa6jpQ0ydjNm/9cCL
	 XmpnS7yG7PVQr70+uCRhBwZ1Un1gcF/NDpEJF70vXZdPbwZAqHsxcZF9LHsS2+ksNs
	 +mv0XA6mbhQsUWVVtPUIqm9w/om0BMTml/R2KrWPk2yatWeswzwLWXfqcvd9N1FdGZ
	 hB25SgDFNXc4Rvro+LvxGZP4=
Date: Wed, 16 Dec 2026 20:25:00 +0000
From: Borislav Petkov <bp@alien8.de>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Sean Christopherson <seanjc@google.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"K. Y. Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Juergen Gross <jgross@suse.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org,
	linux-coco@lists.linux.dev, kvm@vger.kernel.org,
	linux-hyperv@vger.kernel.org, virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org, xen-devel@lists.xenproject.org,
	Michael Kelley <mhklinux@outlook.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Nikunj A Dadhania <nikunj@amd.com>,
	Thomas Gleixner <tglx@linutronix.de>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
Message-ID: <20261216202500.GAayLznB8JjUQS647o@fat_crate.local>
References: <20260806233609.212337-1-seanjc@google.com>
 <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com>
 <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
 <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
X-purgate-ID: tlsNG-d62444/1797452705-BC8E15FD-65DEA997/0/0
X-purgate-type: clean
X-purgate-size: 426
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:32:05AM -0800, Dave Hansen wrote:
> I honestly can't think of another way forward. Maybe Thomas or Boris has
> some other ideas.

Looking at how overworked we all are, I don't see any solution besides
splitting this. I have had Sean's series on my to-review list for a while now
and it just keeps getting pushed back by other urgent sh*t.

Unfortunately, I don't have a better idea here...

