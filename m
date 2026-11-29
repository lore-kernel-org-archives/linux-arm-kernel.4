Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB77E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 00:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zIhIQ1S0;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S4GMn68r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OFubHepaawuayIuUKgcxbXZajcnbmZkYNCBXiH3SIMU=; b=zIhIQ1S0eX/wjuLzHf3pa8h8YX
	M1rqfezeee/AnLtSgAwhj3p11peZUDzQNHlXRiXzd4btPMBj15spsV1ENfe+ltN2CFbPA/PIiGplz
	mXumJg0i9pshxBWIZNm28KyHjjg0SNVRQCMiXF3+xAXwcT1Tj6ltNh773X/296AsDMz++pQ6eOhCd
	FS/gR4bnNzmsr+hOvy78pMgy0pCYPofgcXWR/WLBsVX5/r11BHu9gCpDUiV3Tj0go6CGy+Sgyt0EB
	Ikv3E/jCqHEKWxcZsWuAnMQU0cNIXNeZAC+Exu82Nvy2T/bmoCkZQFHa3/2rT7Janz3WjNJc6L/aj
	Kn0bZrww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSN4-00000001Lze-0wD9;
	Sun, 29 Nov 2026 00:02:22 +0000
Received: from mgamail.intel.com ([198.175.65.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSN1-00000001LzJ-2taE
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 00:02:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795910539; x=1827446539;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0L6iVDZeKh5lns4E3nc/q6tftzw/UiQV37U9wm98JeY=;
  b=S4GMn68rhx0uEWiw792aHMUpiVbFLfJ2803JgnVCSHAULszq00Mh6Y/K
   hOQk+wox6MqWcW+7CoxiIASlpQmDad3vSnFK8SwtIdaIARhPg/iCL0sF7
   zl+7FgCwi8M7nI3ObcgNc5EmgxUw9NPz9uE3dV4Vem9ujUTh2nIhztJ0v
   zll3Tg8egWUH4HTaiS35P51Uflts92N27MDgW/wWVNAib5JyyiNfsEOZS
   blkR6K3nd1Dxbqe0MpR1O16SYnXsKjRncgDMrkzqbYhFGZQyvC1BSnDjW
   CTQLosqQvuPlXBV1BhG5j9JbYqqqK5Y7VOh67jhh7SYWTogFPoUMF5esS
   A==;
X-CSE-ConnectionGUID: /aNZms9HTBCxFyzC+UE4zQ==
X-CSE-MsgGUID: bzq9C48sRqqy7Vyawr9xKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4700194"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4700194"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 16:02:16 -0800
X-CSE-ConnectionGUID: slIwfL/pTxO21u09PIidVg==
X-CSE-MsgGUID: exdmiExvQouzIXl0EzsjXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12420715"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 28 Nov 2026 16:02:14 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXSMt-00000001Y9S-1rTk;
	Sun, 29 Nov 2026 00:02:11 +0000
Date: Sun, 29 Nov 2026 08:01:37 +0800
From: kernel test robot <lkp@intel.com>
To: Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 2/7] pmdomain: st: add STM32MP power domain
Message-ID: <20261129074739.N82dAQss-lkp@intel.com>
References: <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_160219_804773_A58CA90D 
X-CRM114-Status: GOOD (  14.78  )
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

Hi Patrick,

kernel test robot noticed the following build errors:

[auto build test ERROR on 9437ee8b6cf607e883b36e44bd755968daaebd48]

url:    https://github.com/intel-lab-lkp/linux/commits/Patrick-Delaunay/dt-bindings-power-st-add-STM32MP-PM-domain/20261127-191825
base:   9437ee8b6cf607e883b36e44bd755968daaebd48
patch link:    https://lore.kernel.org/r/20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310%40changeid
patch subject: [PATCH v2 2/7] pmdomain: st: add STM32MP power domain
config: arc-randconfig-1001-20261128 (https://download.01.org/0day-ci/archive/20261129/20261129074739.N82dAQss-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129074739.N82dAQss-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129074739.N82dAQss-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/pmdomain/core.c: In function 'genpd_queue_power_off_work':
>> drivers/pmdomain/core.c:986:13: error: 'pm_wq' undeclared (first use in this function)
     queue_work(pm_wq, &genpd->power_off_work);
                ^~~~~
   drivers/pmdomain/core.c:986:13: note: each undeclared identifier is reported only once for each function it appears in
   drivers/pmdomain/core.c: In function 'genpd_dev_pm_qos_notifier':
>> drivers/pmdomain/core.c:1247:25: error: 'struct dev_pm_info' has no member named 'ignore_children'
      if (!dev || dev->power.ignore_children)
                            ^
   drivers/pmdomain/core.c: In function 'rtpm_status_str':
>> drivers/pmdomain/core.c:3915:16: error: 'struct dev_pm_info' has no member named 'runtime_error'
     if (dev->power.runtime_error)
                   ^
>> drivers/pmdomain/core.c:3917:21: error: 'struct dev_pm_info' has no member named 'disable_depth'
     else if (dev->power.disable_depth)
                        ^
>> drivers/pmdomain/core.c:3919:21: error: 'struct dev_pm_info' has no member named 'runtime_status'
     else if (dev->power.runtime_status < ARRAY_SIZE(status_lookup))
                        ^
   drivers/pmdomain/core.c:3920:31: error: 'struct dev_pm_info' has no member named 'runtime_status'
      p = status_lookup[dev->power.runtime_status];
                                  ^
--
   drivers/pmdomain/governor.c: In function 'default_suspend_ok':
>> drivers/pmdomain/governor.c:90:17: error: 'struct dev_pm_info' has no member named 'ignore_children'
     if (!dev->power.ignore_children)
                    ^

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for PM_GENERIC_DOMAINS
   Depends on [n]: PM [=n]
   Selected by [y]:
   - STM32MP_PM_DOMAIN [=y] && (ARCH_STM32 || COMPILE_TEST [=y])


vim +/pm_wq +986 drivers/pmdomain/core.c

c8f0ea45169c57 drivers/base/power/domain.c Geert Uytterhoeven 2014-11-10  976  
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  977  /**
86e12eac1f7f84 drivers/base/power/domain.c Ulf Hansson        2016-12-08  978   * genpd_queue_power_off_work - Queue up the execution of genpd_power_off().
a3d09c73492e57 drivers/base/power/domain.c Moritz Fischer     2016-01-27  979   * @genpd: PM domain to power off.
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  980   *
86e12eac1f7f84 drivers/base/power/domain.c Ulf Hansson        2016-12-08  981   * Queue up the execution of genpd_power_off() unless it's already been done
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  982   * before.
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  983   */
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  984  static void genpd_queue_power_off_work(struct generic_pm_domain *genpd)
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  985  {
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02 @986  	queue_work(pm_wq, &genpd->power_off_work);
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  987  }
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  988  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

