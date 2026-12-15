Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7772D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eYVoxwQI;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zKDIrLOI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gc/93OghR3hYWj7TU7ySK9VhyAJZHr6xotWki0h56Ic=; b=eYVoxwQICJMV2GEtYc0kNjdUyo
	6mjuavJu9Nx1W2J7131o/Z/dGigbJYmkTBqedKyplLgKOqHB19QgaHSaOFPJJaE9aIROX2ZroiW+a
	/f5A+22xjqru2gdYZ8fTBqX+rD56T6AuqwrTqWBC83hSfWTQwJjsdXWb6J+RfCAku3TvPUSSlIYoR
	1NvtYNkrxjfABUZIluKldHHd8hugHLFB3GL0/zWZfvyOaGWXHZCZN/i00bEOrGI5bl6sBdRw92VFZ
	+Rh6WxvtHyMlsiq+N4/IKgi0EBMvUANVxj2mFvwoWYKEUyKwx1pJ9VW1g9yDi2jGRrslmJeNF/rvr
	OVhnA7gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUqi-0000000B51p-3vzA;
	Tue, 15 Dec 2026 15:53:56 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUqf-0000000B50n-1mOu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:53:56 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so395472a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797350032; x=1797954832; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gc/93OghR3hYWj7TU7ySK9VhyAJZHr6xotWki0h56Ic=;
        b=zKDIrLOISos/dCTWKGY07e02YUd5wMI1dxEhqtafIK/ph20Laakvg9jD+gMdFtrCOY
         542YZk9OPJGuf8BzIrs+HxnAx+69F9B0VVOhK+PWhxrO7669PVnSxyk6R0hyfYQsc9h/
         AS9Ykwr5VZpPF8bVzXPRWH7Ks5ziAjXZBJ6pwMp6JSdglBgxPjt51dfl0XVH71rOPdfX
         FypQFazstUPm9Ra0sQox+7Ox47qkBCUVUvEEseGK6g/OOTF7RvpdfpP21zq5wWditvRK
         oIpzNQipG3LL7ArluTtcCWdIYJX7h4agsJjdeJDf7cUkT0U+QZUcbhU2PEkp0zMLiviE
         C53g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350032; x=1797954832;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gc/93OghR3hYWj7TU7ySK9VhyAJZHr6xotWki0h56Ic=;
        b=CORb/k4y1DndlrqKGDx1vblTuNTt3VzUHl463vpn+El0MjJx6E5bI/F9d4cdnkjrOM
         02iCm51d2zrITRSamqqTUN4298P5B9k6wr86vlgib2xogUmajoSJIojms9K7IPZ4pavn
         oAzy74CFfjJgviz85WPZ/b91fUAkVzXHgzb2J3yuSOpu/9NpiAwdXbHOOLLEuHXe0OML
         No2Hzhu4r+0GaWCCJ71QrFyP01M7hEBaoEGJLia604S2zyYh3CcWi+oP7Ow5GtPx+33b
         CkoD2XATYri+FoUt1X11y+qi96J4e/VyabT/KcG6vetnCYl6oRpitzlgUBGjVuVDVbSa
         fwOg==
X-Forwarded-Encrypted: i=1; AL+hErHbtRpemT8Cn7/EMJC0llDdSnzEod/2l5ZFMk4Sd/SqXDmXRbWppskqiXyEW7dYCyy0DzXISwwjC1ORMkjC+iXc@lists.infradead.org
X-Gm-Message-State: AB4q+uHh1u543X9glHWESMgqcBdCcuvoNnZ0JaPwuwDGTLKmOrQpNgQA
	MQcDd1Qg1zFO5bO/RoYiVKXTXpH7b/1rWk5BbyfBUMA696jax6j1+bJjor2OxOV+RHpOVUCdO9Y
	uVWga
