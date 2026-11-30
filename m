Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A92606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=alX15ogZ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kfhvefi3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M9xE2ROWujFaY8ZFJuRuwVVfVJEii/1+BgsNjFE161o=; b=alX15ogZUFKUzxXgrUe+llRX8P
	GHbsKp/G0VfTfeH1qtgM8fmzSvPandQ8JF12PzRMOA7PyeAkWsIGR2qYSxsMvRAnrpdig9qkc9j07
	43kU0IZsAlLaR1jAJ/COIM891CWaefIPA7A6gC2FJ7NFf/8766t6Q5rIBggJHfNoTcAla2EtmXnVd
	ogNMM/D5QvnoQSw+SCsvlVkpXwuGZSdgHsfSLiaZN6rlG0ELdmaBUmPMdiad0IIXylh+wySMdbfQS
	y17qqDANtYXg2kKRiNShSCgAI7uOJy1iLFeEhIWkxV2K26uSqtDLZioLul3IF0NX7UG5c32JHSa0N
	VaG9BKyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyoL-00000004BAy-2xsm;
	Mon, 30 Nov 2026 10:40:41 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyoI-00000004B7h-3eMJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 10:40:40 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DF1CF1476;
	Mon, 30 Nov 2026 02:40:34 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4F33B3F86F;
	Mon, 30 Nov 2026 02:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796035237; bh=314dqM3LDxtlcAur04P1HYTpJGRjo/32fyzHVIAxLo0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kfhvefi38r+VrmyZiOTAWchSZ0/ubz+hzCBmLQmxFgmKsr3DOKT9pikBm/qz8SCz8
	 izAveM0avFSGjcW9bX1GhIyj4TZoGt9DCudNxA0smA6FsgU8zQUtlIqfTz+9IMpwC+
	 iPrtVzX2Yc79UC6ZuNt0I7Sa+kjRBCOIKrnLK/KY=
Date: Mon, 30 Nov 2026 10:40:35 +0000
From: Leo Yan <leo.yan@arm.com>
To: Ping Li <leeonion.muyu@gmail.com>
Cc: will@kernel.org, mark.rutland@arm.com, robh@kernel.org,
	james.clark@linaro.org, linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] perf: arm_spe: Validate the data source filter
 per-bit
Message-ID: <20261130104035.GJ861809@e132581.arm.com>
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
 <20261130061331.90095-3-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130061331.90095-3-leeonion.muyu@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_024039_100768_A41D47A6 
X-CRM114-Status: GOOD (  13.69  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 02:13:31PM +0800, Ping Li wrote:

[...]

> @@ -822,9 +823,19 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
>  	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
>  		return -EOPNOTSUPP;
>  
> -	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
> -	    !(spe_pmu->features & SPE_PMU_FEAT_FDS))
> -		return -EOPNOTSUPP;
> +	/*
> +	 * The data source filter is exposed inverted, so validate the
> +	 * value written to PMSDSFR_EL1 (~config4) rather than config4
> +	 * itself.
> +	 */
> +	reg = arm_spe_event_to_pmsdsfr(event);
> +	if (reg != U64_MAX) {
> +		if (!(spe_pmu->features & SPE_PMU_FEAT_FDS))
> +			return -EOPNOTSUPP;
> +
> +		if (reg & spe_pmu->pmsdsfr_res0)
> +			return -EOPNOTSUPP;

Sashiko's comment seems reasonable:

  "When userspace excludes a supported data source such as
   inv_data_src_filter=0x1, bits 1..63 are 0 in config4 and 1 in reg, so
   arm_spe_pmu_event_init() fails with -EOPNOTSUPP on any CPU with
   unimplemented bits in PMSDSFR_EL1, and spe_pmu->pmsdsfr_res0 is not
   exposed in sysfs caps/ for userspace to mask out.  Conversely, a non-zero
   config4 that only sets unimplemented RAZ/WI bits clears those bits in reg
   and passes this check while enabling PMSFCR_EL1.FDS as a no-op filter.
   Should this validate config4 (or ~reg) against spe_pmu->pmsdsfr_res0
   instead?"

So, I'd update code and put comment directly above it:

        /*
         * Each set bit in config4 (~reg) requests a data source
         * exclusion. Check for bits that lack filter support.
         */
        if (~reg & spe_pmu->pmsdsfr_res0)
              return -EOPNOTSUPP;

Thanks,
Leo

