Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB42606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 12:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p8Hl2Zuy;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJfxZcE1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s1iMtmy3W33sWbVmpN5BcpplHg+M0FBp4BqNdV8YtSI=; b=p8Hl2ZuyJI+YNxSwcCKNJdGeZH
	oRCqiLOLn0u/W4eePxkqv37d7MqDnBOG8i8EChFA41ftQsju28fRRuk8oLy/dqJtJCpn0LB79tnRE
	PMmLypmh6IlvtIigCvzFbDYvmF2T4KraEQuBgsWQ73UxXls+lQJlPyQtZem2zezeUTn1CHdzsyfFb
	iokR0wel2MGy8Z/5shIS3HPOBV2C633a79fR85wHBbndtkzQ89vVF2NTb1/rRKzciIQylGqZlN0xl
	dREAVUxrWBNpgJjsyOo8t394iCxxK6jFXjLUe90sM2jbhKlTtx/awU3OldmhQTzZeXh0rTdMWMblY
	hfm9Txkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjbuI-00000001AkY-2lYo;
	Fri, 01 Jan 2027 12:38:54 +0000
Received: from mgamail.intel.com ([198.175.65.20])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjbuF-00000001Ak9-31Gu;
	Fri, 01 Jan 2027 12:38:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798807131; x=1830343131;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=s1iMtmy3W33sWbVmpN5BcpplHg+M0FBp4BqNdV8YtSI=;
  b=lJfxZcE199l+cc2c3Ipu8sokdAICn6AE214ZUaDjLOgDHr3qzH2UFMPv
   OLTDjwvKcr+ONSNqa8ZCxIJ9zY7sz8yx1K8coQ2hUEHHokC4ZymSBS1pN
   FCMvZulpssfrw3UK5WEJgX4ZrrgVzNsDJNBneuFlHC1D4l2bRR+J9JgN5
   ldgvXjdagYYqv+b0RMgEj0nKlJ0+BKuf/X1GAtLNE4Kg/4xlE9C5dJ0DG
   2QV9dNSiKIdAC4hlJpPzlA2aMY2bt+7pI18bF8b+FInHc+40A5ko0tSvj
   Ys3UdGvEhmbUdgBZXLz5MkD+oad4XxJKaxrkqUKvu5N+2/U/xPSfpgT47
   w==;
X-CSE-ConnectionGUID: Rt7bYAPiTPaCQcArFfy9mQ==
X-CSE-MsgGUID: Mhfi/A+gRZO+Nfj5quseMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7718156"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7718156"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 04:38:50 -0800
X-CSE-ConnectionGUID: 7VH9OujWQkO3iaPb0yRK7A==
X-CSE-MsgGUID: NDdVnstQTOKwkmLkyyYUhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="18254437"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Jan 2027 04:38:49 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjbu9-000000000wF-46Vm;
	Fri, 01 Jan 2027 12:38:45 +0000
Date: Fri, 1 Jan 2027 13:37:51 +0100
From: kernel test robot <lkp@intel.com>
To: Heiko Stuebner <heiko@sntech.de>, ulfh@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, heiko@sntech.de,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] pmdomain: rockchip:  drop build-dependency on
 HAVE_ARM_SMCCC_DISCOVERY
Message-ID: <20270101133635.YVfxDz0t-lkp@intel.com>
References: <20261231235525.927531-1-heiko@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231235525.927531-1-heiko@sntech.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_043851_834097_B614814D 
X-CRM114-Status: GOOD (  13.26  )
X-Spam-Score: -5.5 (-----)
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

kernel test robot noticed the following build errors:

[auto build test ERROR on rockchip/for-next]
[also build test ERROR on linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Heiko-Stuebner/pmdomain-rockchip-drop-build-dependency-on-HAVE_ARM_SMCCC_DISCOVERY/20270101-005524
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git for-next
patch link:    https://lore.kernel.org/r/20261231235525.927531-1-heiko%40sntech.de
patch subject: [PATCH] pmdomain: rockchip:  drop build-dependency on HAVE_ARM_SMCCC_DISCOVERY
config: sh-randconfig-r2105-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101133635.YVfxDz0t-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101133635.YVfxDz0t-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101133635.YVfxDz0t-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   drivers/pmdomain/rockchip/pm-domains.c: In function 'rockchip_pd_regulator_enable':
>> drivers/pmdomain/rockchip/pm-domains.c:707:16: error: implicit declaration of function 'devm_of_regulator_get'; did you mean 'devm_regulator_get'? [-Werror=implicit-function-declaration]
     707 |   pd->supply = devm_of_regulator_get(pmu->dev, pd->node, "domain");
         |                ^~~~~~~~~~~~~~~~~~~~~
         |                devm_regulator_get
>> drivers/pmdomain/rockchip/pm-domains.c:707:14: warning: assignment to 'struct regulator *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     707 |   pd->supply = devm_of_regulator_get(pmu->dev, pd->node, "domain");
         |              ^
   cc1: some warnings being treated as errors


vim +707 drivers/pmdomain/rockchip/pm-domains.c

db6df2e3fc1626 Sebastian Reichel 2025-02-20  698  
db6df2e3fc1626 Sebastian Reichel 2025-02-20  699  static int rockchip_pd_regulator_enable(struct rockchip_pm_domain *pd)
db6df2e3fc1626 Sebastian Reichel 2025-02-20  700  {
db6df2e3fc1626 Sebastian Reichel 2025-02-20  701  	struct rockchip_pmu *pmu = pd->pmu;
db6df2e3fc1626 Sebastian Reichel 2025-02-20  702  
db6df2e3fc1626 Sebastian Reichel 2025-02-20  703  	if (!pd->info->need_regulator)
db6df2e3fc1626 Sebastian Reichel 2025-02-20  704  		return 0;
db6df2e3fc1626 Sebastian Reichel 2025-02-20  705  
db6df2e3fc1626 Sebastian Reichel 2025-02-20  706  	if (IS_ERR_OR_NULL(pd->supply)) {
db6df2e3fc1626 Sebastian Reichel 2025-02-20 @707  		pd->supply = devm_of_regulator_get(pmu->dev, pd->node, "domain");
db6df2e3fc1626 Sebastian Reichel 2025-02-20  708  
db6df2e3fc1626 Sebastian Reichel 2025-02-20  709  		if (IS_ERR(pd->supply))
db6df2e3fc1626 Sebastian Reichel 2025-02-20  710  			return PTR_ERR(pd->supply);
db6df2e3fc1626 Sebastian Reichel 2025-02-20  711  	}
db6df2e3fc1626 Sebastian Reichel 2025-02-20  712  
db6df2e3fc1626 Sebastian Reichel 2025-02-20  713  	return regulator_enable(pd->supply);
db6df2e3fc1626 Sebastian Reichel 2025-02-20  714  }
db6df2e3fc1626 Sebastian Reichel 2025-02-20  715  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

