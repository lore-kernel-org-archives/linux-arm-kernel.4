Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA55606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VCF166MY;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=UIaZqNDb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IFgZCf4ai5eVVROpfKsM/T9U1XuudftvGpS+S24O98Q=; b=VCF166MYsyf/EN
	VmTOwcRJkfLx/Fu3isDmdalvIx/iNsdTmNkbENDpewgmlrSiGZb63+GXFHr+LaORczskgMsKJtxyT
	PRe3+frRyWv25PBI2WkXUzb5ult9sef6cG4TS3f+Aa7/XL1u+ULIc9ieGFKsWxBi4p8TpCvCoAtnq
	pe9e9bjgszTdSvcYAoeGBh8nUWLwdATOSqweHnX7fV6vYBw0z5VeDRvH14HvQrrSF2CCGaMfcNXw2
	2Qvxp79oveDMAqoFt8Sp6O1WrC47xBeTXBJaVpYopsWYzaBBuVwEga54tG71pdseOlKoWDW6rxy9s
	YA17nmpm+/4jYRaIHHag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcw2w-000000063kf-1NON;
	Mon, 14 Dec 2026 02:44:14 +0000
Received: from mail-m15596.qiye.163.com ([101.71.155.96])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcw2s-000000063jK-3rhU;
	Mon, 14 Dec 2026 02:44:13 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70c605282;
	Mon, 14 Dec 2026 10:44:00 +0800 (GMT+08:00)
