Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6038606B007
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tUd+HX3+;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RvPC3Hlt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=90wU3oeUM5S/YWlGcjCJHzoQowz9Gl8xTe+KKisL+0k=; b=tUd+HX3+tAQdINl1G1WlBWGFhA
	EB+Q/mFipjec6aiumWWhJgdx94+iF2sethr0q3ySML7AeREg+4lnhiLgIsJwEyRA8hoLEcK4v8Xa+
	AZclnfSBzWmCSjSp9nFSV+aYyyhAiTgQXoJSt6VMSLoOEPygjfy87tGIFnlu8+Sp41b79Rx2TB+ii
	Vo2r6zBrG7CJXEZ/blvLJw7VYcDo9TNhkWfV5QyJB85CJ1rtcpqEHjcA87pwwEE23KvlSe3GQCu81
	YL09OalAGXyXx3S4D/wpQ2ExgvJJgogZxcLktPlE/xbMfxxnBseySWSTMf3lNMLsMq4JlpFkr7eiH
	8knUGJ8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzry-00000000hx2-1WxI;
	Fri, 11 Dec 2026 12:37:02 +0000
Received: from mgamail.intel.com ([192.198.163.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzrr-00000000hqv-3Tkh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:36:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796992616; x=1828528616;
  h=date:from:to:cc:subject:message-id;
  bh=90wU3oeUM5S/YWlGcjCJHzoQowz9Gl8xTe+KKisL+0k=;
  b=RvPC3HltW63etXf6kFCG5P+ytXGBOxSjsfMRBd0+K1Phc7zcZoxWxqYw
   dmnRGE1qKJYMzQYQgqA1CzhiigQVJe5TCO5ABxnQctRNA9CwdmXgE4LEi
   nqeeAumMoYAE6aAydKk21XFW1ktAgpX9c1fwR+HEMosy0lk5TBVFHartx
   UKhHPWkUKJ7cuwDONqEuyxhSo//KMX2nMibGakvSYTfw+9241MLvywop6
   RfIxifLnuvdlRYC6/IJafMkSCbvwplJdk94xLL5heeLKqguutAq7i3j0v
   09OnqIe59/K7aJgZ6CuXM+2wqNc1wIxq3ntigaZrD5pb9EhMjIgSqw+57
   g==;
X-CSE-ConnectionGUID: OPiUbh33TsKWoeAk7rS01Q==
X-CSE-MsgGUID: 802A0AXST4KubVk22KfwPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6027826"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6027826"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:36:26 -0800
X-CSE-ConnectionGUID: 4Ur7adRyTJ+Y6DklJwA3HA==
X-CSE-MsgGUID: tx4jRl3/Tp+CBHs5z1c/xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15621484"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 11 Dec 2026 04:36:23 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbzrJ-000000009GI-0LLN;
	Fri, 11 Dec 2026 12:36:21 +0000
Date: Fri, 11 Dec 2026 20:35:49 +0800
From: kernel test robot <lkp@intel.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: linux-arm-kernel@lists.infradead.org, arm@kernel.org
Subject: [soc:arm:fixes] BUILD SUCCESS
 2b7dcba3ac9bebf2ffb015f5ddd2d6d7439c0c6b
Message-ID: <20261211203549.9pJaCnQO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_043655_928283_A4E533F0 
X-CRM114-Status: UNSURE (   4.94  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git arm/fixes
branch HEAD: 2b7dcba3ac9bebf2ffb015f5ddd2d6d7439c0c6b  Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"

elapsed time: 1255m

configs tested: 789
configs skipped: 37

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                             alldefconfig    gcc-16.2.0
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-14
alpha                                defconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261210    gcc-12.5.0
alpha                 randconfig-2000-20261211    gcc-8.5.0
alpha                 randconfig-2001-20261210    gcc-12.5.0
alpha                 randconfig-2001-20261211    gcc-8.5.0
alpha                 randconfig-2200-20261210    gcc-16.2.0 smatch
alpha                 randconfig-2200-20261211    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261210    clang-24   cocci
alpha                randconfig-r2100-20261210    gcc-9.5.0  cocci
alpha                randconfig-r2101-20261210    clang-24   cocci
alpha                randconfig-r2101-20261210    gcc-12.5.0 cocci
alpha                randconfig-r2102-20261210    gcc-10.5.0 cocci
alpha                randconfig-r2103-20261210    gcc-8.5.0  cocci
alpha                randconfig-r2110-20261210    gcc-10.5.0 cocci
alpha                randconfig-r2110-20261210    gcc-8.5.0  cocci
alpha                randconfig-r2305-20261210    clang-20   sparse
alpha                randconfig-r2310-20261210    gcc-15.3.0 sparse
alpha                randconfig-r2311-20261210    gcc-16.2.0 sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-14
arc                                  defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261210    gcc-16.2.0
arc                   randconfig-2000-20261211    gcc-8.5.0
arc                   randconfig-2001-20261210    gcc-16.2.0
arc                   randconfig-2001-20261211    gcc-8.5.0
arc                   randconfig-2002-20261210    gcc-16.2.0
arc                   randconfig-2002-20261211    gcc-8.5.0
arc                   randconfig-2003-20261210    gcc-16.2.0
arc                   randconfig-2003-20261211    gcc-8.5.0
arc                   randconfig-2004-20261210    gcc-16.2.0
arc                   randconfig-2004-20261211    gcc-8.5.0
arc                   randconfig-2005-20261210    gcc-16.2.0
arc                   randconfig-2005-20261211    gcc-8.5.0
arc                   randconfig-2006-20261210    gcc-16.2.0
arc                   randconfig-2006-20261211    clang-19
arc                   randconfig-2007-20261210    gcc-16.2.0
arc                   randconfig-2007-20261211    clang-19
arc                   randconfig-2200-20261210    gcc-12.5.0 smatch
arc                   randconfig-2200-20261211    gcc-9.5.0  smatch
arc                  randconfig-r2101-20261210    gcc-16.2.0 cocci
arc                  randconfig-r2103-20261210    gcc-16.2.0 cocci
arc                  randconfig-r2106-20261210    gcc-11.5.0 cocci
arc                  randconfig-r2107-20261210    gcc-11.5.0 cocci
arc                  randconfig-r2108-20261210    gcc-9.5.0  cocci
arc                  randconfig-r2109-20261210    clang-24   cocci
arc                  randconfig-r2109-20261210    gcc-10.5.0 cocci
arc                  randconfig-r2110-20261210    clang-24   cocci
arc                  randconfig-r2302-20261210    gcc-16.2.0 sparse
arc                  randconfig-r2303-20261210    gcc-12     sparse
arc                  randconfig-r2307-20261210    gcc-14     sparse
arc                  randconfig-r2309-20261210    gcc-16.2.0 sparse
arc                  randconfig-r2311-20261210    gcc-14     sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-14
arm                                  defconfig    gcc-16.2.0
arm                           gemini_defconfig    gcc-16.2.0
arm                            h3600_defconfig    gcc-16.2.0
arm                          lpc18xx_defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                         mvebu_v5_defconfig    clang-24
arm                            omap1_defconfig    gcc-16.2.0
arm                           pxa3xx_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261210    clang-24
arm                   randconfig-2000-20261211    clang-24
arm                   randconfig-2001-20261210    clang-24
arm                   randconfig-2001-20261211    clang-24
arm                   randconfig-2002-20261210    clang-24
arm                   randconfig-2002-20261211    clang-24
arm                   randconfig-2003-20261210    gcc-16.2.0
arm                   randconfig-2003-20261211    clang-19
arm                   randconfig-2004-20261210    gcc-16.2.0
arm                   randconfig-2004-20261211    clang-19
arm                   randconfig-2005-20261210    gcc-16.2.0
arm                   randconfig-2005-20261211    clang-19
arm                   randconfig-2006-20261210    gcc-16.2.0
arm                   randconfig-2006-20261211    clang-19
arm                   randconfig-2200-20261210    gcc-14.4.0 smatch
arm                   randconfig-2200-20261211    gcc-8.5.0  smatch
arm                  randconfig-r2103-20261210    clang-24   cocci
arm                  randconfig-r2106-20261210    clang-20   cocci
arm                  randconfig-r2108-20261210    gcc-10.5.0 cocci
arm                  randconfig-r2304-20261210    clang-19   sparse
arm                  randconfig-r2304-20261210    gcc-16.2.0 sparse
arm                  randconfig-r2305-20261210    gcc-16.2.0 sparse
arm                         spear3xx_defconfig    gcc-16.2.0
arm                            tegra_defconfig    gcc-16.2.0
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-14
arm64                                defconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261210    clang-24
arm64                 randconfig-2000-20261211    clang-24
arm64                 randconfig-2001-20261210    clang-24
arm64                 randconfig-2001-20261211    clang-24
arm64                 randconfig-2002-20261210    clang-24
arm64                 randconfig-2002-20261211    clang-24
arm64                 randconfig-2003-20261210    gcc-16.2.0
arm64                 randconfig-2003-20261211    gcc-9.5.0
arm64                 randconfig-2004-20261210    gcc-16.2.0
arm64                 randconfig-2004-20261211    gcc-9.5.0
arm64                 randconfig-2005-20261210    gcc-16.2.0
arm64                 randconfig-2005-20261211    gcc-9.5.0
arm64                 randconfig-2006-20261210    gcc-16.2.0
arm64                 randconfig-2006-20261211    gcc-9.5.0
arm64                 randconfig-2200-20261210    gcc-8.5.0  smatch
arm64                randconfig-r2102-20261210    gcc-16.2.0 cocci
arm64                randconfig-r2102-20261210    gcc-8.5.0  cocci
arm64                randconfig-r2103-20261211    clang-24   cocci
arm64                randconfig-r2104-20261210    clang-18   cocci
arm64                randconfig-r2105-20261210    clang-18   cocci
arm64                randconfig-r2105-20261210    gcc-11.5.0 cocci
arm64                randconfig-r2105-20261210    gcc-12.5.0 cocci
arm64                randconfig-r2106-20261211    clang-17   cocci
arm64                randconfig-r2107-20261210    gcc-11.5.0 cocci
arm64                randconfig-r2108-20261210    clang-22   cocci
arm64                randconfig-r2301-20261210    gcc-11.5.0 sparse
arm64                randconfig-r2306-20261211    gcc-10.5.0 sparse
arm64                randconfig-r2311-20261210    gcc-10.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-14
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261210    gcc-16.2.0
csky                  randconfig-2000-20261211    gcc-11.5.0
csky                  randconfig-2001-20261210    gcc-16.2.0
csky                  randconfig-2001-20261211    gcc-11.5.0
csky                  randconfig-2002-20261210    gcc-16.2.0
csky                  randconfig-2002-20261211    gcc-9.5.0
csky                  randconfig-2003-20261210    gcc-16.2.0
csky                  randconfig-2003-20261211    gcc-9.5.0
csky                  randconfig-2200-20261210    gcc-16.2.0 smatch
csky                  randconfig-2200-20261211    gcc-9.5.0  smatch
csky                 randconfig-r2301-20261210    gcc-16.2.0 sparse
csky                 randconfig-r2308-20261210    gcc-16.2.0 sparse
hexagon                           alldefconfig    gcc-16.2.0
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-14
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261210    gcc-16.2.0
hexagon               randconfig-2000-20261211    gcc-11.5.0
hexagon               randconfig-2001-20261210    gcc-16.2.0
hexagon               randconfig-2001-20261211    gcc-11.5.0
hexagon               randconfig-2002-20261210    clang-24
hexagon               randconfig-2002-20261211    clang-24
hexagon               randconfig-2003-20261210    clang-24
hexagon               randconfig-2003-20261211    clang-24
hexagon               randconfig-2200-20261210    clang-17   smatch
hexagon               randconfig-2200-20261210    clang-24   smatch
hexagon               randconfig-2200-20261211    clang-20   smatch
hexagon              randconfig-r2100-20261211    clang-24   cocci
hexagon              randconfig-r2102-20261210    clang-18   cocci
hexagon              randconfig-r2102-20261211    clang-24   cocci
hexagon              randconfig-r2104-20261211    clang-24   cocci
hexagon              randconfig-r2109-20261210    clang-22   cocci
hexagon              randconfig-r2111-20261210    gcc-10.5.0 cocci
hexagon              randconfig-r2300-20261210    clang-20   sparse
hexagon              randconfig-r2306-20261210    gcc-14     sparse
hexagon              randconfig-r2307-20261210    gcc-16.2.0 sparse
hexagon              randconfig-r2307-20261211    gcc-10.5.0 sparse
hexagon              randconfig-r2308-20261211    gcc-10.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261211    gcc-14
i386        buildonly-randconfig-1001-20261211    gcc-14
i386        buildonly-randconfig-1002-20261211    gcc-14
i386        buildonly-randconfig-1003-20261211    gcc-14
i386        buildonly-randconfig-1004-20261211    gcc-14
i386        buildonly-randconfig-1005-20261211    gcc-14
i386                                 defconfig    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261210    gcc-14
i386                  randconfig-2000-20261211    clang-22
i386                  randconfig-2001-20261210    gcc-14
i386                  randconfig-2001-20261211    clang-22
i386                  randconfig-2002-20261210    gcc-14
i386                  randconfig-2002-20261211    clang-22
i386                  randconfig-2003-20261210    gcc-14
i386                  randconfig-2003-20261211    clang-22
i386                  randconfig-2004-20261210    gcc-14
i386                  randconfig-2004-20261211    clang-22
i386                  randconfig-2005-20261210    gcc-14
i386                  randconfig-2005-20261211    clang-22
i386                  randconfig-2006-20261210    gcc-14
i386                  randconfig-2006-20261211    gcc-14
i386                  randconfig-2007-20261210    gcc-14
i386                  randconfig-2007-20261211    gcc-14
i386                  randconfig-2008-20261210    gcc-14
i386                  randconfig-2008-20261211    gcc-14
i386                  randconfig-2009-20261210    gcc-14
i386                  randconfig-2009-20261211    gcc-14
i386                  randconfig-2010-20261210    gcc-14
i386                  randconfig-2010-20261211    gcc-14
i386                  randconfig-2011-20261210    gcc-14
i386                  randconfig-2011-20261211    gcc-14
i386                  randconfig-2012-20261210    gcc-14
i386                  randconfig-2012-20261211    gcc-14
i386                  randconfig-2100-20261210    gcc-14     cocci
i386                  randconfig-2100-20261211    clang-22   cocci
i386                  randconfig-2101-20261210    gcc-14     cocci
i386                  randconfig-2101-20261211    clang-22   cocci
i386                  randconfig-2102-20261210    gcc-14     cocci
i386                  randconfig-2102-20261211    clang-22   cocci
i386                  randconfig-2103-20261210    gcc-14     cocci
i386                  randconfig-2103-20261211    clang-22   cocci
i386                  randconfig-2104-20261210    gcc-14     cocci
i386                  randconfig-2104-20261211    clang-22   cocci
i386                  randconfig-2105-20261210    gcc-14     cocci
i386                  randconfig-2105-20261211    clang-22   cocci
i386                  randconfig-2200-20261210    gcc-12     smatch
i386                  randconfig-2200-20261211    clang-22   smatch
i386                  randconfig-2300-20261211    gcc-14     sparse
i386                  randconfig-2301-20261210    gcc-14     sparse
i386                  randconfig-2301-20261211    gcc-14     sparse
i386                  randconfig-2302-20261211    gcc-14     sparse
i386                 randconfig-r2107-20261211    clang-17   cocci
i386                 randconfig-r2108-20261210    gcc-11.5.0 cocci
i386                 randconfig-r2108-20261210    gcc-9.5.0  cocci
i386                 randconfig-r2306-20261210    gcc-14     sparse
i386                 randconfig-r2309-20261210    gcc-14     sparse
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261210    gcc-8.5.0
loongarch             randconfig-2000-20261211    gcc-9.5.0
loongarch             randconfig-2001-20261210    gcc-8.5.0
loongarch             randconfig-2001-20261211    gcc-9.5.0
loongarch             randconfig-2002-20261210    clang-24
loongarch             randconfig-2002-20261211    clang-24
loongarch             randconfig-2003-20261210    clang-24
loongarch             randconfig-2003-20261211    clang-24
loongarch             randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261211    clang-21   smatch
loongarch            randconfig-r2100-20261211    clang-24   cocci
loongarch            randconfig-r2101-20261211    clang-24   cocci
loongarch            randconfig-r2106-20261210    clang-24   cocci
loongarch            randconfig-r2107-20261210    gcc-9.5.0  cocci
loongarch            randconfig-r2111-20261210    gcc-11.5.0 cocci
loongarch            randconfig-r2111-20261210    gcc-8.5.0  cocci
loongarch            randconfig-r2302-20261210    clang-19   sparse
loongarch            randconfig-r2302-20261210    gcc-11.5.0 sparse
loongarch            randconfig-r2303-20261210    gcc-11.5.0 sparse
loongarch            randconfig-r2305-20261210    gcc-12     sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261210    gcc-12.5.0
m68k                  randconfig-2000-20261211    gcc-8.5.0
m68k                  randconfig-2001-20261210    gcc-12.5.0
m68k                  randconfig-2001-20261211    gcc-8.5.0
m68k                  randconfig-2200-20261210    gcc-13.5.0 smatch
m68k                  randconfig-2200-20261211    gcc-16.2.0 smatch
m68k                 randconfig-r2100-20261210    gcc-10.5.0 cocci
m68k                 randconfig-r2106-20261210    gcc-8.5.0  cocci
m68k                 randconfig-r2107-20261210    clang-24   cocci
m68k                 randconfig-r2108-20261210    gcc-8.5.0  cocci
m68k                 randconfig-r2110-20261210    gcc-11.5.0 cocci
m68k                 randconfig-r2300-20261210    clang-19   sparse
m68k                 randconfig-r2300-20261210    gcc-16.2.0 sparse
m68k                 randconfig-r2301-20261210    clang-22   sparse
m68k                 randconfig-r2302-20261210    clang-22   sparse
m68k                 randconfig-r2302-20261210    gcc-12     sparse
m68k                 randconfig-r2303-20261210    gcc-16.2.0 sparse
m68k                            virt_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261210    gcc-12.5.0
microblaze            randconfig-2000-20261211    gcc-8.5.0
microblaze            randconfig-2001-20261210    gcc-12.5.0
microblaze            randconfig-2001-20261211    gcc-8.5.0
microblaze            randconfig-2200-20261210    gcc-8.5.0  smatch
microblaze            randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze           randconfig-r2104-20261210    gcc-10.5.0 cocci
microblaze           randconfig-r2109-20261210    clang-20   cocci
microblaze           randconfig-r2109-20261211    clang-17   cocci
microblaze           randconfig-r2110-20261210    gcc-11.5.0 cocci
microblaze           randconfig-r2300-20261210    gcc-11.5.0 sparse
microblaze           randconfig-r2300-20261210    gcc-12     sparse
microblaze           randconfig-r2301-20261210    gcc-12     sparse
microblaze           randconfig-r2305-20261210    gcc-16.2.0 sparse
microblaze           randconfig-r2308-20261210    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    gcc-16.2.0
mips                   cavium_octeon_defconfig    gcc-16.2.0
mips                      cu1000-neo_defconfig    gcc-16.2.0
mips                      cu1830-neo_defconfig    gcc-16.2.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                            gcw0_defconfig    clang-24
mips                            ip28_defconfig    gcc-16.2.0
mips                            ip30_defconfig    clang-24
mips                        lemote2f_defconfig    gcc-16.2.0
mips                           malta_defconfig    gcc-16.2.0
mips                       maltasmvp_defconfig    gcc-16.2.0
mips                   maltasmvp_eva_defconfig    gcc-16.2.0
mips                         omega2p_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261210    gcc-8.5.0
mips                  randconfig-2000-20261211    gcc-15.3.0
mips                  randconfig-2001-20261210    gcc-8.5.0
mips                  randconfig-2001-20261211    gcc-15.3.0
mips                  randconfig-2002-20261210    gcc-8.5.0
mips                  randconfig-2002-20261211    gcc-15.3.0
mips                  randconfig-2200-20261210    gcc-8.5.0  smatch
mips                  randconfig-2200-20261211    clang-24   smatch
mips                 randconfig-r2105-20261210    gcc-16.2.0 cocci
mips                 randconfig-r2109-20261210    gcc-11.5.0 cocci
mips                 randconfig-r2304-20261210    gcc-15.3.0 sparse
mips                 randconfig-r2306-20261210    gcc-16.2.0 sparse
mips                 randconfig-r2310-20261210    gcc-16.2.0 sparse
mips                 randconfig-r2311-20261210    gcc-14     sparse
mips                          rt305x_defconfig    gcc-16.2.0
nios2                          3c120_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-19
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261210    gcc-8.5.0
nios2                 randconfig-2000-20261211    gcc-9.5.0
nios2                 randconfig-2001-20261210    gcc-8.5.0
nios2                 randconfig-2001-20261211    gcc-9.5.0
nios2                 randconfig-2002-20261210    clang-24
nios2                 randconfig-2002-20261211    clang-24
nios2                 randconfig-2003-20261210    clang-24
nios2                 randconfig-2003-20261211    clang-24
nios2                 randconfig-2200-20261210    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261211    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261210    gcc-16.2.0 cocci
nios2                randconfig-r2106-20261210    gcc-9.5.0  cocci
nios2                randconfig-r2110-20261210    clang-20   cocci
nios2                randconfig-r2303-20261210    gcc-11.5.0 sparse
openrisc                          alldefconfig    gcc-16.2.0
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-19
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc                   or1klitex_defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261210    gcc-8.5.0
openrisc              randconfig-2000-20261211    gcc-15.3.0
openrisc              randconfig-2001-20261210    gcc-8.5.0
openrisc              randconfig-2001-20261211    gcc-15.3.0
openrisc              randconfig-2002-20261210    gcc-8.5.0
openrisc              randconfig-2002-20261211    gcc-15.3.0
openrisc              randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc             randconfig-r2101-20261211    clang-24   cocci
openrisc             randconfig-r2108-20261210    clang-20   cocci
openrisc             randconfig-r2111-20261210    clang-24   cocci
openrisc             randconfig-r2300-20261210    gcc-16.2.0 sparse
openrisc             randconfig-r2302-20261210    gcc-11.5.0 sparse
openrisc             randconfig-r2305-20261210    gcc-16.2.0 sparse
openrisc             randconfig-r2308-20261210    gcc-16.2.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-19
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261210    gcc-8.5.0
parisc                randconfig-2000-20261211    gcc-9.5.0
parisc                randconfig-2001-20261210    gcc-8.5.0
parisc                randconfig-2001-20261211    gcc-9.5.0
parisc                randconfig-2002-20261210    gcc-15.3.0
parisc                randconfig-2002-20261211    gcc-10.5.0
parisc                randconfig-2003-20261210    gcc-15.3.0
parisc                randconfig-2003-20261211    gcc-10.5.0
parisc                randconfig-2200-20261210    gcc-8.5.0  smatch
parisc                randconfig-2200-20261211    gcc-15.3.0 smatch
parisc               randconfig-r2103-20261210    clang-18   cocci
parisc               randconfig-r2103-20261210    gcc-10.5.0 cocci
parisc               randconfig-r2104-20261210    clang-24   cocci
parisc               randconfig-r2104-20261211    clang-24   cocci
parisc               randconfig-r2107-20261210    gcc-8.5.0  cocci
parisc               randconfig-r2301-20261210    clang-19   sparse
parisc               randconfig-r2301-20261210    gcc-16.2.0 sparse
parisc               randconfig-r2303-20261210    clang-20   sparse
parisc               randconfig-r2304-20261210    gcc-16.2.0 sparse
parisc               randconfig-r2305-20261210    gcc-11.5.0 sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-19
powerpc                            allnoconfig    clang-24
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                    currituck_defconfig    gcc-16.2.0
powerpc                        ebony_defconfig    gcc-16.2.0
powerpc                       katmai_defconfig    clang-24
powerpc                    motionpro_defconfig    gcc-16.2.0
powerpc                  mpc8315_rdb_defconfig    gcc-16.2.0
powerpc                  mpc832x_rdb_defconfig    gcc-16.2.0
powerpc                  mpc837x_rdb_defconfig    clang-24
powerpc                   mpc885_ads_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261210    gcc-10.5.0
powerpc               randconfig-2000-20261211    gcc-16.2.0
powerpc               randconfig-2001-20261210    gcc-10.5.0
powerpc               randconfig-2001-20261211    gcc-16.2.0
powerpc               randconfig-2002-20261210    gcc-10.5.0
powerpc               randconfig-2002-20261211    gcc-16.2.0
powerpc               randconfig-2003-20261210    gcc-15.3.0
powerpc               randconfig-2003-20261211    gcc-10.5.0
powerpc               randconfig-2004-20261210    gcc-15.3.0
powerpc               randconfig-2004-20261211    gcc-10.5.0
powerpc               randconfig-2200-20261210    clang-17   smatch
powerpc               randconfig-2200-20261210    clang-24   smatch
powerpc               randconfig-2200-20261211    clang-17   smatch
powerpc              randconfig-r2102-20261210    gcc-16.2.0 cocci
powerpc              randconfig-r2105-20261210    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261210    clang-22   cocci
powerpc              randconfig-r2107-20261210    clang-22   cocci
powerpc              randconfig-r2109-20261210    gcc-9.5.0  cocci
powerpc              randconfig-r2111-20261210    clang-20   cocci
powerpc              randconfig-r2111-20261211    clang-17   cocci
powerpc              randconfig-r2307-20261210    gcc-14     sparse
powerpc              randconfig-r2308-20261210    gcc-16.2.0 sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      tqm8560_defconfig    clang-24
powerpc                      tqm8560_defconfig    gcc-16.2.0
powerpc                       tqm8xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261210    gcc-10.5.0
powerpc64             randconfig-2000-20261211    gcc-16.2.0
powerpc64             randconfig-2001-20261210    gcc-10.5.0
powerpc64             randconfig-2001-20261211    gcc-16.2.0
powerpc64             randconfig-2002-20261210    gcc-10.5.0
powerpc64             randconfig-2002-20261211    gcc-16.2.0
powerpc64             randconfig-2003-20261210    gcc-15.3.0
powerpc64             randconfig-2003-20261211    gcc-10.5.0
powerpc64             randconfig-2004-20261210    gcc-15.3.0
powerpc64             randconfig-2004-20261211    gcc-10.5.0
powerpc64             randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64             randconfig-2200-20261211    clang-24   smatch
powerpc64            randconfig-r2101-20261210    gcc-9.5.0  cocci
powerpc64            randconfig-r2103-20261211    clang-24   cocci
powerpc64            randconfig-r2109-20261210    gcc-9.5.0  cocci
powerpc64            randconfig-r2110-20261211    clang-17   cocci
powerpc64            randconfig-r2302-20261210    gcc-15.3.0 sparse
powerpc64            randconfig-r2302-20261210    gcc-16.2.0 sparse
powerpc64            randconfig-r2303-20261210    gcc-15.3.0 sparse
powerpc64            randconfig-r2303-20261210    gcc-16.2.0 sparse
powerpc64            randconfig-r2307-20261210    gcc-16.2.0 sparse
powerpc64            randconfig-r2309-20261210    gcc-16.2.0 sparse
riscv                             alldefconfig    gcc-16.2.0
riscv                              allnoconfig    clang-19
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261210    gcc-13.5.0
riscv                 randconfig-2000-20261211    clang-24
riscv                 randconfig-2001-20261210    gcc-13.5.0
riscv                 randconfig-2001-20261211    clang-24
riscv                 randconfig-2002-20261210    gcc-13.5.0
riscv                 randconfig-2002-20261211    clang-24
riscv                 randconfig-2003-20261210    gcc-13.5.0
riscv                 randconfig-2003-20261211    clang-24
riscv                 randconfig-2004-20261210    gcc-13.5.0
riscv                 randconfig-2004-20261211    clang-24
riscv                 randconfig-2005-20261210    gcc-13.5.0
riscv                 randconfig-2005-20261211    clang-24
riscv                 randconfig-2006-20261210    clang-17
riscv                 randconfig-2006-20261210    clang-24
riscv                 randconfig-2006-20261211    clang-24
riscv                 randconfig-2007-20261210    clang-17
riscv                 randconfig-2007-20261210    clang-24
riscv                 randconfig-2007-20261211    clang-24
riscv                 randconfig-2200-20261210    clang-24   smatch
riscv                 randconfig-2200-20261211    gcc-12.5.0 smatch
riscv                randconfig-r2104-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2105-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2106-20261210    gcc-10.5.0 cocci
riscv                randconfig-r2106-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2300-20261210    clang-22   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-19
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261210    gcc-11.5.0
s390                  randconfig-2000-20261211    gcc-14.4.0
s390                  randconfig-2001-20261210    gcc-11.5.0
s390                  randconfig-2001-20261211    gcc-14.4.0
s390                  randconfig-2002-20261210    gcc-11.5.0
s390                  randconfig-2002-20261211    gcc-14.4.0
s390                  randconfig-2003-20261210    gcc-11.5.0
s390                  randconfig-2003-20261211    gcc-14.4.0
s390                  randconfig-2004-20261210    gcc-11.5.0
s390                  randconfig-2004-20261211    gcc-14.4.0
s390                  randconfig-2005-20261210    gcc-11.5.0
s390                  randconfig-2005-20261211    gcc-14.4.0
s390                  randconfig-2006-20261210    clang-17
s390                  randconfig-2006-20261210    clang-24
s390                  randconfig-2006-20261211    clang-24
s390                  randconfig-2007-20261210    clang-17
s390                  randconfig-2007-20261210    clang-24
s390                  randconfig-2007-20261211    clang-24
s390                  randconfig-2200-20261210    clang-17   smatch
s390                  randconfig-2200-20261210    clang-18   smatch
s390                  randconfig-2200-20261211    gcc-8.5.0  smatch
s390                 randconfig-r2100-20261210    gcc-11.5.0 cocci
s390                 randconfig-r2107-20261210    gcc-9.5.0  cocci
s390                 randconfig-r2108-20261210    clang-24   cocci
s390                 randconfig-r2111-20261210    gcc-11.5.0 cocci
s390                 randconfig-r2301-20261210    gcc-15.3.0 sparse
s390                 randconfig-r2304-20261210    gcc-16.2.0 sparse
s390                 randconfig-r2306-20261210    gcc-14     sparse
s390                 randconfig-r2307-20261210    gcc-16.2.0 sparse
s390                        zfcpdump_defconfig    gcc-16.2.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-19
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261210    gcc-10.5.0
sh                    randconfig-2000-20261211    gcc-16.2.0
sh                    randconfig-2001-20261210    gcc-10.5.0
sh                    randconfig-2001-20261211    gcc-16.2.0
sh                    randconfig-2002-20261210    gcc-10.5.0
sh                    randconfig-2002-20261211    gcc-16.2.0
sh                    randconfig-2003-20261210    gcc-10.5.0
sh                    randconfig-2003-20261211    gcc-16.2.0
sh                    randconfig-2004-20261210    gcc-10.5.0
sh                    randconfig-2004-20261211    gcc-16.2.0
sh                    randconfig-2005-20261210    gcc-10.5.0
sh                    randconfig-2005-20261211    gcc-16.2.0
sh                    randconfig-2006-20261210    clang-17
sh                    randconfig-2006-20261210    clang-24
sh                    randconfig-2006-20261211    clang-24
sh                    randconfig-2007-20261210    clang-17
sh                    randconfig-2007-20261210    clang-24
sh                    randconfig-2007-20261211    clang-24
sh                    randconfig-2200-20261210    gcc-16.2.0 smatch
sh                    randconfig-2200-20261211    gcc-13.5.0 smatch
sh                   randconfig-r2100-20261210    gcc-16.2.0 cocci
sh                   randconfig-r2101-20261210    gcc-11.5.0 cocci
sh                   randconfig-r2102-20261210    clang-24   cocci
sh                   randconfig-r2102-20261210    gcc-12.5.0 cocci
sh                   randconfig-r2103-20261210    gcc-16.2.0 cocci
sh                   randconfig-r2110-20261210    gcc-9.5.0  cocci
sh                   randconfig-r2301-20261210    gcc-11.5.0 sparse
sh                   randconfig-r2307-20261210    gcc-14     sparse
sh                   randconfig-r2309-20261210    gcc-10.5.0 sparse
sh                   randconfig-r2310-20261210    gcc-16.2.0 sparse
sh                   randconfig-r2310-20261211    gcc-10.5.0 sparse
sh                           rsk7264_defconfig    gcc-16.2.0
sh                           rsk7269_defconfig    clang-24
sh                           rsk7269_defconfig    gcc-16.2.0
sh                       rts7751r2d1_defconfig    gcc-16.2.0
sh                           sdk7780_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    gcc-16.2.0
sh                              sh03_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sh                    sh7724_generic_defconfig    gcc-16.2.0
sh                         sh7757lcr_defconfig    gcc-16.2.0
sh                         sh7785lcr_defconfig    gcc-16.2.0
sh                              shx3_defconfig    clang-24
sh                               ul2_defconfig    gcc-16.2.0
sh                           urquell_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-19
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261210    gcc-11.5.0
sparc                 randconfig-2000-20261211    clang-24
sparc                 randconfig-2001-20261210    gcc-11.5.0
sparc                 randconfig-2001-20261211    clang-24
sparc                 randconfig-2002-20261210    clang-17
sparc                 randconfig-2002-20261211    clang-18
sparc                 randconfig-2002-20261211    clang-24
sparc                 randconfig-2003-20261210    clang-17
sparc                 randconfig-2003-20261211    clang-18
sparc                 randconfig-2003-20261211    clang-24
sparc                 randconfig-2200-20261210    gcc-12.5.0 smatch
sparc                 randconfig-2200-20261211    gcc-13.5.0 smatch
sparc                randconfig-r2101-20261210    gcc-10.5.0 cocci
sparc                randconfig-r2104-20261210    gcc-16.2.0 cocci
sparc                randconfig-r2110-20261210    gcc-9.5.0  cocci
sparc                randconfig-r2300-20261210    gcc-15.3.0 sparse
sparc                randconfig-r2303-20261210    clang-22   sparse
sparc                randconfig-r2306-20261210    gcc-16.2.0 sparse
sparc                randconfig-r2308-20261210    gcc-15.3.0 sparse
sparc                randconfig-r2309-20261211    gcc-10.5.0 sparse
sparc                randconfig-r2311-20261210    gcc-16.2.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261210    gcc-11.5.0
sparc64               randconfig-2000-20261211    clang-24
sparc64               randconfig-2001-20261210    gcc-11.5.0
sparc64               randconfig-2001-20261211    clang-24
sparc64               randconfig-2002-20261210    clang-17
sparc64               randconfig-2002-20261211    clang-18
sparc64               randconfig-2002-20261211    clang-24
sparc64               randconfig-2003-20261210    clang-17
sparc64               randconfig-2003-20261211    clang-18
sparc64               randconfig-2003-20261211    clang-24
sparc64               randconfig-2200-20261210    clang-20   smatch
sparc64               randconfig-2200-20261210    clang-24   smatch
sparc64               randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64              randconfig-r2100-20261210    clang-18   cocci
sparc64              randconfig-r2104-20261210    gcc-11.5.0 cocci
sparc64              randconfig-r2104-20261210    gcc-16.2.0 cocci
sparc64              randconfig-r2105-20261210    gcc-10.5.0 cocci
sparc64              randconfig-r2105-20261210    gcc-16.2.0 cocci
sparc64              randconfig-r2105-20261211    clang-24   cocci
sparc64              randconfig-r2108-20261211    clang-17   cocci
sparc64              randconfig-r2110-20261210    clang-22   cocci
sparc64              randconfig-r2300-20261210    gcc-11.5.0 sparse
sparc64              randconfig-r2303-20261210    clang-19   sparse
sparc64              randconfig-r2306-20261210    gcc-15.3.0 sparse
sparc64              randconfig-r2306-20261210    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261210    gcc-10.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-19
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261210    gcc-11.5.0
um                    randconfig-2000-20261211    clang-24
um                    randconfig-2001-20261210    gcc-11.5.0
um                    randconfig-2001-20261211    clang-24
um                    randconfig-2002-20261210    clang-17
um                    randconfig-2002-20261211    clang-18
um                    randconfig-2002-20261211    clang-24
um                    randconfig-2003-20261210    clang-17
um                    randconfig-2003-20261211    clang-18
um                    randconfig-2003-20261211    clang-24
um                    randconfig-2200-20261210    clang-21   smatch
um                    randconfig-2200-20261210    clang-24   smatch
um                    randconfig-2200-20261211    gcc-14     smatch
um                   randconfig-r2101-20261210    gcc-8.5.0  cocci
um                   randconfig-r2102-20261210    gcc-11.5.0 cocci
um                   randconfig-r2102-20261210    gcc-9.5.0  cocci
um                   randconfig-r2102-20261211    clang-24   cocci
um                   randconfig-r2103-20261210    gcc-11.5.0 cocci
um                   randconfig-r2104-20261210    gcc-8.5.0  cocci
um                   randconfig-r2105-20261210    clang-24   cocci
um                   randconfig-r2106-20261210    gcc-11.5.0 cocci
um                   randconfig-r2107-20261210    clang-20   cocci
um                   randconfig-r2109-20261210    gcc-8.5.0  cocci
um                   randconfig-r2111-20261210    gcc-9.5.0  cocci
um                   randconfig-r2306-20261210    gcc-16.2.0 sparse
um                   randconfig-r2309-20261210    gcc-14     sparse
um                   randconfig-r2310-20261210    gcc-14     sparse
um                   randconfig-r2311-20261210    gcc-14     sparse
um                   randconfig-r2311-20261210    gcc-15.3.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-19
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261211    gcc-14
x86_64      buildonly-randconfig-1001-20261211    gcc-14
x86_64      buildonly-randconfig-1002-20261211    gcc-14
x86_64      buildonly-randconfig-1003-20261211    gcc-14
x86_64      buildonly-randconfig-1004-20261211    gcc-14
x86_64      buildonly-randconfig-1005-20261211    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261210    gcc-14
x86_64                randconfig-2000-20261211    gcc-14
x86_64                randconfig-2001-20261210    gcc-14
x86_64                randconfig-2001-20261211    gcc-14
x86_64                randconfig-2002-20261210    gcc-14
x86_64                randconfig-2002-20261211    gcc-14
x86_64                randconfig-2003-20261210    gcc-14
x86_64                randconfig-2003-20261211    gcc-14
x86_64                randconfig-2004-20261210    gcc-14
x86_64                randconfig-2004-20261211    gcc-14
x86_64                randconfig-2005-20261210    gcc-14
x86_64                randconfig-2005-20261211    gcc-14
x86_64                randconfig-2006-20261210    clang-22
x86_64                randconfig-2006-20261210    clang-23
x86_64                randconfig-2006-20261211    clang-22
x86_64                randconfig-2007-20261210    clang-22
x86_64                randconfig-2007-20261210    clang-23
x86_64                randconfig-2007-20261211    clang-22
x86_64                randconfig-2008-20261210    clang-22
x86_64                randconfig-2008-20261210    clang-23
x86_64                randconfig-2008-20261211    clang-22
x86_64                randconfig-2009-20261210    clang-22
x86_64                randconfig-2009-20261210    clang-23
x86_64                randconfig-2009-20261211    clang-22
x86_64                randconfig-2010-20261210    clang-22
x86_64                randconfig-2010-20261210    clang-23
x86_64                randconfig-2010-20261211    clang-22
x86_64                randconfig-2011-20261210    clang-22
x86_64                randconfig-2011-20261210    clang-23
x86_64                randconfig-2011-20261211    clang-22
x86_64                randconfig-2100-20261210    clang-22   cocci
x86_64                randconfig-2100-20261210    clang-23   cocci
x86_64                randconfig-2100-20261211    gcc-14     cocci
x86_64                randconfig-2101-20261210    clang-22   cocci
x86_64                randconfig-2101-20261210    clang-23   cocci
x86_64                randconfig-2101-20261211    gcc-14     cocci
x86_64                randconfig-2102-20261210    clang-22   cocci
x86_64                randconfig-2102-20261210    clang-23   cocci
x86_64                randconfig-2102-20261211    gcc-14     cocci
x86_64                randconfig-2103-20261210    clang-22   cocci
x86_64                randconfig-2103-20261210    clang-23   cocci
x86_64                randconfig-2103-20261211    gcc-14     cocci
x86_64                randconfig-2104-20261210    clang-22   cocci
x86_64                randconfig-2104-20261210    clang-23   cocci
x86_64                randconfig-2104-20261211    gcc-14     cocci
x86_64                randconfig-2105-20261210    clang-22   cocci
x86_64                randconfig-2105-20261210    clang-23   cocci
x86_64                randconfig-2105-20261211    gcc-14     cocci
x86_64                randconfig-2200-20261210    gcc-14     smatch
x86_64                randconfig-2200-20261211    gcc-14     smatch
x86_64                randconfig-2300-20261210    gcc-14     sparse
x86_64                randconfig-2300-20261211    gcc-14     sparse
x86_64                randconfig-2301-20261210    gcc-14     sparse
x86_64                randconfig-2301-20261211    gcc-14     sparse
x86_64                randconfig-2302-20261210    gcc-14     sparse
x86_64                randconfig-2302-20261211    gcc-14     sparse
x86_64               randconfig-r2100-20261210    gcc-8.5.0  cocci
x86_64               randconfig-r2101-20261210    clang-18   cocci
x86_64               randconfig-r2103-20261210    gcc-12.5.0 cocci
x86_64               randconfig-r2103-20261210    gcc-9.5.0  cocci
x86_64               randconfig-r2104-20261210    gcc-12.5.0 cocci
x86_64               randconfig-r2111-20261210    clang-22   cocci
x86_64               randconfig-r2301-20261210    gcc-16.2.0 sparse
x86_64               randconfig-r2304-20261210    gcc-12     sparse
x86_64               randconfig-r2305-20261210    clang-22   sparse
x86_64               randconfig-r2305-20261210    gcc-15.3.0 sparse
x86_64               randconfig-r2307-20261210    gcc-16.2.0 sparse
x86_64               randconfig-r2308-20261210    gcc-14     sparse
x86_64               randconfig-r2311-20261211    gcc-10.5.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    clang-23
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    clang-23
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    clang-23
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-19
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   cadence_csp_defconfig    gcc-16.2.0
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-2000-20261210    gcc-16.2.0
xtensa                randconfig-2000-20261211    gcc-11.5.0
xtensa                randconfig-2001-20261210    gcc-16.2.0
xtensa                randconfig-2001-20261211    gcc-11.5.0
xtensa                randconfig-2002-20261210    clang-17
xtensa                randconfig-2002-20261211    clang-18
xtensa                randconfig-2002-20261211    clang-24
xtensa                randconfig-2003-20261210    clang-17
xtensa                randconfig-2003-20261211    clang-18
xtensa                randconfig-2003-20261211    clang-24
xtensa                randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa               randconfig-r2100-20261210    gcc-12.5.0 cocci
xtensa               randconfig-r2107-20261210    gcc-10.5.0 cocci
xtensa               randconfig-r2108-20261210    gcc-11.5.0 cocci
xtensa               randconfig-r2306-20261210    gcc-10.5.0 sparse
xtensa               randconfig-r2307-20261210    gcc-15.3.0 sparse
xtensa               randconfig-r2308-20261210    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

