Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B684606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 00:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0ZNP/E1
Received: from list by lists.xenproject.org with outflank-mailman.1538852.1717698 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeM8X-0003j4-09; Fri, 18 Dec 2026 00:47:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538852.1717698; Fri, 18 Dec 2026 00:47:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeM8W-0003iu-Sn; Fri, 18 Dec 2026 00:47:52 +0000
Received: by outflank-mailman (input) for mailman id 1538852;
 Fri, 18 Dec 2026 00:47:51 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeM8U-0003hV-S0
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 00:47:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeM8S-00Ae9T-PH
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 01:47:48 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b248237-8faa-0a2a0a5109dd-0a2a450cebd4-40
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 01:47:48 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2482b3-f479-0a2a450c0019-aceafc1fa208-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 01:47:48 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5447045706;
 Fri, 18 Dec 2026 00:47:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3101F000D9;
 Fri, 18 Dec 2026 00:47:44 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797554866;
	bh=Prsb6iouHBdNX0qOAJXsqa1l038NlbGTqEKz8605/8A=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=A0ZNP/E1xTtQmj4yvn6BOty4ZkwgqsIc2C8TUH8oSkZj58Cf3k49mR4A57eLqGST8
	 Ca7EbAdjXhqeRAIV3FuI97XNLF04vvY0Zp/mKTMMYzLqZ9XhZN8w366TDw6MagZ3Uy
	 Ktgfb6y0Lc0HNZmza8aiEsxbryyF+P4zKMXiaYFYNA8Rm2hXOSjRHwMNZZAmK2urgQ
	 ftmRviEF+KIBDnRcazhWq+vRiSit9PdV82JaGW7bNFfwYqsAntzBRcxOIsJRI/GVCy
	 etZJqYyV1xCHYEYZXXlZFq7sbw5Q75nutQypgjDin0BRJb75X1q14oimL8xyhVso9I
	 1KxkLjafDOuFg==
