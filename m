Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7672E606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YIw6JtGN
Received: from list by lists.xenproject.org with outflank-mailman.1526314.1711733 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcKbX-0006Gz-2e; Sat, 12 Dec 2026 10:45:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526314.1711733; Sat, 12 Dec 2026 10:45:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcKbW-0006Gs-Vy; Sat, 12 Dec 2026 10:45:26 +0000
Received: by outflank-mailman (input) for mailman id 1526314;
 Sat, 12 Dec 2026 10:45:25 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <BATV+5439fcaff18475848614+8511+infradead.org+dwmw2@desiato.srs.infradead.org>)
 id 1xcKbT-0006Gk-FP
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 10:45:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcKbS-008keK-No; Sat, 12 Dec 2026 11:45:22 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <BATV+5439fcaff18475848614+8511+infradead.org+dwmw2@desiato.srs.infradead.org>)
 id 6b1d25b3-e002-0a2a0a5209dd-0a2a4504d94e-22
 for <multiple-recipients>; Sat, 12 Dec 2026 11:45:22 +0100
Received: from [90.155.92.199] (helo=desiato.infradead.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <BATV+5439fcaff18475848614+8511+infradead.org+dwmw2@desiato.srs.infradead.org>)
 id 6b1d25c1-b57f-0a2a45040019-5a9b5cc7e532-3
 for <multiple-recipients>; Sat, 12 Dec 2026 11:45:21 +0100
Received: from [2001:8b0:10b:5:9bf6:bb8e:70c7:4677] (helo=ehlo.thunderbird.net)
 by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xcKbO-00000003OyH-2hxx; Sat, 12 Dec 2026 10:45:18 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=desiato.20200630 header.d=infradead.org header.i="@infradead.org" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:References:In-Reply-To:Subject:CC:To:From:Date"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Message-ID:References:In-Reply-To:Subject:CC:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=tMGJZzw0OJkA0Lx8eGJZR4wrt2BgO4sZZtijE046PXM=; b=YIw6JtGNPo5+ek2KEu9hiyG9KO
	H+O8IYa6pPzIKuXZC4S2bTHSOI9R3WZDodJe69k7TNzQWhr65pMBFZAGx6n34evm+B01zTN3Ys+gF
	djO9Ka6bcqzpdEPkNP3G3+C5mxun+iQJFst2Xt1eX3+R1hALfIuHBuiCUl1abdyiEQraaFFRD+BXr
	F2u2QSKqeH2ZDRWSPXYUplOnt/LN+Lmupa12H+4ve4KSwVneBjcU6MK+EvQ8DiD8LhqlrjDfaA3VX
	kKautrH5ceyzoYP0kK+kFwYfoSoNGPga57R4lkn2hezj0FfVjsgQruKd+c8VMYZ/1VjiLhzCssDZK
	1SYeg15Q==;
Date: Sat, 12 Dec 2026 10:45:15 +0000
From: David Woodhouse <dwmw2@infradead.org>
To: Paolo Bonzini <pbonzini@redhat.com>
CC: kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
 xen-devel@lists.xenproject.org, x86@kernel.org,
 Sean Christopherson <seanjc@google.com>, Paul Durrant <paul@xen.org>,
 Vitaly Kuznetsov <vkuznets@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Juergen Gross <jgross@suse.com>,
 Boris Ostrovsky <boris.ostrovsky@oracle.com>,
 Jonathan Cameron <jic23@kernel.org>,
 Sascha Bischoff <Sascha.Bischoff@arm.com>, Marc Zyngier <maz@kernel.org>,
 Joey Gouly <joey.gouly@arm.com>, Jack Allister <jalliste@amazon.com>,
 Dongli Zhang <dongli.zhang@oracle.com>, joe.jin@oracle.com,
 David Woodhouse <dwmw@amazon.co.uk>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v13_10/26=5D_KVM=3A_x86=3A_Re-s?=
 =?US-ASCII?Q?ynchronize_TSC_after_KVM=5FSET=5FTSC=5FKHZ?=
User-Agent: K-9 Mail for Android
In-Reply-To: <20261212101506.1373079-1-pbonzini@redhat.com>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-11-dwmw2@infradead.org> <20261212101506.1373079-1-pbonzini@redhat.com>
Message-ID: <7B7A6917-12E7-45B4-BB89-572D388B9135@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by desiato.infradead.org. See http://www.infradead.org/rpr.html
X-purgate-ID: tlsNG-ebf023/1797072322-50EDEB50-7A43F5D2/0/0
X-purgate-type: clean
X-purgate-size: 1216
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12 December 2026 10:15:05 GMT, Paolo Bonzini <pbonzini@redhat=2Ecom> wro=
te:
>On Wed, 11 Nov 2026 10:09:06 -0800, David Woodhouse wrote:
>> The arithmetic corners =E2=80=94 a tuple sampled just before a sibling =
opens a
>> newer generation, the wrap-safe matching window, the zero clamp for an
>> unrun vCPU forced onto a younger generation =E2=80=94 are documented wh=
ere
>> they live, in __kvm_synchronize_tsc_at()=2E The virtual_tsc_mult/shift
>> pair is still published non-atomically, exactly as it always was=2E A
>> KVM_GET_CLOCK issued before the resulting masterclock update is
>> serviced still returns the correct time: the masterclock snapshot is
>> self-consistent, and the ns it yields is independent of the guest
>> frequency it encodes=2E
>
>This is 1000% Claudish=2E

There's probably *some* Claudish in there yes, from the rebasing and sashi=
ko feedback=2E Not everything is from 2023=2E And I'm probably a little bli=
nd to it=2E

And honestly, I read some of my original 2023 messages about kvmclock with=
 today's brain and I'm still slightly lost=2E A lot of it is just hard to p=
age back in either way=2E As I said, I'll do another pass on the messages=
=2E


