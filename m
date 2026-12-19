Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E3D606A32D
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 01:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XO8UNMS9
Received: from list by lists.xenproject.org with outflank-mailman.1541272.1718585 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeipQ-0006a5-B6; Sat, 19 Dec 2026 01:01:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541272.1718585; Sat, 19 Dec 2026 01:01:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeipQ-0006ZN-6T; Sat, 19 Dec 2026 01:01:40 +0000
Received: by outflank-mailman (input) for mailman id 1541272;
 Sat, 19 Dec 2026 01:01:39 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xeipP-00061R-0J
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 01:01:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeipO-00EHkj-9b
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 02:01:38 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b25d745-2eae-0a2a0a5409dd-0a2a450c9e62-48
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 02:01:38 +0100
Received: from [209.85.167.47] (helo=mail-lf1-f47.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b25d771-f479-0a2a450c0019-d155a72fb035-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 02:01:38 +0100
Received: by mail-lf1-f47.google.com with SMTP id
 2adb3069b0e04-5c3959a7dd4so1442845e87.2
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 17:01:38 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797642097; cv=none;
        d=google.com; s=arc-20260327;
        b=KQbWW9hBn/h+nlJXUJ48ANV2vz/SAGljN5m+XhgJu9X+LpTDpwAwvb44dDP2e5T5PB
         2zq6jERaYER2b+fP+mOFLHW5AIkZjS7nW7+r3C9Xwb2Zgz+ICJfUyvq+2ghCFiqropkg
         D04WBQmbyvtrwSHbgUZZGSj+u8vI92usbAOt9GsnIb4Q8qSM1RR8KJKoGVj3xZcxlN2/
         EtpUrzNI14gYwZgAkFwzSnXTIDJFNLw9LZ9mudrtCx0TXpc5MxMeSHA4RHNVF2BNXQru
         PX/VyfkgzJtISSGy1E1COP6ghSc0+Mu5s2IFdYuBoKgDZh0vNpvCEsMHOnR1s5g3QKBh
         yGPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CS92RgakACx8ApXPrKga6tPM3x3eQqPxzQFK0urMLXk=;
        fh=02MHiKwctoZUQekY2PGSCNohf/xabo90UoJE38mtAfw=;
        b=hzxAjFVYfPh6T2tfeZdR9kpJT60Hb32Cs5inY/f7ratvCzyRW8PRyRCmxIIoGIRJ3A
         JCB4W0EuTJUjX55Wq3jrDBmyEwnLIsjMDo3ntaiGy8Q9q3UJncQyxt5yC6frmLxfK7AT
         2xIF/5QjBJxMip23c7P0T21vkFXPMY8UyXNFJWUzEJ/sagjM9eE3/kIRgY6MzymAfT1I
         MiUWojSUYnr4RpbDv9gumXIIijI1XTgr+M7WF9p02SrY1Em5HWMQk5GBphWFe1ysmhiI
         A6dGIq3R1sLicu/bqclNtyTdMTAgV+wWzT5eRjIoWIykLWycgEEr4L7ksNVbjjciX8eu
         wYnw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642097; x=1798246897; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CS92RgakACx8ApXPrKga6tPM3x3eQqPxzQFK0urMLXk=;
        b=XO8UNMS9RriyXuvObp3UoKnSiUjg83Ns9Xqj7ZQvqFLMUoeOguYSaChgOzN2gMXsFu
         HT4vXVMkPBCw/GnPdtcMMItq+VOwuvuURrROY1NvkGZDqovKw8lAtPAWI7Oq/tFDg3Jh
         W2NqTTQSacKlcxq3Q45KNuk1bUsusQy80fAP2wmvVOb+SoSRykKphpwp+3mzLTZGI7HC
         /QewrKfylC0q3i4pW+dd12p4zorVeKVKbbMlJr8r9xUHZJHhAMcJDskuWKRMRDvC/9kJ
         2MnQW0X44M7IrfUuRDXcasNhT4ToPB7TaKDoV9VqLZbd9W4cE7+xfHoab/q+88f84UgT
         1T7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642097; x=1798246897;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CS92RgakACx8ApXPrKga6tPM3x3eQqPxzQFK0urMLXk=;
        b=BHT3+R6/eTGE/pb5mWD/mqed8OwlxCjVWOJo4kCFX4DaHCDCmbJppBVyqd+FOAY02c
         zJM87w85Sxs6P3q3ckfVUeX44kS0h3ogtaVl8qZxGiByzH35AuQCa7xEiVgv1N8RXVGh
         jZAsZ5urmprnKRs48Gs7vpuC8xvhNFGwwISVsFIDfa3dvM215pV4VtNor3bPW1Gi3DiV
         u3L/0RS1IolYOpDUPIqB9WQf4GfaFeOPG1PcS/I8uipdpqfSs5Tr0Kky7tLeHdfDEGBN
         m38nLca3PQHz6xzRb/pEbHFTEIp4xs3Kj+BPiNiDYPEAX0zXAFb742iXC+53c3Xu5wg0
         BASg==
X-Forwarded-Encrypted: i=1; AL+hErG62dsLzqBZ6qs8sD8BSMs5WUBNLJ/vYogLg45c6ePmT2wSFXjea5T7qNVoiekai8wA3kW16pucuYY=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGS37CZEkWoEHagDCwNJtpE9ebs72w7CtiSE6fhdgCGFPhIFJQj
	xtqsuzFDVKAwAEaYetV/kzr0+1T2CLaV7EX+BtE8vs1kyBpFeVwQfOfR6SuL1b2tS/RBhuRhwk7
	YmCpiom26nbiWS1epECynb+/fMRA1VXo=
X-Gm-Gg: AZFdTZddFSUjnu09IS7YtgFGSkPIqkKmOgmraphtGM9Mrmmj+ytXIJv1B844RMUgIas
	72gD+MFbA6PUiUwfLL6sM/pPfDncC2xmoHvpHH1F8lvElG4PN1kA2fLlIMTqz7v2oEnlFQxyNHz
	RILB3zKEonPVT73SZjCjt5c6i4lieSB8iArofTyuoWk3gxLVdYCjhRf6adQaTJfw5893O7prAjd
	IsaocOWSSXvxN5yxmQbo8A0KroOG2uwAZTLB6hn0UcSY0PFPmxoLx86+sHrvHRNLGBCr5O8yZv2
	2+Ph6liEpxNYLRhymO9qZZfXNV0frHLfNXsu6YCW7hA4NWrQW4W/1k14zwAonNkPi/IvWXjlUKk
	tZd3muuGgn/GuSeWGHCQ9VekhQIZh/5MMnndCdyQktlTbnqYd075JNTn8IN7sTBd1VbU8cEuKo8
	SBr7B9XrXK71OTQRcW5/Y=
X-Received: by 2002:a05:6512:31d0:b0:5c5:7880:4a1e with SMTP id
 2adb3069b0e04-5c580a305aemr6111e87.35.1797642097204; Fri, 18 Dec 2026
 17:01:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120160804.230032-1-mykola_kvach@epam.com>
 <23166d22-4d96-41c0-8da5-789fdc8b3cd7@suse.com> <CAGeoDV9wpYtgQJvL_ajGT8eZCzCt_BVm+niCXkps2WtdqoaCaw@mail.gmail.com>
 <237340f5-a75f-48d6-baf8-daebd8083968@suse.com> <CAGeoDV8J6dxwOP9ZzAZ2FVUR_S26jcpDDU72EMmtCcNRQs_Mpw@mail.gmail.com>
 <bbb7d38a-7415-9187-87e2-4723c1eddccf@kernel.org>
In-Reply-To: <bbb7d38a-7415-9187-87e2-4723c1eddccf@kernel.org>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Sat, 19 Dec 2026 03:01:26 +0200
X-Gm-Features: Aa3M54oTaNczF7MP4PnY_MV6o_8IjxVCCRi9iX7wT4VcILMSaY9HBz_E0AERdxA
Message-ID: <CAGeoDV9JV0QZ1O4ihNHh2UWke-fqKLkYgv4tT1KNSbjuSLd9fA@mail.gmail.com>
Subject: Re: [PATCH v2] xen: handle domain_shutdown() return values
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Jan Beulich <jbeulich@suse.com>, Mykola Kvach <Mykola_Kvach@epam.com>, 
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Michal Orzel <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Teddy Astie <teddy.astie@vates.tech>, Dario Faggioli <dfaggioli@suse.com>, 
	Juergen Gross <jgross@suse.com>, George Dunlap <gwd@xenproject.org>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Jan Beulich <jan@xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d25034/1797642098-5270FA5B-CBD0834D/0/0
X-purgate-type: clean
X-purgate-size: 5865
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano, Jan,

Thank you both for the feedback.

On Wed, Dec 16, 2026 at 3:35=E2=80=AFAM Stefano Stabellini
<sstabellini@kernel.org> wrote:
>
> On Tue, 15 Dec 2026, Mykola Kvach wrote:
> > Hi all,
> >
> > Gentle ping.
> >
> > On Wed, Dec 2, 2026 at 9:20=E2=80=AFAM Jan Beulich <jbeulich@suse.com> =
wrote:
> > >
> > > On 01.12.2026 21:21, Mykola Kvach wrote:
> > > > On Mon, Nov 23, 2026 at 10:19=E2=80=AFAM Jan Beulich <jbeulich@suse=
.com> wrote:
> > > >> On 20.11.2026 17:08, Mykola Kvach wrote:
> > > >>> --- a/xen/arch/x86/compat.c
> > > >>> +++ b/xen/arch/x86/compat.c
> > > >>> @@ -39,14 +39,11 @@ long do_sched_op_compat(int cmd, unsigned lon=
g arg)
> > > >>>      case SCHEDOP_shutdown:
> > > >>>          TRACE_TIME(TRC_SCHED_SHUTDOWN,
> > > >>>                     current->domain->domain_id, current->vcpu_id,=
 arg);
> > > >>> -        domain_shutdown(current->domain, (u8)arg);
> > > >>> -        break;
> > > >>> +        return domain_shutdown(current->domain, (u8)arg);
> > > >>>
> > > >>>      default:
> > > >>>          return -ENOSYS;
> > > >>>      }
> > > >>> -
> > > >>> -    return 0;
> > > >>>  }
> > > >>
> > > >> I'm not quite sure whether we ought to alter the behavior of this =
(very)
> > > >> legacy hypercall. The case you mention in the description (shim) p=
ost-
> > > >> dates this hypercall's replacement by many years.
>
> I'd keep the hunk. Without the shim nothing changes. With the shim, the
> guest now gets 1 on a cancelled suspend, which is the correct behavior.

