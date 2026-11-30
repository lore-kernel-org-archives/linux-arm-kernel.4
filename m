Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA81606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G0aMiXAg;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fbEvmeJ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8jrihXcDVOCzexP0oTMBPwUP2nut+QtLfLZJFa0HJes=; b=G0aMiXAgszv2Ve9HkNU3z4Pt8h
	0QMqAnENor8w0zVR6msKAMnnTy8EHPSExd47BIuH9MEiXf0Q4filNfA9xIKoXtTpfhniowoG+7nWm
	h9YFL1ckxV6iy3iBuJgUNmRCRX9wR3HHRS+goGHUtyv9lQaIP8RT++omssQWn5QQ6HAUjTqOjyYpo
	AE9siGKI19ZQz56zO3F16f9RvEFJ4Ub8xxEhU4MUOuYtc/Ozp/iHz8cmFwaJsRvtujMxzWmtkfjWc
	k2HhdIIj9NzvPFCHFd624b0HTNw29hkXYMrFGPHVDOMoKni27W3q3U/a0HQyRJ+z+m1SzuNcK3HT7
	e4VzWNDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3fZ-00000005572-3g1z;
	Mon, 30 Nov 2026 15:51:57 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3fX-0000000556g-2QbB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:51:56 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2580C1595;
	Mon, 30 Nov 2026 07:51:51 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 85B3C3F86F;
	Mon, 30 Nov 2026 07:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796053914; bh=5UTm91gIUApYbdWmAQ8KOVzlcRZScddCvW9pwh1h5TQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fbEvmeJ9tt10GMAOqN5fXdGet2XONTdUy++YIwGUHBLrq87PhI3Z8Azpr2tu0yJX0
	 pogn0y7orlSs0sZ85g6awgc1zv8nPZrbUT9XmzN6aRPNUHT2rHWaF8WHp1vNI4tnAk
	 lSUudPtPkwqJwIxQOYqdijlumcjwf4miY8Hykh/M=
Date: Mon, 30 Nov 2026 15:51:51 +0000
From: Leo Yan <leo.yan@arm.com>
To: Amir Ayupov <aaupov@fb.com>
Cc: James Clark <james.clark@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/4] coresight: etm4x: Skip features requiring
 unavailable events
Message-ID: <20261130155151.GM861809@e132581.arm.com>
References: <cover.1795196854.git.aaupov@fb.com>
 <af7838ccf521e6317dbc3ef706dd4b8c979740fa.1795196854.git.aaupov@fb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <af7838ccf521e6317dbc3ef706dd4b8c979740fa.1795196854.git.aaupov@fb.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075155_693830_2D30A921 
X-CRM114-Status: GOOD (  22.42  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 10:54:32AM -0800, Amir Ayupov wrote:

[...]

> +static int etm4_cfg_check_eventctl0_support(const struct cscfg_regval_desc *reg_desc,
> +					    unsigned int nr_event)
> +{
> +	u32 requested;
> +
> +	if (reg_desc->offset != TRCEVENTCTL0R)
> +		return 0;
> +
> +	/* Parameters can change after loading, so check all writable fields. */
> +	if (reg_desc->type & CS_CFG_REG_TYPE_VAL_PARAM)
> +		requested = reg_desc->type & CS_CFG_REG_TYPE_VAL_MASK ?
> +			    reg_desc->mask32 : U32_MAX;
> +	else
> +		requested = reg_desc->type & CS_CFG_REG_TYPE_VAL_MASK ?
> +			    reg_desc->val32 & reg_desc->mask32 : reg_desc->val32;
> +
> +	/* Four events use the full register: do not shift a u32 by 32. */
> +	if (nr_event < 4 && (requested >> (8 * nr_event)))
> +		return -EOPNOTSUPP;
> +	return 0;
> +}
> +
>  /**
>   * etm4_cfg_load_feature - load a feature into a device instance.
>   *
> @@ -149,6 +171,7 @@ static int etm4_cfg_load_feature(struct coresight_device *csdev,
>  	struct device *dev = csdev->dev.parent;
>  	struct etmv4_drvdata *drvdata = dev_get_drvdata(dev);
>  	const struct cscfg_feature_desc *feat_desc = feat_csdev->feat_desc;
> +	const struct cscfg_regval_desc *reg_desc;
>  	u32 offset;
>  	int i = 0, err = 0;
>  
> @@ -162,12 +185,28 @@ static int etm4_cfg_load_feature(struct coresight_device *csdev,
>  	 */
>  	feat_csdev->drv_spinlock = NULL;
>  
> -	/* process the register descriptions */
> -	for (i = 0; i < feat_csdev->nr_regs && !err; i++) {
> -		offset = feat_desc->regs_desc[i].offset;
> +	/* Validate every description before deciding whether to skip a device. */
> +	for (i = 0; i < feat_csdev->nr_regs; i++) {
> +		reg_desc = &feat_desc->regs_desc[i];
> +		offset = reg_desc->offset;
> +		if ((reg_desc->type & CS_CFG_REG_TYPE_VAL_PARAM) &&
> +		    reg_desc->param_idx >= (u32)feat_csdev->nr_params)
> +			return -EINVAL;
> +		if (offset == TRCEVENTCTL0R &&
> +		    (reg_desc->type & CS_CFG_REG_TYPE_VAL_64BIT))
> +			return -EINVAL;
>  		err = etm4_cfg_map_reg_offset(drvdata, &feat_csdev->regs_csdev[i], offset);
> +		if (err)
> +			return err;
>  	}
> -	return err;
> +
> +	for (i = 0; i < feat_csdev->nr_regs; i++) {
> +		err = etm4_cfg_check_eventctl0_support(&feat_desc->regs_desc[i],
> +						       drvdata->caps.nr_event);
> +		if (err)
> +			return err;
> +	}
> +	return 0;
>  }

Validating EVENTCTL0 here seems redundant, as built-in configs use
fixed values.

For dynamically loaded configs, I still think the ETMv4 driver should
handle resource allocation, validation and register programming in
dedicated functions, such as etm4_pulse_config(). This would avoid the
need for the validation above, which checks EVENTCTL0 alone and is
insufficient for other configs.

Since this patch should not depend on refactoring, I'm happy for it to
be merged:

Reviewed-by: Leo Yan <leo.yan@arm.com>

