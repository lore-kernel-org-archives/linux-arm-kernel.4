Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E30606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kOjaoUNJ;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=bzuQYfT/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=beS7yPT+t1hLLma5YLQC064TYBJiY4zqNohFJa3SZGA=; b=kOjaoUNJX42S16
	yGkGjH4RtwKJsaehdceC8aTqgaGqpWZdA4dJL7Tur43+7wYBLekXqjeqPLkkDs9j8L4+8D7LdbpBx
	oq38z241XCM9laZCqF2ArlksmGDdxqrHi02mNIu8Ry/goLxv00SmEidO3KampVf7SFBm7K7XswLdR
	+9hMtnrqXALxR5lhrgWfFrlI/1vTufdmeP3F2J8a253u8JJIkmH2McTC73au7AHakghsTVxyB590s
	ES2nxMpoJVUVyyRk3WDzMZmrtGsFg48gl9yJy8Aw1mHtytOSVVhclXWMMhtaofCqF8Po9vXpBGk4k
	iJQn5IEiIgauX93g6V/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxXT-00000003ufu-0Hh8;
	Mon, 30 Nov 2026 09:19:11 +0000
Received: from mail-m1045.netease.com ([154.81.10.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxXM-00000003ueR-2sys;
	Mon, 30 Nov 2026 09:19:08 +0000
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567f21436;
	Mon, 30 Nov 2026 17:18:56 +0800 (GMT+08:00)
Message-ID: <98be600c-2595-495f-a648-5861b418bf09@rock-chips.com>
Date: Mon, 30 Nov 2026 17:18:57 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] phy: rockchip: samsung-hdptx: Power down the lanes on
 phy_power_off()
To: aiyengar1990@gmail.com, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261110-hdptx-lanes-pwroff-v1-1-c2f85b7e06a4@gmail.com>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261110-hdptx-lanes-pwroff-v1-1-c2f85b7e06a4@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa22bc00f5303a8kunmc22ff9a4a3eebf
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTEhKVkNNSBgfQkxPHxpJHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=bzuQYfT/sllaASQK2XkhOYNCYM8Gxulk3ruHJ6wm4oSTxy5KJHdyFqY5h6lUoNzrgfsCuBSI47c+wNQnML/qtMyEo0ryrQdrupHJFbJStIWNpwZ5amEug2pgRjl1zlpi5DZXjRDWz+sZeRjCx/zRVZEKXcCUDh3num+yekJODdU=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=beS7yPT+t1hLLma5YLQC064TYBJiY4zqNohFJa3SZGA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_011905_313907_5D198150 
X-CRM114-Status: GOOD (  32.11  )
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

Hi Arun,

On 11/10/2026 3:16 PM, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> Since the PHY became a clock provider, rk_hdptx_phy_power_off() does
> nothing but drop the shared usage count, and the PHY is only really
> disabled when that count reaches zero.  The count is also held by every
> clock consumer of the PHY PLL, so with a clock reference outstanding
> the lanes keep driving the link after the HDMI controller has asked for
> the PHY to be powered off.
> 
> On RK3588 a clock reference is almost always outstanding: the VOP lists
> the PHY clock among its clocks so it can source its DCLK from it, and
> the Rockchip power domain driver puts every clock of a device under
> pm_clk, which prepares the PHY clock (i.e. bumps the usage count)
> whenever the VOP is runtime active.  As soon as any other video port is
> in use, e.g. a DP output, switching the HDMI CRTC off therefore leaves
> the HDMI lanes enabled and the TMDS clock on the cable, so the sink
> never sees the link go away.  The lanes stay on until the whole VOP
> goes to runtime suspend.
> 
> The lanes belong to the PHY consumer alone, whereas the PLL is shared
> with the clock consumers.  Hence disable the lane output and hold the
> lanes in reset in rk_hdptx_phy_power_off() regardless of the usage
> count, and keep leaving the PLL to the count.  This is the state the
> PHY is in between PLL and lane bring-up anyway, and the next
> rk_hdptx_phy_power_on() restores the lanes through the regular
> rk_hdptx_post_enable_lane() path, so no additional PLL re-init is
> needed.  The vendor driver does the same: its power_off callback only
> clears the lane enable bits, leaving the PLL to the clock refcount.
> 
> The DP mode is left untouched: its PLL is not exposed as a clock and
> the lanes are torn down by rk_hdptx_dp_reset() from the usage count.
> 
> Fixes: c4b09c562086 ("phy: phy-rockchip-samsung-hdptx: Add clock provider support")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> The problem was found on an Orange Pi 5 (RK3588S): with the HDMI output
> switched off, clk_summary still showed clk_hdmiphy_pixel0 at
> prepare/enable count 1/1, held by the VOP through pm_clk, so
> phy_power_off() never reached rk_hdptx_phy_disable() and the PHY lanes
> stayed on across DPMS off. Rockchip's vendor kernel only clears the
> lane enable register (LNTOP_REG0207) in its power_off callback too.
> 
> Tested on the same board: a trace of the PHY register writes shows each
> HDMI CRTC ACTIVE=0 commit writing 0 to LNTOP_REG0207 from
> rk_hdptx_phy_power_off(), the lanes staying off for the 3 s off window,
> and power_on writing 0xf back with the picture returning. A run of 102
> off/on transitions over a range of TMDS modes, checked with a camera on
> the TV, gave a correct picture every time, no "Failed to get PHY lane
> lock" message, and three suspend-to-idle cycles resumed normally. The
> patch has been in the board's kernel since.
> 
> This patch was developed with Claude (Anthropic) as a coding assistant:
> it wrote the code and the commit message, and I reviewed and tested it
> as described above.
> ---
>   drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 15 +++++++++++++++
>   1 file changed, 15 insertions(+)
> 
> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> index 6879eecc5a9f..751bb503dcfe 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> @@ -1768,10 +1768,25 @@ static int rk_hdptx_phy_power_on(struct phy *phy)
>   	return ret;
>   }
>   
> +static void rk_hdptx_lane_disable(struct rk_hdptx_phy *hdptx)
> +{
> +	regmap_update_bits(hdptx->regmap, LNTOP_REG(0207), LANE_EN_MASK,
> +			   FIELD_PREP(LANE_EN_MASK, 0));
> +	reset_control_assert(hdptx->rsts[RST_LANE].rstc);
> +}
> +
>   static int rk_hdptx_phy_power_off(struct phy *phy)
>   {
>   	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
>   
> +	/*
> +	 * The lanes are owned by the PHY consumer alone, hence shut them
> +	 * down right away.  The PLL is shared with the clock consumers, so
> +	 * leave its fate to the usage count.
> +	 */
> +	if (phy_get_mode(phy) != PHY_MODE_DP)
> +		rk_hdptx_lane_disable(hdptx);
> +
>   	return rk_hdptx_phy_consumer_put(hdptx, false);
>   }
>   
> 

We recently ran into the same issue, so this approach looks good
to me:

Reviewed-by: Damon Ding <damon.ding@rock-chips.com>

TIP: The commit message seems a bit long (AI tends to describe
everything in great detail, which loses the focus). Could we
trim it down? I think the core point is that phy power_off
disables the lane output directly while keeping the PLL running
for the clock consumers.

Best regards,
Damon

