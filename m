Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0F0606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 18:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uTmHZu6U;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qc/cnmMt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i/UfHNTEscR8RJ5bHFj9p7vYqIb8568oIYOh4QuVSOg=; b=uTmHZu6US4SViM
	ETqiHbpoRTe5kGfxz2NrF8ihKkIqjqSXNBP/9XB2ZZI0Po0ZpWOj4QFb/nB2IbTH/AIQIMdAptq64
	U6RjEJy64Wmf00LFno8c3bCovQZxnn6VOv2VS2+0u7Oh2lxhL6rRdUPbAx4NyraS8vLlksYQchnhk
	kMNRLVCCoaef9oogmKSsZ0dzYZ+UDo5bXMkmeZNBTtryxTApCPELNM+g3dLU2KkknIZU/9q1j2dYY
	AtxdsSi2sRG/jonhZ9CnEZ2rKI1SbNt2DNuvxgeMpgD4oxXJDOh+uS1FRAzIzVkIguENTDzMx7CAl
	e6TXhl34RLWtHcXMQi/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKid-00000000P6Y-3sBq;
	Thu, 31 Dec 2026 18:17:43 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKiZ-00000000P64-3gpG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 18:17:42 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9FD41497;
	Thu, 31 Dec 2026 10:17:34 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.83.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BF8A43F673;
	Thu, 31 Dec 2026 10:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798741057; bh=XYykuk7dExaikx9RwDJFqJ1Na20G+/DfHHjrPhPmEiA=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=qc/cnmMtHoZwthZ6VAddvnGBDBHjQRIHHm/mNmIHwgvtem9m42P2P42tHiNWDLp/G
	 LGDddNdTUvyhje4zVBqdTqIoyE0hazi3c1nmK9NvuZ67cD4CshjN0eqIx3hibcqdMi
	 l70pWYzQTqAwJhZqjPAME+1q/H3QxVd97ZgTq2tg=
Message-ID: <baeee12d-5df3-4441-a0ac-b760f0b6c626@arm.com>
Date: Thu, 31 Dec 2026 18:17:30 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [RFC PATCH v2 6/6] arm_mpam: resctrl: Expose the MBWU read/write
 bandwidth filter
To: Jinjie Ruan <ruanjinjie@huawei.com>, james.morse@arm.com,
 reinette.chatre@intel.com, fenghuay@nvidia.com, catalin.marinas@arm.com,
 will@kernel.org, mark.rutland@arm.com, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, tony.luck@intel.com,
 Dave.Martin@arm.com, babu.moger@amd.com, fustini@kernel.org,
 tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, hpa@zytor.com, gshan@redhat.com,
 tan.shaopeng@jp.fujitsu.com, jic23@kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261225091534.2823633-1-ruanjinjie@huawei.com>
 <20261225091534.2823633-7-ruanjinjie@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261225091534.2823633-7-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_101740_007182_18B27C0A 
