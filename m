Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050E7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UnQ2c4dE;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=OBTG2npS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=; b=UnQ2c4dE9FFwel
	5CBoO1rziBTqbZiAHVJESgZC27FGk/jn1RSHncIwGu8BD0NzBsdPTCXmZhk9tlBNwH6TKXx0C9Bza
	i+jyVfeM39mAyCJaTQGM8vNBv4ObVVbaXr2HjyUvcrcsPiYRp7hVcU06ZOD+OrXq0v9dF1EAtnzQT
	GPJdSC+Y09bxO7eNgY7v0T1iT6jrMigYUFK7dJtXD0JE98Pyb2C74/QyESv8+hw0kbxTQOdXsM+Pe
	AU7xS/Q5N+edd6qN0ssw/6h+lQia9yuZyF4HtaPTwTBKnSqtM/tDcdx27tVDS6OqsD7Y+wWFiBzff
	AyLbSTm4PDY3nY0VndNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV7y-0000000B8W2-3T1N;
	Tue, 15 Dec 2026 16:11:46 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV7v-0000000B8VG-3ghX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:11:45 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so7473765e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 08:11:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351102; cv=none;
        d=google.com; s=arc-20260327;
        b=EkmebyYQVtLNNW1b6m5jTpcOZGxr2tQ60O8YDqnKKQVvPpe46tz24KS/169aO3HsXj
         6TlODwQCgtHwUkMv+bgvkIvqzMyQ5UP9zmXa3QKWqInI4qLa+myM+dgcA9rXTsEuyO6P
         xOFwM5oiuumM3trKsX85NI2SO9SQUl/Vh+xlKl7+MzmQHbR6RkmpkYEGaJgomNpnMu6x
         H9z/IlGHcfd8HCOVq73sExoUxM2jAWW+41lNl1RfaEknOioi5Jnn+9p2KFetcFEQ9B1W
         6fr2viAvClGakQ88hr/aulX957Daf0vIVMzBo/+NZw+kbn+tLbZ9KGmx4sZjZdK2E4zO
         eu4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
        fh=+2TLilLXbWFrMT65aLoLno6oGfgaNAN4mA1npRsHe7s=;
        b=AveIaEpHy9knbohllkgIXGpSaFCl8sOMqGTWu3ynbbqvopVyOxc0hwB40zVh7v5X/a
         Xfm29kSdpM7+FTMBhkhQOHzA79gb1O7lI8KzOdtHqzICHNu+Cpy9byFfwYSKJswxelPY
         yLGMREfVyfYrLAB1+igU4Cby1FJw4zAmwKlpcvN2rS3mvYv+2gLV4o6XAHAjX91cQkFh
         f/j8oyJIfv3YYblcoPimcg1N8UDEzG+di0gLJleR7NRBObehuwjdghnpjxvjb++dwUMl
         MhHpJnWXHNouyhtMGkHib0vqgOdilSfovH/ESjSvbJw64PFEF4MyZ7ndkGzcDIQyBadl
         EyNQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797351102; x=1797955902; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
        b=OBTG2npSvCKpHFbNu9PnVq31iUqxeo0AUGybasdi5h9SEK95dktfGYn44F3JbikS6w
         7iel6lMeHuLynPX/3BIVBAIxSrkLHLBU11gSgrNBYq+AyyDplAgXXOOL8wq3QvXBJ6BQ
         SI6kuvT/uJL4CJi9+XBJvhjoT9/ZPsRYzaBUxRA7WWaN5f5EuV2ek2CRyQnlXWcj9uvg
         Ds9lAqil4gs8xiAYIE5v7GE1oigckVlI2aKDQcUbUHtOOdcZparxOGIrxVAk7bgl5+vb
         UU9271gNLuQ6Y2wxlvuTJCCzvJ4mC6Mu8VJx4WpEMarWIP/xFb1/LcBoIG2zz60lLnHh
         RCMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351102; x=1797955902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
        b=pKqvKVc+38PbUW1yUMvP6BVxEnLw0rS+CNCCPTMuJA6gbANkV0K7gMrRm9ZJsCjGNR
         EYk6CYvcV34VwwvElPsuN0r4idE69cwjqEKxxmhOWI3mdpBNB9EcPxd+qWnuMJty2KZE
         R7p2sX9Jqfu4YEgXhvPB406LUedxdbzrS4ue26/9SgWWywUdKAsnqbEP+EktGHffz2af
         kgkfxqTEmvBYTW0Uk1cinV+BQqM/78FncF1t5XbyUrz8WUDUmCDbJ0MrYS/4zat3dA5T
         jFXZnz28IadU67AEgC5Jh0886UUw595hN/rR8R6NkbF+7ryrNviGN5LadAjYwdk6YtEi
         4ryA==
