Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2B7606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=H6m+CkBO
Received: from list by lists.xenproject.org with outflank-mailman.1521762.1709319 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbfUl-00079g-24; Thu, 10 Dec 2026 14:51:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521762.1709319; Thu, 10 Dec 2026 14:51:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbfUk-00079Z-VR; Thu, 10 Dec 2026 14:51:42 +0000
Received: by outflank-mailman (input) for mailman id 1521762;
 Thu, 10 Dec 2026 14:51:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a260703cac0002bdb@swg.vates.tech>)
 id 1xbfUk-00079T-6i
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 14:51:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbfUj-001nAN-JA
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 15:51:41 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a260703cac0002bdb@swg.vates.tech>)
 id 6b1abc74-bab6-0a2a0a5309dd-0a2a4507e946-38
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 15:51:41 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a260703cac0002bdb@swg.vates.tech>)
 id 6b1abc7d-b4ea-0a2a45070019-b9ff1c238373-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 15:51:41 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a260703cac0002bdb.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 10 Dec 2026 14:51:38 +0000
Received: from [192.168.1.61] (142.220.66.37.rev.sfr.net [37.66.220.142])
 (Authenticated sender: ngoc-tu.dinh@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 4523F81EAB;
 Thu, 10 Dec 2026 15:51:37 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=L0djJREz+K9haNUgPuVr4ovyKehdZFbm0xPJWoC2DpY=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=H6m+CkBO/fk/QG7McbLci7AGkZeIvVPMWlTBOdCsyZXP5WLolt5JUSANBgmyw403Ve79b08rb
 4E+qJ7D/TfmKvUNCX1NzOyl0M62t3XiPYCOr37do4weEGTtdXs0mzl2hZhOZspT+QNgCMfs0I+l
 vombfeGixSBJ/3caL0+oz43WObGDL0rmOzZsnTswE9I5R6GL1sDBhnCQFK432MLRxw3BBOp3i3w
 2N4RrgBg5rbBFk254W0S5Pw1PN758kZTaRXBGD+OQD2hEBZsdiCLr+Eaj/FccFHGwoJJZOiUn0z
 tNvWu7OFPHB0+jIRTnA5WBb7FIJDlmf4XdzXDoROzZaQ==
X-Zone-Loop: af6936d55a37322146c0aae47ebcb4bd3fda356c9a40
x-campaign-type: default
x-transaction-id: 1d597e0c-64ed-44f0-a4bd-e5e2b5135ee1
x-swg-uid: 01-14122041-e6a4-4e75-8ca8-0d5f1767bdbd
X-Mailer: Sweego
Message-ID:
 <1796914298.8631fc262581453bbf619ec5b2062170.1a260703cac0002bdb@vates.tech>
x-swg-bid: 1796914298.8631fc262581453bbf619ec5b2062170.1a260703cac0002bdb
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 10 Dec 2026 15:51:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/2] tools/libs/guest: Keep HVM guest TSC counting
 during live migration
Content-Language: en-US
To: Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>,
 Juergen Gross <jgross@suse.com>
References: <1796910455.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@vates.tech>
 <1796910562.8631fc262581453bbf619ec5b2062170.1a260373d0e0002bdb@vates.tech>
 <1796911097.8631fc262581453bbf619ec5b2062170.1a2603f67060002bdb@vates.tech>
 <a99673b7-e77a-46ad-8093-0d3325bae2bb@vates.tech>
