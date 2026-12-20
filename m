Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D26606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 07:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J/tjtgTB;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fdA9WQw1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YuNPXuFfyJilU4S1aA2IdQC9xBuX9TtbRryLaJOyKaE=; b=J/tjtgTB6eVERX
	Y29Y0CRQUkH7pJ/1yULgCIwWucYPa5udw5ryc668l9J+URGMlI7v5PSpi3cZlHleW1FlvOU3w2fb3
	dis4Y8XtM/ZnFSZeyMWHm8X8wbLq0FHvPNpJrwXIYSvKHJHheWlyYYK3T8a2JkLupACbcPjeC3nhb
	SQ+LFUa/vbt4057bxbjFV54RfJligQ0BV904JxZgd8sXCH14DcymLueWMmoMO6dUTiyRAIL17moS0
	F1AYqIu6vy5OkEeLP3zwakRB1VwGGuIIGtVsrHxtV5C4wwdGSYZm+NVyFjlxgRQDIzHZ7Cb+glsHc
	XzuB921WE1FYPET7UrjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBXm-00000005odT-1BWT;
	Sun, 20 Dec 2026 07:41:22 +0000
Received: from mail-m16023652104.xmail.ntesmail.com ([160.236.52.104])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBXi-00000005ocz-0MkH;
	Sun, 20 Dec 2026 07:41:20 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 718f772c5;
	Sun, 20 Dec 2026 15:41:08 +0800 (GMT+08:00)
Message-ID: <47583e7a-1f62-4dd0-9b5c-987d510ef45a@rock-chips.com>
Date: Sun, 20 Dec 2026 15:41:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
To: Alexey Charkov <alchark@flipper.net>, Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
 <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29265b24303a7kunm3579eba32ed422
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTR1NVksYHxkaGR5IQx5ISVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=fdA9WQw1MKPQdWelFUuvO+VcejsNvB1Ay2SWPf4+SsSUrCR/cn5vpzRaQ1y7ipebwUyUKjEySpqxrhOBwzNOPVllh8fbAcH/Nni+lACCthDuH5G9mmYzsZJRsfIau0MYr1a+eUZxPQa6Bj35syW1Vl+DiAGz+XN+uP0AUfjyV6k=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=YuNPXuFfyJilU4S1aA2IdQC9xBuX9TtbRryLaJOyKaE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_234118_786066_16D28CA2 
X-CRM114-Status: GOOD (  19.17  )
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

Hi Alexy,

On 12/20/2026 12:27 PM, Alexey Charkov wrote:
> Hi Chaoyi,
> 
> On Sat, Dec 19, 2026 at 11:33 AM Chaoyi Chen <kernel@airkyi.com> wrote:
>>
>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>
>> Add a get_dclk_rate() operation so each VOP2 variant can calculate
>> its dclk rate separately from setup_intf_mux().
>>
>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>> ---
>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  2 ++
>>  drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 44 ++++++++++++++++++++++++----
>>  2 files changed, 41 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
>> index 1c2d7d97a6c2..a2909896ab28 100644
>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
>> @@ -270,6 +270,8 @@ struct vop2_video_port {
>>   * implement the proper behaviour of different variants.
>>   */
>>  struct vop2_ops {
>> +       unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int ep_id,
>> +                                      struct drm_crtc_state *crtc_state);
>>         unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, int ep_id, u32 polflags);
>>         void (*setup_bg_dly)(struct vop2_video_port *vp);
>>         void (*setup_overlay)(struct vop2_video_port *vp);
>> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
>> index c44648e1bc0d..d17bfa54b516 100644
>> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
>> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
>> @@ -1564,13 +1564,13 @@ static unsigned long rk3588_calc_dclk(unsigned long child_clk, unsigned long max
>>   * DSI: mipi_pixclk <= dclk_out <= dclk_core
>>   */
>>  static unsigned long rk3588_calc_cru_cfg(struct vop2_video_port *vp, int id,
>> +                                        struct drm_crtc_state *crtc_state,
>>                                          int *dclk_core_div, int *dclk_out_div,
>>                                          int *if_pixclk_div, int *if_dclk_div)
>>  {
>>         struct vop2 *vop2 = vp->vop2;
>> -       struct drm_crtc *crtc = &vp->crtc;
>> -       struct drm_display_mode *adjusted_mode = &crtc->state->adjusted_mode;
>> -       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc->state);
>> +       struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
>> +       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
>>         int output_mode = vcstate->output_mode;
>>         unsigned long v_pixclk = adjusted_mode->crtc_clock * 1000LL; /* video timing pixclk */
>>         unsigned long dclk_core_rate = v_pixclk >> 2;
>> @@ -1692,8 +1692,8 @@ static unsigned long rk3588_set_intf_mux(struct vop2_video_port *vp, int id, u32
>>         unsigned long clock;
>>         u32 die, dip, div, vp_clk_div, val;
>>
>> -       clock = rk3588_calc_cru_cfg(vp, id, &dclk_core_div, &dclk_out_div,
>> -                                   &if_pixclk_div, &if_dclk_div);
>> +       clock = rk3588_calc_cru_cfg(vp, id, vp->crtc.state, &dclk_core_div,
>> +                                   &dclk_out_div, &if_pixclk_div, &if_dclk_div);
>>         if (!clock)
>>                 return 0;
>>
>> @@ -2483,19 +2483,53 @@ static void rk3576_vop2_setup_bg_dly(struct vop2_video_port *vp)
>>         vop2_vp_write(vp, RK3568_VP_PRE_SCAN_HTIMING, pre_scan_dly);
>>  }
>>
>> +static unsigned long rk3568_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
>> +                                         struct drm_crtc_state *crtc_state)
>> +{
>> +       return crtc_state->adjusted_mode.crtc_clock * 1000LL;
>> +}
>> +
>> +static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
>> +                                         struct drm_crtc_state *crtc_state)
>> +{
>> +       struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
>> +       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
>> +       int dclk_div;
>> +
>> +       if (vcstate->output_mode == ROCKCHIP_OUT_MODE_YUV420 ||
>> +           adjusted_mode->crtc_clock > 600000)
>> +               dclk_div = 2;
>> +       else
>> +               dclk_div = 1;
> 
> This looks like a behavior change on RK3576 - should it be a separate
> patch, so that this one can stay as a pure refactor?
> 

Oh really? I just copy these code from rk3576_set_intf_mux(), could you 
please point out where the difference is?


>> +       return adjusted_mode->crtc_clock / dclk_div * 1000LL;
>> +}
>> +
>> +static unsigned long rk3588_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
>> +                                         struct drm_crtc_state *crtc_state)
>> +{
>> +       int dclk_core_div, dclk_out_div, if_pixclk_div, if_dclk_div;
>> +
>> +       return rk3588_calc_cru_cfg(vp, ep_id, crtc_state, &dclk_core_div,
>> +                                  &dclk_out_div, &if_pixclk_div, &if_dclk_div);
>> +}
>> +
> 
> Best regards,
> Alexey

-- 
Best, 
Chaoyi


