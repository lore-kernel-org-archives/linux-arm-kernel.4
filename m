Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8613606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 05:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BwGYbtqf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LR+cjk8e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=; b=BwGYbtqfJ7fBsDhNwsXY087VTq
	i9c8F0ES+s9BsjEwD79xBl4Qwn3t+0Gq0+YQKtUpDZoRBdF9ZmuuvWI3FZID2UNUlI5NWIIDv9AZC
	OfHTiV1pMKOk29ziiCUbOferRGcxWGB7GjS/nhAhRVLazarjDeZVqgyIBWcX9gsQxLO8Yvdy8VWMj
	PF2nN8aJknzV/TJkvFVHCI47w54Dl1r1u21IJLL/P/3Q5iyl17AuRtvdJ5E0mrGQAUykADO8/Zfeg
	sw3SDEmeiJeC995nx4F2sIRZzb0CcJmHjbLtmfTKeae33x96cbtxfbRZH95fgG/ABTgon1LVy/lUV
	xvOYWG/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuEa-00000003KnO-0X1w;
	Mon, 30 Nov 2026 05:47:28 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuEX-00000003Kmd-2P7S
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 05:47:27 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so9072045f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 21:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017643; x=1796622443; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=;
        b=LR+cjk8eZZJbcO1tbm4dahorsvapGsvOM0m7Gn4VjB0t+kvapIl8Alb+KSewxADfwY
         EuW2vZW7OdYQKNRcYUce9+XE5kFwp5ph2bD7SByM9xGzNjiDDFTf1sFiyyyod/yMVEmg
         wZmy/jZ75aQn2Py+aqaISMJf4aC2MjmJtX1NobAmzTo0d2DAtXqldbkI3DyKj1IFlDWo
         +0rA142NW1TpmKfHsEN7EnDzobOIS8EdcM+h8P5Qq4tqI5CRHZtaBcc++B5U66SkmkUz
         OCkzQrHB6jcCGNggu3KDNUV53KRHJh5Lv/dmkI8e9/arblSQmqR97IiXO8XU/E3WIAVM
         6f9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017643; x=1796622443;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=;
        b=Ang8eSykmivfmmZFtWJNyWlgeXMCOd2W9A1sVkJMbFeGQhP+RAK739iNAbZ2xycV9e
         /+BeAFhcnhAH/7GCr4Zrf4KMzAFZjX4ppovrpgt50B6B/0Wkg85GjnFi/lodN4OMfFFE
         QYCXxEffxbij/SXtd0b6FXY5Szdf1a643kdqz1WB6uyZSQ4khyuSjULeuWnqajIphXEn
         ieK/5GP0LejXUJPt/06B63BHr1zdWU7OES67goKJzJ2b55g81cEW4YwzJsAkGShRC/Ef
         hXxYkPmuZeW6EIR3/aXCQsH2ckEvRXDhhRAU5aTqyGisfeLrQBlWEeqamf2ML/7YlNUI
         nECA==
X-Forwarded-Encrypted: i=1; AL+hErGnw+xedvhrkBKS48ByqjwtLM4OY1CVK4dBg3/DUbnpiqDg4eBhSha5oudvgzTm4ce0x9kGrA48HqtoGxMhbovE@lists.infradead.org
X-Gm-Message-State: APuU4Z8CUBgqmcwz6GhUOdq4sv1+pbR9dsf2q5tD3FDtIB/ZACipVNwe
	Gyb0a4O1bFaj0AYpRRo8GzQPd1Dx+26H4Xg95VCYeckzojNJuEtkmxhE
X-Gm-Gg: AZFdTZc9SldOn8JrTml+FNJjWx59NnFpMWAN858ydKjpC56qJ7kNEDAi1mYVwE0Zw0x
	ENf8r3TjcL0W4YViDJhCMXrKqa3pY4JnO9Wt6JnS7oeQoAMdQdPDZYIRUgrCcuCO7jAi8so3nhI
	kgw/i1VI76bwfquzDot/+amay6ShkQgXCaRqR4WOiZxXNyl/lQBPfwxV0rBmRABIRoUDdUTsZFB
	fBcelcichxeyvnMDGe/WMOKpGE4eR3dLYsZbIiwj8/4pEAvdlEaInnQBR245TN4DnldqIfGqigH
	CXbaMxrL3xRhfrlM3VgHByYVhKB5RrAe6YQLT2my68suOQOnZHW2XdL5ZcMbXuBI7/2cbppWp80
	OZeJf2d4GeIDGH9kzqbhvNcXIOCgv2GJLHrowA+6KdXSZUKRNGi7j4h17kz+3u0NxUo1zI00KVN
	OWXDqzTdj1biRigLvBjfiT7ucB7LaDJ7lfDV8H71P6OR/HZedys4XJ1F3T8iPnYpKtslkSPcJHc
	bWuXjK6UjNoHmpKJmLuOUoGqVtCa0E5i0nDGuZ4avE4PujOOymjI+y1mNzMj75gSpHkDfSCbsFL
	CQfUd93UP/wbVgCgcbXUhsVjm98Jc7deWVZgOXHBUFFPNLkcKUaP2MjV72zNRc/hp/7IIsS2gfN
	H3NaikoasrBKzmUSDjqKFfkk8a5IKWjFBBggWrDmAFTvEpGe3NuRHHSBRVIU8RHq/eMk=
