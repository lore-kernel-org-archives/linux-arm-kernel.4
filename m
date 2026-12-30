Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304D7606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 03:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eE9IUn7T;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jCURPy0Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VVZtTBN3xBNKg9P0B5uHRIDvCuagQNuFb+XvTqQcfNw=; b=eE9IUn7TjDyxJs
	vP6aMjsL7DeslrL7mZ0BUBSWeSKcfJrjNyibCxZLSqgvwIhhI0wXQKUB0IfCGwiJo0Gf1XhohIzti
	GO4XoAVVsvfv24P4JqtHWYFgc55BOFvSHn05gE2mchlG3NL3yCMRC3NwKObgKk5HjZR8788iihvdp
	Qb/swqA5PEo9x4f7eqSyefR9CUx/7YGpsrynbpyB0/qU+LAX9oruF3Qg6IFppE3kU7CAueOe9Qk+x
	YsE0wtHU+/tvvxRl4K9UDrki8PPk1dT+lZRD3+5ZfQgXoICxxqFUT3PIaCMhB3xPENdcu8vzenRr1
	f4QuObkUI/PQwPY+OawA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikdu-000000050wB-2C5R;
	Wed, 30 Dec 2026 03:46:26 +0000
Received: from mail-m128194.netease.com ([103.209.128.194])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikdq-000000050vL-2XhC;
	Wed, 30 Dec 2026 03:46:24 +0000
Received: from [172.16.12.74] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72af2250c;
	Wed, 30 Dec 2026 11:46:17 +0800 (GMT+08:00)
Message-ID: <0550ca11-6118-4ec4-b5b6-9cb7aecffa4a@rock-chips.com>
Date: Wed, 30 Dec 2026 11:46:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
From: Damon Ding <damon.ding@rock-chips.com>
To: Alexey Charkov <alchark@flipper.net>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 dri-devel@lists.freedesktop.org
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
 <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
 <CAKTNdwF75OXU5xPn1cceN67GEMjbSYztPy9tJXTkqAmiS_Q+Bw@mail.gmail.com>
 <25e71205-00ae-457a-9ea5-6de4672f47c1@rock-chips.com>
Content-Language: en-US
In-Reply-To: <25e71205-00ae-457a-9ea5-6de4672f47c1@rock-chips.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c50e49d103a8kunm81c585d354aba
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQk1DQlZNTk0eTU1MGU
	xIT01WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEtNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=jCURPy0QIFaMxiWUm0mXLipuuvqiMT52InaB7YsFOkpc6jpRHBrz+9Q2eUVcCqRxw+mk9e1TRQgwTSqH/BtyCE1MO0CXEGbjAL5VaF5KsJx2US3H9UGX7Dgi2cHXFOI0MxqR1DW+CB6ZuPA8fgT5cr6nZjMKBt8Pw/FO8DBa57I=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=VVZtTBN3xBNKg9P0B5uHRIDvCuagQNuFb+XvTqQcfNw=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_194623_228380_452CF694 
X-CRM114-Status: GOOD (  23.85  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/2026 11:35 AM, Damon Ding wrote:
> Hi Alexey,
> 
> On 12/29/2026 5:54 PM, Alexey Charkov wrote:
>> Hi Damon,
>>
>> On Tue, Dec 29, 2026 at 1:36 PM Damon Ding <damon.ding@rock-chips.com> 
>> wrote:
>>>
>>> Hi Alexey,
>>>
>>> On 12/24/2026 9:06 PM, Alexey Charkov wrote:
>>>> The PHY supplies have so far only stayed on because boards mark them as
>>>> always-on or boot-on, or because the regulator driver failed to report
>>>> them as enabled. Once a supply rail is reported correctly and nothing
>>>> holds it, the unused regulator cleanup switches it off, even while the
>>>> PHY drives a display. On RK3576 EVB1 this cuts the PHY's 0.75V rail
>>>> under an active HDMI link: the display loses its signal for good, and
>>>> the system locks up once the display gets switched off.
>>>>
>>>> Get the supplies at probe, and keep them enabled while the PHY is in
>>>> use, i.e. runtime resumed along with its clocks. Besides the PHY core,
>>>> the clock framework resumes the PHY around its callbacks, so this also
>>>> covers the PLL being used as a clock regardless of the PHY ops,
>>>> including rate changes on an unprepared clock.
>>>>
>>>> Additionally keep the supplies enabled while the PHY is initialized, 
>>>> for
>>>> consumers which depend on them even while the PHY sits idle, such as 
>>>> the
>>>> HDMI controller, without keeping the PHY clocks running for them.
>>>>
>>>> Signed-off-by: Alexey Charkov <alchark@flipper.net>
>>>> ---
>>>>    drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 47 ++++++++++ 
>>>> ++++++++++++-
>>>>    1 file changed, 46 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/ 
>>>> drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
>>>> index 515646f9cb64..dbfa7e8e53c9 100644
>>>> --- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
>>>> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> 
> [skip]
> 
>>>> @@ -2557,6 +2597,11 @@ static int rk_hdptx_phy_probe(struct 
>>>> platform_device *pdev)
>>>>        if (ret)
>>>>                return dev_err_probe(dev, ret, "Failed to get 
>>>> resets\n");
>>>>
>>>> +     ret = devm_regulator_bulk_get_const(dev, 
>>>> ARRAY_SIZE(rk_hdptx_phy_supplies),
>>>> +                                         rk_hdptx_phy_supplies, 
>>>> &hdptx->supplies);
>>>> +     if (ret)
>>>> +             return dev_err_probe(dev, ret, "Failed to get 
>>>> supplies\n");
>>>> +
>>>
>>> I'd prefer to enable the supplies at probe time, not in runtime ops or
>>> phy_init/exit. The HDPTX PHY PLL can be used as a VOP clock source even
>>> when HDMI is not enabled.
>>
>> That's interesting. I presumed the HDMI PHY PLL is tightly coupled to
>> the rest of the HDMI pipeline. Would it also work for driving the VOP
>> pixel clock while outputting via DP, with HDMI either disabled or
>> driving a TMDS display with a system PLL as its dclk source?

HDMI TMDS mode cannot use the system PLL as its dclk source by design.

>>
>> None of the existing boards enable this scenario. If it's potentially
>> workable I'd love to give it a try, as that would open up some much
>> needed flexibility for DP (especially once we get to the MST support
>> enablement).
>>
> 
> Yes, it can work as VOP clock source for RK3576 and RK3588.
> 
> I have tested DP display on VP1 with my RK3576 board using the new
> patch[0]. The DT config is as below:
> 
> &vop {
>      assigned-clocks = <&cru DCLK_VP1>;
>      assigned-clock-parents = <&hdptxphy>;
>      status = "okay";
> };
> 
> &hdptxphy {
>      status = "okay";
> };
> 
> And the clk tree topology:
> 
> xin24m
>    -> clk_phy_ref_src
>      -> clk_hdmiphy_pixel0
>        -> dclk_vp1
> 
> Best regards,
> Damon
> 
> [0] https://lore.kernel.org/all/20261230032150.316565-1-damon.ding@rock- 
> chips.com/
> 
> 


