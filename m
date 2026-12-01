Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA42606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 06:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TQVoF3aw;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Exnh20Ah
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hJi9Sb5oH82OEUjh6gwTdFfjgZSCD9AtxPlp6Q3QneM=; b=TQVoF3awlvCEN0WjPdl0UrTVr+
	m2Cy3yT4rnJIsogZwgl+75Ewhb9JMcyIrQZ9ef3ADNu+WdEJNbf7kvY/f3lfZSOoA+1aVIhyNvQck
	r6hderj2kmDdhJsLhVxiFFn2xUWqtkpn3oD9inCxnu4PLfdIxLokPlNqSRV7UzMR6zvqY+9hgWFif
	yFJ7UkcDgAZdb7fr4aa/McTylovDmGIz7cJY74c+ejQ5N+cdXqctCBFgUuWiR/RiCNU+QT7rBrm/w
	gEBWXMktZox0kai0S/8vGdaev30WlHkk6op0/+Lu2Y4WFZa36eJ+AYQ8XMIicja/o/aeAZXdJYkhz
	jsB9YZEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHSU-00000006oS9-1vhG;
	Tue, 01 Dec 2026 06:35:22 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHSR-00000006oRY-179P
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 06:35:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796106920; x=1827642920;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hJi9Sb5oH82OEUjh6gwTdFfjgZSCD9AtxPlp6Q3QneM=;
  b=Exnh20AhXXw5nwyjIcaX4MaX8k6zycb9yRHuCqyT29YOc7Ro5ppNw/2l
   pP2XVJ5U2PNaYzv5CYqCW+T0WhDB5ai6v/OY/+fpO6zNEh5R8nec2OfT8
   ghesFRGyowlaUWvEn70soIcYA6Vj+bNJdl1ViHvPE8c7BVSkWcQdMJpY/
   nkuWrgbIIJrPM1Dl32IH0aLzp8r+ICr7Nao0CBD7ANE11Lxbs6UboxCG3
   xdHCNqTpqt4P8DKykKtTF4wjIwlA+q6/aoCs553b+f8B6PmnIej8Qq/IE
   uhUy0bYbYldU6ZPwg48lMnn2mJd30KjV+Mo2+nOOq6mtDt7UGo1JvA6uz
   w==;
X-CSE-ConnectionGUID: RioJTQFBQ1O0zKXm2Ki0aQ==
X-CSE-MsgGUID: z2WHIc43RLWG1JEwwM1kiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4820936"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4820936"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:35:18 -0800
X-CSE-ConnectionGUID: NmFI3Q1bSoOfRuN+9kCadQ==
X-CSE-MsgGUID: zAFnsaZ4QZaGVC3QR3cHvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13449089"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 30 Nov 2026 22:35:12 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYHSH-00000001cHd-0TUh;
	Tue, 01 Dec 2026 06:35:09 +0000
Date: Tue, 1 Dec 2026 14:35:06 +0800
From: kernel test robot <lkp@intel.com>
To: Andreas Kemnade <andreas@kemnade.info>, Lee Jones <lee@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Andreas Kemnade <andreas@kemnade.info>
Subject: Re: [PATCH 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261201142448.WLRU9hnS-lkp@intel.com>
References: <20261130-bl-aw99703-upstr-v1-2-986a15505ad7@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-bl-aw99703-upstr-v1-2-986a15505ad7@kemnade.info>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_223519_352870_044E8AE9 
X-CRM114-Status: GOOD (  12.28  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andreas,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Andreas-Kemnade/dt-bindings-leds-backlight-Add-Awinic-AW99703-backlight/20261130-200807
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261130-bl-aw99703-upstr-v1-2-986a15505ad7%40kemnade.info
patch subject: [PATCH 2/4] video: backlight: Add Awinic AW99703
config: sparc-randconfig-1000-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201142448.WLRU9hnS-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201142448.WLRU9hnS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201142448.WLRU9hnS-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/video/backlight/aw99703.c:419:12: warning: 'aw99703_runtime_resume' defined but not used [-Wunused-function]
    static int aw99703_runtime_resume(struct device *dev)
               ^~~~~~~~~~~~~~~~~~~~~~
>> drivers/video/backlight/aw99703.c:399:12: warning: 'aw99703_runtime_suspend' defined but not used [-Wunused-function]
    static int aw99703_runtime_suspend(struct device *dev)
               ^~~~~~~~~~~~~~~~~~~~~~~


vim +/aw99703_runtime_resume +419 drivers/video/backlight/aw99703.c

   398	
 > 399	static int aw99703_runtime_suspend(struct device *dev)
   400	{
   401		struct aw99703_data *drvdata = dev_get_drvdata(dev);
   402		int ret;
   403	
   404		aw99703_set_work_mode(drvdata, 0);
   405	
   406		ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 0);
   407		if (ret < 0)
   408			return ret;
   409	
   410		ret = regulator_disable(drvdata->vin);
   411		if (ret < 0) {
   412			ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 1);
   413			return ret;
   414		}
   415	
   416		return 0;
   417	}
   418	
 > 419	static int aw99703_runtime_resume(struct device *dev)
   420	{
   421		struct aw99703_data *drvdata = dev_get_drvdata(dev);
   422		int ret;
   423	
   424		ret = regulator_enable(drvdata->vin);
   425		if (ret < 0)
   426			return ret;
   427	
   428		ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 1);
   429		if (ret < 0) {
   430			ret = regulator_disable(drvdata->vin);
   431			return ret;
   432		}
   433	
   434		usleep_range(250, 1000);
   435	
   436		aw99703_backlight_init(drvdata);
   437		aw99703_set_brightness(drvdata, drvdata->brightness);
   438		return 0;
   439	}
   440	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

