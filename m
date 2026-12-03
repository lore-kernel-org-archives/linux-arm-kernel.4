Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAA9606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u3VJBu9C;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mnwcH3uN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2AKXYJXGp1AXD4Z2EdLUzwIJMdTT0vl7yTiwKNrMfZ0=; b=u3VJBu9C6RfPjG
	mUckSnjDA+Cwz2q2QcsURbN6BflA76S5U+g0SFwF2Lo0PWHqBVAPFFJDYZiHGJbF/5zy3V1m9LQrt
	LWj/EgRDuHOD0fBPPsEHLkTuA/TMf6Zzh2uuXuBSSugpmC0EQ3JNtn9NmQ1BOo5D6sBmorlFNKr8w
	r3mxGlqf8kJYogzOPLwvmOgrz5KIEUW8oA5IZq0+C4+y9pfLTtzhsU7zZrMS7wqcsZxyoaJHkD1j2
	q6pyC0yeu0Usiky/gY2mTqshszO6WIxb1h5DLaaC74oa6irYXpXhgSkoSfD6SrYTDajay5FO3XINi
	bZzglOWbYDgc5rSwO1Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ35b-0000000Dz9T-3q7y;
	Thu, 03 Dec 2026 09:26:55 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ35H-0000000Dz13-3xJX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:26:40 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A122B1516;
	Thu,  3 Dec 2026 01:26:25 -0800 (PST)
Received: from [10.211.55.3] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4BD273F7D8;
	Thu,  3 Dec 2026 01:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796289988; bh=1RiMRKI1UG8xYNkSfmWS/GoZlD3vVfNd72EaW3NtK8Y=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=mnwcH3uNgRtIqFtg+EcC87Xz2d7x5lfFlPiHoE0bNdIhULVmhcVdISfGtmZ7tzC3a
	 0ATPHj3AvylWvKeCbMrh4EUvNfLpD493MpM6r94Q74lJQYVvTprhojCef2WHUs8tW8
	 mgxN1EtFQ/ebdL8nNI/ooQUHHtxFL5A9Oe6ZSJlM=
Message-ID: <69a5e5d5-359a-48e3-8473-22741f7ec42b@arm.com>
Date: Thu, 3 Dec 2026 09:26:24 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v4] arm_mpam: resctrl: Use the domain's counter ID
To: Jinjie Ruan <ruanjinjie@huawei.com>, james.morse@arm.com,
 reinette.chatre@intel.com, fenghuay@nvidia.com, jic23@kernel.org,
 will@kernel.org, tan.shaopeng@jp.fujitsu.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261124074552.1701376-1-ruanjinjie@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261124074552.1701376-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_012636_126351_6E3C98F4 
