Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699CB606A330
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=VlpB0vh1
Received: from list by lists.xenproject.org with outflank-mailman.1512756.1704697 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZA4B-0002ek-QM; Thu, 03 Dec 2026 16:53:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512756.1704697; Thu, 03 Dec 2026 16:53:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZA4B-0002ec-Ka; Thu, 03 Dec 2026 16:53:55 +0000
Received: by outflank-mailman (input) for mailman id 1512756;
 Thu, 03 Dec 2026 16:53:54 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23cd39f62000c7df@swg.vates.tech>)
 id 1xZA4A-0002bx-Aa
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:53:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZA49-00DBER-NI
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 17:53:53 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23cd39f62000c7df@swg.vates.tech>)
 id 6b119ea0-bab6-0a2a0a5309dd-0a2a450ce6ce-6
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:53:53 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23cd39f62000c7df@swg.vates.tech>)
 id 6b119ea0-f479-0a2a450c0019-b9ff1c23b0a5-4
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:53:53 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23cd39f62000c7df.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 16:53:51 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 0A345834FD;
 Thu,  3 Dec 2026 17:53:51 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=oUmDCYs9ioHklwB+Sa/MYSVgp1N4zyYrb2B04VZJLKI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=VlpB0vh1LS1JcjmuguCVRbIdE5w5xkK+Qc5aDmf8n0PFvqe6SIGmCxFwB0XKYqV2VP1Ql0ZAh
 v4yxZDY3OdB/CqJQj5YvOpscPsFNS2Yqx39VoIVdgNClIdYPkB+qCFXjXK0qQ1vfySwC1ftF8zn
 spp0rfV1YmEasYNSzOt4ngTAofBuom946KduAHVXp52XJY57VKPn595uOBg747IiKmrwhepuFQH
 zzjpUjiDRMEQI05jRe8xhDBpgvqwhe03rWN+7Lh67EWge/puuH+2vRd1qaZ3uhdURqADYKpTpcW
 FEz4C9aL+SppxiZ3CJSYOedNrkUm3+0+IKw0b5ru0xEA==
X-Zone-Loop: 0a7eea9bb2fb6cd35c233c835d7c6e9f1ae6615ac3a0
x-campaign-type: default
x-transaction-id: 0f0e0173-0062-485f-a156-6328cb557063
x-swg-uid: 01-3e9d5b53-56e5-4c19-8b49-5fdad6e06906
X-Mailer: Sweego
Message-ID:
 <1796316831.8631fc262581453bbf619ec5b2062170.1a23cd39f62000c7df@vates.tech>
x-swg-bid: 1796316831.8631fc262581453bbf619ec5b2062170.1a23cd39f62000c7df
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] tools/libxl: add emulated TPM support backed by
 swtpm
From: Anthony PERARD <anthony.perard@vates.tech>
To: Jason Andryuk <jason.andryuk@amd.com>
Cc: xen-devel@lists.xenproject.org, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Nick Rosbrook <enr0n@ubuntu.com>, George Dunlap <gwd@xenproject.org>, 
 Juergen Gross <jgross@suse.com>
In-Reply-To: <20261106231526.482418-4-jason.andryuk@amd.com>
References: <20261106231526.482418-1-jason.andryuk@amd.com>
 <20261106231526.482418-4-jason.andryuk@amd.com>
Date: Thu, 03 Dec 2026 17:53:44 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3a8.2f02c72d104cb5e5.1a23cd39d9c.48d7ce80c0945dc1=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796316831132
X-purgate-ID: tlsNG-d25034/1796316833-51B35A5B-358C2E42/0/0
X-purgate-type: clean
X-purgate-size: 10433
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3a8.2f02c72d104cb5e5.1a23cd39d9c.48d7ce80c0945dc1=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Jason,

> libxl typically tracks spawned daemons through xenstore keys - like QEMU
> writing its "state" key as "running"=2E