I agree that 1 is the correct return value for a cancelled suspend.
This matches the behaviour without the shim and that of the newer
sched_op hypercall.

Jan, I understand your concern about changing the behaviour of
such an old hypercall.

In v3, I plan to split this change into a separate patch so that
it can be reviewed independently. This way, even if we decide to
leave the legacy hypercall untouched, the rest of the changes can
still be applied.

Would this work for you?

>
>
> > > > I tested a cancelled suspend through the legacy hypercall with PV32
> > > > and PV64 test guests. Without the shim, both saw 1. With the shim,
> > > > they saw 0 before v2 and 1 with v2. I haven't found a released gues=
t
> > > > that relies on this, so the change is only for consistency: the new=
er
> > > > sched_op already returns this value in shim mode.
> > > >
> > > > If you prefer, I can drop this hunk, or limit it to passing through
> > > > the result for SHUTDOWN_suspend.
> > >
> > > Well, personally I'd prefer (as said) that this hypercall wouldn't be
> > > altered in behavior. Yet both here and ...
> > >
> > > >>> @@ -1750,12 +1754,16 @@ void hvm_triple_fault(void)
> > > >>>      struct vcpu *v =3D current;
> > > >>>      struct domain *d =3D v->domain;
> > > >>>      u8 reason =3D d->arch.hvm.params[HVM_PARAM_TRIPLE_FAULT_REAS=
ON];
> > > >>> +    int rc;
> > > >>>
> > > >>>      gprintk(XENLOG_ERR,
> > > >>>              "Triple fault - invoking HVM shutdown action %d\n",
> > > >>>              reason);
> > > >>>      vcpu_show_execution_state(v);
> > > >>> -    domain_shutdown(d, reason);
> > > >>> +    rc =3D domain_shutdown(d, reason);
> > > >>> +    if ( unlikely(rc < 0) )
> > > >>> +        gprintk(XENLOG_ERR, "Failed to shut down after triple fa=
ult: %d\n",
> > > >>> +                rc);
>
> This can't fail in practice: only the pv_shim path returns non-zero, and
> the shim runs a single PV guest. The same goes for hvm_vcpu_down(). I'd
> use ASSERT(!rc) in both, as for the PSCI handlers. I would even drop the
> "rc < 0" reasoning from the commit message.