X-CRM114-Status: GOOD (  35.13  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie,

On 25/12/2026 09:15, Jinjie Ruan wrote:
> MBWU monitors can count all traffic, only reads, or only writes when
> MPAMF_MBWUMON_IDR.HAS_RWBW is set. The driver probes this feature but
> always programs RWBW as 0b00 (count both) and does not expose the filter
> to resctrl.
> 
> Mark assignable counters configurable when the MSMON supports RWBW so
> that event_filter becomes writable for mbm_total_bytes, with reads and
> writes as the supported transactions. Program the selected filter when
> configuring counters and when reading counters so a filter update applies
> immediately.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  Documentation/arch/arm64/mpam.rst     |  4 ++
>  Documentation/filesystems/resctrl.rst | 16 ++++-
>  drivers/resctrl/mpam_resctrl.c        | 84 ++++++++++++++++++++++-----
>  3 files changed, 88 insertions(+), 16 deletions(-)
> 
> diff --git a/Documentation/arch/arm64/mpam.rst b/Documentation/arch/arm64/mpam.rst
> index e445f4078ee1..a218f7f8278e 100644
> --- a/Documentation/arch/arm64/mpam.rst
> +++ b/Documentation/arch/arm64/mpam.rst
> @@ -82,6 +82,10 @@ The supported features are:
>    have a corresponding L3 cache. 'mbm_local_bytes' is not exposed as MPAM
>    cannot distinguish local traffic from global traffic.
>  
> +  If the MBWU monitors support the read/write bandwidth filter (HAS_RWBW),
> +  the 'event_filter' file for 'mbm_total_bytes' allows selecting whether
> +  read bandwidth, write bandwidth, or both are counted.

With this setup we can only ever monitor read or write bandwidth at any one time. I think it would be better to allow
choosing per monitor group domain what we want to monitor and also allow monitoring both read and write at the same
time. Does it work to introduce new monitor events, "mbm_total_read_bytes" and "mbm_total_write_bytes"?

Thanks,

Ben

> +
>    All these restrictions based on L3 cache are due to resctrl, currently, only
>    supporting monitoring at the L3 scope. It is expected that going forward more
>    MBWU monitors can be exposed to the user after support for more monitoring
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index 2750f2eabf70..01c84f1eaeab 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -445,7 +445,7 @@ with the following files:
>  	is configured with. The file is accessible only when "mbm_event" counter
>  	assignment mode is enabled.
>  
> -	List of memory transaction types supported:
> +	List of memory transaction types supported on x86:
>  
>  	==========================  ========================================================
>  	Name			    Description
> @@ -459,6 +459,20 @@ with the following files:
>  	local_reads                 Reads to memory in the local NUMA domain
>  	==========================  ========================================================
>  
> +	On Arm MPAM systems that support the read/write bandwidth filter the
> +	supported transaction types are:
> +
> +	==========================  ========================================================
> +	Name			    Description
> +	==========================  ========================================================
> +	reads                       Reads only
> +	writes                      Writes only
> +	==========================  ========================================================
> +
> +	Selecting both "reads" and "writes" counts all bandwidth. On such
> +	systems the default is to count both, and an empty configuration is
> +	rejected.
> +
>  	For example::
>  
>  	  # cat /sys/fs/resctrl/info/L3_MON/event_configs/mbm_total_bytes/event_filter
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 6c00ebd86abb..80013d28d509 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -48,11 +48,33 @@ static struct mpam_resctrl_res mpam_resctrl_controls[RDT_NUM_RESOURCES];
>  #define MPAM_MAX_EVENT QOS_L3_MBM_TOTAL_EVENT_ID
>  static struct mpam_resctrl_mon mpam_resctrl_counters[MPAM_MAX_EVENT + 1];
>  
> +/* Bits describing the MPAM MSMON_CFG_MBWU_FLT.RWBW filter in evt_cfg. */
> +#define MPAM_MBM_FILTER_READ	BIT(0)
> +#define MPAM_MBM_FILTER_WRITE	BIT(1)
> +
> +static const struct resctrl_mbm_transaction mpam_mbm_transactions[] = {
> +	{ "reads", MPAM_MBM_FILTER_READ },
> +	{ "writes", MPAM_MBM_FILTER_WRITE },
> +};
> +
>  const struct resctrl_mbm_transaction *
>  resctrl_arch_mbm_transactions(unsigned int *num)
>  {
> -	*num = 0;
> -	return NULL;
> +	*num = ARRAY_SIZE(mpam_mbm_transactions);
> +	return mpam_mbm_transactions;
> +}
> +
> +static enum mon_filter_options mpam_evt_cfg_to_opts(u32 evt_cfg)
> +{
> +	switch (evt_cfg) {
> +	case MPAM_MBM_FILTER_READ:
> +		return COUNT_READ;
> +	case MPAM_MBM_FILTER_WRITE:
> +		return COUNT_WRITE;
> +	default:
> +		/* RWBW 0b00 counts all traffic. */
> +		return COUNT_BOTH;
> +	}
>  }
>  
>  #define for_each_mpam_resctrl_mon(mon, eventid)					\
> @@ -482,8 +504,9 @@ static int mon_idx_from_cntr_id(struct mpam_resctrl_mon *mon, int cntr_id,
>  
>  static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
>  		      enum mpam_device_features mon_type,
> -		      int mon_idx,
> -		      enum resctrl_conf_type cdp_type, u32 closid, u32 rmid, u64 *val)
> +		      int mon_idx, enum resctrl_conf_type cdp_type,
> +		      u32 closid, u32 rmid,
> +		      enum resctrl_event_id eventid, u64 *val)
>  {
>  	struct mon_cfg cfg;
>  
> @@ -513,12 +536,19 @@ static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_c
>  		.pmg = rmid,
>  	};
>  
> +	if (mon_type == mpam_feat_msmon_mbwu) {
> +		u32 evt_cfg = resctrl_get_mon_evt_cfg(eventid);
> +
> +		cfg.opts = mpam_evt_cfg_to_opts(evt_cfg);
> +	}
> +
>  	return mpam_msmon_read(mon_comp, &cfg, mon_type, val);
>  }
>  
>  static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
>  			     enum mpam_device_features mon_type, bool is_cntr,
> -			     int mon_idx, u32 closid, u32 rmid, u64 *val)
> +			     int mon_idx, u32 closid, u32 rmid,
> +			     enum resctrl_event_id eventid, u64 *val)
>  {
>  	if (cdp_enabled) {
>  		int code_idx = mon_idx, data_idx = mon_idx;
> @@ -531,16 +561,19 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
>  		}
>  
>  		err = __read_mon(mon, mon_comp, mon_type, code_idx,
> -				 CDP_CODE, closid, rmid, &code_val);
> +				 CDP_CODE, closid, rmid, eventid,
> +				 val ? &code_val : NULL);
>  		if (err)
>  			return err;
>  
>  		err = __read_mon(mon, mon_comp, mon_type, data_idx,
> -				 CDP_DATA, closid, rmid, &data_val);
> +				 CDP_DATA, closid, rmid, eventid,
> +				 val ? &data_val : NULL);
>  		if (err)
>  			return err;
>  
> -		*val = code_val + data_val;
> +		if (val)
> +			*val = code_val + data_val;
>  		return 0;
>  	}
>  
> @@ -548,7 +581,7 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
>  		mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
>  
>  	return __read_mon(mon, mon_comp, mon_type, mon_idx,
> -			  CDP_NONE, closid, rmid, val);
> +			  CDP_NONE, closid, rmid, eventid, val);
>  }
>  
>  /* MBWU when not in ABMC mode (not supported), and CSU counters. */
> @@ -579,7 +612,7 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>  	mon_type = mpam_feat_msmon_csu;
>  
>  	return read_mon_cdp_safe(mon, mon_comp, mon_type, false, mon_idx,
> -				 closid, rmid, val);
> +				 closid, rmid, eventid, val);
>  }
>  
>  /* MBWU counters when in ABMC mode */
> @@ -601,7 +634,7 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
>  	mon_comp = l3_dom->mon_comp[eventid];
>  
>  	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
> -				 cntr_id, closid, rmid, val);
> +				 cntr_id, closid, rmid, eventid, val);
>  }
>  
>  static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
> @@ -1226,6 +1259,9 @@ void resctrl_arch_config_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *
>  			      u32 cntr_id, bool assign)
>  {
>  	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[evtid];
> +	struct mpam_resctrl_dom *l3_dom;
> +	struct mpam_component *mon_comp;
> +	int err;
>  
>  	if (evtid != QOS_L3_MBM_TOTAL_EVENT_ID) {
>  		pr_debug("unexpected event id\n");
> @@ -1244,7 +1280,24 @@ void resctrl_arch_config_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *
>  		__config_cntr(mon, cntr_id, CDP_NONE, closid, rmid, assign);
>  	}
>  
> -	resctrl_arch_reset_cntr(r, d, closid, rmid, cntr_id, QOS_L3_MBM_TOTAL_EVENT_ID);
> +	resctrl_arch_reset_cntr(r, d, closid, rmid, cntr_id, evtid);
> +
> +	if (!assign)
> +		return;
> +
> +	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
> +	mon_comp = l3_dom->mon_comp[evtid];
> +	if (!mon_comp)
> +		return;
> +
> +	/*
> +	 * Program the monitor with the new configuration now instead of
> +	 * waiting for the next read.
> +	 */
> +	err = read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
> +				cntr_id, closid, rmid, evtid, NULL);
> +	if (err)
> +		pr_debug("Failed to configure monitor: %d\n", err);
>  }
>  
>  static int mpam_resctrl_control_init(struct mpam_resctrl_res *res)
> @@ -1353,7 +1406,8 @@ static int mpam_resctrl_monitor_init_abmc(struct mpam_resctrl_mon *mon)
>  
>  	l3->mon.mbm_cntr_assignable = true;
>  	l3->mon.mbm_assign_on_mkdir = true;
> -	l3->mon.mbm_cntr_configurable = false;
> +	l3->mon.mbm_cntr_configurable =
> +		mpam_has_feature(mpam_feat_msmon_mbwu_rwbw, &class->props);
>  	l3->mon.mbm_cntr_assign_fixed = true;
>  
>  	mpam_resctrl_monitor_sync_abmc_vals(l3);
> @@ -1404,8 +1458,8 @@ static int mpam_resctrl_monitor_init(struct mpam_resctrl_mon *mon,
>  		if (err)
>  			return err;
>  
> -		static_assert(MAX_EVT_CONFIG_BITS == 0x7f);
> -		l3->mon.mbm_cfg_mask = MAX_EVT_CONFIG_BITS;
> +		l3->mon.mbm_cfg_mask = MPAM_MBM_FILTER_READ |
> +				       MPAM_MBM_FILTER_WRITE;
>  	}
>  
>  	if (!resctrl_enable_mon_event(type, false, 0, NULL))