Message-ID: <be9b3cd2-c3f9-4c43-abad-07188c92bdf2@rock-chips.com>
Date: Mon, 14 Dec 2026 10:43:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 12/23] drm/bridge: synopsys: dw-dp: Support software
 triggered OOB HPD
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, kernel@collabora.com,
 linux-arm-kernel@lists.infradead.org
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-12-0570a9844237@collabora.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-12-0570a9844237@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2726f840903a7kunmf8c1af15662a05
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSRpIVh9KGRhJQ0keTx5KSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=UIaZqNDb8j5HcXFn3BjpUA6G624ERWphuEpXguInJCqHuTS2f0gnmssW81EdWPu+ntwJD3jtpckLFDzx8yVBPmDDPJxy4zkKVeaRdR53g+NFBWSERjzMM+jyT0LfwzsiEgVqcJzVoAdwkc/+nbNDBG6ysJtpBcURBuFYOb1kiKY=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=IFgZCf4ai5eVVROpfKsM/T9U1XuudftvGpS+S24O98Q=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_184411_489626_CA45BB19 
X-CRM114-Status: GOOD (  20.50  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 12/13/2026 2:25 AM, Sebastian Reichel wrote:
> Add support for USB-C DP AltMode out-of-band hotplug handling. The
> handling itself is implemented in the platform specific driver as the
> registers to force HPD state are not part of the Designware DisplayPort
> IP itself. Instead the platform integration might provide the necessary
> functionality to mux the HPD signal.
> 
> After forcing the HPD level, wait for the controller to finish debouncing
> and update its HPD state. Otherwise the connector probe, which happens
> directly after the out-of-band notification, reads a stale HPD state.
> 
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> ---
>  drivers/gpu/drm/bridge/synopsys/dw-dp.c | 52 +++++++++++++++++++++++++++++++++
>  include/drm/bridge/dw_dp.h              |  3 ++
>  2 files changed, 55 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> index 7d4bd9ef5d09..a8373782e338 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> @@ -1873,6 +1873,19 @@ static struct drm_bridge_state *dw_dp_bridge_atomic_duplicate_state(struct drm_b
>  	return &state->base;
>  }
>  
> +static bool dw_dp_is_routed_to_usb_c(struct drm_encoder *encoder)
> +{
> +	struct drm_bridge *last_bridge __free(drm_bridge_put) =
> +		drm_bridge_chain_get_last_bridge(encoder);
> +	struct fwnode_handle *fwnode;
> +
> +	if (!last_bridge)
> +		return false;
> +
> +	fwnode = of_fwnode_handle(last_bridge->of_node);
> +	return fwnode_device_is_compatible(fwnode, "usb-c-connector");
> +}
> +
>  static int dw_dp_bridge_attach(struct drm_bridge *bridge,
>  			       struct drm_encoder *encoder,
>  			       enum drm_bridge_attach_flags flags)
> @@ -1902,6 +1915,13 @@ static int dw_dp_bridge_attach(struct drm_bridge *bridge,
>  		goto err_disable;
>  	}
>  
> +	if (dw_dp_is_routed_to_usb_c(encoder)) {
> +		dev_dbg(dev, "USB-C mode\n");
> +
> +		if (dp->plat_data.hpd_sw_sel)
> +			dp->plat_data.hpd_sw_sel(dp->plat_data.data, 1);
> +	}
> +
>  	return 0;
>  
>  err_disable:
> @@ -1921,6 +1941,33 @@ static void dw_dp_bridge_detach(struct drm_bridge *bridge)
>  	disable_irq(dp->irq);
>  }
>  
> +static void dw_dp_bridge_oob_notify(struct drm_bridge *bridge,
> +				    struct drm_connector *connector,
> +				    enum drm_connector_status status)
> +{
> +	bool hpd_high = status != connector_status_disconnected;
> +	struct dw_dp *dp = bridge_to_dp(bridge);
> +	u32 value;
> +	int ret;
> +
> +	if (!dp->plat_data.hpd_sw_cfg) {
> +		dev_err_once(dp->dev, "Missing platform handler for OOB HPD handling\n");
> +		return;
> +	}
> +
> +	dev_dbg(dp->dev, "Force HPD connected=%s\n", str_yes_no(hpd_high));
> +	dp->plat_data.hpd_sw_cfg(dp->plat_data.data, hpd_high);
> +
> +	/* Wait for controller HPD debounce */
> +	ret = regmap_read_poll_timeout(dp->regmap, DW_DP_HPD_STATUS, value,
> +				       (FIELD_GET(HPD_STATE, value) ==
> +					DW_DP_HPD_STATE_PLUG) == hpd_high,
> +				       1000, 200000);
> +	if (ret)
> +		dev_warn(dp->dev, "timeout waiting for HPD %s\n",
> +			 hpd_high ? "plug" : "unplug");
> +}
> +
>  static const struct drm_bridge_funcs dw_dp_bridge_funcs = {
>  	.attach = dw_dp_bridge_attach,
>  	.detach = dw_dp_bridge_detach,
> @@ -1935,6 +1982,7 @@ static const struct drm_bridge_funcs dw_dp_bridge_funcs = {
>  	.atomic_disable = dw_dp_bridge_atomic_disable,
>  	.detect = dw_dp_bridge_detect,
>  	.edid_read = dw_dp_bridge_edid_read,
> +	.oob_notify = dw_dp_bridge_oob_notify,
>  };
>  
>  static int dw_dp_link_retrain(struct dw_dp *dp)
> @@ -2097,6 +2145,10 @@ struct dw_dp *dw_dp_probe(struct platform_device *pdev, const struct dw_dp_plat_
>  
>  	dp->dev = dev;
>  	dp->pixel_mode = plat_data->pixel_mode;
> +
> +	dp->plat_data.hpd_sw_sel = plat_data->hpd_sw_sel;
> +	dp->plat_data.hpd_sw_cfg = plat_data->hpd_sw_cfg;
> +	dp->plat_data.data = plat_data->data;
>  	dp->plat_data.max_link_rate = plat_data->max_link_rate;
>  
>  	INIT_WORK(&dp->hpd_work, dw_dp_hpd_work);
> diff --git a/include/drm/bridge/dw_dp.h b/include/drm/bridge/dw_dp.h
> index 20391ce8561a..07ef7346a90d 100644
> --- a/include/drm/bridge/dw_dp.h
> +++ b/include/drm/bridge/dw_dp.h
> @@ -21,6 +21,9 @@ enum {
>  struct dw_dp_plat_data {
>  	u32 max_link_rate;
>  	u8 pixel_mode;
> +	void *data;
> +	void (*hpd_sw_sel)(void *data, bool hpd);
> +	void (*hpd_sw_cfg)(void *data, bool hpd);
>  };

Maybe it would be better to add some comments for these callback?

Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>

>  
>  int dw_dp_bind(struct dw_dp *dp, struct drm_encoder *encoder);
> 

-- 
Best, 
Chaoyi