Date: Thu, 17 Dec 2026 16:47:43 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    "stewart.hildebrand | Guest" <stewart.hildebrand@amd.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v6 3/5] vpci: allow queueing of mapping operations
In-Reply-To: <216d92deb9afc2b234d1dce23dd06f95900f21ce.1797418803.git.mykyta_poturai@epam.com>
Message-ID: <057cbb69-4cab-bfd2-d4ea-b97e2b4dd145@kernel.org>
References: <cover.1797418803.git.mykyta_poturai@epam.com> <216d92deb9afc2b234d1dce23dd06f95900f21ce.1797418803.git.mykyta_poturai@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797554868-012C8A5B-EBF8BB7A/0/0
X-purgate-type: clean
X-purgate-size: 22555
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Mykyta Poturai wrote:
> From: Stewart Hildebrand <stewart.hildebrand@amd.com>
> 
> Introduce vPCI BAR mapping task queue. Store information needed to
> map/unmap BARs in struct vpci_map_task. Allow queueing of BAR map/unmap
> operations in a list, thus making it possible to perform multiple p2m
> operations associated with single PCI config space register access.
> 
> The rangesets describing the ranges to be (un)mapped move from struct
> vpci_bar into the task. They are only live for the duration of the
> operation, and a single per-device rangeset cannot describe more than
> one queued operation. Allocate them along with the task and free them
> once the task has been processed.
> 
> This is preparatory work for further changes that need to perform
> multiple unmap/map operations before returning to guest.
> 
> At the moment, only a single operation will be queued. However, when
> multiple operations are queued, there is a check in modify_bars() to
> skip BARs already in the requested state that will no longer be accurate
> because it doesn't take pending operations into account. Remove this
> check in preparation of upcoming changes.
> 
> Amends: 622bdd962822 ("vpci/header: handle p2m range sets per BAR")
> Message-ID: <20260406191203.97662-3-stewart.hildebrand@amd.com>
> Signed-off-by: Stewart Hildebrand <stewart.hildebrand@amd.com>
> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>
> ---
> v5->v6:
> * free queued map tasks in vcpu_teardown()
> * assert on v->domain->pci_lock in vpci_process_map_task()
> * fix tools/tests/vpci build
> 
> v4->v5:
> * make vpci_vcpu_init inline
> * move vpci_map_task to private
> * fix vpi_map_task hole
> * fix formatting
> * clarify commit message
> 
> v3->v4:
> * drop "vpci: Use pervcpu ranges for BAR mapping"; the rangesets are
>   now allocated per task here rather than per vcpu, so that patch only
>   added code this one removed again
> * non-functional churn split out into "vpci: use a local variable for
>   the BAR rangeset"
> 
> v2->v3:
> * new patch in this series, borrowed from [1]
> 
> [1]: https://patchew.org/Xen/20260406191203.97662-1-stewart.hildebrand@amd.com/20260406191203.97662-3-stewart.hildebrand@amd.com/
> ---
>  xen/common/domain.c        |   3 +
>  xen/drivers/vpci/header.c  | 235 ++++++++++++++++++++++++-------------
>  xen/drivers/vpci/private.h |  13 ++
>  xen/drivers/vpci/vpci.c    |   5 -
>  xen/include/xen/vpci.h     |  18 ++-
>  5 files changed, 179 insertions(+), 95 deletions(-)
> 
> diff --git a/xen/common/domain.c b/xen/common/domain.c
> index 5e08889ecc..8ce9fde74e 100644
> --- a/xen/common/domain.c
> +++ b/xen/common/domain.c
> @@ -440,6 +440,7 @@ static int vmtrace_alloc_buffer(struct vcpu *v)
>  static int vcpu_teardown(struct vcpu *v)
>  {
>      vmtrace_free_buffer(v);
> +    vpci_vcpu_destroy(&v->vpci);
>  
>      return 0;
>  }
> @@ -479,6 +480,8 @@ struct vcpu *vcpu_create(struct domain *d, unsigned int vcpu_id)
>      v->vcpu_id = vcpu_id;
>      v->dirty_cpu = VCPU_CPU_CLEAN;
>  
> +    vpci_vcpu_init(&v->vpci);
> +
>      if ( is_idle_domain(d) )
>      {
>          v->runstate.state = RUNSTATE_running;
> diff --git a/xen/drivers/vpci/header.c b/xen/drivers/vpci/header.c
> index 33ef6f0cb7..ad90d7b2ec 100644
> --- a/xen/drivers/vpci/header.c
> +++ b/xen/drivers/vpci/header.c
> @@ -23,6 +23,7 @@
>  #include <xen/lib.h>
>  #include <xen/sched.h>
>  #include <xen/softirq.h>
> +#include <xen/xvmalloc.h>
>  
>  #include <xsm/xsm.h>
>  
> @@ -35,7 +36,7 @@
>  
>  struct map_data {
>      struct domain *d;
> -    const struct vpci_bar *bar;
> +    const struct vpci_bar_map *bar;
>      bool map;
>  };
>  
> @@ -174,32 +175,23 @@ static void modify_decoding(const struct pci_dev *pdev, uint16_t cmd,
>          ASSERT_UNREACHABLE();
>  }
>  
> -bool vpci_process_pending(struct vcpu *v)
> +static int vpci_process_map_task(struct vpci_map_task *task, struct vcpu *v)
>  {
> -    const struct pci_dev *pdev = v->vpci.pdev;
> -    struct vpci_header *header = NULL;
>      unsigned int i;
> +    const struct pci_dev *pdev = task->pdev;
>  
> -    if ( !pdev )
> -        return false;
> -
> -    read_lock(&v->domain->pci_lock);
> +    ASSERT(rw_is_locked(&v->domain->pci_lock));
>  
>      if ( !pdev->vpci || (v->domain != pdev->domain) )
> -    {
> -        v->vpci.pdev = NULL;
> -        read_unlock(&v->domain->pci_lock);
> -        return false;
> -    }
> +        return -EINVAL;
>  
> -    header = &pdev->vpci->header;
> -    for ( i = 0; i < ARRAY_SIZE(header->bars); i++ )
> +    for ( i = 0; i < ARRAY_SIZE(task->bars); i++ )
>      {
> -        struct vpci_bar *bar = &header->bars[i];
> +        struct vpci_bar_map *bar = &task->bars[i];
>          struct rangeset *mem = bar->mem;
>          struct map_data data = {
> -            .d = v->domain,
> -            .map = v->vpci.cmd & PCI_COMMAND_MEMORY,
> +            .d = pdev->domain,
> +            .map = task->cmd & PCI_COMMAND_MEMORY,
>              .bar = bar,
>          };
>          int rc;
> @@ -210,39 +202,93 @@ bool vpci_process_pending(struct vcpu *v)
>          rc = rangeset_consume_ranges(mem, map_range, &data);
>  
>          if ( rc == -ERESTART )
> -        {
> -            read_unlock(&v->domain->pci_lock);
> -            return true;
> -        }
> +            return rc;
>  
>          if ( rc )
>          {
>              spin_lock(&pdev->vpci->lock);
>              /* Disable memory decoding unconditionally on failure. */
> -            modify_decoding(pdev, v->vpci.cmd & ~PCI_COMMAND_MEMORY,
> -                            false);
> +            modify_decoding(pdev, task->cmd & ~PCI_COMMAND_MEMORY, false);
>              spin_unlock(&pdev->vpci->lock);
>  
> -            /* Clean all the rangesets */
> -            for ( i = 0; i < ARRAY_SIZE(header->bars); i++ )
> -                if ( !rangeset_is_empty(header->bars[i].mem) )
> -                     rangeset_purge(header->bars[i].mem);
> +            if ( !is_hardware_domain(pdev->domain) )
> +                domain_crash(pdev->domain);
>  
> -            v->vpci.pdev = NULL;
> +            return rc;
> +        }
> +    }
> +
> +    spin_lock(&pdev->vpci->lock);
> +    modify_decoding(pdev, task->cmd, task->rom_only);
> +    spin_unlock(&pdev->vpci->lock);
> +
> +    return 0;
> +}
>  
> +static void destroy_map_task(struct vpci_map_task *task)
> +{
> +    unsigned int i;
> +
> +    if ( !task )
> +    {
> +        ASSERT_UNREACHABLE();
> +        return;
> +    }
> +
> +    for ( i = 0; i < ARRAY_SIZE(task->bars); i++ )
> +        rangeset_destroy(task->bars[i].mem);
> +
> +    xvfree(task);
> +}
> +
> +static void clear_map_queue(struct vpci_vcpu *v)
> +{
> +    struct vpci_map_task *task;
> +
> +    while ( (task = list_first_entry_or_null(&v->task_queue,
> +                                             struct vpci_map_task,
> +                                             next)) != NULL )
> +    {
> +        list_del(&task->next);
> +        destroy_map_task(task);
> +    }
> +}
> +
> +void vpci_vcpu_destroy(struct vpci_vcpu *v)
> +{
> +    clear_map_queue(v);
> +}
> +
> +bool vpci_process_pending(struct vcpu *v)
> +{
> +    struct vpci_map_task *task;
> +
> +    if ( list_empty(&v->vpci.task_queue) )
> +        return false;
> +
> +    read_lock(&v->domain->pci_lock);
> +
> +    while ( (task = list_first_entry_or_null(&v->vpci.task_queue,
> +                                             struct vpci_map_task,
> +                                             next)) != NULL )
> +    {
> +        int rc = vpci_process_map_task(task, v);
> +
> +        if ( rc == -ERESTART )
> +        {
>              read_unlock(&v->domain->pci_lock);
> +            return true;
> +        }
>  
> -            if ( !is_hardware_domain(v->domain) )
> -                domain_crash(v->domain);
> +        list_del(&task->next);
> +        destroy_map_task(task);
>  
> -            return false;
> +        if ( rc )
> +        {
> +            clear_map_queue(&v->vpci);
> +            break;
>          }
>      }
> -    v->vpci.pdev = NULL;
> -
> -    spin_lock(&pdev->vpci->lock);
> -    modify_decoding(pdev, v->vpci.cmd, v->vpci.rom_only);
> -    spin_unlock(&pdev->vpci->lock);
>  
>      read_unlock(&v->domain->pci_lock);
>  
> @@ -250,17 +296,16 @@ bool vpci_process_pending(struct vcpu *v)
>  }
>  
>  static int __init apply_map(struct domain *d, const struct pci_dev *pdev,
> -                            uint16_t cmd)
> +                            struct vpci_map_task *task)
>  {
> -    struct vpci_header *header = &pdev->vpci->header;
>      int rc = 0;
>      unsigned int i;
>  
>      ASSERT(rw_is_write_locked(&d->pci_lock));
>  
> -    for ( i = 0; i < ARRAY_SIZE(header->bars); i++ )
> +    for ( i = 0; i < ARRAY_SIZE(task->bars); i++ )
>      {
> -        struct vpci_bar *bar = &header->bars[i];
> +        struct vpci_bar_map *bar = &task->bars[i];
>          struct rangeset *mem = bar->mem;
>          struct map_data data = { .d = d, .map = true, .bar = bar };
>  
> @@ -281,12 +326,46 @@ static int __init apply_map(struct domain *d, const struct pci_dev *pdev,
>          }
>      }
>      if ( !rc )
> -        modify_decoding(pdev, cmd, false);
> +        modify_decoding(pdev, task->cmd, false);
>  
>      return rc;
>  }
>  
> -static void defer_map(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
> +static struct vpci_map_task *alloc_map_task(const struct pci_dev *pdev,
> +                                            uint16_t cmd, bool rom_only)
> +{
> +    struct vpci_map_task *task;
> +    unsigned int i;
> +
> +    task = xvzalloc(struct vpci_map_task);
> +    if ( !task )
> +        return NULL;
> +
> +    for ( i = 0; i < ARRAY_SIZE(task->bars); i++ )
> +    {
> +        if ( !MAPPABLE_BAR(&pdev->vpci->header.bars[i]) )
> +            continue;
> +
> +        task->bars[i].mem = rangeset_new(pdev->domain, NULL,
> +                                         RANGESETF_no_print);
> +        if ( !task->bars[i].mem )
> +        {
> +            destroy_map_task(task);
> +            return NULL;
> +        }
> +
> +        task->bars[i].addr = pdev->vpci->header.bars[i].addr;
> +        task->bars[i].guest_addr = pdev->vpci->header.bars[i].guest_addr;
> +    }
> +
> +    task->cmd = cmd;
> +    task->rom_only = rom_only;
> +    task->pdev = pdev;
> +
> +    return task;
> +}
> +
> +static void defer_map(struct vpci_map_task *task)
>  {
>      struct vcpu *curr = current;
>  
> @@ -296,9 +375,8 @@ static void defer_map(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>       * is mapped. This can lead to parallel mapping operations being
>       * started for the same device if the domain is not well-behaved.
>       */
> -    curr->vpci.pdev = pdev;
> -    curr->vpci.cmd = cmd;
> -    curr->vpci.rom_only = rom_only;
> +    list_add_tail(&task->next, &curr->vpci.task_queue);
> +
>      /*
>       * Raise a scheduler softirq in order to prevent the guest from resuming
>       * execution with pending mapping operations, to trigger the invocation
> @@ -313,11 +391,16 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>      struct pci_dev *tmp;
>      const struct domain *d;
>      const struct vpci_msix *msix = pdev->vpci->msix;
> +    struct vpci_map_task *task;
>      unsigned int i, j;
>      int rc;
>  
>      ASSERT(rw_is_write_locked(&pdev->domain->pci_lock));
>  
> +    task = alloc_map_task(pdev, cmd, rom_only);
> +    if ( !task )
> +        return -ENOMEM;
> +
>      /*
>       * Create a rangeset per BAR that represents the current device memory
>       * region and compare it against all the currently active BAR memory
> @@ -333,7 +416,7 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>      for ( i = 0; i < ARRAY_SIZE(header->bars); i++ )
>      {
>          struct vpci_bar *bar = &header->bars[i];
> -        struct rangeset *mem = bar->mem;
> +        struct rangeset *mem = task->bars[i].mem;
>          unsigned long start = PFN_DOWN(bar->addr);
>          unsigned long end = PFN_DOWN(bar->addr + bar->size - 1);
>          unsigned long start_guest = PFN_DOWN(bar->guest_addr);
> @@ -344,9 +427,7 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>  
>          if ( !MAPPABLE_BAR(bar) ||
>               (rom_only ? bar->type != VPCI_BAR_ROM
> -                       : (bar->type == VPCI_BAR_ROM && !header->rom_enabled)) ||
> -             /* Skip BARs already in the requested state. */
> -             bar->enabled == !!(cmd & PCI_COMMAND_MEMORY) )
> +                       : (bar->type == VPCI_BAR_ROM && !header->rom_enabled)) )