From: Tu Dinh <ngoc-tu.dinh@vates.tech>
In-Reply-To: <a99673b7-e77a-46ad-8093-0d3325bae2bb@vates.tech>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.555.60a1b721630c0dc3.1a260703a1f.1fbb113d4530892c=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796914297376
X-purgate-ID: tlsNG-ef75cf/1796914301-34CCFAE4-E321E1A6/0/0
X-purgate-type: clean
X-purgate-size: 3901
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.555.60a1b721630c0dc3.1a260703a1f.1fbb113d4530892c=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 10/12/2026 15:46, Teddy Astie wrote:
> Le 10/12/2026 =C3=A0 15:00, Tu Dinh a =C3=A9crit=C2=A0:
>> On 10/12/2026 14:52, Teddy Astie wrote:
>>> On live migration, emit an X86_TSC_INFO_V2 record right after the
>>> HVM_CONTEXT record, timestamping (CLOCK_REALTIME) the guest TSC values
>>> sampled by Xen in the context=2E
>>>
>>> On restore, right before loading the HVM context, advance the TSC of=
=20
>>> every
>>> vCPU found in it by the wallclock time elapsed since that snapshot=2E =
=20
>>> As Xen
>>> loads the guest TSC relative to a host TSC sample taken in
>>> XEN_DOMCTL_sethvmcontext, and keeps it running alongside the host TSC=
=20
>>> from
>>> then on (even while the domain is still paused), the guest observes a=
=20
>>> TSC
>>> which kept counting during the migration downtime=2E
>>>
>>
>> This simply breaks whenever the recipient's time is behind the sender=
=2E
>>
>=20
> Nothing good to expect is both hosts are out of sync regardless of this=
=20
> change=2E
>=20
> In all cases (patched and current, pvclock or not), you will have time=
=20
> problems in the guest=2E In Linux, that will e=2Eg translate to MONOTONI=
C=20
> and REALTIME clocks diverging=2E
>=20

Except the current implementation doesn't promise TSC invariance=2E With=
=20
X86_TSC_INFO_V2, if you're declaring invariance and then migrating, then=
=20
you have just broken your own invariance promise=2E

REALTIME/RTC clock jumps after resuming are expected and can be handled=20
by time sync=2E Or you can simply adjust the RTC after resuming=2E TSC jum=
ps=20
are a non-issue if the PVCLOCK_GUEST_STOPPED bit is provided=2E

>>> Adjusting the per-vCPU values rather than setting a single one=20
>>> preserves any
>>> skew the guest may have introduced between its vCPUs (e=2Eg=2E by writ=
ing
>>> MSR_TSC or MSR_TSC_ADJUST)=2E
>>>
>>> If the receiver's wallclock is behind the snapshot, or the record=20
>>> doesn't
>>> match the context, warn and keep the previous behaviour=2E
>>>
>>> The record isn't emitted when saving to a file, as the restore may the=
n
>>> happen arbitrarily later=2E
>>>
>>
>> Wouldn't this imply that VMs with virtual ITSC cannot be suspended
>> (and/or vice versa) without breaking the invariance property?
>>
>=20
> I think that's kind of a open-question, suspend (S3-like) behavior is=20
> not completely clear=2E On real hardware, TSC may freeze, reset or=20
> continue to count (S3_NONSTOP)=2E
>=20
> We can decide to process the "suspend" case like the live migration=20
> case, assuming the timestamp is still meaningful=2E That would emulate a=
=20
> S3_NONSTOP-like behavior=2E And would keep the invariance across longer-=
=20
> term suspend=2E
>=20

I'm talking about Xen suspend rather than S3, since you were talking=20
about emitting records to a file=2E

>>> Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
>>> ---
>>> =C2=A0=C2=A0 tools/libs/guest/xg_sr_common=2Eh=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 4 +
>>> =C2=A0=C2=A0 tools/libs/guest/xg_sr_common_x86=2Ec=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 |=C2=A0 37 +++++++
>>> =C2=A0=C2=A0 tools/libs/guest/xg_sr_common_x86=2Eh=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 |=C2=A0 14 +++
>>> =C2=A0=C2=A0 tools/libs/guest/xg_sr_restore_x86_hvm=2Ec | 121 ++++++++=
+++++++++++=20
>>> ++++
>>> =C2=A0=C2=A0 tools/libs/guest/xg_sr_save_x86_hvm=2Ec=C2=A0=C2=A0=C2=A0=
 |=C2=A0 77 +++++++++++++++
>>> =C2=A0=C2=A0 5 files changed, 253 insertions(+)
>>>
> Teddy



-- 
Ngoc Tu Dinh | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates =
solutions

web: https://vates=2Etech
---=Part.555.60a1b721630c0dc3.1a260703a1f.1fbb113d4530892c=---

