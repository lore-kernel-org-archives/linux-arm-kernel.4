Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F160606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4irJ+YgI;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XvDP736f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fTWTU3f+WPIDHkrk0LDJxcgTsa4p6kN8NfGPDQdFd9A=; b=4irJ+YgIts3OMnyu/8JqlA7fbA
	2euGpfKtdeG0Z4d1tMABVa7vHoIYio1CbeZxZMq1+5u4C26ymddsDSiHj7QSHunanTZlUYHv4fbs7
	Tc07QRiY8uQMswE9e8LRuKtItCbibGjc40WQBqf4MbM0XHSwH+LLsz3MEeqO+AX+ZOs/JzZ5t9tuU
	cKKtJBoZeEVe7qM09f4oCzheFYLQOD7PlDtCntC4jdt1rQd474cS8PD7QDAJrh6IW+kVno5gnBpsA
	9lXL5GDwT44s4igce/7y4mijfjUMzH7RIojGWmurppv3tkvceIkKE2ncP7pGeHhn1TA5Ymcp6SuRx
	yr0GtXPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHFY-0000000C3rB-1fKG;
	Wed, 09 Dec 2026 12:58:24 +0000
Received: from mgamail.intel.com ([192.198.163.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHFU-0000000C3pi-2d2D;
	Wed, 09 Dec 2026 12:58:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796821101; x=1828357101;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uj0GCfRmDoQA7IDNXTGvA3ISbZ2TMS1ZDnjVLc8yTpo=;
  b=XvDP736frk4y5uttwVjJWtcimWTXKnVvt4eRNNUfHkMP9UpArD5B6o+L
   QwsTgNY0///rG9IRal56FfKe5n4QvvWIVkUT+PB5slrJFqWP8BOP5qSDW
   CliPTXYmez7TgVT+5wyNn+6hAcESkNUV1B3W67hppDZLNY2IJhAib9h7K
   MvJsidtVHoaXe/yD6Ett0UrTfuBKr6tATPTlK8JkSGaDfgQIkt1jvuQT+
   5gvT3rX74UAKL0fvOFNz4dwWFuXZcbl28YMLWWrs2vqJ2+b8m+md/m/xG
   0RxKQtSMpkFsVbgf337/YTd3QHIdyqi3mVd84dgQsGC30f95ssqPCRhsi
   A==;
X-CSE-ConnectionGUID: hr/yy7jZReuv3KToiJyG2Q==
X-CSE-MsgGUID: D8ogzkLAS529+LzEg1SUsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="546315"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="546315"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:58:20 -0800
X-CSE-ConnectionGUID: qJfMmmTjRBab8dwSzucomw==
X-CSE-MsgGUID: ebCOZLQxTM+gSQ8EPx3PcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15363637"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 09 Dec 2026 04:58:16 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbHFM-000000002pb-0Chh;
	Wed, 09 Dec 2026 12:58:12 +0000
Date: Wed, 9 Dec 2026 20:57:22 +0800
From: kernel test robot <lkp@intel.com>
To: Damon Ding <damon.ding@rock-chips.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev, Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v6 3/5] pwm: rockchip: Add support for PWMv4
Message-ID: <20261209204812.UTEX10EL-lkp@intel.com>
References: <20261207123026.2491912-4-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207123026.2491912-4-damon.ding@rock-chips.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_045820_717261_DAC1E5CC 
X-CRM114-Status: GOOD (  11.15  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damon,

kernel test robot noticed the following build errors:

[auto build test ERROR on rockchip/for-next]
[also build test ERROR on lee-mfd/for-mfd-next robh/for-next linus/master v7.4-rc6 next-20261208]
[cannot apply to lee-mfd/for-mfd-fixes]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Damon-Ding/dt-bindings-pwm-Add-a-new-binding-for-rockchip-rk3576-pwm/20261207-203022
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git for-next
patch link:    https://lore.kernel.org/r/20261207123026.2491912-4-damon.ding%40rock-chips.com
patch subject: [PATCH v6 3/5] pwm: rockchip: Add support for PWMv4
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261209/20261209204812.UTEX10EL-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209204812.UTEX10EL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209204812.UTEX10EL-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/pwm/pwm-rockchip.ko: symbol '__udivdi3' undefined!
>> ERROR: modpost: drivers/pwm/pwm-rockchip.ko: symbol 'clk_set_rate_exclusive' undefined!
ERROR: modpost: drivers/net/mdio/mdio-cavium.ko: symbol '__delay' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_of_clk_add_hw_provider' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_clk_hw_register' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'of_clk_hw_simple_get' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