Please keep it when unmapping:

        if ( !MAPPABLE_BAR(bar) || 
             (rom_only ? bar->type != VPCI_BAR_ROM
                       : (bar->type == VPCI_BAR_ROM && !header->rom_enabled)) ||
             /*
              * Skip BARs that are not mapped when unmapping: one that
              * pci_check_bar() rejected may have been moved since.
              */
             (!(cmd & PCI_COMMAND_MEMORY) && !bar->enabled) )
            continue


>              continue;
>  
>          if ( !pci_check_bar(pdev, _mfn(start), _mfn(end)) )
> @@ -369,7 +450,8 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>              gprintk(XENLOG_G_WARNING,
>                      "%pp: can't map BAR%u - offset mismatch: %#lx vs %#lx\n",
>                      &pdev->sbdf, i, bar->guest_addr, bar->addr);
> -            return -EINVAL;
> +            rc = -EINVAL;
> +            goto fail;
>          }
>  
>          rc = rangeset_add_range(mem, start_guest, end_guest);
> @@ -377,13 +459,13 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>          {
>              printk(XENLOG_G_WARNING "Failed to add [%lx, %lx]: %d\n",
>                     start_guest, end_guest, rc);
> -            return rc;
> +            goto fail;
>          }
>  
>          /* Check for overlap with the already setup BAR ranges. */
>          for ( j = 0; j < i; j++ )
>          {
> -            struct rangeset *prev_mem = header->bars[j].mem;
> +            struct rangeset *prev_mem = task->bars[j].mem;
>  
>              if ( rangeset_is_empty(prev_mem) )
>                  continue;
> @@ -394,7 +476,7 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>                  gprintk(XENLOG_WARNING,
>                         "%pp: failed to remove overlapping range [%lx, %lx]: %d\n",
>                          &pdev->sbdf, start_guest, end_guest, rc);
> -                return rc;
> +                goto fail;
>              }
>          }
>  
> @@ -404,7 +486,7 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>              gprintk(XENLOG_WARNING,
>                      "%pp: failed to sanitize BAR#%u memory: %d\n",
>                      &pdev->sbdf, i, rc);
> -            return rc;
> +            goto fail;
>          }
>      }
>  
> @@ -415,9 +497,9 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>          unsigned long end = PFN_DOWN(vmsix_table_addr(pdev->vpci, i) +
>                                       vmsix_table_size(pdev->vpci, i) - 1);
>  
> -        for ( j = 0; j < ARRAY_SIZE(header->bars); j++ )
> +        for ( j = 0; j < ARRAY_SIZE(task->bars); j++ )
>          {
> -            struct rangeset *mem = header->bars[j].mem;
> +            struct rangeset *mem = task->bars[j].mem;
>  
>              if ( rangeset_is_empty(mem) )
>                  continue;
> @@ -428,7 +510,7 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>                  gprintk(XENLOG_WARNING,
>                         "%pp: failed to remove MSIX table [%lx, %lx]: %d\n",
>                          &pdev->sbdf, start, end, rc);
> -                return rc;
> +                goto fail;
>              }
>          }
>      }
> @@ -472,7 +554,7 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>                  for ( j = 0; j < ARRAY_SIZE(header->bars); j++)
>                  {
>                      const struct vpci_bar *bar = &header->bars[j];
> -                    struct rangeset *mem = bar->mem;
> +                    struct rangeset *mem = task->bars[j].mem;
>  
>                      if ( !rangeset_overlaps_range(mem, start, end) ||
>                           /*
> @@ -491,7 +573,7 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>                          gprintk(XENLOG_WARNING,
>                                  "%pp: failed to remove [%lx, %lx]: %d\n",
>                                  &pdev->sbdf, start, end, rc);
> -                        return rc;
> +                        goto fail;
>                      }
>                  }
>              }
> @@ -514,12 +596,19 @@ int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>           * will always be to establish mappings and process all the BARs.
>           */
>          ASSERT((cmd & PCI_COMMAND_MEMORY) && !rom_only);
> -        return apply_map(pdev->domain, pdev, cmd);
> +        rc = apply_map(pdev->domain, pdev, task);
> +        destroy_map_task(task);
> +        return rc;
>      }
>  
> -    defer_map(pdev, cmd, rom_only);
> +    defer_map(task);
>  
>      return 0;
> +
> + fail:
> +    destroy_map_task(task);
> +
> +    return rc;
>  }
>  
>  static void cf_check cmd_write(
> @@ -738,18 +827,6 @@ static void cf_check rom_write(
>      }
>  }
>  
> -static int bar_add_rangeset(const struct pci_dev *pdev, struct vpci_bar *bar,
> -                            unsigned int i)
> -{
> -    char str[32];
> -
> -    snprintf(str, sizeof(str), "%pp:BAR%u", &pdev->sbdf, i);
> -
> -    bar->mem = rangeset_new(pdev->domain, str, RANGESETF_no_print);
> -
> -    return !bar->mem ? -ENOMEM : 0;
> -}
> -
>  int vpci_init_header(struct pci_dev *pdev)
>  {
>      uint16_t cmd;
> @@ -860,10 +937,6 @@ int vpci_init_header(struct pci_dev *pdev)
>          else
>              bars[i].type = VPCI_BAR_MEM32;
>  
> -        rc = bar_add_rangeset(pdev, &bars[i], i);
> -        if ( rc )
> -            goto fail;
> -
>          rc = pci_size_mem_bar(pdev->sbdf, reg, &addr, &size,
>                                (i == num_bars - 1) ? PCI_BAR_LAST : 0);
>          if ( rc < 0 )
> @@ -917,12 +990,6 @@ int vpci_init_header(struct pci_dev *pdev)
>                                 4, rom);
>          if ( rc )
>              rom->type = VPCI_BAR_EMPTY;
> -        else
> -        {
> -            rc = bar_add_rangeset(pdev, rom, num_bars);
> -            if ( rc )
> -                goto fail;
> -        }
>      }
>      else if ( !is_hwdom )
>      {
> diff --git a/xen/drivers/vpci/private.h b/xen/drivers/vpci/private.h
> index f012fd160d..3f6bb5117d 100644
> --- a/xen/drivers/vpci/private.h
> +++ b/xen/drivers/vpci/private.h
> @@ -138,6 +138,19 @@ static inline size_t vmsix_table_size(const struct vpci *vpci, unsigned int nr)
>                                                         8), 8);
>  }
>  
> +struct vpci_map_task {
> +    /* Per-vcpu structure to store state while {un}mapping of PCI BARs. */

this is no longer per-vcpu


> +    const struct pci_dev *pdev;
> +    struct list_head next;
> +    struct vpci_bar_map {
> +        uint64_t addr;
> +        uint64_t guest_addr;
> +        struct rangeset *mem;
> +    } bars[ARRAY_SIZE(((struct vpci_header *)NULL)->bars)];
> +    uint16_t cmd;
> +    bool rom_only : 1;
> +};
> +
>  /* Map/unmap the BARs of a vPCI device. */
>  int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only);
>  
> diff --git a/xen/drivers/vpci/vpci.c b/xen/drivers/vpci/vpci.c
> index 9e2c27e3a3..c71c3b07a2 100644
> --- a/xen/drivers/vpci/vpci.c
> +++ b/xen/drivers/vpci/vpci.c
> @@ -89,8 +89,6 @@ struct vpci_register *vpci_get_register(const struct vpci *vpci,
>  
>  void vpci_deassign_device(struct pci_dev *pdev)
>  {
> -    unsigned int i;
> -
>      ASSERT(rw_is_write_locked(&pdev->domain->pci_lock));
>  
>      if ( !has_vpci(pdev->domain) || !pdev->vpci )
> @@ -116,9 +114,6 @@ void vpci_deassign_device(struct pci_dev *pdev)
>      }
>      spin_unlock(&pdev->vpci->lock);
>  
> -    for ( i = 0; i < ARRAY_SIZE(pdev->vpci->header.bars); i++ )
> -        rangeset_destroy(pdev->vpci->header.bars[i].mem);
> -
>      xfree(pdev->vpci);
>      pdev->vpci = NULL;
>  }
> diff --git a/xen/include/xen/vpci.h b/xen/include/xen/vpci.h
> index 877aa391d1..37fff14eee 100644
> --- a/xen/include/xen/vpci.h
> +++ b/xen/include/xen/vpci.h
> @@ -54,7 +54,6 @@ struct vpci {
>              uint64_t guest_addr;
>              uint64_t size;
>              uint64_t resizable_sizes;
> -            struct rangeset *mem;
>              enum {
>                  VPCI_BAR_EMPTY,
>                  VPCI_BAR_IO,
> @@ -152,14 +151,18 @@ struct vpci {
>  #endif
>  };
>  
> +#ifdef __XEN__
>  struct vpci_vcpu {
> -    /* Per-vcpu structure to store state while {un}mapping of PCI BARs. */
> -    const struct pci_dev *pdev;
> -    uint16_t cmd;
> -    bool rom_only : 1;
> +    struct list_head task_queue;
>  };
>  
> -#ifdef __XEN__
> +static inline void vpci_vcpu_init(struct vpci_vcpu *v)
> +{
> +    INIT_LIST_HEAD(&v->task_queue);
> +}
> +
> +void vpci_vcpu_destroy(struct vpci_vcpu *v);
> +
>  void vpci_dump_msi(void);
>  
>  /* Arch-specific vPCI MSI helpers. */
> @@ -204,6 +207,9 @@ bool vpci_ecam_read(pci_sbdf_t sbdf, unsigned int reg, unsigned int len,
>  #else /* !CONFIG_HAS_VPCI */
>  struct vpci_vcpu {};
>  
> +static inline void vpci_vcpu_init(struct vpci_vcpu *v) { }
> +static inline void vpci_vcpu_destroy(struct vpci_vcpu *v) { }
> +
>  static inline int vpci_reinit_ext_capabilities(struct pci_dev *pdev)
>  {
>      return 0;
> -- 
> 2.56.1
> 