X-Received: by 2002:a05:6000:299c:20b0:4a7:9630:7b4c with SMTP id ffacd0b85a97d-4abb9459073mr45637905f8f.47.1796017642876;
        Sun, 29 Nov 2026 21:47:22 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm71376677f8f.14.2026.11.29.21.47.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:47:21 -0800 (PST)
Date: Mon, 30 Nov 2026 08:47:17 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Damon Ding <damon.ding@rock-chips.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
	Andy Yan <andyshrk@163.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v7 12/20] drm/bridge: analogix_dp: Use platform-specific
 HPD detection scheme
Message-ID: <20261127191930.YPrJQfCE-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125112141.1434903-13-damon.ding@rock-chips.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_214725_653639_31560770 
X-CRM114-Status: GOOD (  10.41  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damon,

kernel test robot noticed the following build warnings:

https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Damon-Ding/drm-bridge-Select-VIDEOMODE_HELPERS-for-DRM_OF_DISPLAY_MODE_BRIDGE/20261125-192122
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261125112141.1434903-13-damon.ding%40rock-chips.com
patch subject: [PATCH v7 12/20] drm/bridge: analogix_dp: Use platform-specific HPD detection scheme
config: riscv-randconfig-2200-20261127 (https://download.01.org/0day-ci/archive/20261127/20261127191930.YPrJQfCE-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261127191930.YPrJQfCE-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c:163 analogix_dp_reset() error: we previously assumed 'dp->plat_data' could be null (see line 136)

vim +163 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c

3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  129  void analogix_dp_reset(struct analogix_dp_device *dp)
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  130  {
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  131  	u32 reg;
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  132  
3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  133  	analogix_dp_stop_video(dp);
3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  134  	analogix_dp_enable_video_mute(dp, 0);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  135  
709445fb6fc57aa drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-06-01 @136  	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
                                                                                                            ^^^^^^^^^^^^^
Can this really be NULL?

4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  137  		reg = RK_VID_CAP_FUNC_EN_N | RK_VID_FIFO_FUNC_EN_N |
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  138  			SW_FUNC_EN_N;
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  139  	else
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  140  		reg = MASTER_VID_FUNC_EN_N | SLAVE_VID_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  141  			AUD_FIFO_FUNC_EN_N | AUD_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  142  			HDCP_FUNC_EN_N | SW_FUNC_EN_N;
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  143  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  144  	writel(reg, dp->reg_base + ANALOGIX_DP_FUNC_EN_1);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  145  
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  146  	reg = SSC_FUNC_EN_N | AUX_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  147  		SERDES_FIFO_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  148  		LS_CLK_DOMAIN_FUNC_EN_N;
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  149  	writel(reg, dp->reg_base + ANALOGIX_DP_FUNC_EN_2);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  150  
a2c81bc12c81189 drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-07-18  151  	usleep_range(20, 30);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  152  
bf63a72ea005d5e drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-08-28  153  	analogix_dp_lane_mapping(dp);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  154  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  155  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_1);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  156  	writel(0x40, dp->reg_base + ANALOGIX_DP_SYS_CTL_2);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  157  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_3);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  158  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_4);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  159  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  160  	writel(0x0, dp->reg_base + ANALOGIX_DP_PKT_SEND_CTL);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  161  	writel(0x0, dp->reg_base + ANALOGIX_DP_HDCP_CTL);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  162  
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25 @163  	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
                                                                                                                                    ^^^^^^^^^^^^^^^^^^^^^^^
Because if so we are screwed.

b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  164  		writel(0x80, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  165  		writel(0xbb, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  166  	} else {
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  167  		writel(0x5e, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  168  		writel(0x1a, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  169  	}
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  170  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


