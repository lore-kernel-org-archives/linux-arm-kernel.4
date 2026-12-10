Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7B5606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TPJoF6ZQ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CY48zBtF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VjuMjHvW/NBaRlzTSTZ93iEzA/uc89ga9SBdagDc82Y=; b=TPJoF6ZQXcSAx1sD0DhlLqrgI5
	WEqJE/BaaUyaCS9iKFHYIUr33tZPBPj1B1BIDNV5M9++EGuQWXVhpRLZxgNXx3pvn8M8DsRxw6yaA
	Upk1hia6lOcF8Y5KqF//9vOYe1ga8hAQO3LwrVc2452M4bQcV5zlKXUhEI2TaT/3N1u69tAp8RM40
	fCCdCdWgizjwts/Fb0n3jaEBio9zLNGAqGPBOllqk5Xec0IMi9vf0k6co9Z22LutYmkssfCMoxP6m
	1Gb8M3Xd2ZycMSy07zKhGufAcMPvdR/Ad1vblQrYbCbWkBZNJXkjs5d0EgiiClF+XXZ8QZt61f3kw
	lEA9NXmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZEj-0000000E6Mx-0jbS;
	Thu, 10 Dec 2026 08:10:45 +0000
Received: from mgamail.intel.com ([198.175.65.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZEg-0000000E6Me-2flU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:10:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796890242; x=1828426242;
  h=date:from:to:cc:subject:message-id;
  bh=VjuMjHvW/NBaRlzTSTZ93iEzA/uc89ga9SBdagDc82Y=;
  b=CY48zBtFnwFEw+JnAm12ptt2LdLhY+7pqkErRhjEbehuizmitqVOYFlG
   wiYCoQkrajaFxaiLvXqWhlUgSPXkyGTpXspGzH7q/yIcQ344I9aXpfLEC
   vqmeP+zoV+Poc0PR0TzFp6fFtqTThQt3zB9d2i12+m+470uTzjP4/FoVi
   q6sv57x1xmlpALiRHbvCEhJMZ9AOysIAZsv4fxHHJ2tralMinXZ40diO6
   3zDy5x78uwgBBUY6BDW6X818s7hXU/dLjaWryCFwx+ZU3Ehpa94Gy2HXR
   Hqc5yn3UX/LIfvFutODc/wz9OUzKYHr1RLXp2nkm0pvxwsLgpESNgQOWd
   g==;
X-CSE-ConnectionGUID: /1woJ3UvQbmQwSl0ib92bg==
X-CSE-MsgGUID: z4SW1/x1RdKuGgU/AGnLuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5821969"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5821969"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:10:41 -0800
X-CSE-ConnectionGUID: edQLViseT2OEwCDTHV9AfQ==
X-CSE-MsgGUID: dpTiP1PqSXGRotKDyB38xA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15722576"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 10 Dec 2026 00:10:39 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbZEb-000000005Ch-0l43;
	Thu, 10 Dec 2026 08:10:37 +0000
Date: Thu, 10 Dec 2026 16:10:31 +0800
From: kernel test robot <lkp@intel.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, arm@kernel.org
Subject: [soc:soc:dt] BUILD SUCCESS
 1cf198e824ce7c468b050a9bce25faa146a60199
Message-ID: <20261210161031.k5w7REkg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_001042_881659_091596AA 
X-CRM114-Status: UNSURE (   4.72  )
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git soc/dt
branch HEAD: 1cf198e824ce7c468b050a9bce25faa146a60199  arm64: dts: mediatek: Correct white-space style

elapsed time: 1102m

configs tested: 633
configs skipped: 285

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261209    gcc-16.2.0
alpha        randconfig-2000-20261210    gcc-12.5.0
alpha        randconfig-2001-20261209    gcc-16.2.0
alpha        randconfig-2001-20261210    gcc-12.5.0
alpha        randconfig-2200-20261209    gcc-8.5.0  smatch
alpha       randconfig-r2102-20261209    gcc-16.2.0 cocci
alpha       randconfig-r2102-20261209    gcc-8.5.0  cocci
alpha       randconfig-r2106-20261209    gcc-16.2.0 cocci
alpha       randconfig-r2300-20261209    gcc-15.3.0 sparse
alpha       randconfig-r2302-20261209    gcc-15.3.0 sparse
alpha       randconfig-r2304-20261209    clang-24   sparse
arc                      allmodconfig    gcc-16.2.0
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                      allyesconfig    gcc-16.2.0
arc                  axs103_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261209    gcc-8.5.0
arc          randconfig-2000-20261210    gcc-16.2.0
arc          randconfig-2001-20261209    gcc-8.5.0
arc          randconfig-2001-20261210    gcc-16.2.0
arc          randconfig-2002-20261209    gcc-8.5.0
arc          randconfig-2002-20261210    gcc-16.2.0
arc          randconfig-2003-20261209    gcc-8.5.0
arc          randconfig-2003-20261210    gcc-16.2.0
arc          randconfig-2004-20261209    gcc-8.5.0
arc          randconfig-2004-20261210    gcc-16.2.0
arc          randconfig-2005-20261209    gcc-8.5.0
arc          randconfig-2005-20261210    gcc-16.2.0
arc          randconfig-2006-20261209    gcc-8.5.0
arc          randconfig-2006-20261210    gcc-16.2.0
arc          randconfig-2007-20261209    gcc-8.5.0
arc          randconfig-2007-20261210    gcc-16.2.0
arc          randconfig-2200-20261209    gcc-8.5.0  smatch
arc         randconfig-r2103-20261209    gcc-11.5.0 cocci
arc         randconfig-r2104-20261209    gcc-12.5.0 cocci
arc         randconfig-r2105-20261209    gcc-8.5.0  cocci
arc         randconfig-r2106-20261209    clang-17   cocci
arc         randconfig-r2111-20261209    gcc-14.4.0 cocci
arc            vdk_hs38_smp_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                 at91_dt_defconfig    clang-17
arm                 axm55xx_defconfig    gcc-16.2.0
arm             davinci_all_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    gcc-11.5.0
arm                mvebu_v7_defconfig    gcc-11.5.0
arm                neponset_defconfig    gcc-16.2.0
arm                    qcom_defconfig    clang-17
arm          randconfig-2000-20261209    clang-17
arm          randconfig-2000-20261209    clang-24
arm          randconfig-2001-20261209    clang-17
arm          randconfig-2001-20261209    clang-24
arm          randconfig-2002-20261209    clang-17
arm          randconfig-2002-20261209    clang-24
arm          randconfig-2003-20261209    gcc-8.5.0
arm          randconfig-2003-20261210    gcc-16.2.0
arm          randconfig-2004-20261209    gcc-8.5.0
arm          randconfig-2004-20261210    gcc-16.2.0
arm          randconfig-2005-20261209    gcc-8.5.0
arm          randconfig-2005-20261210    gcc-16.2.0
arm          randconfig-2006-20261209    gcc-8.5.0
arm          randconfig-2006-20261210    gcc-16.2.0
arm          randconfig-2200-20261209    gcc-10.5.0 smatch
arm         randconfig-r2100-20261209    gcc-8.5.0  cocci
arm         randconfig-r2103-20261209    gcc-8.5.0  cocci
arm         randconfig-r2104-20261209    gcc-16.2.0 cocci
arm         randconfig-r2105-20261209    gcc-8.5.0  cocci
arm         randconfig-r2107-20261209    clang-18   cocci
arm         randconfig-r2107-20261209    clang-19   cocci
arm         randconfig-r2108-20261209    clang-17   cocci
arm         randconfig-r2108-20261209    clang-19   cocci
arm         randconfig-r2108-20261209    gcc-14.4.0 cocci
arm         randconfig-r2108-20261209    gcc-16.2.0 cocci
arm         randconfig-r2109-20261209    clang-19   cocci
arm         randconfig-r2304-20261209    gcc-16.2.0 sparse
arm         randconfig-r2310-20261209    gcc-10.5.0 sparse
arm         randconfig-r2311-20261209    gcc-14     sparse
arm                   u8500_defconfig    gcc-16.2.0
arm                vexpress_defconfig    gcc-16.2.0
arm                 wpcm450_defconfig    gcc-16.2.0
arm64                    allmodconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261209    clang-17
arm64        randconfig-2000-20261209    clang-24
arm64        randconfig-2001-20261209    clang-17
arm64        randconfig-2001-20261209    clang-24
arm64        randconfig-2002-20261209    clang-17
arm64        randconfig-2002-20261209    clang-24
arm64        randconfig-2003-20261209    gcc-11.5.0
arm64        randconfig-2004-20261209    gcc-11.5.0
arm64        randconfig-2005-20261209    gcc-11.5.0
arm64        randconfig-2006-20261209    gcc-11.5.0
arm64        randconfig-2200-20261209    clang-17   smatch
arm64        randconfig-2200-20261209    clang-24   smatch
arm64        randconfig-2200-20261210    gcc-8.5.0  smatch
arm64       randconfig-r2104-20261209    gcc-11.5.0 cocci
arm64       randconfig-r2104-20261209    gcc-8.5.0  cocci
arm64       randconfig-r2107-20261209    gcc-9.5.0  cocci
arm64       randconfig-r2110-20261209    clang-17   cocci
arm64       randconfig-r2306-20261209    gcc-10.5.0 sparse
arm64       randconfig-r2306-20261209    gcc-14     sparse
arm64       randconfig-r2309-20261209    gcc-14     sparse
arm64       randconfig-r2311-20261209    gcc-14     sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261209    clang-24
csky         randconfig-2001-20261209    clang-24
csky         randconfig-2002-20261209    gcc-11.5.0
csky         randconfig-2003-20261209    gcc-11.5.0
csky         randconfig-2200-20261209    gcc-12.5.0 smatch
csky        randconfig-r2101-20261209    gcc-16.2.0 cocci
csky        randconfig-r2102-20261209    gcc-8.5.0  cocci
csky        randconfig-r2105-20261209    gcc-8.5.0  cocci
csky        randconfig-r2107-20261209    clang-17   cocci
csky        randconfig-r2108-20261209    gcc-15.3.0 cocci
csky        randconfig-r2109-20261209    gcc-16.2.0 cocci
csky        randconfig-r2111-20261209    clang-19   cocci
csky        randconfig-r2111-20261209    gcc-14.4.0 cocci
csky        randconfig-r2311-20261209    gcc-14     sparse
hexagon                  allmodconfig    gcc-16.2.0
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261209    clang-24
hexagon      randconfig-2001-20261209    clang-24
hexagon      randconfig-2002-20261209    gcc-11.5.0
hexagon      randconfig-2003-20261209    gcc-11.5.0
hexagon      randconfig-2200-20261209    clang-24   smatch
hexagon     randconfig-r2100-20261209    gcc-16.2.0 cocci
hexagon     randconfig-r2101-20261209    clang-24   cocci
hexagon     randconfig-r2104-20261209    clang-22   cocci
hexagon     randconfig-r2106-20261209    gcc-10.5.0 cocci
hexagon     randconfig-r2109-20261209    clang-18   cocci
hexagon     randconfig-r2305-20261209    clang-24   sparse
i386                     allmodconfig    clang-22
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    clang-22
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261209    clang-22
i386         randconfig-2001-20261209    clang-22
i386         randconfig-2002-20261209    clang-22
i386         randconfig-2003-20261209    clang-22
i386         randconfig-2004-20261209    clang-22
i386         randconfig-2005-20261209    clang-22
i386         randconfig-2006-20261209    gcc-14
i386         randconfig-2006-20261210    gcc-14
i386         randconfig-2007-20261209    gcc-14
i386         randconfig-2007-20261210    gcc-14
i386         randconfig-2008-20261209    gcc-14
i386         randconfig-2008-20261210    gcc-14
i386         randconfig-2009-20261209    gcc-14
i386         randconfig-2009-20261210    gcc-14
i386         randconfig-2010-20261209    gcc-14
i386         randconfig-2010-20261210    gcc-14
i386         randconfig-2011-20261209    gcc-14
i386         randconfig-2011-20261210    gcc-14
i386         randconfig-2012-20261209    gcc-14
i386         randconfig-2012-20261210    gcc-14
i386         randconfig-2100-20261209    clang-22   cocci
i386         randconfig-2100-20261209    clang-23   cocci
i386         randconfig-2101-20261209    clang-22   cocci
i386         randconfig-2101-20261209    clang-23   cocci
i386         randconfig-2102-20261209    clang-22   cocci
i386         randconfig-2102-20261209    clang-23   cocci
i386         randconfig-2103-20261209    clang-22   cocci
i386         randconfig-2103-20261209    clang-23   cocci
i386         randconfig-2104-20261209    clang-22   cocci
i386         randconfig-2104-20261209    clang-23   cocci
i386         randconfig-2105-20261209    clang-22   cocci
i386         randconfig-2105-20261209    clang-23   cocci
i386         randconfig-2200-20261209    gcc-14     smatch
i386         randconfig-2300-20261209    clang-22   sparse
i386         randconfig-2300-20261209    clang-23   sparse
i386         randconfig-2301-20261209    clang-22   sparse
i386         randconfig-2301-20261209    clang-23   sparse
i386         randconfig-2302-20261209    clang-22   sparse
i386         randconfig-2302-20261209    clang-23   sparse
i386        randconfig-r2101-20261209    clang-22   cocci
i386        randconfig-r2101-20261209    gcc-8.5.0  cocci
i386        randconfig-r2102-20261209    gcc-14     cocci
i386        randconfig-r2103-20261209    gcc-14     cocci
i386        randconfig-r2105-20261209    gcc-16.2.0 cocci
i386        randconfig-r2108-20261209    clang-18   cocci
i386        randconfig-r2110-20261209    gcc-10.5.0 cocci
i386        randconfig-r2300-20261209    gcc-14     sparse
i386        randconfig-r2300-20261209    gcc-16.2.0 sparse
loongarch                alldefconfig    clang-17
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261209    clang-18
loongarch    randconfig-2000-20261209    clang-19
loongarch    randconfig-2001-20261209    clang-18
loongarch    randconfig-2001-20261209    clang-19
loongarch    randconfig-2002-20261209    gcc-11.5.0
loongarch    randconfig-2003-20261209    gcc-11.5.0
loongarch    randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch   randconfig-r2101-20261209    gcc-14     cocci
loongarch   randconfig-r2101-20261209    gcc-8.5.0  cocci
loongarch   randconfig-r2103-20261209    clang-24   cocci
loongarch   randconfig-r2106-20261209    clang-19   cocci
loongarch   randconfig-r2106-20261209    gcc-14.4.0 cocci
loongarch   randconfig-r2109-20261209    gcc-14.4.0 cocci
loongarch   randconfig-r2111-20261209    gcc-15.3.0 cocci
loongarch   randconfig-r2111-20261209    gcc-9.5.0  cocci
loongarch   randconfig-r2300-20261209    gcc-15.3.0 sparse
loongarch   randconfig-r2301-20261209    gcc-15.3.0 sparse
loongarch   randconfig-r2306-20261209    clang-19   sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    gcc-16.2.0
m68k                 amcore_defconfig    gcc-16.2.0
m68k                  atari_defconfig    gcc-11.5.0
m68k                        defconfig    clang-22
m68k                        defconfig    clang-24
m68k               m5275evb_defconfig    gcc-16.2.0
m68k                    q40_defconfig    clang-17
m68k                    q40_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261209    gcc-16.2.0
m68k         randconfig-2000-20261210    gcc-12.5.0
m68k         randconfig-2001-20261209    gcc-16.2.0
m68k         randconfig-2001-20261210    gcc-12.5.0
m68k         randconfig-2200-20261209    gcc-8.5.0  smatch
m68k        randconfig-r2101-20261209    gcc-12.5.0 cocci
m68k        randconfig-r2103-20261209    gcc-12.5.0 cocci
m68k        randconfig-r2107-20261209    gcc-14.4.0 cocci
m68k        randconfig-r2107-20261209    gcc-8.5.0  cocci
m68k        randconfig-r2110-20261209    gcc-9.5.0  cocci
m68k        randconfig-r2111-20261209    gcc-16.2.0 cocci
m68k        randconfig-r2307-20261209    gcc-14     sparse
m68k                stmark2_defconfig    gcc-16.2.0
m68k                   sun3_defconfig    gcc-11.5.0
microblaze               alldefconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    clang-22
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261209    gcc-16.2.0
microblaze   randconfig-2000-20261210    gcc-12.5.0
microblaze   randconfig-2001-20261209    gcc-16.2.0
microblaze   randconfig-2001-20261210    gcc-12.5.0
microblaze   randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze  randconfig-r2104-20261209    gcc-8.5.0  cocci
microblaze  randconfig-r2107-20261209    gcc-10.5.0 cocci
microblaze  randconfig-r2305-20261209    gcc-15.3.0 sparse
microblaze  randconfig-r2308-20261209    gcc-14     sparse
microblaze  randconfig-r2309-20261209    gcc-10.5.0 sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                 bigsur_defconfig    gcc-16.2.0
mips               bmips_be_defconfig    gcc-16.2.0
mips                   ci20_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips                  eyeq6_defconfig    gcc-11.5.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips              loongson1_defconfig    gcc-16.2.0
mips                   mtx1_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-11.5.0
mips                qi_lb60_defconfig    gcc-11.5.0
mips         randconfig-2000-20261209    gcc-10.5.0
mips         randconfig-2000-20261210    gcc-8.5.0
mips         randconfig-2001-20261209    gcc-10.5.0
mips         randconfig-2001-20261210    gcc-8.5.0
mips         randconfig-2002-20261209    gcc-10.5.0
mips         randconfig-2002-20261210    gcc-8.5.0
mips         randconfig-2200-20261209    clang-17   smatch
mips         randconfig-2200-20261210    gcc-8.5.0  smatch
mips        randconfig-r2100-20261209    gcc-8.5.0  cocci
mips        randconfig-r2101-20261209    gcc-8.5.0  cocci
mips        randconfig-r2103-20261209    gcc-16.2.0 cocci
mips        randconfig-r2109-20261209    gcc-8.5.0  cocci
mips        randconfig-r2302-20261209    gcc-8.5.0  sparse
mips        randconfig-r2307-20261209    clang-19   sparse
mips        randconfig-r2308-20261209    gcc-14     sparse
mips        randconfig-r2309-20261209    gcc-14     sparse
mips        randconfig-r2310-20261209    gcc-14     sparse
mips                  rb532_defconfig    clang-17
mips                   rs90_defconfig    gcc-16.2.0
nios2                    alldefconfig    gcc-11.5.0
nios2                    allmodconfig    clang-20
nios2                     allnoconfig    clang-19
nios2                     allnoconfig    clang-24
nios2                       defconfig    clang-22
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261209    clang-18
nios2        randconfig-2000-20261209    clang-19
nios2        randconfig-2001-20261209    clang-18
nios2        randconfig-2001-20261209    clang-19
nios2        randconfig-2002-20261209    gcc-11.5.0
nios2        randconfig-2003-20261209    gcc-11.5.0
nios2        randconfig-2200-20261209    gcc-8.5.0  smatch
nios2       randconfig-r2100-20261209    gcc-14     cocci
nios2       randconfig-r2100-20261209    gcc-8.5.0  cocci
nios2       randconfig-r2102-20261209    gcc-11.5.0 cocci
nios2       randconfig-r2103-20261209    gcc-8.5.0  cocci
nios2       randconfig-r2105-20261209    gcc-12.5.0 cocci
nios2       randconfig-r2106-20261209    gcc-8.5.0  cocci
nios2       randconfig-r2107-20261209    gcc-16.2.0 cocci
nios2       randconfig-r2311-20261209    gcc-10.5.0 sparse
openrisc                 allmodconfig    clang-20
openrisc                  allnoconfig    clang-19
openrisc                  allnoconfig    clang-24
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261209    gcc-10.5.0
openrisc     randconfig-2000-20261210    gcc-8.5.0
openrisc     randconfig-2001-20261209    gcc-10.5.0
openrisc     randconfig-2001-20261210    gcc-8.5.0
openrisc     randconfig-2002-20261209    gcc-10.5.0
openrisc     randconfig-2002-20261210    gcc-8.5.0
openrisc     randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc    randconfig-r2100-20261209    gcc-16.2.0 cocci
openrisc    randconfig-r2104-20261209    gcc-16.2.0 cocci
openrisc    randconfig-r2106-20261209    gcc-9.5.0  cocci
openrisc    randconfig-r2110-20261209    gcc-16.2.0 cocci
openrisc    randconfig-r2111-20261209    clang-18   cocci
openrisc    randconfig-r2302-20261209    clang-24   sparse
openrisc    randconfig-r2309-20261209    gcc-14     sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    clang-19
parisc                    allnoconfig    clang-24
parisc                   allyesconfig    clang-17
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261209    clang-18
parisc       randconfig-2000-20261209    clang-19
parisc       randconfig-2001-20261209    clang-18
parisc       randconfig-2001-20261209    clang-19
parisc       randconfig-2002-20261209    gcc-12.5.0
parisc       randconfig-2003-20261209    gcc-12.5.0
parisc       randconfig-2200-20261209    gcc-8.5.0  smatch
parisc      randconfig-r2100-20261209    gcc-8.5.0  cocci
parisc      randconfig-r2101-20261209    gcc-8.5.0  cocci
parisc      randconfig-r2104-20261209    gcc-14     cocci
parisc      randconfig-r2104-20261209    gcc-8.5.0  cocci
parisc      randconfig-r2106-20261209    clang-18   cocci
parisc      randconfig-r2110-20261209    gcc-14.4.0 cocci
parisc      randconfig-r2110-20261209    gcc-8.5.0  cocci
parisc      randconfig-r2301-20261209    gcc-15.3.0 sparse
parisc64                    defconfig    clang-22
parisc64                    defconfig    clang-24
powerpc             akebono_defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    clang-19
powerpc                   allnoconfig    clang-24
powerpc           bluestone_defconfig    gcc-16.2.0
powerpc              cm5200_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-11.5.0
powerpc           lite5200b_defconfig    gcc-16.2.0
powerpc           microwatt_defconfig    gcc-16.2.0
powerpc         mpc8313_rdb_defconfig    gcc-16.2.0
powerpc         mpc834x_itx_defconfig    gcc-16.2.0
powerpc         mpc836x_rdk_defconfig    clang-17
powerpc          mpc866_ads_defconfig    gcc-16.2.0
powerpc            mvme5100_defconfig    gcc-16.2.0
powerpc              ppc6xx_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261209    gcc-13.5.0
powerpc      randconfig-2001-20261209    gcc-13.5.0
powerpc      randconfig-2002-20261209    gcc-13.5.0
powerpc      randconfig-2003-20261209    gcc-12.5.0
powerpc      randconfig-2004-20261209    gcc-12.5.0
powerpc      randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc     randconfig-r2104-20261209    gcc-8.5.0  cocci
powerpc     randconfig-r2105-20261209    gcc-16.2.0 cocci
powerpc     randconfig-r2109-20261209    clang-17   cocci
powerpc     randconfig-r2109-20261209    gcc-14.4.0 cocci
powerpc     randconfig-r2110-20261209    clang-19   cocci
powerpc     randconfig-r2110-20261209    gcc-15.3.0 cocci
powerpc     randconfig-r2300-20261209    clang-24   sparse
powerpc     randconfig-r2303-20261209    gcc-15.3.0 sparse
powerpc     randconfig-r2304-20261209    gcc-14     sparse
powerpc     randconfig-r2305-20261209    gcc-14     sparse
powerpc     randconfig-r2309-20261209    gcc-14     sparse
powerpc             redwood_defconfig    gcc-11.5.0
powerpc             redwood_defconfig    gcc-16.2.0
powerpc             tqm8548_defconfig    gcc-11.5.0
powerpc             tqm8555_defconfig    gcc-16.2.0
powerpc         xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64                alldefconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261209    gcc-13.5.0
powerpc64    randconfig-2001-20261209    gcc-13.5.0
powerpc64    randconfig-2002-20261209    gcc-13.5.0
powerpc64    randconfig-2003-20261209    gcc-12.5.0
powerpc64    randconfig-2004-20261209    gcc-12.5.0
powerpc64    randconfig-2200-20261209    clang-22   smatch
powerpc64    randconfig-2200-20261209    clang-24   smatch
powerpc64   randconfig-r2103-20261209    clang-22   cocci
powerpc64   randconfig-r2103-20261209    gcc-16.2.0 cocci
powerpc64   randconfig-r2103-20261209    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261209    gcc-10.5.0 cocci
powerpc64   randconfig-r2305-20261209    gcc-16.2.0 sparse
powerpc64   randconfig-r2306-20261209    gcc-14     sparse
powerpc64   randconfig-r2308-20261209    gcc-10.5.0 sparse
powerpc64   randconfig-r2311-20261209    gcc-14     sparse
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    clang-19
riscv                     allnoconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261209    clang-24
riscv        randconfig-2001-20261209    clang-24
riscv        randconfig-2002-20261209    clang-24
riscv        randconfig-2003-20261209    clang-24
riscv        randconfig-2004-20261209    clang-24
riscv        randconfig-2005-20261209    clang-24
riscv        randconfig-2006-20261209    gcc-16.2.0
riscv        randconfig-2006-20261210    clang-24
riscv        randconfig-2007-20261209    gcc-16.2.0
riscv        randconfig-2007-20261210    clang-24
riscv        randconfig-2200-20261209    clang-17   smatch
riscv        randconfig-2200-20261209    clang-24   smatch
riscv        randconfig-2200-20261210    clang-24   smatch
riscv       randconfig-r2102-20261209    gcc-12.5.0 cocci
riscv       randconfig-r2301-20261209    clang-24   sparse
riscv       randconfig-r2307-20261209    gcc-14     sparse
riscv       randconfig-r2308-20261209    gcc-14     sparse
s390                     allmodconfig    clang-17
s390                      allnoconfig    clang-19
s390                      allnoconfig    clang-24
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261209    gcc-13.5.0
s390         randconfig-2001-20261209    gcc-13.5.0
s390         randconfig-2002-20261209    gcc-13.5.0
s390         randconfig-2003-20261209    gcc-13.5.0
s390         randconfig-2004-20261209    gcc-13.5.0
s390         randconfig-2005-20261209    gcc-13.5.0
s390         randconfig-2006-20261209    gcc-16.2.0
s390         randconfig-2006-20261210    clang-24
s390         randconfig-2007-20261209    gcc-16.2.0
s390         randconfig-2007-20261210    clang-24
s390         randconfig-2200-20261209    clang-24   smatch
s390        randconfig-r2105-20261209    gcc-14     cocci
s390        randconfig-r2108-20261209    gcc-9.5.0  cocci
s390        randconfig-r2110-20261209    gcc-14.4.0 cocci
s390        randconfig-r2111-20261209    gcc-8.5.0  cocci
s390        randconfig-r2301-20261209    gcc-14     sparse
s390        randconfig-r2302-20261209    gcc-15.3.0 sparse
s390        randconfig-r2303-20261209    gcc-15.3.0 sparse
sh                       allmodconfig    gcc-16.2.0
sh                        allnoconfig    clang-19
sh                        allnoconfig    clang-24
sh                       allyesconfig    clang-17
sh                 ap325rxa_defconfig    gcc-16.2.0
sh                apsh4ad0a_defconfig    gcc-16.2.0
sh                          defconfig    gcc-14
sh                 ecovec24_defconfig    gcc-11.5.0
sh                       j2_defconfig    gcc-16.2.0
sh           randconfig-2000-20261209    gcc-14.4.0
sh           randconfig-2000-20261210    gcc-10.5.0
sh           randconfig-2001-20261209    gcc-14.4.0
sh           randconfig-2001-20261210    gcc-10.5.0
sh           randconfig-2002-20261209    gcc-14.4.0
sh           randconfig-2002-20261210    gcc-10.5.0
sh           randconfig-2003-20261209    gcc-14.4.0
sh           randconfig-2003-20261210    gcc-10.5.0
sh           randconfig-2004-20261209    gcc-14.4.0
sh           randconfig-2004-20261210    gcc-10.5.0
sh           randconfig-2005-20261209    gcc-14.4.0
sh           randconfig-2005-20261210    gcc-10.5.0
sh           randconfig-2006-20261209    gcc-16.2.0
sh           randconfig-2006-20261210    clang-24
sh           randconfig-2007-20261209    gcc-16.2.0
sh           randconfig-2007-20261210    clang-24
sh           randconfig-2200-20261209    gcc-12.5.0 smatch
sh          randconfig-r2102-20261209    gcc-8.5.0  cocci
sh          randconfig-r2302-20261209    gcc-16.2.0 sparse
sh          randconfig-r2310-20261209    gcc-14     sparse
sh                  rsk7201_defconfig    gcc-16.2.0
sh           rts7751r2dplus_defconfig    gcc-16.2.0
sh                  sdk7780_defconfig    clang-17
sh                   se7206_defconfig    gcc-16.2.0
sh                   se7343_defconfig    clang-17
sh                   se7780_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-11.5.0
sh           sh7724_generic_defconfig    gcc-16.2.0
sh                sh7757lcr_defconfig    gcc-16.2.0
sh                sh7785lcr_defconfig    gcc-16.2.0
sh                      ul2_defconfig    gcc-11.5.0
sparc                     allnoconfig    clang-19
sparc                     allnoconfig    clang-24
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261209    gcc-14
sparc        randconfig-2001-20261209    gcc-14
sparc        randconfig-2002-20261209    gcc-10.5.0
sparc        randconfig-2002-20261210    clang-17
sparc        randconfig-2003-20261209    gcc-10.5.0
sparc        randconfig-2003-20261210    clang-17
sparc        randconfig-2200-20261209    gcc-8.5.0  smatch
sparc       randconfig-r2100-20261209    gcc-11.5.0 cocci
sparc       randconfig-r2102-20261209    gcc-8.5.0  cocci
sparc       randconfig-r2105-20261209    clang-22   cocci
sparc       randconfig-r2106-20261209    gcc-14.4.0 cocci
sparc       randconfig-r2107-20261209    gcc-14.4.0 cocci
sparc       randconfig-r2108-20261209    gcc-10.5.0 cocci
sparc       randconfig-r2108-20261209    gcc-14.4.0 cocci
sparc       randconfig-r2301-20261209    gcc-15.3.0 sparse
sparc       randconfig-r2303-20261209    gcc-14     sparse
sparc       randconfig-r2305-20261209    gcc-8.5.0  sparse
sparc       randconfig-r2306-20261209    gcc-14     sparse
sparc64                  alldefconfig    gcc-16.2.0
sparc64                  allmodconfig    clang-20
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261209    gcc-14
sparc64      randconfig-2001-20261209    gcc-14
sparc64      randconfig-2002-20261209    gcc-10.5.0
sparc64      randconfig-2002-20261210    clang-17
sparc64      randconfig-2003-20261209    gcc-10.5.0
sparc64      randconfig-2003-20261210    clang-17
sparc64      randconfig-2200-20261209    clang-20   smatch
sparc64      randconfig-2200-20261210    clang-24   smatch
sparc64     randconfig-r2100-20261209    gcc-12.5.0 cocci
sparc64     randconfig-r2101-20261209    gcc-8.5.0  cocci
sparc64     randconfig-r2102-20261209    clang-22   cocci
sparc64     randconfig-r2104-20261209    clang-24   cocci
sparc64     randconfig-r2105-20261209    gcc-8.5.0  cocci
sparc64     randconfig-r2106-20261209    gcc-15.3.0 cocci
sparc64     randconfig-r2110-20261209    clang-18   cocci
sparc64     randconfig-r2302-20261209    gcc-14     sparse
sparc64     randconfig-r2303-20261209    gcc-16.2.0 sparse
sparc64     randconfig-r2306-20261209    gcc-10.5.0 sparse
sparc64     randconfig-r2307-20261209    gcc-14     sparse
um                       allmodconfig    clang-17
um                        allnoconfig    clang-19
um                        allnoconfig    clang-24
um                       allyesconfig    gcc-16.2.0
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261209    gcc-14
um           randconfig-2001-20261209    gcc-14
um           randconfig-2002-20261209    gcc-10.5.0
um           randconfig-2002-20261210    clang-17
um           randconfig-2003-20261209    gcc-10.5.0
um           randconfig-2003-20261210    clang-17
um           randconfig-2200-20261209    gcc-14     smatch
um           randconfig-2200-20261210    clang-24   smatch
um          randconfig-r2101-20261209    gcc-16.2.0 cocci
um          randconfig-r2102-20261209    gcc-16.2.0 cocci
um          randconfig-r2105-20261209    gcc-11.5.0 cocci
um          randconfig-r2307-20261209    gcc-14     sparse
um          randconfig-r2308-20261209    gcc-14     sparse
um                   x86_64_defconfig    gcc-14
x86_64                    allnoconfig    clang-19
x86_64                    allnoconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261209    gcc-14
x86_64       randconfig-2001-20261209    gcc-14
x86_64       randconfig-2002-20261209    gcc-14
x86_64       randconfig-2003-20261209    gcc-14
x86_64       randconfig-2004-20261209    gcc-14
x86_64       randconfig-2005-20261209    gcc-14
x86_64       randconfig-2006-20261209    gcc-12
x86_64       randconfig-2006-20261210    clang-22
x86_64       randconfig-2007-20261209    gcc-12
x86_64       randconfig-2007-20261210    clang-22
x86_64       randconfig-2008-20261209    gcc-12
x86_64       randconfig-2008-20261210    clang-22
x86_64       randconfig-2009-20261209    gcc-12
x86_64       randconfig-2009-20261210    clang-22
x86_64       randconfig-2010-20261209    gcc-12
x86_64       randconfig-2010-20261210    clang-22
x86_64       randconfig-2011-20261209    gcc-12
x86_64       randconfig-2011-20261210    clang-22
x86_64       randconfig-2100-20261209    gcc-13     cocci
x86_64       randconfig-2101-20261209    gcc-13     cocci
x86_64       randconfig-2102-20261209    gcc-13     cocci
x86_64       randconfig-2103-20261209    gcc-13     cocci
x86_64       randconfig-2104-20261209    gcc-13     cocci
x86_64       randconfig-2105-20261209    gcc-13     cocci
x86_64       randconfig-2200-20261209    gcc-14     smatch
x86_64       randconfig-2300-20261209    clang-22   sparse
x86_64       randconfig-2300-20261209    clang-23   sparse
x86_64       randconfig-2301-20261209    clang-22   sparse
x86_64       randconfig-2301-20261209    clang-23   sparse
x86_64       randconfig-2302-20261209    clang-22   sparse
x86_64       randconfig-2302-20261209    clang-23   sparse
x86_64      randconfig-r2100-20261209    clang-22   cocci
x86_64      randconfig-r2102-20261209    clang-24   cocci
x86_64      randconfig-r2107-20261209    gcc-15.3.0 cocci
x86_64      randconfig-r2109-20261209    gcc-9.5.0  cocci
x86_64      randconfig-r2111-20261209    clang-17   cocci
x86_64      randconfig-r2304-20261209    gcc-8.5.0  sparse
x86_64      randconfig-r2307-20261209    gcc-14     sparse
x86_64      randconfig-r2310-20261209    gcc-14     sparse
x86_64      randconfig-r2311-20261209    gcc-14     sparse
x86_64                       rhel-9.4    clang-22
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-22
x86_64                   rhel-9.4-bpf    clang-23
x86_64                   rhel-9.4-bpf    gcc-14
x86_64                  rhel-9.4-func    clang-22
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-22
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-22
x86_64                 rhel-9.4-kunit    clang-23
x86_64                 rhel-9.4-kunit    gcc-14
x86_64                   rhel-9.4-ltp    clang-22
x86_64                   rhel-9.4-ltp    clang-23
x86_64                   rhel-9.4-ltp    gcc-14
x86_64                  rhel-9.4-rust    clang-22
x86_64                  rhel-9.4-rust    clang-22
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    clang-19
xtensa                    allnoconfig    clang-24
xtensa                   allyesconfig    clang-20
xtensa          audio_kc705_defconfig    gcc-16.2.0
xtensa          nommu_kc705_defconfig    gcc-11.5.0
xtensa       randconfig-2000-20261209    clang-24
xtensa       randconfig-2001-20261209    clang-24
xtensa       randconfig-2002-20261209    gcc-10.5.0
xtensa       randconfig-2002-20261210    clang-17
xtensa       randconfig-2003-20261209    gcc-10.5.0
xtensa       randconfig-2003-20261210    clang-17
xtensa       randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa      randconfig-r2100-20261209    clang-24   cocci
xtensa      randconfig-r2101-20261209    gcc-11.5.0 cocci
xtensa      randconfig-r2102-20261209    gcc-8.5.0  cocci
xtensa      randconfig-r2105-20261209    clang-24   cocci
xtensa      randconfig-r2108-20261209    gcc-8.5.0  cocci
xtensa      randconfig-r2109-20261209    gcc-15.3.0 cocci
xtensa      randconfig-r2111-20261209    gcc-10.5.0 cocci
xtensa      randconfig-r2300-20261209    gcc-15.3.0 sparse
xtensa      randconfig-r2304-20261209    gcc-15.3.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