X-Gm-Gg: AZFdTZe2c5tujGKKfW1gTGWXybqz9zqN6NQ95yU0Gjy1WfeO1SCe8+SSSViMalXCVDU
	H7Iz+NZ3jArkeaFvP7fYjhKRA3vaSTf+wK2AwoSf7GTCON1lMVrybsM+jcdfVzpotQzzzEvZXzj
	YUsUzAyCkt4iv4JlHvynFJYxAs6E3f3a//GhEKQrjwim+w2MQOPUtTtgXUnX9/kPVCyDHYQpdWg
	Jg2zAB8TewyK89vXYgpVBLzx4p/aIAdBOpOxCXbvznlziIIbE6QcOy/zluuIXa/35IXCDXfzOIV
	Fxf7gRSIvoeNU1Wain9YGQOzayBzMmTtMHe31Xjz2NwkKffeffsL2JcNGRMC+VqIIYh7fTJJzGF
	2B6ufDPELgwb9XQi972U2INf4GbLxEkznsv2VwWM00HJqF+Pah1pBtmB8y0b55ZCQ1LAOrYl4m3
	VUxZ0Eec/ejorGBiMrCruFAswIZG88ES6Z7Wq2LVouNGksS2FPPzANv9xdHo8h2i0CsGJt5W8tD
	QnIJja9GmfB941P3Gn2MbKbQW6x6qF0Ce/gx3UlUAq5YTaXLvX4QS8QrNaMwAxUVfwFCX2tqF0G
	zXLoHOZV6HPxbCCxSVTisUcOJdtF8zOCxvsUA+XLjQEP9d/j3dYqYw==
X-Received: by 2002:a17:90a:e70c:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b8ea03471amr8996886a91.53.1797350031965;
        Tue, 15 Dec 2026 07:53:51 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:a847:ecde:8aee:8e8c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm14620a91.0.2026.12.15.07.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:53:51 -0800 (PST)
Date: Tue, 15 Dec 2026 09:53:48 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v24 6/6] remoteproc: stm32: add OP-TEE backend support
Message-ID: <ayFijOUWBSMRC-rb@p14s>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-6-d447103b16aa@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-6-d447103b16aa@foss.st.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_075353_479222_14BF6839 
X-CRM114-Status: GOOD (  40.71  )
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

