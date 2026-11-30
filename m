Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D51606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0s7Ltgye;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=LCKhEzpn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hrxj5gpb1hR+16VdnhZ9iyammZd2xmRM1ufIT3bZkE8=; b=0s7Ltgyec37k7z
	tNGBIYzedrZtYOWpPWEXcjXqsLLA0u866McjXRAqQRe/K97Y0rje9zDqJVYhFE5FWJQTBCUMRyQbo
	BbQvNCRisIgXXdEIZRjCZsBlU+rWoVXY4x+fILChhTLGg1uhZUxKMpB8GJ+nGMsT+cIOS9u9S8r5p
	4tqj8uZqPQ0K1jVhqpmP38wK0ygdulsVphIgM2/q1MMppd/zygshZsgZ3E2obbQvjGoS9HVjuLbLm
	Wv2wmAbCojbZcObAP+1lySJomy/kLGAEUOJ51Ml3AV5nAeC5hL12ZAaPB9i5921iXxVif0SCJWrWq
	51zd3UGENvmE+F1/VZNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY051-00000004SIS-3vOn;
	Mon, 30 Nov 2026 12:01:59 +0000
Received: from mail-m158251.netease.com ([47.251.158.251])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY04y-00000004SHQ-0ZGO;
	Mon, 30 Nov 2026 12:01:57 +0000
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56847d904;
	Mon, 30 Nov 2026 20:01:51 +0800 (GMT+08:00)
Message-ID: <9a7d86ea-6e55-4a06-be4c-12e3a731b880@rock-chips.com>
Date: Mon, 30 Nov 2026 20:01:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] drm/rockchip: analogix_dp: Disable pclk if setting
 eDP mode fails
To: Nikita Zhandarovich <n.zhandarovich@fintech.ru>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Alexandre Marquet <tb@a-marquet.fr>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 lvc-project@linuxtesting.org
References: <20261125153958.1349811-1-n.zhandarovich@fintech.ru>
 <20261125153958.1349811-3-n.zhandarovich@fintech.ru>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261125153958.1349811-3-n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa22c5534fc03a8kunme7a2d619a5266b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGE0dVhlKSk1NSBpJTkgZGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=LCKhEzpnX02Kbdb3KiIuKicbF9mx+VaG0mJf/FCzZUX8yCr6MtvIF1oyQO9Uqb4ZZkojdpwNpdx6ggFDF1zhDQg72R1T/jR4t8YK4VYuMTVXubeLJYzXoB8iYldhvJaQIoOinynnlOiw0HfrXFLNxS54MPoPJY7aeabTCNYcaZo=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=hrxj5gpb1hR+16VdnhZ9iyammZd2xmRM1ufIT3bZkE8=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_040156_725968_9F05ED1B 
X-CRM114-Status: GOOD (  15.11  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/2026 11:39 PM, Nikita Zhandarovich wrote:
> The eDP-mode register write via rockchip_grf_field_write() call can
> fail after pclk has been enabled. To prevent this, disable pclk before
> returning that error so the platform power_on callback, in turn,
> releases the clock reference it acquired on failure.
> 
> Fixes: 729f8eefdcad ("drm/rockchip: analogix_dp: Add support for RK3588")
> Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
> ---
> v1 -> v2: Use goto label to avoid repeating calls to
> clk_disable_unprepare() per Damon Ding's <damon.ding@rock-chips.com>
> suggestion.
> 
>   drivers/gpu/drm/rockchip/analogix_dp-rockchip.c | 11 ++++++++---
>   1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
> index 3a80600eece1..8b24918cea64 100644
> --- a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
> @@ -140,14 +140,19 @@ static int rockchip_dp_poweron(struct analogix_dp_plat_data *plat_data)
>   	ret = rockchip_dp_pre_init(dp);
>   	if (ret < 0) {
>   		DRM_DEV_ERROR(dp->dev, "failed to dp pre init %d\n", ret);
> -		clk_disable_unprepare(dp->pclk);
> -		return ret;
> +		goto err_disable_pclk;
>   	}
>   
>   	ret = rockchip_grf_field_write(dp->grf, &dp->data->edp_mode, 1);
> -	if (ret != 0)
> +	if (ret != 0) {
>   		DRM_DEV_ERROR(dp->dev, "failed to set edp mode %d\n", ret);
> +		goto err_disable_pclk;
> +	}
>   
> +	return 0;
> +
> +err_disable_pclk:
> +	clk_disable_unprepare(dp->pclk);
>   	return ret;
>   }
>   

Tested-by: Damon Ding <damon.ding@rock-chips.com>
Reviewed-by: Damon Ding <damon.ding@rock-chips.com>

Best regards,
Damon


