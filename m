Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B08E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 18:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qx6MXt4H;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VZzWuUb3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VYKnZACxHRb50tP/QUWJFogAKozDktQYfLDbkOSvznA=; b=qx6MXt4HWi5Ta+T38tBI5WSco/
	sMri4AsSCEkEbTTmw6zaS6Gl3PRrAiDVdBPdFNCOy50EdL4WC8HnNmml46umMbP2yXoDKak+3dzPH
	Mq0r2EBLuzZNsOX0W5FclaALqZ6/rmtW93SUvpZP4y5GC2A8cWEYd20HvKOFyzCYTiRWwEsQqF8sT
	xqnpofJy38U/6BGGXR6IQICG0zs/FCBgspJi9f12eCGzgkD9myGfJwRuLZq1Y9HNgeW8/yjRtFD6m
	m5YcjtW1F9CO4R0h932xIvRpckkh57h81G4j9kYQ6wvx0YHsTdR8fOd7ZS1hMNVmVv6LNmCVAtBOO
	MoZVzt3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAGp-0000000Gg2a-3Bhs;
	Fri, 25 Dec 2026 18:44:03 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAGm-0000000Gg1e-2p8q;
	Fri, 25 Dec 2026 18:44:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798224241; x=1829760241;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=VYKnZACxHRb50tP/QUWJFogAKozDktQYfLDbkOSvznA=;
  b=VZzWuUb3txyr1ea4rJXcM3tZIrpoFPfO9iM4eBWtu7ZEpePpwt9otauD
   STmmGIW6ZZJjihe4HNPAA6+HZJWbf8LBNFiFRDsxhPpVzV9r3lTaeaa06
   vY8P+/yl7oPno/iYU4+iMv2PWlFCLIjdKqeMhVzEnZJsy3826FWdApS3y
   plWq0J7xXMV1MtDTmqDZiYzSzt10Q6pAj1XV4wCm3vuV2oUThRjrncMSI
   lXHJFppUee5UVyDfP0dxOn42opn/mvS/MX1W3xKrJG9Dc0u7sryNx60c0
   EQsGumeO4SnTt0/bGWoi1jZHykmeIoYghWyP9IUVLCOkkpLjfLqTxtFFw
   w==;
X-CSE-ConnectionGUID: I6MLvxwJSYCkD3FjBHAEKA==
X-CSE-MsgGUID: Vz8f2zU8RFmbFq+1iqaNvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7259279"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7259279"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 10:44:00 -0800
X-CSE-ConnectionGUID: RUpbMYRnSfGI0Y14onLSAw==
X-CSE-MsgGUID: fEx3cS5vRr2UqrhGTIeRjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19840259"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 25 Dec 2026 10:43:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhAGe-000000002YR-2D8n;
	Fri, 25 Dec 2026 18:43:52 +0000
Date: Fri, 25 Dec 2026 19:43:42 +0100
From: kernel test robot <lkp@intel.com>
To: Cheng Li <cheng.li@amlogic.com>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: oe-kbuild-all@lists.linux.dev, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org, Cheng Li <cheng.li@amlogic.com>
Subject: Re: [PATCH 4/6] drm/meson: cvbs: switch to PHY consumer API
Message-ID: <20261225193234.dEWXXS03-lkp@intel.com>
References: <20261225-cvbs-community-v1-4-d672929ce26f@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225-cvbs-community-v1-4-d672929ce26f@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_104400_752457_E75895BF 
X-CRM114-Status: UNSURE (   9.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cheng,

kernel test robot noticed the following build errors:

[auto build test ERROR on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Cheng-Li/dt-bindings-phy-Add-bindings-for-the-Amlogic-Meson-CVBS-DAC/20261225-044153
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/20261225-cvbs-community-v1-4-d672929ce26f%40amlogic.com
patch subject: [PATCH 4/6] drm/meson: cvbs: switch to PHY consumer API
config: arm64-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225193234.dEWXXS03-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225193234.dEWXXS03-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225193234.dEWXXS03-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/meson/meson_encoder_cvbs.c:225:20: error: use of undeclared identifier 'priv'
     225 |         writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
         |                           ^~~~
   drivers/gpu/drm/meson/meson_encoder_cvbs.c:226:2: error: use of undeclared identifier 'priv'
     226 |         priv->venc.current_mode = MESON_VENC_MODE_NONE;
         |         ^~~~
   2 errors generated.


vim +/priv +225 drivers/gpu/drm/meson/meson_encoder_cvbs.c

bbbe775ec5b5da drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  215  
318ba02cd8a8ba drivers/gpu/drm/meson/meson_encoder_cvbs.c Neil Armstrong     2021-10-20  216  static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
5164f7e7ff8ec7 drivers/gpu/drm/meson/meson_encoder_cvbs.c Maxime Ripard      2026-04-27  217  					      struct drm_atomic_commit *state)
bbbe775ec5b5da drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  218  {
94356b48fe63d5 drivers/gpu/drm/meson/meson_encoder_cvbs.c Cheng Li           2026-12-25  219  	struct meson_encoder_cvbs *encoder_cvbs = bridge_to_meson_encoder_cvbs(bridge);
bbbe775ec5b5da drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  220  
318ba02cd8a8ba drivers/gpu/drm/meson/meson_encoder_cvbs.c Neil Armstrong     2021-10-20  221  	/* Disable CVBS VDAC */
94356b48fe63d5 drivers/gpu/drm/meson/meson_encoder_cvbs.c Cheng Li           2026-12-25  222  	if (encoder_cvbs->phy)
94356b48fe63d5 drivers/gpu/drm/meson/meson_encoder_cvbs.c Cheng Li           2026-12-25  223  		phy_power_off(encoder_cvbs->phy);
031cb26cef4940 drivers/gpu/drm/meson/meson_encoder_cvbs.c Guillaume La Roque 2026-12-07  224  
031cb26cef4940 drivers/gpu/drm/meson/meson_encoder_cvbs.c Guillaume La Roque 2026-12-07 @225  	writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
031cb26cef4940 drivers/gpu/drm/meson/meson_encoder_cvbs.c Guillaume La Roque 2026-12-07  226  	priv->venc.current_mode = MESON_VENC_MODE_NONE;
bbbe775ec5b5da drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  227  }
bbbe775ec5b5da drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  228  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

