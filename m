Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50EE606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ACjWsZZ+;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=l+LwNbF8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G8noSyPEKNhD4xGVZvUK0D6PRgj2NB6O2v+6bL0F8Bw=; b=ACjWsZZ+MgA73c
	pwY9xmmCUR2WDBx3KKiaoJayZzIdrji12EcAzWqxaKEjDDQI/wcGgMZvXMeKcbF2Xi336cWYdtX7G
	dxyLQwjBkPT/M8uiJCzIZ517mX3uJ74oUm3Rg+CG23nBUfzDLd5VgqSZ7yO8t0krubs2MEHY8P2hJ
	MATVVEbUMorqDqSyV5ef2kv924Nr2n/ypf82qS2lQlKkZBwx8sTn0YKFPws+8/151y9ZiWn1Y1pGQ
	eoVzy3q7vcqnzKicP/EMum10OHUssawPCtecbIjnz62YNS9uCzpZ6zkzwin1K4HGAm2wI0a/bYu3p
	gQ165KVuM2vhWC8JAxVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpEm-0000000GzI1-3t2B;
	Fri, 11 Dec 2026 01:15:52 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpEj-0000000GzGc-25lm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:15:52 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=G8noSyPEKNhD4xGVZvUK0D6PRgj2NB6O2v+6bL0F8Bw=;
	b=l+LwNbF8NR5qvcUVknUXsUHXGCDWBBKKYGiNhO5uiqosZBvRZ8hpukTmgbKZLm5ciIaKdK4HA
	xmhRRT2YhKV3V6PesjUxRLh3cgdD/9AoKS/v80vzO9kNxhVIYnLklp+nNeTPsjxj0SuygkuiQ9Q
	eUKsWVvL9cMlimjYT9mYUv8=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jls7X1tFbznTy3;
	Fri, 11 Dec 2026 09:15:04 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 337074057C;
	Fri, 11 Dec 2026 09:15:44 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 09:15:43 +0800
Message-ID: <317f39c3-05e4-4daa-9747-c778b6390f6b@huawei.com>
Date: Fri, 11 Dec 2026 09:15:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/8] arm_mpam: resctrl: Add a helper to find the
 component counting an event
To: Reinette Chatre <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<james.morse@arm.com>, <Dave.Martin@arm.com>, <fenghuay@nvidia.com>
CC: <tony.luck@intel.com>, <yu.c.chen@intel.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <tan.shaopeng@jp.fujitsu.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <cover.1796932700.git.reinette.chatre@intel.com>
 <434ef098b8127c21fe0efebca0bf1821a7a75b06.1796932700.git.reinette.chatre@intel.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <434ef098b8127c21fe0efebca0bf1821a7a75b06.1796932700.git.reinette.chatre@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_171550_243258_7A4C4A76 
X-CRM114-Status: GOOD (  19.56  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/11 4:11, Reinette Chatre 写道:
> resctrl_arch_rmid_read(), resctrl_arch_cntr_read() and
> resctrl_arch_reset_cntr() each find the component counting an event by
> converting the resctrl monitoring domain, or its header, to the MPAM
> domain that contains it and indexing that domain's per-event components.
> 
> Each copy depends on how the MPAM domain embeds the resctrl monitoring
> domain, so all three have to be kept in sync by hand when that structure
> changes.
> 
> Add find_mon_comp() to do this lookup in one place and use it in all
> three. Leave the checks of which events each function accepts in the
> callers since they differ: resctrl_arch_rmid_read() only reads cache
> occupancy, while resctrl_arch_cntr_read() and resctrl_arch_reset_cntr()
> only handle bandwidth.
> 
> No functional change intended.
> 
> Suggested-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
> ---
> Changes since v3:
> - Add Ben's Suggested-by tag.
> - Replace find_mbwu_mon_comp() with find_mon_comp(), which only does the
>   lookup and so can also be used by resctrl_arch_rmid_read(). (Ben)
> - Rework changelog.
> 
> Changes since RFC v2:
> - New patch.
> ---
>  drivers/resctrl/mpam_resctrl.c | 22 +++++++++++++---------
>  1 file changed, 13 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 5468367776e2..242dc1552b89 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -510,12 +510,21 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
>  			  CDP_NONE, closid, rmid, val);
>  }
>  
> +static struct mpam_component *find_mon_comp(struct rdt_domain_hdr *hdr,
> +					    enum resctrl_event_id eventid)
> +{
> +	struct mpam_resctrl_dom *l3_dom;
> +
> +	l3_dom = container_of(hdr, struct mpam_resctrl_dom, resctrl_mon_dom.hdr);
> +
> +	return l3_dom->mon_comp[eventid];
> +}

This is more clear.

Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>

> +
>  /* MBWU when not in ABMC mode (not supported), and CSU counters. */
>  int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>  			   u32 closid, u32 rmid, enum resctrl_event_id eventid,
>  			   void *arch_priv, u64 *val, void *arch_mon_ctx)
>  {
> -	struct mpam_resctrl_dom *l3_dom;
>  	struct mpam_component *mon_comp;
>  	u32 mon_idx = *(u32 *)arch_mon_ctx;
>  	enum mpam_device_features mon_type;
> @@ -529,8 +538,7 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>  	if (eventid >= QOS_NUM_EVENTS || !mon->class)
>  		return -EINVAL;
>  
> -	l3_dom = container_of(hdr, struct mpam_resctrl_dom, resctrl_mon_dom.hdr);
> -	mon_comp = l3_dom->mon_comp[eventid];
> +	mon_comp = find_mon_comp(hdr, eventid);
>  
>  	if (eventid != QOS_L3_OCCUP_EVENT_ID)
>  		return -EINVAL;
> @@ -547,7 +555,6 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
>  			   enum resctrl_event_id eventid, u64 *val)
>  {
>  	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[eventid];
> -	struct mpam_resctrl_dom *l3_dom;
>  	struct mpam_component *mon_comp;
>  
>  	if (!mpam_is_enabled())
> @@ -556,8 +563,7 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
>  	if (eventid == QOS_L3_OCCUP_EVENT_ID || !mon->class)
>  		return -EINVAL;
>  
> -	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
> -	mon_comp = l3_dom->mon_comp[eventid];
> +	mon_comp = find_mon_comp(&d->hdr, eventid);
>  
>  	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu,
>  				 USE_PRE_ALLOCATED, closid, rmid, val);
> @@ -604,7 +610,6 @@ void resctrl_arch_reset_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *d
>  			     enum resctrl_event_id eventid)
>  {
>  	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[eventid];
> -	struct mpam_resctrl_dom *l3_dom;
>  	struct mpam_component *mon_comp;
>  
>  	if (!mpam_is_enabled())
> @@ -613,8 +618,7 @@ void resctrl_arch_reset_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *d
>  	if (eventid == QOS_L3_OCCUP_EVENT_ID || !mon->class)
>  		return;
>  
> -	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
> -	mon_comp = l3_dom->mon_comp[eventid];
> +	mon_comp = find_mon_comp(&d->hdr, eventid);
>  
>  	reset_mon_cdp_safe(mon, mon_comp, USE_PRE_ALLOCATED, closid, rmid);
>  }