That's not required, libxl can find out if QEMU is ready or not via the
QMP socket=2E In some cases, QEMU isn't able to write to xenstore its
current status, and we wait on both QMP and the xenstore path=2E

> swtpm does not write to
> xenstores, so that is not used=2E  Instead the daemon is launched first
> and then QEMU launches and connects to it=2E  If there is a failure,
> the QEMU log messages will list tpm in the error message=2E

> diff --git a/tools/libs/light/libxl_create=2Ec b/tools/libs/light/libxl_=
create=2Ec
> index a8b0c8c50070=2E=2E94a2a0129f8d 100644
> --- a/tools/libs/light/libxl_create=2Ec
> +++ b/tools/libs/light/libxl_create=2Ec
> @@ -230,6 +230,43 @@ int libxl__domain_build_info_setdefault(libxl__gc *=
gc,
>      if (!b_info->event_channels)
>          b_info->event_channels =3D 1023;
> =20
> +    if (b_info->tpm=2Eversion) {
> +        if (b_info->tpm=2Eversion !=3D 1 && b_info->tpm=2Eversion !=3D =
2) {
> +            LOG(ERROR, "TPM version must be 1 or 2=2E");
> +            return ERROR_INVAL;
> +        }
> +
> +        if (b_info->tpm=2Estatefile && !b_info->tpm=2Estatefile[0]) {
> +            LOG(ERROR, "TPM statefile must not be empty=2E");

I'm not sure the check here make much sense=2E Or the error message lead
me to believe both statedir and statefile needed to have a value=2E I
guess here you mean "empty string" when it is set=2E

> +            return ERROR_INVAL;
> +        }
> +
> +        if (b_info->tpm=2Estatedir && !b_info->tpm=2Estatedir[0]) {
> +            LOG(ERROR, "TPM statedir must not be empty=2E");
> +            return ERROR_INVAL;
> +        }

`swtpm` seems to split the option on ',' for options=2E We might want to
reject path that have a comma=2E

> diff --git a/tools/libs/light/libxl_dm=2Ec b/tools/libs/light/libxl_dm=
=2Ec
> index 511ec76a6542=2E=2E843b8e29ebd3 100644
> --- a/tools/libs/light/libxl_dm=2Ec
> +++ b/tools/libs/light/libxl_dm=2Ec
> @@ -1980,6 +2004,75 @@ static int libxl__write_stub_dmargs(libxl__gc *gc=
,
>      return rc;
>  }
> =20
> +/*
> + * Build the swtpm command line=2E  swtpm is run in --daemon mode: the
> + * process we exec forks the actual daemon and exits once the control
> + * socket is ready, so QEMU can connect to it immediately afterwards=2E
> + */
> +static char **libxl__swtpm_argv(libxl__gc *gc, uint32_t domid,
> +                                const libxl_domain_config *guest_config=
)
> +{
> +    const libxl_domain_build_info *b_info =3D &guest_config->b_info;
> +    const libxl_domain_create_info *c_info =3D &guest_config->c_info;
> +    const char *sock =3D libxl__swtpm_socket_path(gc, domid);
> +    const char *pidfile =3D GCSPRINTF("%s/swtpm-%u=2Epid",
> +                                    libxl__run_dir_path(), domid);
> +    flexarray_t *args =3D flexarray_make(gc, 16, 1);
> +    const char *tpmstate;
> +
> +    if (b_info->tpm=2Estatefile)
> +        tpmstate =3D GCSPRINTF("backend-uri=3Dfile://%s", b_info->tpm=
=2Estatefile);
> +    else
> +        tpmstate =3D GCSPRINTF("dir=3D%s", b_info->tpm=2Estatedir);
> +
> +    flexarray_vappend(args,
> +                      b_info->tpm=2Eswtpm_override ?: "swtpm", "socket"=
,

Can you put "socket" on a new line? So that the path to the program to
be launch is on a line on it's own=2E

> +                      "--tpmstate", tpmstate,
> +                      "--ctrl", GCSPRINTF("type=3Dunixio,path=3D%s", so=
ck),
> +                      NULL);
> +    if (b_info->tpm=2Eversion =3D=3D 2)
> +        flexarray_append(args, "--tpm2");
> +    if (b_info->tpm=2Eloglevel)
> +        flexarray_vappend(args, "--log",
> +            GCSPRINTF("file=3D%s/swtpm-%s=2Elog,level=3D%d",
> +                      XEN_LOG_DIR, c_info->name, b_info->tpm=2Eloglevel=
),

Could you use libxl_create_logfile()? So like for QEMU logs, the log
file will be renamed/rotated when we start the domain, and the log file
won't grow forever=2E

> +            NULL);
> +    if (b_info->device_model_user)
> +        flexarray_vappend(args, "--runas", b_info->device_model_user, N=
ULL);

I don't know if just checking for device_model_user is enough=2E We might
use dm_restrict without a specific user, and
libxl__domain_get_device_model_uid() will find a user id in a specified
range=2E

> +    flexarray_vappend(args, "--daemon",
> +                      "--pid", GCSPRINTF("file=3D%s", pidfile), NULL);
> +    flexarray_append(args, NULL);
> +
> +    return (char **)flexarray_contents(args);
> +}
> +
> +int libxl__destroy_swtpm(libxl__gc *gc, uint32_t domid)
> +{
> +    const char *pidfile =3D GCSPRINTF("%s/swtpm-%u=2Epid",
> +                                    libxl__run_dir_path(), domid);

Could you create a function for that PID path? Like you did for the
socket=2E

> @@ -2875,6 +2973,69 @@ static void device_model_probe_spawn_outcome(libx=
l__egc *egc,
> =20
>  static void device_model_launch(libxl__egc *egc,

Could you rename that function? Since that step isn't about starting
QEMU anymore, but about starting swtpm=2E

>      libxl__dm_spawn_state *dmss, int rc)
> +{
> +    STATE_AO_GC(dmss->spawn=2Eao);
> +    const libxl_domain_build_info *b_info =3D &dmss->guest_config->b_in=
fo;
> +    const int domid =3D dmss->guest_domid;
> +    pid_t pid;
> +
> +    if (rc)
> +        goto out;
> +
> +    if (!b_info->tpm=2Eversion) {
> +        device_model_spawn_qemu(egc, dmss, 0);
> +        return;

Instead, could you replace that by "rc =3D 0; goto out;", so we keep only
one path out of the function=2E

> +    }
> +
> +    /* Remove any stale pidfile so teardown can't read a previous pid=
=2E */
> +    rc =3D libxl__remove_file(gc, GCSPRINTF("%s/swtpm-%u=2Epid",
> +                                          libxl__run_dir_path(), domid)=
);
> +    if (rc)
> +        goto out;
> +
> +    pid =3D libxl__ev_child_fork(gc, &dmss->swtpm_child, device_model_s=
wtpm_cb);
> +    if (pid =3D=3D -1) {
> +        rc =3D ERROR_FAIL;
> +        goto out;
> +    }
> +    if (!pid) {
> +        /* child */
> +        char **argv =3D libxl__swtpm_argv(gc, domid, dmss->guest_config=
);
> +        int null =3D open("/dev/null", O_RDWR);
> +        char **arg;
> +
> +        LOGD(DEBUG, domid, "Spawning swtpm %s with arguments:", argv[0]=
);
> +        for (arg =3D argv; *arg; arg++)
> +            LOGD(DEBUG, domid, "  %s", *arg);
> +
> +        setsid();
> +        libxl__exec(gc, null, null, null, argv[0], argv, NULL);
> +        /* not reached */
> +    }
> +    return;
> +
> +out:
> +    device_model_spawn_qemu(egc, dmss, rc);
> +}
> diff --git a/tools/libs/light/libxl_types=2Eidl b/tools/libs/light/libxl=
_types=2Eidl
> index ce697303b64d=2E=2Edc6790b82157 100644
> --- a/tools/libs/light/libxl_types=2Eidl
> +++ b/tools/libs/light/libxl_types=2Eidl
> @@ -584,6 +584,22 @@ libxl_xs_quota_list =3D Struct("xs_quota_list", [
>      ("quota", Array(libxl_xs_quota_item, "num_quota"))
>      ])
> =20
> +libxl_tpm_interface =3D Enumeration("tpm_interface", [
> +    (0, "default"),
> +    (1, "tis"),
> +    (2, "crb"),
> +    ])
> +
> +# Emulated TPM backed by swtpm=2E  A version of 0 means no TPM=2E
> +libxl_tpm =3D Struct("tpm", [
> +    ("statefile", string),
> +    ("statedir",  string),
> +    ("swtpm_override", string),
> +    ("version",   integer, {'init_val': '0'}),
> +    ("loglevel",  integer, {'init_val': '0'}),

init_val=3D0 is the default, since we always do memset(0) at
initialisation=2E So those 'init_val' are redundant=2E

> +    ("interface", libxl_tpm_interface),
> +    ])
> +
>  libxl_domain_build_info =3D Struct("domain_build_info",[
>      ("max_vcpus",       integer),
>      ("avail_vcpus",     libxl_bitmap),
> diff --git a/tools/libs/light/libxl_x86=2Ec b/tools/libs/light/libxl_x86=
=2Ec
> index 9e8b48372d63=2E=2E3182cfc9dfb0 100644
> --- a/tools/libs/light/libxl_x86=2Ec
> +++ b/tools/libs/light/libxl_x86=2Ec
> @@ -825,6 +825,24 @@ int libxl__arch_domain_build_info_setdefault(libxl_=
_gc *gc,
>      libxl_defbool_setdefault(&b_info->arch_x86=2Emsr_relaxed, false);
>      libxl_defbool_setdefault(&b_info->trap_unmapped_accesses, false);
> =20
> +    if (b_info->tpm=2Eversion && b_info->type =3D=3D LIBXL_DOMAIN_TYPE_=
PVH) {
> +        LOG(ERROR, "TPM is not supported for PVH guests on x86=2E");

You don't need to say "on x86" here=2E

> diff --git a/tools/xl/xl_parse=2Ec b/tools/xl/xl_parse=2Ec
> index 0ccece3e8a18=2E=2E1fed3223808e 100644
> --- a/tools/xl/xl_parse=2Ec
> +++ b/tools/xl/xl_parse=2Ec
> @@ -3060,6 +3060,26 @@ void parse_config_data(const char *config_source,
>          }
>      }
> =20
> +    if (!xlu_cfg_get_long(config, "tpm_version", &l, 0)) {
> +        b_info->tpm=2Eversion =3D l;
> +
> +        xlu_cfg_replace_string(config, "tpm_statefile",
> +                               &b_info->tpm=2Estatefile, 0);
> +        xlu_cfg_replace_string(config, "tpm_statedir",
> +                               &b_info->tpm=2Estatedir, 0);
> +        xlu_cfg_replace_string(config, "tpm_swtpm_override",
> +                               &b_info->tpm=2Eswtpm_override, 0);
> +        if (!xlu_cfg_get_long(config, "tpm_loglevel", &l, 0))
> +            b_info->tpm=2Eloglevel =3D l;
> +
> +        if (!xlu_cfg_get_string(config, "tpm_interface", &buf, 0) &&
> +            (libxl_tpm_interface_from_string(buf, &b_info->tpm=2Einterf=
ace) ||
> +             b_info->tpm=2Einterface =3D=3D LIBXL_TPM_INTERFACE_DEFAULT=
)) {
> +            fprintf(stderr, "xl: tpm_interface must be tis or crb\n");

libxl can deal with that, I think=2E

If libxl_tpm_interface_from_string() returns an error, we can just say
"unknown interface", that way, the error message won't need updating if
we add a new interface=2E

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.3a8.2f02c72d104cb5e5.1a23cd39d9c.48d7ce80c0945dc1=---

