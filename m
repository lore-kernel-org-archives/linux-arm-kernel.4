Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00FC606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hbhcg8Jr;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jivRiJMy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+fzp2/88NdYkpwUPKKl8KDmXyevdtAxoMSKmzUw4sME=; b=Hbhcg8JrV5jPIU55zMd1SJB3R7
	mANX6llAZg/IMptKUnsvsDdZexNrtr6n7wzECutqBft11Ew/qS3jc9EJ6nygT/PplorPv11GO2sn7
	QyzIFpjFEzucB/EISQ3Y1VmhwbJv3C8Ln1meEPJE+IXmehyKTYimO6BcU7T5QjuIAuJKbbJ5v3Jh+
	4BRkjNAMUIEMfFcEQD7eha5+FYKNkuQVsApThNUSk5b9MHYvuUG85gnrrpfyRs52umxQhwGRjdi2X
	xhmpDo9nsWHcnSmgMzVE1gd7bCCVg1ShhlOBr6u/K+R1aM8U5RA2SJez6J1pFh790MKbqpYnyhbzz
	dlMTuTeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSuH-00000001OLm-1xIe;
	Sun, 29 Nov 2026 00:36:41 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSuF-00000001OLR-2BMA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 00:36:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795912600; x=1827448600;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8XvjrPCC9wQqod3MJciZh24ynHhqd+2hT/B5wzQ3DaA=;
  b=jivRiJMyIqa3ED2t/m3B/LjpHmG5arTdtsEFVxQbDi3SSatMCC+WX+f5
   7y2nWyaAje5uOG7Jn0WZFs2OSPtwLgl/huAKM/waqeB02abTMeS7kezGt
   3kF3c51d4Ek2K7urj9xk/Dj1wYJvvd5ZhR17+rcM5XetT9kp34Ho77cON
   gtL2/Y/WpqmNrjqjBuNxMYAd1szoDbuFlEKWW/kpPytK0RLzIhgHvlfWM
   jNnfRZJqVwVcLOA2sW2ldPku7eqZsjmLOYw1pXqPdFvVkAOJwNdR6SY0U
   Ys9jcVKS0Z0SrIrT3XlNCpA/HQN6PzO7pVZed3T54nyS+W2ELE6AyJFuL
   Q==;
X-CSE-ConnectionGUID: 62UXQ6fCTGKdbms376HxoQ==
X-CSE-MsgGUID: 5BXQhad4T+iR/LzE1FzZGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4624074"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4624074"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 16:36:38 -0800
X-CSE-ConnectionGUID: fuQxkAxmQ4mcyre/431kqA==
X-CSE-MsgGUID: 33P1xuPpQGWzS2jmbhLG/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12774911"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 28 Nov 2026 16:36:35 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXSu8-00000001YBh-0Txn;
	Sun, 29 Nov 2026 00:36:32 +0000
Date: Sun, 29 Nov 2026 08:36:04 +0800
From: kernel test robot <lkp@intel.com>
To: Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 2/7] pmdomain: st: add STM32MP power domain
Message-ID: <20261129082229.8EW1ds3V-lkp@intel.com>
References: <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_163639_619721_1257ED7F 
X-CRM114-Status: GOOD (  11.53  )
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
config: i386-buildonly-randconfig-1005-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129082229.8EW1ds3V-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129082229.8EW1ds3V-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129082229.8EW1ds3V-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/pmdomain/core.c:986:13: error: use of undeclared identifier 'pm_wq'
     986 |         queue_work(pm_wq, &genpd->power_off_work);
         |                    ^~~~~
>> drivers/pmdomain/core.c:1247:26: error: no member named 'ignore_children' in 'struct dev_pm_info'
    1247 |                 if (!dev || dev->power.ignore_children)
         |                             ~~~~~~~~~~ ^
>> drivers/pmdomain/core.c:3915:17: error: no member named 'runtime_error' in 'struct dev_pm_info'
    3915 |         if (dev->power.runtime_error)
         |             ~~~~~~~~~~ ^
>> drivers/pmdomain/core.c:3917:22: error: no member named 'disable_depth' in 'struct dev_pm_info'
    3917 |         else if (dev->power.disable_depth)
         |                  ~~~~~~~~~~ ^
>> drivers/pmdomain/core.c:3919:22: error: no member named 'runtime_status' in 'struct dev_pm_info'
    3919 |         else if (dev->power.runtime_status < ARRAY_SIZE(status_lookup))
         |                  ~~~~~~~~~~ ^
   drivers/pmdomain/core.c:3920:32: error: no member named 'runtime_status' in 'struct dev_pm_info'
    3920 |                 p = status_lookup[dev->power.runtime_status];
         |                                   ~~~~~~~~~~ ^
   6 errors generated.
--
>> drivers/pmdomain/governor.c:90:18: error: no member named 'ignore_children' in 'struct dev_pm_info'
      90 |         if (!dev->power.ignore_children)
         |              ~~~~~~~~~~ ^
   1 error generated.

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