Agreed. I'll use ASSERT(!rc) in both hvm_triple_fault() and
hvm_vcpu_down() and drop the "rc < 0" reasoning from the commit
message.

>
>
> > > >>>  }
> > > >>
> > > >> Here and ...
> > > >>
> > > >>> --- a/xen/common/sched/core.c
> > > >>> +++ b/xen/common/sched/core.c
> > > >>> @@ -1588,6 +1588,7 @@ static void cf_check domain_watchdog_timeou=
t(void *data)
> > > >>>       */
> > > >>>      struct domain *d =3D _p((unsigned long)data & PAGE_MASK);
> > > >>>      unsigned int id =3D (unsigned long)data & ~PAGE_MASK;
> > > >>> +    int rc;
> > > >>>
> > > >>>      BUILD_BUG_ON(alignof(*d) < PAGE_SIZE);
> > > >>>
> > > >>> @@ -1595,7 +1596,10 @@ static void cf_check domain_watchdog_timeo=
ut(void *data)
> > > >>>          return;
> > > >>>
> > > >>>      printk("Watchdog timer %u fired for %pd\n", id, d);
> > > >>> -    domain_shutdown(d, SHUTDOWN_watchdog);
> > > >>> +    rc =3D domain_shutdown(d, SHUTDOWN_watchdog);
> > > >>> +    if ( unlikely(rc) )
> > > >>> +        printk(XENLOG_G_ERR "Watchdog timer %u failed to shut do=
wn %pd: %d\n",
> > > >>> +               id, d, rc);
> > > >>>  }
> > > >>
> > > >> ... here I wonder whether we shouldn't go farther than merely logg=
ing a
> > > >> message. If the domain can't be "shut down", maybe it should be cr=
ashed?
> > > >
> > > > domain_shutdown() can only fail in PV shim mode, where it forwards =
the
> > > > request to L0. domain_crash() calls domain_shutdown() with
> > > > SHUTDOWN_crash, which uses the same forwarding. So it would be a re=
try,
> > > > not a separate fallback.
> > > >
> > > > For the watchdog, I agree that a failed shutdown can leave the gues=
t
> > > > running. But a crash would make xl use on_crash instead of
> > > > on_watchdog.
> > > >
> > > > So I'd keep the log. If you still prefer a crash here, I'll add it.
>
> I'd keep the log and avoid crashing the domain.

Agreed. I would prefer to keep the original shutdown reason wherever
possible.

Jan, would you be fine with keeping the error logging in
__domain_crash() and domain_watchdog_timeout() as proposed in v2?

Best regards,
Mykola

