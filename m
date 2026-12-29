Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6192B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 09:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EtkwAiF/;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=WkY41wsT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RMeNx/Y1z9WJsNEBiU23MInL6AagMLyb3thB5t1Mu78=; b=EtkwAiF/R1KFxw
	HW2HjWb4hW5466A0Xy5NammrftVyBD2X50O8Eq/8QPtuLWJsXbHGVRVJ/VwuTOr2qlg5F5Q2O+ieE
	EzAeKTDYY3NfyBS0FXH4hSEgmf6+bhfPhoLHfr7qKLn+cp3cPr4J0XLQEB8m0cd9oa622ydgDSrSY
	rggTRLTdzxfe8E/RvwfcKaCatgPoR5N3b+zXa6I0nT8PtojCJH7tGnEZDbGvquvYR3WaFYqxMbpqW
	jYaYs0dnhkicVyMiiydNMAP068lqnlMOscYHjvBROWH01rU9zAnjEbRbMraK1YKuV8dwcksbyPgus
	tvC8jJtHgWcPw2q6E6jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTg1-00000003kQy-3Py7;
	Tue, 29 Dec 2026 09:39:29 +0000
Received: from mail-m8293.xmail.ntesmail.com ([156.224.82.93])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTfy-00000003kQ9-49hs;
	Tue, 29 Dec 2026 09:39:28 +0000
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7299c8088;
	Tue, 29 Dec 2026 17:39:22 +0800 (GMT+08:00)
Message-ID: <2689ebca-36ca-4a96-a159-802b73c90bad@rock-chips.com>
Date: Tue, 29 Dec 2026 17:39:22 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/6] drm/rockchip: dw_hdmi_qp: Keep the PHY initialized
 while bound
To: Alexey Charkov <alchark@flipper.net>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 dri-devel@lists.freedesktop.org
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-3-de2670cf7eb9@flipper.net>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-3-de2670cf7eb9@flipper.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2c12b2ef203a8kunmc74372bd67dc56
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGh5MVkkZSh1KThkdGEofSVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=WkY41wsTLR6JsplPYmBC6O3NfQ8J9jbeQh5WUVX+0JZUnvy9zfskpA9ra+jftLVL+a6Ir9h7tCU3U+9vZBL1KQPzqV9AuWK3yYVKAMkvRn6gwbSpZIvhMZ+TZ9O2M/78ql72aY/TWsKq6m/kFkb2aKXiIZrd7bcjHPcM7uLkRRQ=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=RMeNx/Y1z9WJsNEBiU23MInL6AagMLyb3thB5t1Mu78=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_013927_601242_DEAAFA76 
X-CRM114-Status: GOOD (  20.96  )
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On 12/24/2026 9:06 PM, Alexey Charkov wrote:
> The controller depends on the supplies of its PHY for more than driving
> the link: with the PHY's 0.75V rail off, EDID reads over the controller's
> DDC fail, and its register accesses lock up the system, even while the
> PHY itself is powered off. That is the case on hotplug, on CEC traffic
> and right after a display gets disabled, as the PHY only gets powered
> while a display is enabled.
> 
> Initialize the PHY for as long as the controller is bound, which keeps
> the PHY supplies enabled without powering the PHY itself. Keeping the
> 0.75V rail on with HDMI idle costs about 4mW, as measured on an RK3576
> board with a power monitor on this rail.
> 
> Release the PHY through devres rather than in unbind, so that its
> supplies outlast the controller's interrupts, whose handlers access the
> controller registers.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
>   drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 21 +++++++++++++++++++++
>   1 file changed, 21 insertions(+)
> 
> diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
> index 8ce991a5275c..033072b20438 100644
> --- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
> @@ -605,6 +605,13 @@ static const struct of_device_id dw_hdmi_qp_rockchip_dt_ids[] = {
>   };
>   MODULE_DEVICE_TABLE(of, dw_hdmi_qp_rockchip_dt_ids);
>   
> +static void dw_hdmi_qp_rockchip_phy_exit(void *data)
> +{
> +	struct rockchip_hdmi_qp *hdmi = data;
> +
> +	phy_exit(hdmi->phy);
> +}
> +
>   static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
>   				    void *data)
>   {
> @@ -740,6 +747,20 @@ static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to init encoder\n");
>   
> +	/*
> +	 * The controller relies on supplies of the PHY for more than the
> +	 * link itself: without them, its DDC and register accesses fail even
> +	 * while the PHY is powered off. Keep the PHY initialized until the
> +	 * interrupts requested by dw_hdmi_qp_bind() are freed.
> +	 */
> +	ret = phy_init(hdmi->phy);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to init phy\n");
> +
> +	ret = devm_add_action_or_reset(dev, dw_hdmi_qp_rockchip_phy_exit, hdmi);
> +	if (ret)
> +		return ret;
> +
>   	hdmi->hdmi = dw_hdmi_qp_bind(pdev, encoder, &plat_data);
>   	if (IS_ERR(hdmi->hdmi))
>   		return dev_err_probe(dev, PTR_ERR(hdmi->hdmi),
> 

I'd nack this approach. The HDPTX PHY driver should keep its supplies
available on its own, to support the scenario where the PHY is active as
a VOP clock source while HDMI is disabled.

Best regards,
Damon


