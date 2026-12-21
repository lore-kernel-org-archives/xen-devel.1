Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD107606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=fMiWlno2
Received: from list by lists.xenproject.org with outflank-mailman.1543827.1719111 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbEf-0004GT-8g; Mon, 21 Dec 2026 11:07:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543827.1719111; Mon, 21 Dec 2026 11:07:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbEf-0004GM-5U; Mon, 21 Dec 2026 11:07:21 +0000
Received: by outflank-mailman (input) for mailman id 1543827;
 Mon, 21 Dec 2026 11:07:19 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a29848c22b0004c70@swg.vates.tech>)
 id 1xfbEd-0004GG-8d
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:07:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbEc-0006p0-I4
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:07:18 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a29848c22b0004c70@swg.vates.tech>)
 id 6b290861-2eae-0a2a0a5409dd-0a2a450cc55c-16
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:07:18 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a29848c22b0004c70@swg.vates.tech>)
 id 6b290866-f479-0a2a450c0019-b9ff1c228f53-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:07:18 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a29848c22b0004c70.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 21 Dec 2026 11:07:14 +0000
Received: from [192.168.1.41] (lfbn-idf1-1-1082-132.w82-125.abo.wanadoo.fr
 [82.125.185.132])
 (Authenticated sender: emmanuel.varagnat@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 28279920197
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:07:14 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=qYpidXLmlQtCFVBJJOIfOuz0jyi7lHiXjNoHhcROf44=;
 h=from:subject:date:message-id:to:mime-version:content-type:in-reply-to:references:feedback-id;
 b=fMiWlno2LgLo+k6DLFs4vJSwBe2r+8sezBbJYBfSyfjCkbhMBEaQbtI9IVV4pTV1e0A/XPWyo
 g/kF1xIv9JLbYcvLmjuXzH8RTPdU/9mfoK5pE+nUIArYUDIUSzJ8/TLh/yMUoKjN2CW9MLsIWZQ
 POcqlhLOVy3hWeGdwpFHrM9vAW4a95vKUvzAGY3NDX62trFl6VghlgTQI1wXNfL44VW8CsEKbQ9
 0CRITKO5AJbkEtb4brCrJS3uZsx8n5jSjZgb/1cezZTI33uWJ7e5+4CKrjvi4l5P4v4La2qQ5Tn
 TO0lWu/WX75z7E3yLduQbvkXpU7Qrb+VbKUO13Az3PUQ==
X-Zone-Loop: 950609df31e34389a67261791f076119226cf7f8ca53
x-campaign-type: default
x-transaction-id: 12d4d7c4-0db2-413d-8483-f4c39f7a3d55
x-swg-uid: 01-e0cd4222-bf4e-4967-8121-bf68db83d305
X-Mailer: Sweego
Message-ID:
 <1797851234.8631fc262581453bbf619ec5b2062170.1a29848c22b0004c70@vates.tech>
x-swg-bid: 1797851234.8631fc262581453bbf619ec5b2062170.1a29848c22b0004c70
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Mon, 21 Dec 2026 12:07:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rombios: fix the LBA CHS geometry of large disks
To: xen-devel@lists.xenproject.org
References: <1797604580.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@vates.tech>
 <859710e2-2a3b-46dc-8b2a-a1c58d965e30@citrix.com>
Content-Language: en-US, fr
From: Emmanuel Varagnat <emmanuel.varagnat@vates.tech>
In-Reply-To: <859710e2-2a3b-46dc-8b2a-a1c58d965e30@citrix.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.58.5be5572160733f06.1a29848bfac.ed18ec3909056cd6=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797851234220
X-purgate-ID: tlsNG-d25034/1797851238-50F3BA5B-BFE31844/0/0
X-purgate-type: clean
X-purgate-size: 2602
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.58.5be5572160733f06.1a29848bfac.ed18ec3909056cd6=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Le 18/12/2026 =C3=A0 17:22, Andrew Cooper a =C3=A9crit=C2=A0:
> On 18/12/2026 2:36 pm, Emmanuel Varagnat wrote:
>> An HVM guest booting with ROMBIOS from a disk of exactly 2 TiB
>> (2^32 =3D 4294967296 sectors of 512 bytes) fails with:
>>
>>      Boot from Hard Disk failed: could not read the boot disk
>>
>> The same disk with one sector less (2^32 - 1 sectors) boots=2E
>>
>> With LBA translation, ata_detect() computes the logical CHS geometry of
>> an ATA disk in two steps that can both give 0 cylinders=2E A disk canno=
t
>> have 0 cylinders: int13_harddisk() checks every CHS address against the
>> logical geometry, and rejects all of them as "parameters out of range",
>> before any ATA command:
>>
>> - the sector count of an LBA48 disk is a 48-bit value (IDENTIFY words
>>    100-103), but the geometry is computed from its low 32 bits only=2E
>>    A disk of exactly 2^32 sectors gets the geometry of 0 sectors, LCHS
>>    0/16/63=2E With DEBUG_ROMBIOS:
>>
>>      ata0-0: PCHS=3D16383/16/63 translation=3Dlba LCHS=3D0/16/63
>>      int13_harddisk: function 02, parameters out of range 0000/0000/000=
1!
>>
>> - the cylinder count is computed in a 16-bit variable=2E A disk of
>>    65536 x 255 x 63 =3D 1052835840 sectors (502 GiB), or a multiple of =
it,
>>    also gets 0 cylinders and fails to boot the same way=2E
>>
>> The Bochs BIOS, where this code comes from, still has the bug=2E SeaBIO=
S,
>> which started from the Bochs BIOS, fixed it in commit 1bb3b5c2
>> ("Add full support for drives with more that 2<<32 sectors")=2E Take th=
e
>> same approach: give a disk of more than 63 x 255 x 1024 sectors the
>> biggest geometry, LCHS 1024/255/63, before the computation=2E
>>
>> Signed-off-by: Emmanuel Varagnat <emmanuel=2Evaragnat@vates=2Etech>
>=20
> Acked-by: Andrew Cooper <andrew=2Ecooper3@citrix=2Ecom>
>=20
> I'm surprised that we never encountered this in testing=2E

That surprised me too=2E That came with QCOW2 and support for bigger VDI=
=2E
Only tests with raw VDI could have caught that if I understand it well=2E

I don't know the process for that, but we would like it to be=20
back-ported; for Xen 4=2E17 at least=2E
Teddy might correct me if I'm wrong ;)



-- 
Emmanuel Varagnat | Vates Hypervisor & Kernel Developer

XCP-ng & Xen =
Orchestra - Vates solutions

web: https://vates=2Etech
---=Part.58.5be5572160733f06.1a29848bfac.ed18ec3909056cd6=---

