Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60139606A323
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=jZ1hpb85
Received: from list by lists.xenproject.org with outflank-mailman.1521052.1708579 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaW1-00053q-H0; Thu, 10 Dec 2026 09:32:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521052.1708579; Thu, 10 Dec 2026 09:32:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaW1-00053j-ES; Thu, 10 Dec 2026 09:32:41 +0000
Received: by outflank-mailman (input) for mailman id 1521052;
 Thu, 10 Dec 2026 09:32:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25f4c1f00000a907@swg.vates.tech>)
 id 1xbaW0-00053d-6l
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:32:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbaVz-0019i1-4X
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:32:39 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25f4c1f00000a907@swg.vates.tech>)
 id 6b1a71b3-2eae-0a2a0a5409dd-0a2a4501ccb0-8
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:32:39 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25f4c1f00000a907@swg.vates.tech>)
 id 6b1a71b6-5bcc-0a2a45010019-b9ff1c228ac1-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:32:38 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25f4c1f00000a907.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 10 Dec 2026 09:32:33 +0000
Received: from [192.168.1.61] (142.220.66.37.rev.sfr.net [37.66.220.142])
 (Authenticated sender: ngoc-tu.dinh@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 230C181DED;
 Thu, 10 Dec 2026 10:32:33 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=JdM54W0gRHckggFkJXkdpTEyx5AnVmfKy4GhLm08WvY=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=jZ1hpb85XO8varq4R6SKaYIk2VDyI3PsvPiqa95qtvO6sHRM9EhSmKhFM0tQTfrZ6UHLKt9eY
 tcZayabj1IWoz6uK2ggIo8RpNqUYoC+/LA7y1h/12ebJAdS7Feyr5GHi1Vqig0jctFD/Z8A7z3o
 uTBLQk9+N2iJ+037t4su6rttqJqi77r7L6pfhTuI7kR5XoTDymN/XJXikWmwK20GiEi7+Wkl9v0
 g1ArNzGxXRPHMHr3B/tJbZ6iqeq2jl2FXkUUjoyFI7+H8qbWzF/56WUHK+DEzMTZ9L3k5Zpk1NZ
 i3DFuXrSUMnbTdKzoUIdst4Cnx0ewvvGjAKc5OJbNQeQ==
X-Zone-Loop: ae49b091b714232f4843735b09c380580b60e9a74c90
x-campaign-type: default
x-transaction-id: 53ebc1b5-85e5-4f5e-b275-97eff2a26332
x-swg-uid: 01-7b5af448-5d11-485c-84c3-0a68f0610780
X-Mailer: Sweego
Message-ID:
 <1796895153.8631fc262581453bbf619ec5b2062170.1a25f4c1f00000a907@vates.tech>
x-swg-bid: 1796895153.8631fc262581453bbf619ec5b2062170.1a25f4c1f00000a907
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 10 Dec 2026 10:32:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] xen/domain: fix domain_pause() and
 domain_unpause()
Content-Language: en-US
To: Jan Beulich <jbeulich@suse.com>, =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?=
 <jgross@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261204071523.369318-1-jgross@suse.com>
 <20261204071523.369318-2-jgross@suse.com>
 <01fdc31a-81ca-4746-9aa9-a82f3d19768c@suse.com>
 <4df77025-33df-4dfa-bc1a-90d28b4525dd@suse.com>
 <b5b9203d-e1cb-4fec-886f-da0fac194aad@suse.com>
