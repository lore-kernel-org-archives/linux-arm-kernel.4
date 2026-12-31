Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A50606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 18:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yyzQ2aG+;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Qehythg9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PIsyU0kvVJrprhbX+d0LRN38zXZc1e+ocDKZopxTQ04=; b=yyzQ2aG+XrlBk1
	0nKiDoT9iK9195xHDRs7fD1DtwqxyBkmxGBBMDJhU9GKTW+uiqvvol/cep3XPqq4B+uaOuCVSvTsd
	jO0MCWYbKSPRS/hDge7E7dzpnRxLqDUBCzktDYlBfPntO6rrySYVXgZiTvltg3LtOT3FOsQdrb66O
	mllNXiDIPo1rAlxBiRV7HhmvttjsIvDv83CNn2b7Osbtq5y6yiXFTCBKZormy/GH7e/5A2L3qKrjN
	fbtSd7RwRJdKPDTmkEpepE7O9LulcjKSqjlv8cqla/CrGrtNNtwpg5VKHWbg02/rv4vSO9stExT6g
	qOx9mJxKFWFTXZFV6t9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKeQ-00000000Our-1DPP;
	Thu, 31 Dec 2026 18:13:22 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKeN-00000000OuS-2pf1;
	Thu, 31 Dec 2026 18:13:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798740796;
	bh=0Z2PZbO5Hi136g8Z5yjGssFqRRXL5eIuR1AyMVR0+uo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Qehythg9vsYcJJoFIRDLikk4Xbz1Vng3Z6qxo2wDEIYGRb87s4VcHt4MJtpgYQ+nz
	 hy4Z0ee7hRJBI1+EX9506heNyTWxxS5zViU1ayPV+IX4MsrOWxlAEhaTxVkcunBRrq
	 Bpd32AxszmLYNIqOho4fohQMdsznu4kfBfA2WFsOhwtNHkBQs00hUDL7/ZJiLqHaH6
	 dMokVGi2Jx9Owvp9Yaf4hW3IvVab8HDdDu8x5LKELr51uoWB+zaaEMFOjYtrfeFO/i
	 rwRLTH5HqWwWtc5/1guVE3hYXvyEqB0nl+YVfL4y/nL4+2dOu5tSvILpNpAIfDEcjK
	 rYl5WwKleklUA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519MLKEM768)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7A47A17E082A;
	Thu, 31 Dec 2026 19:13:15 +0100 (CET)
Message-ID: <2463a2ef-f736-4614-a3cb-ae7a898a5a2a@collabora.com>
Date: Thu, 31 Dec 2026 20:13:15 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 16/27] drm/rockchip: dw_hdmi_qp: Wire up FRL operating
 mode
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Helge Deller <deller@gmx.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 kernel@collabora.com, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
 <20261226080411.59917-1-pavone.lawyer@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261226080411.59917-1-pavone.lawyer@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_101319_895244_91BC5088 
X-CRM114-Status: GOOD (  19.08  )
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 10:04 AM, Francesco Saverio Pavone wrote:
> Hi Cristian,
> 
> On 2026-12-23, Cristian Ciocaltea wrote:
>> +	if (conn_state->hdmi.frl_rate_per_lane) {
>> +		s->frl_enabled = true;
>> +		mode = PHY_HDMI_MODE_FRL;
> 
> On a ROCK 5B+ with an LG C1, sway going from 2560x1440@120 (TMDS) to
> 3840x2160@120 (FRL) failed every time I tried:
> 
>   FRL LTS:3 timed out
>   POST_BUF_EMPTY irq err at vp0
> 
> I tested your branch of 12 December, not v1, but this function is the
> same in both.
> 
> wlroots tests a mode with DRM_MODE_ATOMIC_TEST_ONLY before it commits
> it. The test switches the PHY to FRL and updates hdmi->tmds_char_rate,
> but frl_enabled is set in a state that is thrown away. The real commit
> then finds the same rate, takes the early return above this hunk, and
> keeps the old frl_enabled. So the frl-enable GPIO stayed off, and
> ACLK_VOP stayed at 500 MHz.
> 
> What works for me is to fill in the CRTC state on every check, only call
> phy_validate() there, and move phy_set_mode_ext() and phy_configure() to
> atomic_mode_set(). 

This was actually one of the items on my TODO list, so I guess it's time to
raise its priority :)

In TMDS-only mode, this doesn't seem to cause visible issues in practice - the
PHY keeps the config cached by the test commit, so the real commit still ends up
with the right rate.  Hence, I'd rather handle this as part of the series to
avoid adding new dependencies.

> With that, the same switch trains at 10 Gbps on 4
> lanes and runs at 120 Hz:
> 
> https://github.com/beryllium-org/linux-beryllium/commit/49cdc635ea37
> 
> It needs a small fix in the PHY driver, where validate() ignores
> submode. I'll send that one separately.

I've seen the patch, LGTM.  I'll provide a formal review/test as soon as I
integrate all the required changes.

Cristian

