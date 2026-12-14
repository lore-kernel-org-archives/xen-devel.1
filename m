Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D2B606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3k2yaVy
Received: from list by lists.xenproject.org with outflank-mailman.1529305.1712205 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcwzz-0003s6-60; Mon, 14 Dec 2026 03:45:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529305.1712205; Mon, 14 Dec 2026 03:45:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcwzz-0003rv-2x; Mon, 14 Dec 2026 03:45:15 +0000
Received: by outflank-mailman (input) for mailman id 1529305;
 Mon, 14 Dec 2026 03:45:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xcwzx-0003rp-4f
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 03:45:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcwzw-00B4Cf-4z
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 04:45:12 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f663e-e002-0a2a0a5209dd-0a2a4502e91a-6
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:45:12 +0100
Received: from [209.85.167.52] (helo=mail-lf1-f52.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f6647-4900-0a2a45020019-d155a734dc5d-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:45:12 +0100
Received: by mail-lf1-f52.google.com with SMTP id
 2adb3069b0e04-5c0a520df2eso1933851e87.0
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 19:45:11 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797219911; cv=none;
        d=google.com; s=arc-20260327;
        b=miGOv/RD5l7/sf4HCsihYMulVCfNUVaL7nbtGP5HPjjuzdZj0BHs+9wSDXe+S1sPBM
         X09ecnu8bmEks6oeRnTlJqPvWfgAzBjCCTuVttmE+mrjXTP8kzcPn3RlE7Jkz+1S2snF
         Ese+VtqiXn31g83UWtjhT4VWZ3VVQaiurrINdk7Uw9eF29LzyhzXJguhA9Xgjy82BbLn
         s1Q3dRXWpDlYqt3SG/n7tjx9JWlh9HyugBl4RgXHEwOZexoBp5WjaL0LbqCtScTXGLTJ
         W6fqV6cB07xekq0JDgPJJhcbxTIdCsI6AayEl8NDWwPqiGcUauiNyYTfr0yBGXZz8M3N
         mY0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3KlaCxj6gaufAqResx0HYDfxKXSZIrAm95M9c+deLUM=;
        fh=uS4mHMliXAghaYYH7t8VSaUQLoiFMINtH3x9rsW5eMM=;
        b=c11xdnN6j7QeWGKuO7ybG1YcIudiBYnIzkQblVFD4rZoFgezLzo3xevx8FzVntFu+5
         FB3j80IGmXCDd/4AikwqKpY6va1IDnuGBVzDsAHZLnzACdi0Lv+wKQ5j875HZccqgfP+
         y5swgoUQrKWAeaaOy65TuEm7aenU3+L5whgYHbmAZvq3RVI5iqP0rfGbf9FwrZkiHcdf
         IRJ1HBkrN6Uz2xhCNiHP4grYnwrVS7dSji+3R3DvW9t3zaFle4NqwtXmElDPwoeFuldN
         JKz7m8vXhhJNS4xn5hhApNzKsfT1SL5oEHNa5eSlDTRHr2mMpB2s/x1OiLHRsvnlKBAH
         BqRw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219911; x=1797824711; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3KlaCxj6gaufAqResx0HYDfxKXSZIrAm95M9c+deLUM=;
        b=U3k2yaVyk6JWlOoHset6ozwfNpH9HdpW8PHz/0bqeDf2DZKhzmKgTzdqZggUN/4zYw
         KB3uyAhVfeVDVQtmY06hpSAm21h2oje7QCp9GQD9cdNFes9T0DWOnEytNJTtSFBnidHe
         U6l6GOmR5QATNs8Yy62/FWf1IBSRm1YvHAWVaH3HMM4DafLuDZcLL75moVMnU6RWfiPK
         HF4DNtmozLPCODexpxMYp8zV6NwL9mqhHzbGkkYERJsITcQu4NUS2vtSUc7gEevncgw8
         n8/1tAG3A8GWrVsUkiI79fczMhBbw4se6/fZyUmjjS09kqhNCo8j9QOLiVBErViaP/GK
         6V8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219911; x=1797824711;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KlaCxj6gaufAqResx0HYDfxKXSZIrAm95M9c+deLUM=;
        b=tbtWmK5j9RLjs1RiWUI6zpcDWfwd33e/bRDFIVCUjwZ3Wr6ZRh1XiK5alxMUvelHN/
         Jbdqg6+0wA4NUSvW9gCgJDzMWDApni7oknOdbYO69dfX6XkM0/bbuw6gYDyK/AE/zdo7
         XTbUdhJS+80CIjG3w7hh2xehbF2aLEpnamAxLHNgkm+dcPIGkIV/Oaa8CItiAj6N1dgg
         XBK+7BxCIegnEzMpQ/DQk6sKIsdUAmlaKZ2ved7zAytPr0fZQ0FQtp1w00niMJbGF6jo
         ic1e7y1TFGZ3MBtitefY1hokWJhJRrLvjk6dM+ywo6LrkUCMo5r0pIYSV0C4Y0JfZKRD
         gL1Q==
X-Gm-Message-State: AB4q+uHUi1ZuYjnkrrouHbGCYQ647xVrW1zt3AFWHv1xoGwDfh+gk0xX
	+WjyGVh/9yoNYiEDexbKnoX5Fvkx7MFBV0YmM3FbPD0kj5Vnu+UlHrxfcUi2e0yaW9F0f+V5qVh
	2b0OtLzxbe3EbCM0JuLda8/Yu9nUtoSQ=
X-Gm-Gg: AZFdTZdo0OIiHdiOsw1vWqI6sLyXRmlR0RY7zmYte8vSHJT2eFVTvk9xS4a8lCB83K2
	5Ev0B5rfHmeowfKhxjnaRQ79dylLQzt64lRksikRx6+quITvuuoCRGk/+iX9KOWt6BdCrxgcVaU
	3Gc2/GeW2ZYmgPxaDh45imCRFqhPry6CTxB6v8Qyg0QKCiyzabdprkgd848yDvS6I4Qh1xIFnsj
	jEbjD01F/6bJQr3B41OaIWbins/zuaQ7l7N2kqJFa6F/nrzQVyFhYP0mq91oLAD3ThNNYbCq/oE
	CvNW81kFbDRntHIlMcZCnDNrQoHZqSKEP2j7UXkhYZWlEUc63uvMRu4u8q7SW8DNznPZgqE4ho/
	EqX9LK7u0Eg9cFx4RL5iRCWnWJ/8XRqwPZedtPUw=
X-Received: by 2002:a05:6512:33cb:b0:5c3:976b:7c17 with SMTP id
 2adb3069b0e04-5c5189b35cbmr1205241e87.61.1797219911071; Sun, 13 Dec 2026
 19:45:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <9a738e6cf9c913131239a2518cda3fa9b3b3f53f.1793726692.git.milan_djokic@epam.com>
In-Reply-To: <9a738e6cf9c913131239a2518cda3fa9b3b3f53f.1793726692.git.milan_djokic@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 05:45:00 +0200
X-Gm-Features: Aa3M54p9lU6NPrlriu-IoyB3O0JFTE6kBOsfB5i0axisVfk04d68-tJ_kVivXiI
Message-ID: <CAGeoDV_RoA8k+igtwQKa_rerCcLup21Qb2thm0SFx_6f9hxP0A@mail.gmail.com>
Subject: Re: [PATCH v5 01/22] xen/arm: smmuv3: Maintain a SID->device structure
To: Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Jean-Philippe Brucker <jean-philippe@linaro.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Rahul Singh <rahul.singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, 
	Julien Grall <julien@xen.org>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Joerg Roedel <jroedel@suse.de>, 
	Nicolin Chen <nicolinc@nvidia.com>, Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1797219912-33D986C6-EC07E95C/0/0
X-purgate-type: clean
X-purgate-size: 12679
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Milan,

Thank you for the patch.

On Tue, Nov 3, 2026 at 7:30=E2=80=AFPM Milan Djokic <milan_djokic@epam.com>=
 wrote:
>
> From: Jean-Philippe Brucker <jean-philippe@linaro.org>
>
> Backport Linux commits cdf315f907d4 and b00d24997a11, adapted to the Xen
> SMMUv3 implementation.
>
> When handling faults from the event or PRI queue, we need to find the
> struct device associated with a SID. Add an rb_tree to keep track of
> SIDs.
>
> Also handle duplicate SIDs, as bridged PCI devices may have multiple
> streams with the same SID.
>
> The backport is adapted to Xen's SMMUv3 driver structure and types.
> Fixes are also included in the master insertion rollback
> and teardown paths to correctly handle partially
> inserted stream entries and avoid leaving stale rb_tree nodes.
>
> Linux commits:
>
>   cdf315f907d4 ("iommu/arm-smmu-v3: Maintain a SID->device structure")
>   b00d24997a11 ("iommu/arm-smmu-v3: Fix iommu_device_probe bug due to dup=
licated stream ids")
>
> Link: https://lore.kernel.org/r/20210401154718.307519-8-jean-philippe@lin=
aro.org
> Link: https://lore.kernel.org/r/20250415185620.504299-1-nicolinc@nvidia.c=
om
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
cdf315f907d4
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
b00d24997a11
>
> Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
> Signed-off-by: Joerg Roedel <jroedel@suse.de>
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> Signed-off-by: Will Deacon <will@kernel.org>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> ---
>  xen/drivers/passthrough/arm/smmu-v3.c | 177 ++++++++++++++++++++++----
>  xen/drivers/passthrough/arm/smmu-v3.h |  13 +-
>  2 files changed, 163 insertions(+), 27 deletions(-)
>
> diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthro=
ugh/arm/smmu-v3.c
> index 232df2421c..d49085b38f 100644
> --- a/xen/drivers/passthrough/arm/smmu-v3.c
> +++ b/xen/drivers/passthrough/arm/smmu-v3.c
> @@ -809,6 +809,27 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_d=
evice *smmu, u32 sid)
>         return 0;
>  }
>
> +__maybe_unused
> +static struct arm_smmu_master *
> +arm_smmu_find_master(struct arm_smmu_device *smmu, u32 sid)
> +{
> +       struct rb_node *node;
> +       struct arm_smmu_stream *stream;
> +
> +       node =3D smmu->streams.rb_node;
> +       while (node) {
> +               stream =3D rb_entry(node, struct arm_smmu_stream, node);
> +               if (stream->id < sid)
> +                       node =3D node->rb_right;
> +               else if (stream->id > sid)
> +                       node =3D node->rb_left;
> +               else
> +                       return stream->master;
> +       }
> +
> +       return NULL;
> +}
> +
>  /* IRQ and event handlers */
>  static void arm_smmu_evtq_tasklet(void *dev)
>  {
> @@ -1042,8 +1063,8 @@ static int arm_smmu_atc_inv_master(struct arm_smmu_=
master *master,
>         if (!master->ats_enabled)
>                 return 0;
>
> -       for (i =3D 0; i < master->num_sids; i++) {
> -               cmd->atc.sid =3D master->sids[i];
> +       for (i =3D 0; i < master->num_streams; i++) {
> +               cmd->atc.sid =3D master->streams[i].id;
>                 arm_smmu_cmdq_issue_cmd(master->smmu, cmd);
>         }
>
> @@ -1271,13 +1292,13 @@ static void arm_smmu_install_ste_for_dev(struct a=
rm_smmu_master *master)
>         int i, j;
>         struct arm_smmu_device *smmu =3D master->smmu;
>
> -       for (i =3D 0; i < master->num_sids; ++i) {
> -               u32 sid =3D master->sids[i];
> +       for (i =3D 0; i < master->num_streams; ++i) {
> +               u32 sid =3D master->streams[i].id;
>                 __le64 *step =3D arm_smmu_get_step_for_sid(smmu, sid);
>
>                 /* Bridged PCI devices may end up with duplicated IDs */
>                 for (j =3D 0; j < i; j++)
> -                       if (master->sids[j] =3D=3D sid)
> +                       if (master->streams[j].id =3D=3D sid)
>                                 break;
>                 if (j < i)
>                         continue;
> @@ -1486,6 +1507,123 @@ static bool arm_smmu_sid_in_range(struct arm_smmu=
_device *smmu, u32 sid)
>
>         return sid < limit;
>  }
> +
> +static int arm_smmu_insert_master(struct arm_smmu_device *smmu,
> +                                 struct arm_smmu_master *master)
> +{
> +       int i;
> +       int ret =3D 0;
> +       struct arm_smmu_stream *new_stream, *cur_stream;
> +       struct rb_node **new_node, *parent_node =3D NULL;
> +       struct iommu_fwspec *fwspec =3D dev_iommu_fwspec_get(master->dev)=
;
> +       bool *insert;
> +
> +       master->streams =3D _xzalloc_array(sizeof(*master->streams), size=
of(void *),
> +                                       fwspec->num_ids);
> +       if (!master->streams)
> +               return -ENOMEM;
> +
> +       insert =3D _xzalloc_array(sizeof(bool), sizeof(bool *),
> +                                       fwspec->num_ids);
> +       if (!insert) {
> +               xfree(master->streams);
> +               master->streams =3D NULL;
> +               return -ENOMEM;
> +       }
> +
> +       master->num_streams =3D fwspec->num_ids;
> +
> +       mutex_lock(&smmu->streams_mutex);
> +       for (i =3D 0; i < fwspec->num_ids; i++) {
> +               u32 sid =3D fwspec->ids[i];
> +               insert[i] =3D false;
> +
> +               new_stream =3D &master->streams[i];
> +               new_stream->id =3D sid;
> +               new_stream->master =3D master;
> +               RB_CLEAR_NODE(&new_stream->node);
> +
> +               /*
> +                * Check the SIDs are in range of the SMMU and our stream=
 table
> +                */
> +               if (!arm_smmu_sid_in_range(smmu, sid)) {
> +                       ret =3D -ERANGE;
> +                       break;
> +               }
> +
> +               /* Ensure l2 strtab is initialised */
> +               if (smmu->features & ARM_SMMU_FEAT_2_LVL_STRTAB) {
> +                       ret =3D arm_smmu_init_l2_strtab(smmu, sid);
> +                       if (ret)
> +                               break;
> +               }
> +
> +               /* Insert into SID tree */
> +               insert[i] =3D true;
> +               new_node =3D &(smmu->streams.rb_node);
> +               while (*new_node) {
> +                       cur_stream =3D rb_entry(*new_node, struct arm_smm=
u_stream,
> +                                             node);
> +                       parent_node =3D *new_node;
> +                       if (cur_stream->id > new_stream->id) {
> +                               new_node =3D &((*new_node)->rb_left);
> +                       } else if (cur_stream->id < new_stream->id) {
> +                               new_node =3D &((*new_node)->rb_right);
> +                       } else if (cur_stream->master =3D=3D master) {
> +                               /* Bridged PCI devices may end up with du=
plicated IDs */
> +                               insert[i] =3D false;
> +                               break;
> +                       }
> +                       else {
> +                               dev_warn(master->dev,
> +                                        "stream %u already in tree\n",
> +                                        cur_stream->id);
> +                               ret =3D -EINVAL;
> +                               insert[i] =3D false;
> +                               break;
> +                       }
> +               }
> +               if (ret)
> +                       break;
> +
> +               if(insert[i]) {
> +                       rb_link_node(&new_stream->node, parent_node, new_=
node);
> +                       rb_insert_color(&new_stream->node, &smmu->streams=
);
> +               }
> +       }
> +
> +       if (ret) {
> +               for (i--; i >=3D 0; i--)
> +                       if (insert[i])
> +                               rb_erase(&master->streams[i].node, &smmu-=
>streams);
> +               xfree(master->streams);
> +               master->streams =3D NULL;
> +       }
> +       mutex_unlock(&smmu->streams_mutex);
> +
> +       xfree(insert);
> +
> +       return ret;
> +}
> +
> +static void arm_smmu_remove_master(struct arm_smmu_master *master)
> +{
> +       int i;
> +       struct arm_smmu_device *smmu =3D master->smmu;
> +       struct iommu_fwspec *fwspec =3D dev_iommu_fwspec_get(master->dev)=
;
> +
> +       if (!smmu || !master->streams)
> +               return;
> +
> +       mutex_lock(&smmu->streams_mutex);
> +       for (i =3D 0; i < fwspec->num_ids; i++)
> +               if(!RB_EMPTY_NODE(&master->streams[i].node))
> +                       rb_erase(&master->streams[i].node, &smmu->streams=
);
> +       mutex_unlock(&smmu->streams_mutex);
> +
> +       xfree(master->streams);
> +}
> +
>  /* Forward declaration */
>  static struct arm_smmu_device *arm_smmu_get_by_dev(const struct device *=
dev);
>  static int arm_smmu_assign_dev(struct domain *d, u8 devfn, struct device=
 *dev,
> @@ -1552,7 +1690,7 @@ static int arm_smmu_remove_device(uint8_t devfn, st=
ruct device *dev)
>
>  static int arm_smmu_add_device(u8 devfn, struct device *dev)
>  {
> -       int i, ret;
> +       int ret;
>         struct arm_smmu_device *smmu;
>         struct arm_smmu_master *master;
>         struct iommu_fwspec *fwspec;
> @@ -1561,7 +1699,6 @@ static int arm_smmu_add_device(u8 devfn, struct dev=
ice *dev)
>         if ( dev_is_pci(dev) )
>         {
>                 struct pci_dev *pdev =3D dev_to_pci(dev);
> -               int ret;
>
>                 /* Ignore calls for phantom functions */
>                 if ( devfn !=3D pdev->devfn )
> @@ -1589,26 +1726,11 @@ static int arm_smmu_add_device(u8 devfn, struct d=
evice *dev)
>
>         master->dev =3D dev;
>         master->smmu =3D smmu;
> -       master->sids =3D fwspec->ids;
> -       master->num_sids =3D fwspec->num_ids;
>         dev_iommu_priv_set(dev, master);
>
> -       /* Check the SIDs are in range of the SMMU and our stream table *=
/
> -       for (i =3D 0; i < master->num_sids; i++) {
> -               u32 sid =3D master->sids[i];
> -
> -               if (!arm_smmu_sid_in_range(smmu, sid)) {
> -                       ret =3D -ERANGE;
> -                       goto err_free_master;
> -               }
> -
> -               /* Ensure l2 strtab is initialised */
> -               if (smmu->features & ARM_SMMU_FEAT_2_LVL_STRTAB) {
> -                       ret =3D arm_smmu_init_l2_strtab(smmu, sid);
> -                       if (ret)
> -                               goto err_free_master;
> -               }
> -       }
> +       ret =3D arm_smmu_insert_master(smmu, master);
> +       if (ret)
> +               goto err_free_master;
>
>         /*
>          * Note that PASID must be enabled before, and disabled after ATS=
:
> @@ -1655,6 +1777,8 @@ static int arm_smmu_add_device(u8 devfn, struct dev=
ice *dev)
>         return 0;
>
>  err_free_master:
> +       arm_smmu_disable_pasid(master);
> +       arm_smmu_remove_master(master);
>         xfree(master);
>         dev_iommu_priv_set(dev, NULL);
>         return ret;
> @@ -1853,6 +1977,9 @@ static int __init arm_smmu_init_structures(struct a=
rm_smmu_device *smmu)
>  {
>         int ret;
>
> +       mutex_init(&smmu->streams_mutex);
> +       smmu->streams =3D RB_ROOT;
> +
>         ret =3D arm_smmu_init_queues(smmu);
>         if (ret)
>                 return ret;
> diff --git a/xen/drivers/passthrough/arm/smmu-v3.h b/xen/drivers/passthro=
ugh/arm/smmu-v3.h
> index ab07366294..ab1f29f6c7 100644
> --- a/xen/drivers/passthrough/arm/smmu-v3.h
> +++ b/xen/drivers/passthrough/arm/smmu-v3.h
> @@ -639,6 +639,15 @@ struct arm_smmu_device {
>         struct tasklet          evtq_irq_tasklet;
>         struct tasklet          priq_irq_tasklet;
>         struct tasklet          combined_irq_tasklet;
> +
> +       struct rb_root          streams;

Could you please include <xen/rbtree.h> in this header?

Without it, patch 07 fails to build with CONFIG_NEW_VGIC=3Dy
when vsmmu-v3.c includes smmu-v3.h.

With this change and Stefano's fix applied,

Acked-by: Mykola Kvach <mykola_kvach@epam.com>

Best regards,
Mykola

