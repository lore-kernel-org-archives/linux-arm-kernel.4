Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93931606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vvb1Sxlv;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qVb59pkM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:To:References:CC:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=66gfhx6/7BTZ64/51mXMDcYywch5bJQNud0leDjmKh8=; b=Vvb1SxlvbW0MDs
	xxToOg1+d6SfPLYF1Jn007fUhdbnXKf0wlYJDgfUsYNbarV+2AyUad98DpBRtt+5hb+DPtRfbCnvW
	IBcpf9bHtouiSfOUqMcGlu+kMXxQvtgSfKdKOA0MIEdB1k6hn0ZQdc/nmiA9BDDfNmDORVieYN8O/
	wB1NhGHesUQ5jU+osM2yKpqIr8l+21mjjtmztcmnsudhte+cAtGCye6HUo//t4mDq+nJA7Ex+R/6Z
	FiDHScYme9W7qrTs+py7W4C89vA+5hXUShX39l9RNB5iM3CQpKFrLxJeB2+wcT/EXo4g1kISogwII
	03pk1KtBf0/VNiWpc0ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIjC-00000009UhL-3hgw;
	Tue, 15 Dec 2026 02:57:22 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIj9-00000009Ugk-3dnA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 02:57:22 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=66gfhx6/7BTZ64/51mXMDcYywch5bJQNud0leDjmKh8=;
	b=qVb59pkMDy1sJJ6I3sRaFsk0vYsWvMT2czeFDOT9Bn1nudBDcIXlMXLpBSwOVYZgWw/Uz9OTi
	LdfKsb9v/JholSYCZBsP3IHe9jn8s376jveffSzl7Ncdc977JFWDrxPs6F0/3vJAPBgrLkUGy4d
	JDKkC62WSL4uo9JYNDbJeZA=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jpM9f0BcgzpT0p;
	Tue, 15 Dec 2026 10:55:34 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 852B74056D;
	Tue, 15 Dec 2026 10:57:11 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:57:10 +0800
Message-ID: <4c371ff3-35d2-413d-be3d-454dd4f6fb51@huawei.com>
Date: Tue, 15 Dec 2026 10:57:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm_mpam: resctrl: Don't free a linked domain when CDP
 hides the MBA controls
CC: <ben.horgan@arm.com>, <fenghuay@nvidia.com>, <gshan@redhat.com>,
	<james.morse@arm.com>, <linux-arm-kernel@lists.infradead.org>,
	<reinette.chatre@intel.com>, <tan.shaopeng@jp.fujitsu.com>,
	<zengheng4@huawei.com>
References: <20261209074242.4097495-1-ruanjinjie@huawei.com>
 <20261210080432.92096-1-ruanjinjie@huawei.com>
To: Ben Horgan <ben.horgan@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261210080432.92096-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_185720_304520_38944758 
X-CRM114-Status: GOOD (  23.89  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

Is this way of fixing the bug okay?

在 2026/12/10 16:04, Jinjie Ruan 写道:
> resctrl_arch_set_cdp_enabled() clears the MBA alloc_capable while CDP is
> enabled, because the bandwidth controls cannot be split between code and
> data. The domain lifetime uses alloc_capable to decide whether a domain
> has a control part, so while the controls are hidden:
> 
> - Offlining any CPU frees the MBA domain without unlinking its control
>   header, leaving a freed entry in r->ctrl_domains. The next CPU hotplug
>   operation walks that entry and dereferences a reused ctrl_comp:
> 
>   Unable to handle kernel NULL pointer dereference at 0x18
>   pc : mpam_resctrl_get_domain_from_cpu+0x60
>   Call trace:
>    mpam_resctrl_get_domain_from_cpu
>    mpam_resctrl_offline_cpu
> 
> - A CPU that comes online does not join the control domain, and a CPU
>   whose domain is gone gets a new one without a control part, so the
>   domain is missing from r->ctrl_domains once the controls reappear.
> 
> The controls are hidden from resctrl, but the domains are not. Record
> whether a resource was set up with controls, and use whether the domain
> was created with a control part, instead of the toggled alloc_capable.
> The class cannot be used for this, as monitor_init() fakes one for a
> monitor-only L3.
> 
> Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
> v2:
> - Check whether the resource was set up with controls instead of whether
>   res->class is set: monitor_init() fakes the class for a monitor-only L3,
>   so the previous check created a control domain there (sashiko).
> ---
>  drivers/resctrl/mpam_internal.h |  2 ++
>  drivers/resctrl/mpam_resctrl.c  | 11 +++++++----
>  2 files changed, 9 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
> index 0a2f2d35871d..f3f9c63afce6 100644
> --- a/drivers/resctrl/mpam_internal.h
> +++ b/drivers/resctrl/mpam_internal.h
> @@ -457,6 +457,8 @@ struct mpam_resctrl_res {
>  	struct mpam_class	*class;
>  	struct rdt_resource	resctrl_res;
>  	bool			cdp_enabled;
> +	/* The resource was set up with controls; CDP does not clear it. */
> +	bool			ctrl_capable;
>  };
>  
>  struct mpam_resctrl_mon {
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index a81adb1b1bfc..72ea84e9f600 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -1290,6 +1290,8 @@ static int mpam_resctrl_control_init(struct mpam_resctrl_res *res)
>  		return -EINVAL;
>  	}
>  
> +	res->ctrl_capable = true;
> +
>  	return 0;
>  }
>  
> @@ -1685,7 +1687,8 @@ mpam_resctrl_alloc_domain(unsigned int cpu, struct mpam_resctrl_res *res)
>  	if (!dom)
>  		return ERR_PTR(-ENOMEM);
>  
> -	if (r->alloc_capable) {
> +	/* The domain keeps its controls while CDP hides them from resctrl. */
> +	if (res->ctrl_capable) {
>  		dom->ctrl_comp = ctrl_comp;
>  
>  		ctrl_d = &dom->resctrl_ctrl_dom;
> @@ -1745,7 +1748,7 @@ mpam_resctrl_alloc_domain(unsigned int cpu, struct mpam_resctrl_res *res)
>  	return dom;
>  
>  offline_ctrl_domain:
> -	if (r->alloc_capable) {
> +	if (res->ctrl_capable) {
>  		mpam_resctrl_offline_domain_hdr(cpu, &ctrl_d->hdr);
>  		resctrl_offline_ctrl_domain(r, ctrl_d);
>  	}
> @@ -1824,7 +1827,7 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
>  			if (IS_ERR(dom))
>  				return PTR_ERR(dom);
>  		} else {
> -			if (r->alloc_capable) {
> +			if (dom->ctrl_comp) {
>  				struct rdt_ctrl_domain *ctrl_d = &dom->resctrl_ctrl_dom;
>  
>  				mpam_resctrl_online_domain_hdr(cpu, &ctrl_d->hdr);
> @@ -1864,7 +1867,7 @@ void mpam_resctrl_offline_cpu(unsigned int cpu)
>  		if (WARN_ON_ONCE(!dom))
>  			continue;
>  
> -		if (r->alloc_capable) {
> +		if (dom->ctrl_comp) {
>  			ctrl_d = &dom->resctrl_ctrl_dom;
>  			ctrl_dom_empty = mpam_resctrl_offline_domain_hdr(cpu, &ctrl_d->hdr);
>  			if (ctrl_dom_empty)