X-CRM114-Status: GOOD (  31.79  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie,

On 24/11/2026 07:45, Jinjie Ruan wrote:
> resctrl assigns MBM counters per domain: mbm_L3_assignments takes a
> domain ID, a group can have a counter in one domain and none in
> another, and resctrl_arch_cntr_read() and resctrl_arch_reset_cntr()
> are given the counter to use.
> 
> The driver ignores that counter and looks the monitor up in
> mbwu_idx_to_mon[], indexed by CLOSID and RMID.
> resctrl_arch_config_cntr() fills that array without looking at the
> domain, so each group has one monitor for the whole resource.
> Whichever assignment is written last selects the monitor the group
> reads in every domain.
> 
> For example, with the counter ID each group uses for mbm_total_bytes
> on each domain and "_" for none:
> 
>                                 domain 0         domain 1
>   mount, mkdir g1               default=0 g1=1   default=0 g1=1
>   unassign both on domain 1     default=0 g1=1   default=_ g1=_
>   assign g1 on domain 1         default=0 g1=1   default=_ g1=0
> 
> g1 is assigned the lowest free counter on domain 1, counter 0. That
> assignment is the last one written for g1, so it selects the monitor
> g1 reads in every domain. On domain 0, g1 uses counter 1, but reads
> the monitor of counter 0:
> 
>                       counter whose monitor is read on domain 0
>                       default      g1
>   expected            0            1
>   actual              0            0

I'd like to assess how serious a problem this is. Have you seen this on real hardware? The only system that I have
access to with exposed bandwidth counters and multiple domains only has a single counter on each domain and so rather
than seeing incorrect counts I see a counter being unexpectedly Unassigned.

Thanks,

BEn

> 
> That is the default group's monitor.
> 
> Translate the counter ID with assigned_counters[], which maps a counter
> ID to a monitor of the class and is valid in every domain.
> 
> mbwu_idx_to_mon[] is left alone: resctrl_arch_config_cntr() still fills
> it, but the read and reset paths no longer consult it, and a future
> default mbm_assign_mode may use the array, so removing it can be
> considered separately. Unassigning a counter now resets its monitor,
> where before the lookup made the reset a no-op; the monitor is reset
> again when the counter is next assigned.
> 
> Fixes: a5ff6ef2d73e ("arm_mpam: resctrl: Add resctrl_arch_cntr_read() & resctrl_arch_reset_cntr()")
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Cc: <stable@vger.kernel.org>
> ---
> v4:
> - Rename: mon_for_cntr() -> mon_idx_from_cntr_id(), and drop the comment. (Ben)
> - Add is_cntr parameter to make read_mon_cdp_safe() and
>   reset_mon_cdp_safe() the same pattern. (Ben)
> - v3: https://lore.kernel.org/all/20261118125417.671859-1-ruanjinjie@huawei.com/
> v3:
> - Keep mbwu_idx_to_mon[] and remove the cleanup. (Ben)
> - Split out as a mpam seperate patch.
> - Remove unnessary stable version.
> - v2: https://lore.kernel.org/all/20261113083506.4129060-2-ruanjinjie@huawei.com/
> ---
>  drivers/resctrl/mpam_resctrl.c | 49 ++++++++++++++++++++++++++--------
>  1 file changed, 38 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 8e9d5c68c2c1..a81adb1b1bfc 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -463,6 +463,14 @@ void resctrl_arch_mon_ctx_free(struct rdt_resource *r,
>  	resctrl_arch_mon_ctx_free_no_wait(evtid, mon_idx);
>  }
>  
> +static int mon_idx_from_cntr_id(struct mpam_resctrl_mon *mon, int cntr_id,
> +			enum resctrl_conf_type cdp_type)
> +{
> +	u32 idx = resctrl_get_config_index(cntr_id, cdp_type);
> +
> +	return mon->assigned_counters[idx];
> +}
> +
>  static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
>  		      enum mpam_device_features mon_type,
>  		      int mon_idx,
> @@ -500,19 +508,25 @@ static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_c
>  }
>  
>  static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
> -			     enum mpam_device_features mon_type,
> +			     enum mpam_device_features mon_type, bool is_cntr,
>  			     int mon_idx, u32 closid, u32 rmid, u64 *val)
>  {
>  	if (cdp_enabled) {
> +		int code_idx = mon_idx, data_idx = mon_idx;
>  		u64 code_val = 0, data_val = 0;
>  		int err;
>  
> -		err = __read_mon(mon, mon_comp, mon_type, mon_idx,
> +		if (is_cntr) {
> +			code_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_CODE);
> +			data_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_DATA);
> +		}
> +
> +		err = __read_mon(mon, mon_comp, mon_type, code_idx,
>  				 CDP_CODE, closid, rmid, &code_val);
>  		if (err)
>  			return err;
>  
> -		err = __read_mon(mon, mon_comp, mon_type, mon_idx,
> +		err = __read_mon(mon, mon_comp, mon_type, data_idx,
>  				 CDP_DATA, closid, rmid, &data_val);
>  		if (err)
>  			return err;
> @@ -521,6 +535,9 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
>  		return 0;
>  	}
>  
> +	if (is_cntr)
> +		mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
> +
>  	return __read_mon(mon, mon_comp, mon_type, mon_idx,
>  			  CDP_NONE, closid, rmid, val);
>  }
> @@ -552,13 +569,13 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>  
>  	mon_type = mpam_feat_msmon_csu;
>  
> -	return read_mon_cdp_safe(mon, mon_comp, mon_type, mon_idx,
> +	return read_mon_cdp_safe(mon, mon_comp, mon_type, false, mon_idx,
>  				 closid, rmid, val);
>  }
>  
>  /* MBWU counters when in ABMC mode */
>  int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
> -			   u32 closid, u32 rmid, int mon_idx,
> +			   u32 closid, u32 rmid, int cntr_id,
>  			   enum resctrl_event_id eventid, u64 *val)
>  {
>  	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[eventid];
> @@ -574,8 +591,8 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
>  	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
>  	mon_comp = l3_dom->mon_comp[eventid];
>  
> -	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu,
> -				 USE_PRE_ALLOCATED, closid, rmid, val);
> +	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
> +				 cntr_id, closid, rmid, val);
>  }
>  
>  static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
> @@ -603,12 +620,22 @@ static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon
>  }
>  
>  static void reset_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
> -			       int mon_idx, u32 closid, u32 rmid)
> +			       bool is_cntr, int mon_idx, u32 closid, u32 rmid)
>  {
>  	if (cdp_enabled) {
> -		__reset_mon(mon, mon_comp, mon_idx, CDP_CODE, closid, rmid);
> -		__reset_mon(mon, mon_comp, mon_idx, CDP_DATA, closid, rmid);
> +		int code_idx = mon_idx, data_idx = mon_idx;
> +
> +		if (is_cntr) {
> +			code_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_CODE);
> +			data_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_DATA);
> +		}
> +
> +		__reset_mon(mon, mon_comp, code_idx, CDP_CODE, closid, rmid);
> +		__reset_mon(mon, mon_comp, data_idx, CDP_DATA, closid, rmid);
>  	} else {
> +		if (is_cntr)
> +			mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
> +
>  		__reset_mon(mon, mon_comp, mon_idx, CDP_NONE, closid, rmid);
>  	}
>  }
> @@ -631,7 +658,7 @@ void resctrl_arch_reset_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *d
>  	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
>  	mon_comp = l3_dom->mon_comp[eventid];
>  
> -	reset_mon_cdp_safe(mon, mon_comp, USE_PRE_ALLOCATED, closid, rmid);
> +	reset_mon_cdp_safe(mon, mon_comp, true, cntr_id, closid, rmid);
>  }
>  
>  /*


