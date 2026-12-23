Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF605606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sR1ACzWj
Received: from list by lists.xenproject.org with outflank-mailman.1546796.1721892 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPGl-0007fT-D2; Wed, 23 Dec 2026 16:32:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546796.1721892; Wed, 23 Dec 2026 16:32:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPGl-0007fM-9o; Wed, 23 Dec 2026 16:32:51 +0000
Received: by outflank-mailman (input) for mailman id 1546796;
 Wed, 23 Dec 2026 16:32:49 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xgPGj-0007fG-Mx
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 16:32:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgPGi-002o4w-WB
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:32:49 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2bf7ac-8faa-0a2a0a5109dd-0a2a4508e5ea-10
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:32:48 +0100
Received: from [209.85.167.43] (helo=mail-lf1-f43.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2bf7b0-f659-0a2a45080019-d155a72bb033-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:32:48 +0100
Received: by mail-lf1-f43.google.com with SMTP id
 2adb3069b0e04-5c5c9ca2d73so484998e87.2
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:32:48 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1798043568; cv=none;
        d=google.com; s=arc-20260327;
        b=GexhiolOaqiX+OJw/iJbItMd8Q19ZPvrrCNSAvCU0Txh/SkYoDzX4RKxq6qKKW1wtp
         gscHQXlNngmsyaTFmV+VcbEMQsKWSG2R1dK8vis/jGj5LPwu0B1THjrSDVB78/IBN+qn
         j+xCKtk18PADgxxHbw6BnyL6fyqD6ZlRoWxWO4xTKeIrt/Hm5R2TqUcdEuk/xGmqlf7k
         wJPLeZk3sJRJ+OrLJWbalAEmsywgx07NHqBklSooGYJHDtcen6QjCFSnNv1306jxvztG
         oZXnHMdJbHBxKr96cGMjW4Uud3I4FKh/w7+7e2boJq9CfhHdy3RgV8ocPS73z/oGRKzU
         IY7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=199r+yc1whOEks6okzsS60QXPpbwiy+zSbYuavcPxek=;
        fh=KE6cN6aFSFT3KR1KWbPnajBboMf1NjM/pAvrzU7KSsI=;
        b=o8viz4wXmIMYgirqVc9dgIhsQIimy1Ww5IF9sM1C6Mb27DOMp0XQ+MEBtDkOrcBLf0
         1XWxekGp4ChJxHFD/5bcmdQdS+hBebeFSILo1W3yuD8sJLpFi+fjrz7/UpDEipudGazf
         DJWewK3m7y0bhls89zS6J730hJNzQrrGfj4kb0PAzIm3VP5vG7QfxSrSpfkIYpNsAnTG
         VGdlH76z9RHKrkx04/sOzGt7SOhH7kLjoVojkZvMCGQEzcfFCN3k7XZzfIuSuN7Kdaki
         j+sDxmX1P+R5r3JavqGNDW6Dm31NUg9Nl0K7D7hTvVxQOG9XUuWRuAOaSbk+spCVhxVv
         bkfg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043568; x=1798648368; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=199r+yc1whOEks6okzsS60QXPpbwiy+zSbYuavcPxek=;
        b=sR1ACzWjkRYnn0T4e5yae7tICwfpC7qk6DpETSB+U6TY4ccDw8NhSzSMQiV/ReSDKs
         Dy7ZqHr3aXLAq+WsgIxJ+APncWYU0knDlICtN4kXlmUFWNQidbWpLwb/IFBdw6p+unZT
         RRzZ6tk5xQDaftdN7XMj1LU4j+ur/d0x6aomEXa2XPgqPu0kKsuKLEv51L5WOMRhDM9/
         gQdoiZidooolPmbiAV3IoW4fM2aLUtlXa3gbGeor1EFgJSKeA7KzUuuCeBcxDejrRdV4
         zokqfLbW83uQzGSpkfLG6QI/v1omJ3c468/LD9gRik1JGUFYmwjW1wXOvvl8dzUMr0uu
         yVzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043568; x=1798648368;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=199r+yc1whOEks6okzsS60QXPpbwiy+zSbYuavcPxek=;
        b=TAwO+7uo7eraF+X8+TQ4xxTQ6VGH1AhhwqefPUFt/a9/yGCtKaKRCSSwF/sac72Qve
         WMkK0PAfz1JcIheeEOAencs3/zBRg+cUssmBosRc1qAqotW1CN29Q5A3lf7pwWF4WyE1
         Z2iQcyQizRWFOY16YoKROKc0LBTPxHtW3YHZWA/wq83Fysj0ZyYgDrGiS4BCdBcJ10jL
         EeWNSm0gjUOaGaVF4LOdCSlJml3ypl49ZtbG/KNYV7xQovtCGvTl7jiSjjNrgCgh7Etw
         lyc99u7rF4drhOJTz9Xv5Dso9htrrRWEPRMJ4l9mIjx278egxnvcpx3aDSrjtSA3QKHb
         A6vw==
X-Forwarded-Encrypted: i=1; AL+hErHfsmGboh0HzSADL67ITtU+Nm5Y742r2DWVuJbB06FlHxTucCAzkyIAp7Rx7UVulfcSnor2+bVX4rE=@lists.xenproject.org
X-Gm-Message-State: AB4q+uE03ZFYG36EAPHQ6323GZu2uD+oaEyfZXJ0CRwZu+kln08/ORf3
	ubkEiXWP3Clo9i56wMJIVm4z7Ino/CFZEfihLeHce59iO1Qdxg6NKxKtV4QYVW5vNY5ZqcZfcnR
	lzsGBl8QYwXHTrkHsivQMtDMteeLgcHE=
X-Gm-Gg: AZFdTZdMHW9SD2OzN0lxFC+4AXXmFlPORI6Q0SX7AEzzIH+IHdYk3Qc7Ifs6EZdmlqJ
	JG+SuusFzD5HsH73gIK8RF4p6gtVVJ0VDCOf48t+EKG4gmEUQhKpSeymxBBlRSPc+H3zaF7N6LF
	lCYpnRrVXIyT/7GKg3Zy0jysmzmM30MJtVbOJWnS773IZfTbo1KCEzxIJkG/baFjpFfBpwwVGKb
	moKNJxlvw+z5kbVL5BR0jn+hvXV5TQgVgdmp984wIVnU8uSpyuJPcvq5KUvuVM9A6EK2nxHUgfw
	GZAqfAxVrMC+kCNrzirGf6U0EslCKAGV+15VExfURjEuseFpNeQ8J/Z+RQjXx1LmdNUnVBCqjsE
	tFG/XrQ7S/kRoTYMIzaR9HHEmYRDZfc1CKy3QrlTVHpNTpnNuqTFYG4BCQ9KRFe4608W19nvgKc
	cbV0vzuT4ple0hFP8za0Y=
X-Received: by 2002:a05:6512:2205:b0:5c5:a8a9:5903 with SMTP id
 2adb3069b0e04-5c5a8a95b28mr1380102e87.55.1798043567948; Wed, 23 Dec 2026
 08:32:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120160804.230032-1-mykola_kvach@epam.com>
 <23166d22-4d96-41c0-8da5-789fdc8b3cd7@suse.com> <CAGeoDV9wpYtgQJvL_ajGT8eZCzCt_BVm+niCXkps2WtdqoaCaw@mail.gmail.com>
 <237340f5-a75f-48d6-baf8-daebd8083968@suse.com> <CAGeoDV8J6dxwOP9ZzAZ2FVUR_S26jcpDDU72EMmtCcNRQs_Mpw@mail.gmail.com>
 <bbb7d38a-7415-9187-87e2-4723c1eddccf@kernel.org> <CAGeoDV9JV0QZ1O4ihNHh2UWke-fqKLkYgv4tT1KNSbjuSLd9fA@mail.gmail.com>
 <4e71c7e5-1ce5-4249-bbd3-e562affe06a3@aol.com>
In-Reply-To: <4e71c7e5-1ce5-4249-bbd3-e562affe06a3@aol.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Wed, 23 Dec 2026 18:32:36 +0200
X-Gm-Features: Aa3M54o7e-Fkj8S2wCCo9ZKn35ejnojf5KN11QFN4mubBC2NjN08x1YBPneNb_M
Message-ID: <CAGeoDV93w-SenSyj461-aUT-nWUf_guJ2Um00+kZKTN_4wLKsw@mail.gmail.com>
Subject: Re: [PATCH v2] xen: handle domain_shutdown() return values
To: Jan Beulich <jbeulich@aol.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>, Mykola Kvach <Mykola_Kvach@epam.com>, 
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Michal Orzel <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Teddy Astie <teddy.astie@vates.tech>, Dario Faggioli <dfaggioli@suse.com>, 
	Juergen Gross <jgross@suse.com>, George Dunlap <gwd@xenproject.org>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c1860d/1798043568-CED4087B-F211041F/0/0
X-purgate-type: clean
X-purgate-size: 5645
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:28=E2=80=AFAM Jan Beulich <jbeulich@aol.com> wro=
te:
>
> On 19.12.2026 02:01, Mykola Kvach wrote:
> > On Wed, Dec 16, 2026 at 3:35=E2=80=AFAM Stefano Stabellini
> > <sstabellini@kernel.org> wrote:
> >> On Tue, 15 Dec 2026, Mykola Kvach wrote:
> >>> On Wed, Dec 2, 2026 at 9:20=E2=80=AFAM Jan Beulich <jbeulich@suse.com=
> wrote:
> >>>> On 01.12.2026 21:21, Mykola Kvach wrote:
> >>>>> On Mon, Nov 23, 2026 at 10:19=E2=80=AFAM Jan Beulich <jbeulich@suse=
.com> wrote:
> >>>>>> On 20.11.2026 17:08, Mykola Kvach wrote:
> >>>>>>> --- a/xen/arch/x86/compat.c
> >>>>>>> +++ b/xen/arch/x86/compat.c
> >>>>>>> @@ -39,14 +39,11 @@ long do_sched_op_compat(int cmd, unsigned lon=
g arg)
> >>>>>>>      case SCHEDOP_shutdown:
> >>>>>>>          TRACE_TIME(TRC_SCHED_SHUTDOWN,
> >>>>>>>                     current->domain->domain_id, current->vcpu_id,=
 arg);
> >>>>>>> -        domain_shutdown(current->domain, (u8)arg);
> >>>>>>> -        break;
> >>>>>>> +        return domain_shutdown(current->domain, (u8)arg);
> >>>>>>>
> >>>>>>>      default:
> >>>>>>>          return -ENOSYS;
> >>>>>>>      }
> >>>>>>> -
> >>>>>>> -    return 0;
> >>>>>>>  }
> >>>>>>
> >>>>>> I'm not quite sure whether we ought to alter the behavior of this =
(very)
> >>>>>> legacy hypercall. The case you mention in the description (shim) p=
ost-
> >>>>>> dates this hypercall's replacement by many years.
> >>
> >> I'd keep the hunk. Without the shim nothing changes. With the shim, th=
e
> >> guest now gets 1 on a cancelled suspend, which is the correct behavior=
.
> >
> > I agree that 1 is the correct return value for a cancelled suspend.
> > This matches the behaviour without the shim and that of the newer
> > sched_op hypercall.
>
> How do both of you know what "correct behavior" is for this old hypercall=
?
> I can't spot anything that's written down towards its behavior.