X-Forwarded-Encrypted: i=1; AL+hErEMWl1+GydnnoAdtyxpr2zo970jAEmRYKSOFRAitouj6OqbIrcr2Vyhy4u+/VCVNr7zt69jrMlT0dMhdfoYFcoX@lists.infradead.org
X-Gm-Message-State: AB4q+uGBlO9pxkV9bnCZVaDCG33bwtFMFJ/9mX3GOhXsb2iTSiwr7LhU
	dMeC59vPvbpIsEz2PaX2sCtPAEShETZd3pgsCRt93Pd0TGxW0u7pKQJyp1yQvu+XpZlGTrZFwv3
	Qno+lyzCByHPS2HtAEqnPyblJLyTKKD3HnLtRf0EV6g==
X-Gm-Gg: AZFdTZcG5OnMLevm3V1jFxaY6VfTqejBHTpd7QVN5uY8l5cWEzoNO/C4nEr4pz7P9Rx
	oycz9/mtQKx2R7f2ufiehsxD6V6XTPsQZX91BcVf/P4iLwMim6zul3XVZpj/qoW54QlxIg8Am9W
	6jZreyHva7VziwEqKZw1C8BhiNBvtx/1Z3RzmIUNhyfSlZAm6n0K7PfOmgdkZQ4aqq87AIEgZ2R
	/qE2GG3Cmv4pJIxHIrgic6ozAppChRdMsDYsW1UYu7C0AdGR6YpLv0A0ioeuiSXiOUU70VHdNae
	KudqxxflRd+mI75wfffymEcyb8di0RHkFvIkVX5YIpsfcPtgvgGi1+CNH8yXFUOUUkk4VV2V70F
	l2XX6RddYrSSZtoUOklSX82HU7dDzFgEeXIuyTpp5O89AwTIzfOqbGbS62mqKzhx+pxpR7ak0aa
	QbMPq7gPxA1ZvMkMtMM2k6RJd58ElfZ0V8VumzKaLFnPtzQFb4Kfyvb9Fp+VWVagrWEv2D4cZ0n
	17axg==
X-Received: by 2002:a05:600c:8b35:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bd8c4fce50mr49172425e9.30.1797351101530; Tue, 15 Dec 2026
 08:11:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125083942.3695072-1-vikram.singh3@oss.qualcomm.com> <20261125083942.3695072-7-vikram.singh3@oss.qualcomm.com>
In-Reply-To: <20261125083942.3695072-7-vikram.singh3@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 15 Dec 2026 21:41:29 +0530
X-Gm-Features: Aa3M54o5wles_GR7qoqerWxYQkUomor6Xm6O88PdSYyEiZvG1ux9hO9h429T7OU
Message-ID: <CAAhSdy1D4c0Rdt_cp1qjnNZajqT7vib4TF3hCVkj8w5Nu6vVog@mail.gmail.com>
Subject: Re: [PATCH v6 6/7] riscv: pmu: Integrate CTR Ext support in
 riscv_pmu_dev driver
To: Vikram Singh <vikram.singh3@oss.qualcomm.com>
Cc: peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com, 
	paul.walmsley@sifive.com, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, atishp@rivosinc.com, anup.patel@oss.qualcomm.com, 
	will@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	beeman@rivosinc.com, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor@kernel.org>, 
	devicetree@vger.kernel.org, Rajnesh Kanwal <rajnesh.kanwal49@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_081144_021296_3A0E1808 