From: Tu Dinh <ngoc-tu.dinh@vates.tech>
In-Reply-To: <b5b9203d-e1cb-4fec-886f-da0fac194aad@suse.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.528.4b6f062566ad7fb1.1a25f4c1ca3.37993c3f3125c4c=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796895153316
X-purgate-ID: tlsNG-d62444/1796895158-BECD35FD-A1F22D44/0/0
X-purgate-type: clean
X-purgate-size: 4456
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.528.4b6f062566ad7fb1.1a25f4c1ca3.37993c3f3125c4c=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 10/12/2026 08:54, Jan Beulich wrote:
> On 09=2E12=2E2026 16:01, J=C3=BCrgen Gro=C3=9F wrote:
>> On 09=2E12=2E26 14:50, Jan Beulich wrote:
>>> On 04=2E12=2E2026 08:15, Juergen Gross wrote:
>>>> @@ -1624,17 +1625,25 @@ int vcpu_unpause_by_systemcontroller(struct v=
cpu *v)
>>>>    static void _domain_pause(struct domain *d, bool sync)
>>>>    {
>>>>        struct vcpu *v;
>>>> +    bool pause;
>>>>   =20
>>>> +    spin_lock(&d->pause_lock);
>>>> +
>>>> +    pause =3D !atomic_read(&d->pause_count);
>>>>        atomic_inc(&d->pause_count);
>>>> +    if ( pause )
>>>> +        arch_domain_pause(d);
>>>
>>> Why / how is it safe to pull this call ahead of the pausing of the vCP=
U-s?
>>> The freezing done in Viridian code needs to happen after vCPU-s were p=
aused,
>>> aiui=2E
>>
>> This would mean that today's use cases of domain_pause_nosync are wrong=
=2E
>=20
> I'm inclined to think that the freeze/thaw is bogus for the nosync varia=
nts=2E
> See also the other related thread [1] ("guest clock drift with viridian =
and
> hap=3D1")=2E So perhaps you and Tu want to sync on the overall changes b=
eing
> done here=2E
>=20

Thanks, I haven't noticed this series until now=2E

The freeze/thaw functions are currently basically just hooks to alert=20
other subsystems of the corresponding events as the VM is suspended by=20
domain_pause_*=2E Currently, the hooks are only used by the Viridian=20
subsystem, other clocks don't pause when e=2Eg=2E hap_track_dirty_vram() i=
s=20
executing=2E

As the Hyper-V TLFS has pointed out, Viridian time should only be=20
suspended during explicit pauses and not during normal operation=2E So=20
perhaps we can use a similar policy to other clocks here and only call=20
the freeze/thaw hooks during explicit pause events, which in case of=20
Xen, are:

- Guest pause/unpause via the toolstack
- Guest suspend/resume/S3
- (Maybe) host S3

>>>> -    for_each_vcpu ( d, v )
>>>> -        vcpu_sleep_nosync(v);
>>>> +    spin_unlock(&d->pause_lock);
>>>> +
>>>> +    if ( pause )
>>>> +        for_each_vcpu ( d, v )
>>>> +            vcpu_sleep_nosync(v);
>>>>   =20
>>>> +    /* Wait might be needed even if already paused, could have been =
nosync=2E */
>>>>        if ( sync )
>>>>            for_each_vcpu ( d, v )
>>>>                vcpu_wait_sleep(v);
>>>
>>> A badly behaving toolstack can try to race an unpause with a pause it =
did
>>> also issue=2E Since both _domain_pause_by_systemcontroller() and
>>> domain_unpause_by_systemcontroller() handle ->controller_pause_count a=
head
>>> of their calls to _domain_pause() / domain_unpause(), that also isn't
>>> prevented there=2E Hence I'm not quite sure if dropping the lock early=
 is
>>> actually correct=2E
>>
>> Do we really need to expect a bad toolstack?
>=20
> Imo we should not knowingly allow bad toolstack behavior to go through /
> affect the hypervisor=2E
>=20
>> Anyway I fail to see what bad could happen here=2E An unpause waking up=
 the
>> vcpus and a successive concurrent pause are not destructive here, as th=
e
>> vcpu_wake() from the unpause will NOT wakeup the vcpu if the pause has
>> incremented to unpause already (see above)=2E
>=20
> Hmm, yes, both vcpu_wake() and vcpu_sleep_nosync_locked() holding the
> scheduler lock (the former around the vcpu_runnable() check) should be
> sufficient to prevent problems here=2E
>=20
>>>> @@ -1651,10 +1660,19 @@ void domain_pause_nosync(struct domain *d)
>>>>    void domain_unpause(struct domain *d)
>>>>    {
>>>>        struct vcpu *v;
>>>> +    bool unpause;
>>>> +
>>>> +    spin_lock(&d->pause_lock);
>>>> +
>>>> +    ASSERT(atomic_read(&d->pause_count));
>>>> +    atomic_dec(&d->pause_count);
>>>> +    unpause =3D !atomic_read(&d->pause_count);
>>>
>>> Use atomic_dec_return()?
>> Regarding the next patch I didn't bother=2E :-)
>=20
> I see; I hadn't looked at the other patch yet when writing the comment=
=2E
>=20
> Jan
>=20
> [1] https://lists=2Exen=2Eorg/archives/html/xen-devel/2026-12/msg00551=
=2Ehtml
>=20



-- 
Ngoc Tu Dinh | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates =
solutions

web: https://vates=2Etech
---=Part.528.4b6f062566ad7fb1.1a25f4c1ca3.37993c3f3125c4c=---

