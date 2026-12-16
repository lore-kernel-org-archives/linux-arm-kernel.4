Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D933E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4qvdYbNl;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CFru4WEx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mo8+rNQrvQo/l2qujX97Iv5OIjkp7Cso6EFbsg5jLII=; b=4qvdYbNlN+C5AH
	V2S+3nZIVQqOa/3NfbpocPYGSABa4Z1VLmR0UPKiAZDWppUVpTVd/4jdrrVekVrJdhSXxcG1QBvG5
	ToMYkye39kK33Ici4+03HmJsq2D7WZL5zDw2W3kljXtmlBRRcUOelF8weSUVPzioGgNzz3TBaYHt5
	F5dSrRv0NC5RBQUtLZmEqziISFcA1wmulCrbzr/3eLCX8sPTzFXg1SugffSzfjt5r2BbZ+fN6dFpO
	USJwAs5TofDtIHjuglvmTx0ZpHgxI0+udB5N3s5XF2m48HozEAjVuNXtIsMp8r+EOs4lyWWibeZMb
	2JDALyfZ9/4uoKI/vYqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl9k-0000000D6nR-3046;
	Wed, 16 Dec 2026 09:18:40 +0000
Received: from mail-m82204.xmail.ntesmail.com ([156.224.82.204])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl9d-0000000D6l4-25iL;
	Wed, 16 Dec 2026 09:18:38 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71244feef;
	Wed, 16 Dec 2026 17:18:28 +0800 (GMT+08:00)
Message-ID: <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
Date: Wed, 16 Dec 2026 17:18:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: Alexey Charkov <alchark@flipper.net>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan
 <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
 <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
 <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
 <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27e255ee403a7kunmc220c0c5930046
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT04YVklLQ0JNS0sfShhPTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=CFru4WExhDitRmnQLhR0PKhVD4GjfCb8DW2T5E4KADnfzbdNXsdcSsARD/KQ7zw5Dpqe4FCxjs4BWGnyqPPFCrJNFc5AWGmsKY1KIRSOlqQPOtHA9HquTK5pLJjarT72Z8coQ/g+l+hUJXnJFDScwHKD9qXZbVUzlPdXFlAh8mY=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=mo8+rNQrvQo/l2qujX97Iv5OIjkp7Cso6EFbsg5jLII=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011834_248092_E61C4722 
X-CRM114-Status: GOOD (  18.60  )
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

On 12/16/2026 4:55 PM, Chaoyi Chen wrote:
> On 12/16/2026 4:41 PM, Alexey Charkov wrote:
>> On Wed, Dec 16, 2026 at 12:32 PM Chaoyi Chen <chaoyi.chen@rock-chips.com> wrote:
>>>
>>> Hi Alexey,
>>>
>>> On 12/16/2026 4:24 PM, Alexey Charkov wrote:
>>>> Hi Chaoyi,
>>>>
>>>> On Tue, Dec 15, 2026 at 3:44 PM Chaoyi Chen <kernel@airkyi.com> wrote:
>>>>>
>>>>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>>>>
>>>>> HDMI and DP generally require an accurate pixel clock, otherwise it
>>>>> may cause display glitches.
>>>>>
>>>>> Let's check it in vop2_crtc_atomic_check().
>>>>>
>>>>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>>>> ---
>>>>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++++++++++++++
>>>>>  1 file changed, 29 insertions(+)
>>>>>
>>>>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>>> index 76d151b8bc52..16c0e4ae24d1 100644
>>>>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>>> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct vop2_video_port *vp,
>>>>>         return 0;
>>>>>  }
>>>>>
>>>>> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
>>>>> +                                       struct drm_crtc *crtc,
>>>>> +                                       struct drm_atomic_commit *state,
>>>>> +                                       struct drm_crtc_state *crtc_state)
>>>>> +{
>>>>> +       struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
>>>>> +       unsigned long request_rate, round_rate;
>>>>> +
>>>>> +       if (crtc_state->active &&
>>>>> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
>>>>> +           (vcstate->output_type == DRM_MODE_CONNECTOR_HDMIA ||
>>>>> +            vcstate->output_type == DRM_MODE_CONNECTOR_DisplayPort)) {
>>>>> +               request_rate = crtc_state->mode.clock;
>>>>> +               round_rate = clk_round_rate(vp->dclk, request_rate * 1000) / 1000;
>>>>> +               if (round_rate != request_rate) {
>>>>
>>>> This looks overly strict. I'm pretty sure the VESA spec allows for a
>>>> ~0.5% tolerance around the requested rate, so this check will fail on
>>>> perfectly workable pixel clocks for weird display modes (i.e. not 594,
>>>> not 1188 but some obscure non-round rate - I've run into a lot of
>>>> those when sampling a dozen of different monitors my colleagues had
>>>> access to).
>>>>
>>>> Should the check be on a range around the requested rate instead? In
>>>> my testing, up to ~0.2% deviation worked fine, but not necessarily
>>>> 0.5%. This is important because we only use a table lookup for PLL
>>>> rates in Linux, lacking the automatic parameter calculation that the
>>>> vendor kernel and U-Boot use. We cannot realistically anticipate the
>>>> parameters for every single obscure dclk rate that every display
>>>> vendor decided to include in their EDID.
>>>>
>>>
>>> Yes, the current implementation is still quite rough. The main reason
>>> I did this is that the HDMI PLL can basically generate any frequencies
>>> we want . I will relax the requirements in the next version.
>>
>> HDMI yes, but DP less so, as it relies on a system PLL for its dclk
>> sourcing. Furthermore, our current defaults leave the dclk parents at
>> a shared system PLL rather than a dedicated fractional PLL, which
>> further complicates things for DP. In my local Flipper tree I'm
>> reparenting RK3576 VP0/VP1 dclks onto VPLL. This has been working fine
>> for some months in our testing, so I'll probably send patches for that
>> after the merge window (though I can't vouch for other SoCs).
>>
> 
> What patch are you referring to? Do you mean adding some special
> frequency points to the PLL table?
> 
>> For HDMI I would expect that this check always passes anyway - doesn't it?
>>
> 
> Basically yes. More generally, it depends on whether the parent clock can be
> assigned to the HDMI PLL.
> 

And no.. If pixel clock > 600MHz，the HDMI PLL will be used by FRL,
so in that case we have to use the CRU like VPLL.

-- 
Best, 
Chaoyi


