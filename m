Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39984606A681
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 11:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r/pnL6rF;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Nucd8na7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YCJda5ZaOJ9k4aWJQKgc64/JjtDXG9nzPV+PNvh34Qc=; b=r/pnL6rFoTk4G53XPsfvt+qdAY
	qzSKy9Ilan0m3N2Zy0UAn0UaPmxpEzL4TWnLTBXNkdzHDoV3JU8F8jOXcwQekPpiH5c0Gi43el3kO
	Imq1z3eB6/T2zPJG2atHfir6qv35w44jtfPHKWYebQrPfdiqnxQxuTDN4Nk9ZMdiyYOfiB7sSPWb7
	YxrmB4k7SUmfXeeZVf06ZG7KsLz37CuXufJsF1qyAe+34RWECwQ10PZU5MTInmRA3iR4AvLFz74z+
	tA9LGFGhAXyXr9Kf9+fBHA0lXvcdv4U7guBA6VJ8Y0qYC/bRBEf89Ep0sP57a1jlrzM/5hhEnKk1+
	QMp+zywQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKSY-0000000D34x-3bis;
	Wed, 23 Dec 2026 11:24:42 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKSV-0000000D34E-43th
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 11:24:41 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C1908152B;
	Wed, 23 Dec 2026 03:24:34 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0A30B3F85F;
	Wed, 23 Dec 2026 03:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798025077; bh=LsYX94aKuqSex2c62KHuWrICHt4o3sGeOeG1N8mHRZo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Nucd8na7KEsf7BggyIcnt+WCsBTHNQkmU9e0/vFvwpGwaCT72TaScZq1kby8cKUMC
	 KcrzsCsnb5xbF2aD9EAGo5/+9mlR4Hky2Ddz0ADddiyeBB/RfC6rLCr+mFaB4Gi5uN
	 TuqsSqmDRJGpKiiANUdF2XltvbcbuzUBz7LITDlA=
Date: Wed, 23 Dec 2026 11:24:34 +0000
From: Leo Yan <leo.yan@arm.com>
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf: arm-cmn: bound the DTM offset of a watchpoint
Message-ID: <20261223112434.GV7232@e132581.arm.com>
References: <20261219084644.1667953-1-liuc63@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219084644.1667953-1-liuc63@xiaopeng.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_032440_044766_92A5B389 
X-CRM114-Status: GOOD (  13.76  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 04:46:44PM +0800, Liu Chao wrote:

> @@ -2006,8 +2007,12 @@ static int arm_cmn_event_init(struct perf_event *event)
>  		if (eventid != CMN_WP_UP && eventid != CMN_WP_DOWN)
>  			return -EINVAL;
>  		/* ...but the DTM may depend on which port we're watching */
> -		if (cmn->multi_dtm)
> +		if (cmn->multi_dtm) {
>  			hw->dtm_offset = CMN_EVENT_WP_DEV_SEL(event) / 2;
> +			/* An XP carries at most three DTMs */
> +			if (hw->dtm_offset > 2)
> +				return -EINVAL;

Is this check necessary?

I think the check against dn->dtm_count below should be sufficient.
It would also avoid hardcoding the maximum number of DTMs per XP.

> +		}

>  		hw->wp_idx = arm_cmn_alloc_wp_idx();
>  		if (!hw->wp_idx)
>  			return -ENOMEM;
> @@ -2035,6 +2040,10 @@ static int arm_cmn_event_init(struct perf_event *event)
>  			hw->dn++;
>  			continue;
>  		}
> +		if (CMN_EVENT_TYPE(event) == CMN_TYPE_WP &&
> +		    hw->dtm_offset >= dn->dtm_count)
> +			return -EINVAL;
> +
>  		hw->num_dns++;
>  		if (dn->dtc < 0)
>  			memset(hw->dtc_idx, 0, cmn->num_dtcs);
> @@ -2668,6 +2677,8 @@ static int arm_cmn_discover(struct arm_cmn *cmn, unsigned int rgn_offset)
>  		if (cmn->multi_dtm && (xp_ports > 0xf))
>  			arm_cmn_init_dtm(dtm++, xp, 2);
>  
> +		xp->dtm_count = dtm - cmn->dtms - xp->dtm;

I find the following expression slightly clearer:

    xp->dtm_count = dtm - &cmn->dtms[xp->dtm];

Thanks,
Leo

