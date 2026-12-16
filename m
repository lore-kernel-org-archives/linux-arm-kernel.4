Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C7E60A2624
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XuWAQKvl;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Iy6fCH34
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EVHP+wfZD+D/XRgTVbvWMRkaEiiTMUmcpPAA0Vy/ats=; b=XuWAQKvlc8Oh8a
	hk1HSv+h4SUZNzjxHEdBtW5Cc/2okQKf4Nke1LxdcdDDcWLaPynJHZOxgPmHTjCCb81Cb7Musn6MR
	FTr2gXs8b/P46GUZYZvOtzhi/ttTTvTb6ni/6EUeUMeCbCl4muuMmOd5ykPOqbZVJWLAfrgIzzX6q
	TETGqtgNRgKq36ltSbDFM0Vvb29d/IemLlM4ZblkaTb4USBxUNjnrPQi/qqpFa2iCUQd/XI265/03
	obO8C/05psu80KCPFYY6XXA+56J3GhRnrTtjvv5rTuuszfGrGjV/qUxSYPtIE1Wf/nJNtZlkD8jsn
	Y/tXqm1sUary2CW77hJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNT-0000000CBbH-2Qye;
	Wed, 16 Dec 2026 03:08:27 +0000
Received: from mail-m128229.netease.com ([103.209.128.229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNP-0000000CBai-0IE1;
	Wed, 16 Dec 2026 03:08:26 +0000
Received: from [172.16.12.90] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 711621132;
	Wed, 16 Dec 2026 11:08:14 +0800 (GMT+08:00)
Message-ID: <de168a09-72db-42e6-aa00-e731ea001815@rock-chips.com>
Date: Wed, 16 Dec 2026 11:08:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/15] accel: rocket: Add RK3568 SoC support
To: MidG971 <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, tomeu@tomeuvizoso.net, heiko@sntech.de,
 ogabbay@kernel.org, joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-4-midgy971@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261215104332.1959585-4-midgy971@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa27cd26b8a03a7kunm4ac26b838d3dae
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGUgdHVZJHUhDS0tKTx
	hNQ0NWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=Iy6fCH347o6kPYre1Q9/7HGP8nncst2b72JZK2lNYCRKBjmlUuuxyqsxFWvpZLTGErDjFL2AiBqQ/mp0hilpZ5u7aYgGPzecxRcfWlvUZzmOpfaig4FxduNiqcmTbjnzZV+X6hnU3H2WKwqE03HKtxF9eezGFVgIuDY9LQFd7oI=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=EVHP+wfZD+D/XRgTVbvWMRkaEiiTMUmcpPAA0Vy/ats=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_190824_521401_DD13940E 
X-CRM114-Status: GOOD (  28.17  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/15/2026 6:43 PM, MidG971 wrote:
> From: Midgy BALON <midgy971@gmail.com>
> 
> The RK3568 has a single core of the same NVDLA-derived NPU IP as the
> RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
> compatible.
> 
> Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
> TF-A via SCMI; start it from an noc_init callback with a real rate change
> (an intermediate rate defeats the clock framework's unchanged-rate
> shortcut).  Powering on and de-idling the NPU NoC are left to the power
> domain (genpd), which performs them when the IOMMU supplier is resumed,
> so the driver does not poke the PMU directly.
> 
> If noc_init fails, unwind through rocket_core_fini() so the core is torn
> down completely rather than leaking the runtime-PM and IOMMU state.
> 
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  drivers/accel/rocket/rocket_core.c |  9 +++++++++
>  drivers/accel/rocket/rocket_core.h |  3 +++
>  drivers/accel/rocket/rocket_drv.c  | 30 ++++++++++++++++++++++++++++++
>  3 files changed, 42 insertions(+)
> 
> diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
> index bacd4456d..336354524 100644
> --- a/drivers/accel/rocket/rocket_core.c
> +++ b/drivers/accel/rocket/rocket_core.c
> @@ -92,6 +92,15 @@ int rocket_core_init(struct rocket_core *core)
>  		return err;
>  	}
>  
> +	if (core->soc_data->noc_init) {
> +		err = core->soc_data->noc_init(core);
> +		if (err) {
> +			pm_runtime_put_sync(dev);
> +			rocket_core_fini(core);
> +			return err;
> +		}
> +	}
> +
>  	version = rocket_pc_readl(core, VERSION);
>  	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
>  
> diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
> index de71749db..db5f9a8a0 100644
> --- a/drivers/accel/rocket/rocket_core.h
> +++ b/drivers/accel/rocket/rocket_core.h
> @@ -18,10 +18,13 @@ struct rocket_core;
>   * struct rocket_soc_data - per-SoC configuration data
>   * @num_cores: Number of NPU cores in this SoC.
>   * @dma_bits: Physical address width reachable by the NPU's AXI master.
> + * @noc_init: Optional callback to bring up the NPU before it is reachable.
> + *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
>   */
>  struct rocket_soc_data {
>  	unsigned int num_cores;
>  	unsigned int dma_bits;
> +	int (*noc_init)(struct rocket_core *core);
>  };
>  
>  #define rocket_pc_readl(core, reg) \
> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
> index 62ca2b209..cb1e16bc9 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -10,6 +10,7 @@
>  #include <linux/err.h>
>  #include <linux/iommu.h>
>  #include <linux/of.h>
> +#include <linux/of_clk.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
>  
> @@ -252,12 +253,41 @@ static void rocket_remove(struct platform_device *pdev)
>  	}
>  }
>  
> +/*
> + * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
> + * with a real rate change (an intermediate rate defeats the clock
> + * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
> + * NoC are handled by the power domain (genpd) before the NPU is accessed.
> + */
> +static int rk3568_noc_init(struct rocket_core *core)
> +{
> +	struct clk *npu_clk;
> +
> +	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
> +	if (IS_ERR(npu_clk))
> +		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
> +				     "failed to get the NPU SCMI clock\n");
> +
> +	clk_set_rate(npu_clk, 600000000UL);
> +	clk_set_rate(npu_clk, 1000000000UL);
> +	clk_put(npu_clk);
> +

I don't see what this has to do with the noc. It seems to be just
adjusting the frequency. 

Doesn't the NPU work properly when you don't change this frequency?

> +	return 0;
> +}
> +
> +static const struct rocket_soc_data rk3568_soc_data = {
> +	.num_cores = 1,
> +	.dma_bits = 32,
> +	.noc_init = rk3568_noc_init,
> +};
> +
>  static const struct rocket_soc_data rk3588_soc_data = {
>  	.num_cores = 3,
>  	.dma_bits = 40,
>  };
>  
>  static const struct of_device_id dt_match[] = {
> +	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
>  	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
>  	{}
>  };

-- 
Best, 
Chaoyi