X-CRM114-Status: GOOD (  27.82  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 2:11=E2=80=AFPM Vikram Singh
<vikram.singh3@oss.qualcomm.com> wrote:
>
> This integrates recently added CTR ext support in riscv_pmu_dev driver
> to enable branch stack sampling using PMU events.
>
> This mainly adds CTR enable/disable callbacks in rvpmu_ctr_stop()
> and rvpmu_ctr_start() function to start/stop branch recording along
> with the event.
>
> PMU overflow handler rvpmu_ovf_handler() is also updated to sample
> CTR entries in case of the overflow for the particular event programmed
> to records branches. The recorded entries are fed to core perf for
> further processing.
>
> Co-developed-by: Rajnesh Kanwal <rajnesh.kanwal49@gmail.com>
> Signed-off-by: Rajnesh Kanwal <rajnesh.kanwal49@gmail.com>
> Signed-off-by: Vikram Singh <vikram.singh3@oss.qualcomm.com>
> ---
>  drivers/perf/riscv_pmu.c     |  2 +-
>  drivers/perf/riscv_pmu_sbi.c | 72 ++++++++++++++++++++++++++++++++++--
>  2 files changed, 70 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/perf/riscv_pmu.c b/drivers/perf/riscv_pmu.c
> index d4826eb73b16..fa9ae4e659d2 100644
> --- a/drivers/perf/riscv_pmu.c
> +++ b/drivers/perf/riscv_pmu.c
> @@ -327,7 +327,7 @@ static int riscv_pmu_event_init(struct perf_event *ev=
ent)
>         uint64_t cmask;
>
>         /* driver does not support branch stack sampling */
> -       if (has_branch_stack(event))
> +       if (has_branch_stack(event) && !riscv_pmu_ctr_supported(rvpmu))
>                 return -EOPNOTSUPP;
>
>         hwc->flags =3D 0;
> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index b14b3acf7567..637b9d97e20a 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -678,6 +678,9 @@ static int pmu_sbi_event_map(struct perf_event *event=
, u64 *econfig)
>          */
>         flush_work(&check_std_events_work);
>
> +       if (needs_branch_stack(event) && !riscv_pmu_ctr_valid(event))
> +               return -EOPNOTSUPP;
> +
>         return riscv_pmu_get_event_info(type, config, econfig);
>  }
>
> @@ -827,10 +830,14 @@ static void pmu_sbi_reset_scounteren(void *arg)
>
>  static void pmu_sbi_ctr_add(struct perf_event *event, int flags)
>  {
> +       if (needs_branch_stack(event))
> +               riscv_pmu_ctr_add(event);
>  }
>
>  static void pmu_sbi_ctr_del(struct perf_event *event, int flags)
>  {
> +       if (needs_branch_stack(event))
> +               riscv_pmu_ctr_del(event);
>  }
>
>  static void pmu_sbi_ctr_start(struct perf_event *event, u64 ival)
> @@ -847,6 +854,10 @@ static void pmu_sbi_ctr_start(struct perf_event *eve=
nt, u64 ival)
>         ret =3D sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, hwc->id=
x,
>                         1, flag, ival);
>  #endif
> +
> +       if (needs_branch_stack(event))
> +               riscv_pmu_ctr_enable(event);
> +
>         if (ret.error && (ret.error !=3D SBI_ERR_ALREADY_STARTED))
>                 pr_err("Starting counter idx %d failed with error %d\n",
>                         hwc->idx, sbi_err_map_linux_errno(ret.error));
> @@ -864,6 +875,9 @@ static void pmu_sbi_ctr_stop(struct perf_event *event=
, unsigned long flag)
>         struct cpu_hw_events *cpu_hw_evt =3D this_cpu_ptr(pmu->hw_events)=
;
>         struct riscv_pmu_snapshot_data *sdata =3D cpu_hw_evt->snapshot_ad=
dr;
>
> +       if (needs_branch_stack(event) && flag !=3D RISCV_PMU_STOP_FLAG_RE=
SET)
> +               riscv_pmu_ctr_disable(event);
> +
>         if ((hwc->flags & PERF_EVENT_FLAG_USER_ACCESS) &&
>             (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT))
>                 pmu_sbi_reset_scounteren((void *)event);
> @@ -896,7 +910,7 @@ static void pmu_sbi_ctr_stop(struct perf_event *event=
, unsigned long flag)
>  static void pmu_sbi_sched_task(struct perf_event_pmu_context *pmu_ctx, s=
truct task_struct *task,
>                                bool sched_in)
>  {
> -       /* Call CTR specific Sched hook. */
> +       riscv_pmu_ctr_sched_task(pmu_ctx, task, sched_in);
>  }
>
>  static int pmu_sbi_find_num_ctrs(void)
> @@ -1179,6 +1193,12 @@ static irqreturn_t pmu_sbi_ovf_handler(int irq, vo=
id *dev)
>                 hw_evt->state |=3D PERF_HES_UPTODATE;
>                 perf_sample_data_init(&data, 0, hw_evt->last_period);
>                 if (riscv_pmu_event_set_period(event)) {
> +                       if (needs_branch_stack(event)) {
> +                               riscv_pmu_ctr_consume(cpu_hw_evt, event);
> +                               perf_sample_save_brstack(&data, event,
> +                                                        &cpu_hw_evt->bra=
nches->branch_stack, NULL);
> +                       }
> +
>                         /*
>                          * Unlike other ISAs, RISC-V don't have to disabl=
e interrupts
>                          * to avoid throttling here. As per the specifica=
tion, the
> @@ -1222,6 +1242,8 @@ static int pmu_sbi_starting_cpu(unsigned int cpu, s=
truct hlist_node *node)
>                 enable_percpu_irq(riscv_pmu_irq, IRQ_TYPE_NONE);
>         }
>
> +       riscv_pmu_ctr_starting_cpu();
> +
>         if (sbi_pmu_snapshot_available())
>                 return pmu_sbi_snapshot_setup(pmu, cpu);
>
> @@ -1237,6 +1259,8 @@ static int pmu_sbi_dying_cpu(unsigned int cpu, stru=
ct hlist_node *node)
>         /* Disable all counters access for user mode now */
>         csr_write(CSR_SCOUNTEREN, 0x0);
>
> +       riscv_pmu_ctr_dying_cpu();
> +
>         if (sbi_pmu_snapshot_available())
>                 return pmu_sbi_snapshot_disable();
>
> @@ -1367,7 +1391,30 @@ static void riscv_pmu_destroy(struct riscv_pmu *pm=
u)
>                 cpuhp_state_remove_instance(CPUHP_AP_PERF_RISCV_STARTING,=
 &pmu->node);
>  }
>
> -static void pmu_sbi_event_init(struct perf_event *event)
> +static int branch_records_alloc(struct riscv_pmu *pmu)
> +{
> +       struct branch_records __percpu *tmp_alloc_ptr;
> +       struct branch_records *records;
> +       struct cpu_hw_events *events;
> +       int cpu;
> +
> +       if (!riscv_pmu_ctr_supported(pmu))
> +               return 0;
> +
> +       tmp_alloc_ptr =3D alloc_percpu_gfp(struct branch_records, GFP_KER=
NEL);
> +       if (!tmp_alloc_ptr)
> +               return -ENOMEM;
> +
> +       for_each_possible_cpu(cpu) {
> +               events =3D per_cpu_ptr(pmu->hw_events, cpu);
> +               records =3D per_cpu_ptr(tmp_alloc_ptr, cpu);
> +               events->branches =3D records;
> +       }
> +
> +       return 0;
> +}
> +
> +static int pmu_sbi_event_init(struct perf_event *event)
>  {
>         /*
>          * The permissions are set at event_init so that we do not depend
> @@ -1379,6 +1426,11 @@ static void pmu_sbi_event_init(struct perf_event *=
event)
>                 event->hw.flags |=3D PERF_EVENT_FLAG_USER_ACCESS;
>         else
>                 event->hw.flags |=3D PERF_EVENT_FLAG_LEGACY;
> +
> +       if (branch_sample_call_stack(event))
> +               event->attach_state |=3D PERF_ATTACH_TASK_DATA;
> +
> +       return 0;
>  }
>
>  static void pmu_sbi_event_mapped(struct perf_event *event, struct mm_str=
uct *mm)
> @@ -1516,9 +1568,16 @@ static int pmu_sbi_device_probe(struct platform_de=
vice *pdev)
>                 pmu->pmu.capabilities |=3D PERF_PMU_CAP_NO_EXCLUDE;
>         }
>         irq_requested =3D (ret =3D=3D 0);
> -
>         pmu->pmu.attr_groups =3D riscv_pmu_attr_groups;
>         pmu->pmu.parent =3D &pdev->dev;
> +       ret =3D riscv_pmu_ctr_init(pmu);
> +       if (ret)
> +               goto out_free;
> +
> +       ret =3D branch_records_alloc(pmu);
> +       if (ret)
> +               goto out_ctr_finish;
> +
>         bitmap_copy(pmu->cmask, cmask, RISCV_MAX_COUNTERS);
>         pmu->ctr_add =3D pmu_sbi_ctr_add;
>         pmu->ctr_del =3D pmu_sbi_ctr_del;
> @@ -1535,6 +1594,10 @@ static int pmu_sbi_device_probe(struct platform_de=
vice *pdev)
>         pmu->csr_index =3D pmu_sbi_csr_index;
>         pmu->sched_task =3D pmu_sbi_sched_task;
>
> +       ret =3D cpuhp_state_add_instance(CPUHP_AP_PERF_RISCV_STARTING, &p=
mu->node);
> +       if (ret)
> +               goto out_ctr_finish;
> +

There is already a cpuhp_state_add_instance() below in the
upstream drivers/perf/riscv_pmu_sbi.c so this results in CPU
power-off hangs.

>         ret =3D riscv_pm_pmu_register(pmu);
>         if (ret)
>                 goto out_destroy;
> @@ -1592,6 +1655,9 @@ static int pmu_sbi_device_probe(struct platform_dev=
ice *pdev)
>                 riscv_pmu_irq =3D 0;
>         }
>
> +out_ctr_finish:
> +       riscv_pmu_ctr_finish(pmu);
> +
>  out_free:
>         free_percpu(pmu->hw_events);
>         kfree(pmu_ctr_list);
> --
> 2.43.0
>
>

Regards,
Anup