It is not documented in Xen's public headers, so "correct" was
too strong. Still, old Linux guests rely on this.

Linux 2.6.27 to 2.6.38 used the old hypercall in
HYPERVISOR_suspend() and expected 1 on a cancelled suspend or
checkpoint (drivers/xen/manage.c, commit 0e91398f2a5d; switched
to the new hypercall in 8e15597fa430).

On cooperative resume, modify_returncode() sets vCPU 0's return
register to 1 for any hypercall. With the shim,
do_sched_op_compat() drops this value and returns 0.

I will still move this change to a separate patch in v3.

>
> > Jan, I understand your concern about changing the behaviour of
> > such an old hypercall.
> >
> > In v3, I plan to split this change into a separate patch so that
> > it can be reviewed independently. This way, even if we decide to
> > leave the legacy hypercall untouched, the rest of the changes can
> > still be applied.
> >
> > Would this work for you?
>
> Splitting may make things easier, yes.
>
> >>>>>>> --- a/xen/common/sched/core.c
> >>>>>>> +++ b/xen/common/sched/core.c
> >>>>>>> @@ -1588,6 +1588,7 @@ static void cf_check domain_watchdog_timeou=
t(void *data)
> >>>>>>>       */
> >>>>>>>      struct domain *d =3D _p((unsigned long)data & PAGE_MASK);
> >>>>>>>      unsigned int id =3D (unsigned long)data & ~PAGE_MASK;
> >>>>>>> +    int rc;
> >>>>>>>
> >>>>>>>      BUILD_BUG_ON(alignof(*d) < PAGE_SIZE);
> >>>>>>>
> >>>>>>> @@ -1595,7 +1596,10 @@ static void cf_check domain_watchdog_timeo=
ut(void *data)
> >>>>>>>          return;
> >>>>>>>
> >>>>>>>      printk("Watchdog timer %u fired for %pd\n", id, d);
> >>>>>>> -    domain_shutdown(d, SHUTDOWN_watchdog);
> >>>>>>> +    rc =3D domain_shutdown(d, SHUTDOWN_watchdog);
> >>>>>>> +    if ( unlikely(rc) )
> >>>>>>> +        printk(XENLOG_G_ERR "Watchdog timer %u failed to shut do=
wn %pd: %d\n",
> >>>>>>> +               id, d, rc);
> >>>>>>>  }
> >>>>>>
> >>>>>> ... here I wonder whether we shouldn't go farther than merely logg=
ing a
> >>>>>> message. If the domain can't be "shut down", maybe it should be cr=
ashed?
> >>>>>
> >>>>> domain_shutdown() can only fail in PV shim mode, where it forwards =
the
> >>>>> request to L0. domain_crash() calls domain_shutdown() with
> >>>>> SHUTDOWN_crash, which uses the same forwarding. So it would be a re=
try,
> >>>>> not a separate fallback.
> >>>>>
> >>>>> For the watchdog, I agree that a failed shutdown can leave the gues=
t
> >>>>> running. But a crash would make xl use on_crash instead of
> >>>>> on_watchdog.
> >>>>>
> >>>>> So I'd keep the log. If you still prefer a crash here, I'll add it.
> >>
> >> I'd keep the log and avoid crashing the domain.
> >
> > Agreed. I would prefer to keep the original shutdown reason wherever
> > possible.
> >
> > Jan, would you be fine with keeping the error logging in
> > __domain_crash() and domain_watchdog_timeout() as proposed in v2?
> I think I won't NAK such a change, but I likely also wouldn't ack it. The
> issue is that logging or not, we don't do what we're supposed to do: The
> domain shouldn't continue to run. If we can't shut it down, can we
> (permanently) pause it?

Yes, we can call domain_pause_nosync(d) and never unpause it.
We need the nosync version because d may be the current domain,
and domain_watchdog_timeout() runs in a timer softirq.

This stops the guest without turning a failed watchdog shutdown
into a crash. The pause is local to the shim, so L0 will not get
a shutdown event.

In v3, I will keep the error logs and add domain_pause_nosync(d)
when domain_shutdown() fails in __domain_crash() and
domain_watchdog_timeout().

Best regards,
Mykola

