Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB832606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 18:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n4utNrBt;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OJQN/pI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gJv5ENhu0BerWq3zctLL3t6ahTCSmEim5UkqoPwMh2Q=; b=n4utNrBtAhZsljLDPFi9QD/5TW
	Tj3Z8HxZSgJJ/XovfQWJmJPoKVaA2s1WkKOPZiwMpB7S221A7N418sioV4AhQWSxYMTRl/eSsGNgS
	72De/OkrO3cHvKM5YmWUbaH6K3e7mm3azUeJOp4YTRkEinEr3G6VXseFaARR/b4a5UcpBpxV7nhA0
	HSen3KHaPPLw9F4M0fOR23Xt9/0o6PhylZMhmgxjYSK9JaXl0nVP1ZxvXoLfIXQg/uXzcSajAFseY
	IO8yNdKFdl8ZrTqWZcno8FvrZ8qgTpB0OYTfNphIMAlUl6x+3z4YVu5h+iJJUEqcvjdqgYXTxbiNC
	n8b4srQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9wX-0000000GeSv-2Ryy;
	Fri, 25 Dec 2026 18:23:05 +0000
Received: from mgamail.intel.com ([192.198.163.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9wT-0000000GeSB-0gec;
	Fri, 25 Dec 2026 18:23:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798222981; x=1829758981;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hEO8jUemYj7yLBrTlsmLWKrhABDeg6jtH+hk/RZZI0c=;
  b=OJQN/pI+5VRMukCsx84LDdQFHl51PfUOuu5bpXxWpWW4ZWZPzn6rS8IY
   Ws25jDoWKmx77NHcoANUJCMA1B2wuhKUBUr3B/pNTWmkEk++QonUfrlUp
   NrPB2tjGOkI0qW/BXYDMsK04u7ejQZtX8P8sXqPYp6I5Wszk7LE1zKhnh
   ulrn2K9+OMZIOdFK3+ZwuinXrXNPcoJ9VxIXtzr2PjcCXqP8DKVtWoAiH
   yRIGrkE/xnO1ejT2p9hUrEIl5+WOhkco+9AJjJmPwzY5+DWe56uyyz0Ic
   Hah6j20UJKuTEL9XdxpO1FaUxhJ1K8CPigfTC6CLMaAdBvySj2bNt0/WO
   w==;
X-CSE-ConnectionGUID: 61yBqXdaQ/23Nei5cCpXsg==
X-CSE-MsgGUID: yS2Z6FGySmmMf1U+uRZo1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="1130942"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="1130942"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 10:23:00 -0800
X-CSE-ConnectionGUID: b9E1YRvuS9elNRxzOiX3Bg==
X-CSE-MsgGUID: 8FfXto4yQry1oXXkgB66BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19471659"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 25 Dec 2026 10:22:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh9wK-000000002Y7-1BsH;
	Fri, 25 Dec 2026 18:22:52 +0000
Date: Fri, 25 Dec 2026 19:22:48 +0100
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
Message-ID: <20261225191938.GiH26aIl-lkp@intel.com>
References: <20261225-cvbs-community-v1-4-d672929ce26f@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225-cvbs-community-v1-4-d672929ce26f@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_102301_214212_3C196147 
X-CRM114-Status: GOOD (  12.40  )
X-Spam-Score: -2.9 (--)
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
config: sparc-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225191938.GiH26aIl-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225191938.GiH26aIl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225191938.GiH26aIl-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/gpu/drm/meson/meson_encoder_cvbs.c: In function 'meson_encoder_cvbs_atomic_disable':
>> drivers/gpu/drm/meson/meson_encoder_cvbs.c:225:27: error: 'priv' undeclared (first use in this function)
     225 |         writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
         |                           ^~~~
   drivers/gpu/drm/meson/meson_encoder_cvbs.c:225:27: note: each undeclared identifier is reported only once for each function it appears in


vim +/priv +225 drivers/gpu/drm/meson/meson_encoder_cvbs.c

bbbe775ec5b5dac drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  215  
318ba02cd8a8bac drivers/gpu/drm/meson/meson_encoder_cvbs.c Neil Armstrong     2021-10-20  216  static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
5164f7e7ff8ec7d drivers/gpu/drm/meson/meson_encoder_cvbs.c Maxime Ripard      2026-04-27  217  					      struct drm_atomic_commit *state)
bbbe775ec5b5dac drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  218  {
94356b48fe63d58 drivers/gpu/drm/meson/meson_encoder_cvbs.c Cheng Li           2026-12-25  219  	struct meson_encoder_cvbs *encoder_cvbs = bridge_to_meson_encoder_cvbs(bridge);
bbbe775ec5b5dac drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  220  
318ba02cd8a8bac drivers/gpu/drm/meson/meson_encoder_cvbs.c Neil Armstrong     2021-10-20  221  	/* Disable CVBS VDAC */
94356b48fe63d58 drivers/gpu/drm/meson/meson_encoder_cvbs.c Cheng Li           2026-12-25  222  	if (encoder_cvbs->phy)
94356b48fe63d58 drivers/gpu/drm/meson/meson_encoder_cvbs.c Cheng Li           2026-12-25  223  		phy_power_off(encoder_cvbs->phy);
031cb26cef49408 drivers/gpu/drm/meson/meson_encoder_cvbs.c Guillaume La Roque 2026-12-07  224  
031cb26cef49408 drivers/gpu/drm/meson/meson_encoder_cvbs.c Guillaume La Roque 2026-12-07 @225  	writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
031cb26cef49408 drivers/gpu/drm/meson/meson_encoder_cvbs.c Guillaume La Roque 2026-12-07  226  	priv->venc.current_mode = MESON_VENC_MODE_NONE;
bbbe775ec5b5dac drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  227  }
bbbe775ec5b5dac drivers/gpu/drm/meson/meson_venc_cvbs.c    Neil Armstrong     2016-11-10  228  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