On Fri, Dec 11, 2026 at 02:51:56PM +0100, Arnaud Pouliquen wrote:
> Integrate OP-TEE-controlled firmware loading into stm32_rproc, adding
> support for the st,rproc-tee devicetree property.
> 
> When st,rproc-tee is present, the driver:
> - parses the OP-TEE node phandle and the remote processor ID from DT;
>   they are checked when registering with the remoteproc TEE backend
> - uses the remoteproc_tee operation set and registration path
> - keeps reset/holdboot handling only for the non-TEE case
> - uses a TEE-specific stop sequence.
> 
> Notice that the attach/detach is not yet supported and should be part
> of a separate patchset.
> 
> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> ---
> V23 updates:
> - parse st,rproc-tee once in probe, before selecting the rproc ops
> - fail with -ENODEV instead of deferring forever when the st,rproc-tee
>   node is disabled
> - unregister the rproc before freeing the mailboxes and the workqueue,
>   as before this patch
> - v22: https://lore.kernel.org/all/20260414152904.1679724-8-arnaud.pouliquen@foss.st.com/
> 
> V21 updates:
> - reapply the V19 patch as the stm32_rproc-tee driver can no more
>   be used.
> - update v19 patch to support the st,rproc-tee phandle.
> - rework the commit message.
> ---
>  drivers/remoteproc/stm32_rproc.c | 170 ++++++++++++++++++++++++++++-----------
>  1 file changed, 122 insertions(+), 48 deletions(-)
> 
> diff --git a/drivers/remoteproc/stm32_rproc.c b/drivers/remoteproc/stm32_rproc.c
> index 6edf9a99e7d3..b2645baa9d03 100644
> --- a/drivers/remoteproc/stm32_rproc.c
> +++ b/drivers/remoteproc/stm32_rproc.c
> @@ -18,6 +18,7 @@
>  #include <linux/pm_wakeirq.h>
>  #include <linux/regmap.h>
>  #include <linux/remoteproc.h>
> +#include <linux/remoteproc_tee.h>
>  #include <linux/reset.h>
>  #include <linux/slab.h>
>  #include <linux/workqueue.h>
> @@ -89,6 +90,7 @@ struct stm32_rproc {
>  	struct stm32_rproc_mem *rmems;
>  	struct stm32_mbox mb[MBOX_NB_MBX];
>  	struct workqueue_struct *workqueue;
> +	struct of_phandle_args tee_phandle;
>  	bool hold_boot_smc;
>  	void __iomem *rsc_va;
>  };
> @@ -226,6 +228,19 @@ static int stm32_rproc_release(struct rproc *rproc)
>  	return 0;
>  }
>  
> +static int stm32_rproc_tee_stop(struct rproc *rproc)
> +{
> +	int err;
> +
> +	stm32_rproc_request_shutdown(rproc);
> +
> +	err = rproc_tee_stop(rproc);
> +	if (err)
> +		return err;
> +
> +	return stm32_rproc_release(rproc);
> +}
> +
>  static int stm32_rproc_prepare(struct rproc *rproc)
>  {
>  	struct device *dev = rproc->dev.parent;
> @@ -653,6 +668,17 @@ static const struct rproc_ops st_rproc_ops = {
>  	.get_boot_addr	= rproc_elf_get_boot_addr,
>  };
>  
> +static const struct rproc_ops st_rproc_tee_ops = {
> +	.prepare	= stm32_rproc_prepare,
> +	.start		= rproc_tee_start,
> +	.stop		= stm32_rproc_tee_stop,
> +	.kick		= stm32_rproc_kick,
> +	.load		= rproc_tee_load_fw,
> +	.parse_fw	= rproc_tee_parse_fw,
> +	.find_loaded_rsc_table = rproc_tee_find_loaded_rsc_table,
> +	.release_fw	= rproc_tee_release_fw,
> +};
> +
>  static const struct of_device_id stm32_rproc_match[] = {
>  	{ .compatible = "st,stm32mp1-m4" },
>  	{},
> @@ -710,58 +736,59 @@ static int stm32_rproc_parse_dt(struct platform_device *pdev,
>  		dev_info(dev, "wdg irq registered\n");
>  	}
>  
> -	ddata->rst = devm_reset_control_get_optional(dev, "mcu_rst");
> -	if (!ddata->rst) {
> -		/* Try legacy fallback method: get the first reset */
> -		ddata->rst = devm_reset_control_get_exclusive(dev, NULL);
> -	}
> -	if (IS_ERR(ddata->rst))
> -		return dev_err_probe(dev, PTR_ERR(ddata->rst),
> -				     "failed to get mcu_reset\n");
> +	if (!ddata->tee_phandle.np) {
> +		ddata->rst = devm_reset_control_get_optional(dev, "mcu_rst");
> +		if (!ddata->rst) {
> +			/* Try legacy fallback method: get the first reset */
> +			ddata->rst = devm_reset_control_get_exclusive(dev, NULL);
> +		}
> +		if (IS_ERR(ddata->rst))
> +			return dev_err_probe(dev, PTR_ERR(ddata->rst),
> +					"failed to get mcu_reset\n");
>  
> -	/*
> -	 * Three ways to manage the hold boot
> -	 * - using SCMI: the hold boot is managed as a reset
> -	 *    The DT "reset-mames" property should be defined with 2 items:
> -	 *        reset-names = "mcu_rst", "hold_boot";
> -	 * - using SMC call (deprecated): use SMC reset interface
> -	 *    The DT "reset-mames" property is optional, "st,syscfg-tz" is required
> -	 * - default(no SCMI, no SMC): the hold boot is managed as a syscon register
> -	 *    The DT "reset-mames" property is optional, "st,syscfg-holdboot" is required
> -	 */
> +		/*
> +		 * Three ways to manage the hold boot
> +		 * - using SCMI: the hold boot is managed as a reset
> +		 *    The DT "reset-mames" property should be defined with 2 items:
> +		 *        reset-names = "mcu_rst", "hold_boot";
> +		 * - using SMC call (deprecated): use SMC reset interface
> +		 *    The DT "reset-mames" property is optional, "st,syscfg-tz" is required
> +		 * - default(no SCMI, no SMC): the hold boot is managed as a syscon register
> +		 *    The DT "reset-mames" property is optional, "st,syscfg-holdboot" is required
> +		 */
>  
> -	ddata->hold_boot_rst = devm_reset_control_get_optional(dev, "hold_boot");
> -	if (IS_ERR(ddata->hold_boot_rst))
> -		return dev_err_probe(dev, PTR_ERR(ddata->hold_boot_rst),
> -				     "failed to get hold_boot reset\n");
> +		ddata->hold_boot_rst = devm_reset_control_get_optional(dev, "hold_boot");
> +		if (IS_ERR(ddata->hold_boot_rst))
> +			return dev_err_probe(dev, PTR_ERR(ddata->hold_boot_rst),
> +					     "failed to get hold_boot reset\n");
> +
> +		if (!ddata->hold_boot_rst && IS_ENABLED(CONFIG_HAVE_ARM_SMCCC)) {
> +			/* Manage the MCU_BOOT using SMC call */
> +			err = stm32_rproc_get_syscon(np, "st,syscfg-tz", &tz);
> +			if (!err) {
> +				err = regmap_read(tz.map, tz.reg, &tzen);
> +				if (err) {
> +					dev_err(dev, "failed to read tzen\n");
> +					return err;
> +				}
> +				ddata->hold_boot_smc = tzen & tz.mask;
> +			}
> +		}
>  
> -	if (!ddata->hold_boot_rst && IS_ENABLED(CONFIG_HAVE_ARM_SMCCC)) {
> -		/* Manage the MCU_BOOT using SMC call */
> -		err = stm32_rproc_get_syscon(np, "st,syscfg-tz", &tz);
> -		if (!err) {
> -			err = regmap_read(tz.map, tz.reg, &tzen);
> +		if (!ddata->hold_boot_rst && !ddata->hold_boot_smc) {
> +			/* Default: hold boot manage it through the syscon controller */
> +			err = stm32_rproc_get_syscon(np, "st,syscfg-holdboot",
> +						     &ddata->hold_boot);
>  			if (err) {
> -				dev_err(dev, "failed to read tzen\n");
> +				dev_err(dev, "failed to get hold boot\n");
>  				return err;
>  			}
> -			ddata->hold_boot_smc = tzen & tz.mask;
>  		}
> -	}
>  
> -	if (!ddata->hold_boot_rst && !ddata->hold_boot_smc) {
> -		/* Default: hold boot manage it through the syscon controller */
> -		err = stm32_rproc_get_syscon(np, "st,syscfg-holdboot",
> -					     &ddata->hold_boot);
> -		if (err) {
> -			dev_err(dev, "failed to get hold boot\n");
> -			return err;
> -		}
> +		err = stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
> +		if (err)
> +			dev_info(dev, "failed to get pdds\n");
>  	}
> -
> -	err = stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
> -	if (err)
> -		dev_info(dev, "failed to get pdds\n");
> -
>  	*auto_boot = of_property_read_bool(np, "st,auto-boot");
>  
>  	/*
> @@ -812,6 +839,7 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  	struct device *dev = &pdev->dev;
>  	struct stm32_rproc *ddata;
>  	struct device_node *np = dev->of_node;
> +	struct of_phandle_args tee_phandle = {};
>  	const char *fw_name;
>  	struct rproc *rproc;
>  	unsigned int state;
> @@ -826,11 +854,29 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  	if (ret < 0 && ret != -EINVAL)
>  		return ret;
>  
> -	rproc = devm_rproc_alloc(dev, np->name, &st_rproc_ops, fw_name, sizeof(*ddata));
> -	if (!rproc)
> +	if (of_property_present(np, "st,rproc-tee")) {
> +		ret = of_parse_phandle_with_fixed_args(np, "st,rproc-tee", 1, 0,
> +						       &tee_phandle);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "failed to parse st,rproc-tee\n");
> +
> +		if (!IS_ENABLED(CONFIG_REMOTEPROC_TEE)) {
> +			of_node_put(tee_phandle.np);
> +			return dev_err_probe(dev, -ENODEV,
> +					     "st,rproc-tee requires REMOTEPROC_TEE support\n");
> +		}

Please don't add IS_ENABLED() macros throughout the code, it is very difficult
to read and even harder to maintain.  Instead, add functions with different
behaviors enclosed by the macro and call them when needed.

I am done reviewing this set.  

Thanks,
Mathieu

> +	}
> +
> +	rproc = devm_rproc_alloc(dev, np->name,
> +				 tee_phandle.np ? &st_rproc_tee_ops : &st_rproc_ops,
> +				 fw_name, sizeof(*ddata));
> +	if (!rproc) {
> +		of_node_put(tee_phandle.np);
>  		return -ENOMEM;
> +	}
>  
>  	ddata = rproc->priv;
> +	ddata->tee_phandle = tee_phandle;
>  
>  	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
>  
> @@ -838,6 +884,12 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto free_rproc;
>  
> +	if (ddata->tee_phandle.np &&
> +	    !of_device_is_available(ddata->tee_phandle.np)) {
> +		ret = dev_err_probe(dev, -ENODEV, "st,rproc-tee node is disabled\n");
> +		goto free_rproc;
> +	}
> +
>  	ret = stm32_rproc_of_memory_translations(pdev, ddata);
>  	if (ret)
>  		goto free_rproc;
> @@ -846,8 +898,14 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto free_rproc;
>  
> -	if (state == M4_STATE_CRUN)
> +	if (state == M4_STATE_CRUN) {
> +		if (ddata->tee_phandle.np) {
> +			dev_err(dev, "TEE support not yet compatible with attached state\n");
> +			ret = -EINVAL;
> +			goto free_rproc;
> +		}
>  		rproc->state = RPROC_DETACHED;
> +	}
>  
>  	rproc->has_iommu = false;
>  	ddata->workqueue = create_workqueue(dev_name(dev));
> @@ -863,7 +921,10 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto free_wkq;
>  
> -	ret = rproc_add(rproc);
> +	if (ddata->tee_phandle.np)
> +		ret = rproc_tee_register(dev, rproc, &ddata->tee_phandle);
> +	else
> +		ret = rproc_add(rproc);
>  	if (ret)
>  		goto free_mb;
>  
> @@ -880,6 +941,11 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  		dev_pm_clear_wake_irq(dev);
>  		device_init_wakeup(dev, false);
>  	}
> +	if (ddata->tee_phandle.np) {
> +		of_node_put(ddata->tee_phandle.np);
> +		ddata->tee_phandle.np = NULL;
> +	}
> +
>  	return ret;
>  }
>  
> @@ -888,11 +954,19 @@ static void stm32_rproc_remove(struct platform_device *pdev)
>  	struct rproc *rproc = platform_get_drvdata(pdev);
>  	struct stm32_rproc *ddata = rproc->priv;
>  	struct device *dev = &pdev->dev;
> +	struct device_node *tee_np = ddata->tee_phandle.np;
>  
>  	if (atomic_read(&rproc->power) > 0)
>  		rproc_shutdown(rproc);
>  
> -	rproc_del(rproc);
> +	if (tee_np) {
> +		ddata->tee_phandle.np = NULL;
> +		rproc_tee_unregister(dev, rproc);
> +		of_node_put(tee_np);
> +	} else {
> +		rproc_del(rproc);
> +	}
> +
>  	stm32_rproc_free_mbox(rproc);
>  	destroy_workqueue(ddata->workqueue);
>  
> 
> -- 
> 2.43.0
> 

