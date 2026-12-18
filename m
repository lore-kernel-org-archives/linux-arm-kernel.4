Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D641606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3lpYa9/x;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c61f1IrG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QJy7Y3aqKSDB8bE+zAhaOapAo967FQP5M0j7+hAGf4o=; b=3lpYa9/xNls2emlw80Mh6TSNFp
	dHXkM9buhaqhRoGudCCnGOAkK8iNP3b6Pjv7Ziff5EexVBV4m4NTY1Mf87Al6N1VNKbWeHL3gkF8r
	MxdLRdX9ooDiN0qMquJHs9YlDcxz0CzQuQ/XF/Kg1hYwOia4+hXfCNiEuyJSZaZ/A0B67N4Wu/YBJ
	s9W2vSfDGffQ8i5LiXxGLu1Q3dhH2u2U7JNTpa+wgUW4XRLb3QWzGyGA5mwWsV5I+v8X3mX4aGxns
	kG/VQyTRYjuTK/WvItFjB6vb0eu6gq6rLHxjVTAyAsLD3I0iR4YoKL2U23GyK0yDG1yojUbAQUXMf
	sBBbC17w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRXy-00000001Lp0-3XOh;
	Fri, 18 Dec 2026 06:34:30 +0000
Received: from mgamail.intel.com ([192.198.163.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRXv-00000001Lns-4AKh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:34:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797575669; x=1829111669;
  h=date:from:to:cc:subject:message-id;
  bh=QJy7Y3aqKSDB8bE+zAhaOapAo967FQP5M0j7+hAGf4o=;
  b=c61f1IrGmxQjD2Z8Mq9oxP1H69EkRmiFsPyjAzmciqEngjCRLy8Ey7XD
   2R6Ev3FwsBDZB2DWZNCM0c1KQjCx1uy6GM1z7Ecmi484BDi6SbazZ6ubt
   2CYLCqWQBzcir1b6ig24uRopDemN4m/79WR0gUJ8GOZ9uBf+r9SyM/U9+
   oaFGPGamFsHP2+GLI015ny0Zt9ZQAP8Ey/idMjysw3jlcVUCMZgy6u+Wh
   +v7nJFQLFnlQnir2B8rKhbE7xgd3n1GVblLXtcMWGE8WtH1JZR3tJclL3
   IZeYn62e5jobEVWsNckyKYwTBpBjUPSc9Ovyxfo2Cw1Hb+QD1Q1nX+5T8
   g==;
X-CSE-ConnectionGUID: WSFZ/aIkSs2+uZxutOFYuA==
X-CSE-MsgGUID: 2dXP0jr0RuOsv/v8NzsUwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6753511"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6753511"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:34:28 -0800
X-CSE-ConnectionGUID: 4YdmhIrnS5GUn9MD/i5grg==
X-CSE-MsgGUID: sXux3QUGQ92xv5iHuZYMDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9441597"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 17 Dec 2026 22:34:25 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeRXr-00000000Pkv-0tYE;
	Fri, 18 Dec 2026 06:34:23 +0000
Date: Fri, 18 Dec 2026 14:33:24 +0800
From: kernel test robot <lkp@intel.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: linux-arm-kernel@lists.infradead.org, arm@kernel.org
Subject: [soc:soc:defconfig] BUILD SUCCESS
 e6553fd396a28330a017a6a961c596321b7d46b4
Message-ID: <20261218143324.FZZ8WyTx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_223428_064343_36793C32 
X-CRM114-Status: UNSURE (   5.07  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.4 (-----)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git soc/defconfig
branch HEAD: e6553fd396a28330a017a6a961c596321b7d46b4  Merge tag 'qcom-arm64-defconfig-for-7.5-3' of https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux into soc/defconfig

elapsed time: 1708m

configs tested: 606
configs skipped: 225

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    clang-17
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261217    gcc-8.5.0
alpha        randconfig-2000-20261218    gcc-16.2.0
alpha        randconfig-2001-20261217    gcc-8.5.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2200-20261217    gcc-15.3.0 smatch
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha       randconfig-r2101-20261217    gcc-16.2.0 cocci
alpha       randconfig-r2108-20261217    gcc-8.5.0  cocci
alpha       randconfig-r2110-20261217    clang-22   cocci
alpha       randconfig-r2110-20261217    gcc-10.5.0 cocci
alpha       randconfig-r2300-20261217    clang-17   sparse
alpha       randconfig-r2303-20261217    clang-20   sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261217    gcc-11.5.0
arc          randconfig-2000-20261218    gcc-8.5.0
arc          randconfig-2001-20261217    gcc-11.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2002-20261217    gcc-11.5.0
arc          randconfig-2002-20261218    gcc-8.5.0
arc          randconfig-2003-20261217    gcc-11.5.0
arc          randconfig-2003-20261218    gcc-8.5.0
arc          randconfig-2004-20261217    gcc-11.5.0
arc          randconfig-2004-20261218    gcc-8.5.0
arc          randconfig-2005-20261217    gcc-11.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2006-20261217    clang-24
arc          randconfig-2006-20261218    clang-24
arc          randconfig-2007-20261217    clang-24
arc          randconfig-2007-20261218    clang-24
arc          randconfig-2200-20261217    gcc-8.5.0  smatch
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc         randconfig-r2100-20261217    gcc-16.2.0 cocci
arc         randconfig-r2100-20261218    gcc-13.5.0 cocci
arc         randconfig-r2101-20261217    gcc-10.5.0 cocci
arc         randconfig-r2104-20261217    gcc-8.5.0  cocci
arc         randconfig-r2108-20261217    gcc-10.5.0 cocci
arc         randconfig-r2110-20261217    gcc-13.5.0 cocci
arc         randconfig-r2302-20261217    clang-19   sparse
arc         randconfig-r2305-20261217    clang-20   sparse
arc         randconfig-r2306-20261217    gcc-10.5.0 sparse
arc         randconfig-r2306-20261217    gcc-12.5.0 sparse
arc         randconfig-r2308-20261218    gcc-11.5.0 sparse
arc                   tb10x_defconfig    clang-24
arc                   tb10x_defconfig    gcc-16.2.0
arm               aspeed_g5_defconfig    clang-17
arm                clps711x_defconfig    clang-19
arm                         defconfig    gcc-16.2.0
arm                  ep93xx_defconfig    clang-24
arm                    hisi_defconfig    clang-24
arm               imx_v6_v7_defconfig    clang-19
arm              integrator_defconfig    clang-24
arm                keystone_defconfig    gcc-16.2.0
arm                 lpc32xx_defconfig    clang-17
arm                mvebu_v7_defconfig    clang-24
arm                 nhk8815_defconfig    clang-24
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261217    clang-17
arm          randconfig-2000-20261218    clang-18
arm          randconfig-2001-20261217    clang-17
arm          randconfig-2001-20261218    clang-18
arm          randconfig-2002-20261217    clang-17
arm          randconfig-2002-20261218    clang-18
arm          randconfig-2003-20261217    clang-24
arm          randconfig-2003-20261218    clang-24
arm          randconfig-2004-20261217    clang-24
arm          randconfig-2004-20261218    clang-24
arm          randconfig-2005-20261217    clang-24
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261217    clang-24
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2200-20261217    gcc-13.5.0 smatch
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm         randconfig-r2100-20261217    gcc-10.5.0 cocci
arm         randconfig-r2100-20261218    clang-24   cocci
arm         randconfig-r2103-20261217    clang-24   cocci
arm         randconfig-r2105-20261217    gcc-10.5.0 cocci
arm         randconfig-r2105-20261217    gcc-16.2.0 cocci
arm         randconfig-r2107-20261217    clang-22   cocci
arm         randconfig-r2310-20261217    gcc-10.5.0 sparse
arm         randconfig-r2310-20261218    gcc-11.5.0 sparse
arm                   u8500_defconfig    clang-17
arm                vexpress_defconfig    clang-24
arm                 wpcm450_defconfig    clang-24
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261217    clang-17
arm64        randconfig-2000-20261218    clang-18
arm64        randconfig-2001-20261217    clang-17
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2002-20261217    clang-17
arm64        randconfig-2002-20261218    clang-18
arm64        randconfig-2003-20261217    gcc-16.2.0
arm64        randconfig-2003-20261218    gcc-16.2.0
arm64        randconfig-2004-20261217    gcc-16.2.0
arm64        randconfig-2004-20261218    gcc-16.2.0
arm64        randconfig-2005-20261217    gcc-16.2.0
arm64        randconfig-2005-20261218    gcc-16.2.0
arm64        randconfig-2006-20261217    gcc-16.2.0
arm64        randconfig-2006-20261218    gcc-16.2.0
arm64        randconfig-2200-20261217    gcc-12.5.0 smatch
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64       randconfig-r2103-20261217    clang-17   cocci
arm64       randconfig-r2103-20261217    gcc-8.5.0  cocci
arm64       randconfig-r2106-20261217    gcc-14.4.0 cocci
arm64       randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2111-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2300-20261217    clang-20   sparse
arm64       randconfig-r2303-20261217    clang-17   sparse
arm64       randconfig-r2303-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2308-20261218    gcc-16.2.0 sparse
arm64       randconfig-r2309-20261218    gcc-11.5.0 sparse
arm64       randconfig-r2310-20261218    gcc-16.2.0 sparse
csky                        defconfig    clang-19
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261217    gcc-13.5.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2001-20261217    gcc-13.5.0
csky         randconfig-2001-20261218    gcc-16.2.0
csky         randconfig-2002-20261217    gcc-16.2.0
csky         randconfig-2002-20261218    gcc-16.2.0
csky         randconfig-2003-20261217    gcc-16.2.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2200-20261217    gcc-11.5.0 smatch
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky        randconfig-r2101-20261217    clang-17   cocci
csky        randconfig-r2103-20261217    gcc-16.2.0 cocci
csky        randconfig-r2103-20261218    clang-24   cocci
csky        randconfig-r2104-20261217    gcc-16.2.0 cocci
csky        randconfig-r2107-20261217    gcc-16.2.0 cocci
csky        randconfig-r2108-20261217    clang-23   cocci
csky        randconfig-r2307-20261217    gcc-12.5.0 sparse
csky        randconfig-r2307-20261217    gcc-16.2.0 sparse
csky        randconfig-r2307-20261218    gcc-11.5.0 sparse
csky        randconfig-r2307-20261218    gcc-16.2.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261217    gcc-13.5.0
hexagon      randconfig-2000-20261218    gcc-16.2.0
hexagon      randconfig-2001-20261217    gcc-13.5.0
hexagon      randconfig-2001-20261218    gcc-16.2.0
hexagon      randconfig-2002-20261217    clang-24
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261217    clang-24
hexagon      randconfig-2003-20261218    clang-24
hexagon      randconfig-2200-20261217    clang-24   smatch
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon     randconfig-r2102-20261217    gcc-10.5.0 cocci
hexagon     randconfig-r2105-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2106-20261217    gcc-10.5.0 cocci
hexagon     randconfig-r2107-20261217    gcc-14.4.0 cocci
hexagon     randconfig-r2107-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2109-20261217    clang-23   cocci
hexagon     randconfig-r2109-20261217    gcc-14.4.0 cocci
hexagon     randconfig-r2109-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2301-20261217    clang-20   sparse
hexagon     randconfig-r2309-20261217    gcc-10.5.0 sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261217    gcc-14
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2001-20261217    gcc-14
i386         randconfig-2001-20261218    clang-23
i386         randconfig-2002-20261217    gcc-14
i386         randconfig-2002-20261218    clang-23
i386         randconfig-2003-20261217    gcc-14
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2004-20261217    gcc-14
i386         randconfig-2004-20261218    clang-23
i386         randconfig-2005-20261217    gcc-14
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2006-20261217    gcc-14
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261217    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261217    gcc-14
i386         randconfig-2008-20261218    gcc-14
i386         randconfig-2009-20261217    gcc-14
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261217    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261217    gcc-14
i386         randconfig-2011-20261218    gcc-14
i386         randconfig-2012-20261217    gcc-14
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2100-20261217    gcc-14     cocci
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2101-20261217    gcc-14     cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2102-20261217    gcc-14     cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2103-20261217    gcc-14     cocci
i386         randconfig-2103-20261218    clang-23   cocci
i386         randconfig-2104-20261217    gcc-14     cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2105-20261217    gcc-14     cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2200-20261217    gcc-14     smatch
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2300-20261217    gcc-14     sparse
i386         randconfig-2301-20261217    gcc-14     sparse
i386         randconfig-2302-20261217    gcc-14     sparse
i386        randconfig-r2101-20261217    clang-24   cocci
i386        randconfig-r2102-20261217    gcc-16.2.0 cocci
i386        randconfig-r2106-20261218    gcc-8.5.0  cocci
i386        randconfig-r2111-20261217    gcc-14.4.0 cocci
loongarch    randconfig-2000-20261217    gcc-8.5.0
loongarch    randconfig-2000-20261218    gcc-12.5.0
loongarch    randconfig-2001-20261217    gcc-8.5.0
loongarch    randconfig-2001-20261218    gcc-12.5.0
loongarch    randconfig-2002-20261217    clang-24
loongarch    randconfig-2002-20261218    clang-24
loongarch    randconfig-2003-20261217    clang-24
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch   randconfig-r2100-20261217    gcc-16.2.0 cocci
loongarch   randconfig-r2103-20261218    gcc-13.5.0 cocci
loongarch   randconfig-r2104-20261218    clang-24   cocci
loongarch   randconfig-r2107-20261217    gcc-10.5.0 cocci
loongarch   randconfig-r2107-20261218    gcc-8.5.0  cocci
loongarch   randconfig-r2108-20261217    gcc-16.2.0 cocci
loongarch   randconfig-r2302-20261217    clang-17   sparse
loongarch   randconfig-r2302-20261217    clang-24   sparse
loongarch   randconfig-r2305-20261217    clang-24   sparse
m68k                     alldefconfig    clang-24
m68k                  amiga_defconfig    clang-17
m68k         randconfig-2000-20261217    gcc-8.5.0
m68k         randconfig-2000-20261218    gcc-16.2.0
m68k         randconfig-2001-20261217    gcc-8.5.0
m68k         randconfig-2001-20261218    gcc-16.2.0
m68k         randconfig-2200-20261217    gcc-10.5.0 smatch
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k        randconfig-r2101-20261217    gcc-8.5.0  cocci
m68k        randconfig-r2103-20261217    gcc-8.5.0  cocci
m68k        randconfig-r2105-20261218    gcc-13.5.0 cocci
m68k        randconfig-r2106-20261217    gcc-13.5.0 cocci
m68k        randconfig-r2106-20261217    gcc-16.2.0 cocci
m68k        randconfig-r2109-20261217    gcc-14.4.0 cocci
m68k        randconfig-r2311-20261218    gcc-11.5.0 sparse
m68k                   virt_defconfig    clang-17
microblaze   randconfig-2000-20261217    gcc-8.5.0
microblaze   randconfig-2000-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261217    gcc-8.5.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze  randconfig-r2103-20261217    gcc-16.2.0 cocci
microblaze  randconfig-r2104-20261217    clang-24   cocci
microblaze  randconfig-r2104-20261217    gcc-8.5.0  cocci
microblaze  randconfig-r2108-20261218    gcc-8.5.0  cocci
microblaze  randconfig-r2111-20261217    gcc-13.5.0 cocci
microblaze  randconfig-r2300-20261217    clang-24   sparse
mips                 cobalt_defconfig    clang-24
mips             cu1830-neo_defconfig    clang-17
mips                   gcw0_defconfig    clang-24
mips                   ip22_defconfig    clang-19
mips                   ip22_defconfig    gcc-16.2.0
mips                   ip27_defconfig    gcc-16.2.0
mips                   ip32_defconfig    gcc-16.2.0
mips               lemote2f_defconfig    clang-19
mips              loongson3_defconfig    gcc-16.2.0
mips         randconfig-2000-20261217    gcc-9.5.0
mips         randconfig-2000-20261218    clang-24
mips         randconfig-2001-20261217    gcc-9.5.0
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2002-20261217    gcc-9.5.0
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2200-20261217    clang-24   smatch
mips         randconfig-2200-20261218    clang-21   smatch
mips        randconfig-r2100-20261217    clang-17   cocci
mips        randconfig-r2100-20261217    gcc-8.5.0  cocci
mips        randconfig-r2110-20261217    gcc-14.4.0 cocci
mips        randconfig-r2111-20261217    gcc-8.5.0  cocci
mips        randconfig-r2305-20261217    clang-24   sparse
mips        randconfig-r2306-20261218    gcc-16.2.0 sparse
mips               rbtx49xx_defconfig    clang-24
mips               rbtx49xx_defconfig    gcc-16.2.0
mips                  rm200_defconfig    clang-17
mips                   xway_defconfig    clang-24
nios2                 10m50_defconfig    gcc-16.2.0
nios2                     allnoconfig    clang-19
nios2        randconfig-2000-20261217    gcc-8.5.0
nios2        randconfig-2000-20261218    gcc-12.5.0
nios2        randconfig-2001-20261217    gcc-8.5.0
nios2        randconfig-2001-20261218    gcc-12.5.0
nios2        randconfig-2002-20261217    clang-24
nios2        randconfig-2002-20261218    clang-24
nios2        randconfig-2003-20261217    clang-24
nios2        randconfig-2003-20261218    clang-24
nios2        randconfig-2200-20261217    gcc-8.5.0  smatch
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2       randconfig-r2102-20261218    clang-24   cocci
nios2       randconfig-r2102-20261218    gcc-13.5.0 cocci
nios2       randconfig-r2104-20261217    clang-17   cocci
nios2       randconfig-r2105-20261217    gcc-16.2.0 cocci
nios2       randconfig-r2301-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2304-20261217    clang-19   sparse
nios2       randconfig-r2305-20261217    clang-17   sparse
nios2       randconfig-r2307-20261217    gcc-10.5.0 sparse
openrisc                  allnoconfig    clang-19
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261217    gcc-9.5.0
openrisc     randconfig-2000-20261218    clang-24
openrisc     randconfig-2001-20261217    gcc-9.5.0
openrisc     randconfig-2001-20261218    clang-24
openrisc     randconfig-2002-20261217    gcc-9.5.0
openrisc     randconfig-2002-20261218    clang-24
openrisc     randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc    randconfig-r2101-20261218    clang-24   cocci
openrisc    randconfig-r2102-20261217    clang-24   cocci
openrisc    randconfig-r2104-20261217    gcc-16.2.0 cocci
openrisc    randconfig-r2110-20261218    gcc-8.5.0  cocci
openrisc    randconfig-r2301-20261217    clang-17   sparse
openrisc    randconfig-r2303-20261217    clang-24   sparse
openrisc    randconfig-r2309-20261217    gcc-12.5.0 sparse
parisc                    allnoconfig    clang-19
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261217    gcc-8.5.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2001-20261217    gcc-8.5.0
parisc       randconfig-2001-20261218    gcc-12.5.0
parisc       randconfig-2002-20261217    clang-24
parisc       randconfig-2002-20261218    clang-18
parisc       randconfig-2003-20261217    clang-24
parisc       randconfig-2003-20261218    clang-18
parisc       randconfig-2200-20261217    gcc-13.5.0 smatch
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc      randconfig-r2100-20261217    gcc-8.5.0  cocci
parisc      randconfig-r2102-20261217    gcc-16.2.0 cocci
parisc      randconfig-r2103-20261217    gcc-10.5.0 cocci
parisc      randconfig-r2106-20261217    clang-22   cocci
parisc      randconfig-r2111-20261217    gcc-14.4.0 cocci
parisc      randconfig-r2304-20261217    clang-24   sparse
parisc      randconfig-r2308-20261217    gcc-10.5.0 sparse
parisc      randconfig-r2309-20261217    gcc-16.2.0 sparse
parisc64                 alldefconfig    gcc-16.2.0
powerpc             akebono_defconfig    clang-17
powerpc                   allnoconfig    clang-19
powerpc              cm5200_defconfig    clang-17
powerpc                fsp2_defconfig    clang-24
powerpc            gamecube_defconfig    gcc-16.2.0
powerpc         mpc836x_rdk_defconfig    clang-24
powerpc          mpc885_ads_defconfig    clang-17
powerpc          mpc885_ads_defconfig    clang-24
powerpc             powernv_defconfig    clang-24
powerpc              ppc64e_defconfig    gcc-16.2.0
powerpc              ppc6xx_defconfig    clang-24
powerpc      randconfig-2000-20261217    clang-17
powerpc      randconfig-2000-20261218    gcc-8.5.0
powerpc      randconfig-2001-20261217    clang-17
powerpc      randconfig-2001-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261217    clang-17
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2003-20261217    clang-24
powerpc      randconfig-2003-20261218    clang-18
powerpc      randconfig-2004-20261217    clang-24
powerpc      randconfig-2004-20261218    clang-18
powerpc      randconfig-2200-20261217    clang-21   smatch
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc     randconfig-r2100-20261217    gcc-16.2.0 cocci
powerpc     randconfig-r2102-20261217    gcc-16.2.0 cocci
powerpc     randconfig-r2102-20261217    gcc-8.5.0  cocci
powerpc     randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc     randconfig-r2109-20261217    clang-22   cocci
powerpc     randconfig-r2110-20261217    gcc-16.2.0 cocci
powerpc     randconfig-r2111-20261217    clang-22   cocci
powerpc     randconfig-r2306-20261218    gcc-11.5.0 sparse
powerpc     randconfig-r2308-20261217    gcc-12.5.0 sparse
powerpc     randconfig-r2309-20261218    gcc-16.2.0 sparse
powerpc     randconfig-r2310-20261217    gcc-12.5.0 sparse
powerpc             stx_gp3_defconfig    clang-17
powerpc                warp_defconfig    clang-24
powerpc64    randconfig-2000-20261217    clang-17
powerpc64    randconfig-2000-20261218    gcc-8.5.0
powerpc64    randconfig-2001-20261217    clang-17
powerpc64    randconfig-2001-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261217    clang-17
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2003-20261217    clang-24
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2004-20261217    clang-24
powerpc64    randconfig-2004-20261218    clang-18
powerpc64    randconfig-2200-20261217    clang-17   smatch
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64   randconfig-r2102-20261217    gcc-8.5.0  cocci
powerpc64   randconfig-r2104-20261217    gcc-16.2.0 cocci
powerpc64   randconfig-r2105-20261217    clang-17   cocci
powerpc64   randconfig-r2106-20261218    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261217    gcc-13.5.0 cocci
powerpc64   randconfig-r2305-20261218    gcc-13.5.0 sparse
powerpc64   randconfig-r2308-20261217    gcc-16.2.0 sparse
powerpc64   randconfig-r2311-20261217    gcc-10.5.0 sparse
riscv                     allnoconfig    clang-19
riscv                       defconfig    clang-17
riscv                       defconfig    gcc-16.2.0
riscv            nommu_k210_defconfig    clang-19
riscv        randconfig-2000-20261217    gcc-8.5.0
riscv        randconfig-2000-20261218    clang-17
riscv        randconfig-2001-20261217    gcc-8.5.0
riscv        randconfig-2001-20261218    clang-17
riscv        randconfig-2002-20261217    gcc-8.5.0
riscv        randconfig-2002-20261218    clang-17
riscv        randconfig-2003-20261217    gcc-8.5.0
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2004-20261217    gcc-8.5.0
riscv        randconfig-2004-20261218    clang-17
riscv        randconfig-2005-20261217    gcc-8.5.0
riscv        randconfig-2005-20261218    clang-17
riscv        randconfig-2006-20261217    clang-21
riscv        randconfig-2006-20261218    gcc-9.5.0
riscv        randconfig-2007-20261217    clang-21
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2200-20261217    clang-21   smatch
riscv        randconfig-2200-20261218    clang-17   smatch
riscv       randconfig-r2107-20261217    gcc-14.4.0 cocci
riscv       randconfig-r2107-20261218    gcc-8.5.0  cocci
riscv       randconfig-r2109-20261217    gcc-16.2.0 cocci
riscv       randconfig-r2300-20261218    gcc-13.5.0 sparse
riscv       randconfig-r2302-20261218    gcc-13.5.0 sparse
riscv       randconfig-r2304-20261217    clang-17   sparse
s390                      allnoconfig    clang-19
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261217    gcc-8.5.0
s390         randconfig-2000-20261218    clang-24
s390         randconfig-2001-20261217    gcc-8.5.0
s390         randconfig-2001-20261218    clang-24
s390         randconfig-2002-20261217    gcc-8.5.0
s390         randconfig-2002-20261218    clang-24
s390         randconfig-2003-20261217    gcc-8.5.0
s390         randconfig-2003-20261218    clang-24
s390         randconfig-2004-20261217    gcc-8.5.0
s390         randconfig-2004-20261218    clang-24
s390         randconfig-2005-20261217    gcc-8.5.0
s390         randconfig-2005-20261218    clang-24
s390         randconfig-2006-20261217    clang-21
s390         randconfig-2006-20261218    gcc-9.5.0
s390         randconfig-2007-20261217    clang-21
s390         randconfig-2007-20261218    gcc-9.5.0
s390         randconfig-2200-20261217    gcc-10.5.0 smatch
s390         randconfig-2200-20261218    clang-17   smatch
s390        randconfig-r2105-20261217    clang-24   cocci
s390        randconfig-r2111-20261217    gcc-10.5.0 cocci
s390        randconfig-r2303-20261217    clang-24   sparse
s390        randconfig-r2304-20261218    gcc-13.5.0 sparse
s390        randconfig-r2311-20261217    gcc-16.2.0 sparse
sh                        allnoconfig    clang-19
sh                 ap325rxa_defconfig    clang-24
sh                dreamcast_defconfig    clang-24
sh                  kfr2r09_defconfig    gcc-16.2.0
sh                    migor_defconfig    clang-24
sh                  r7780mp_defconfig    clang-17
sh                  r7785rp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261217    gcc-9.5.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2001-20261217    gcc-9.5.0
sh           randconfig-2001-20261218    gcc-10.5.0
sh           randconfig-2002-20261217    gcc-9.5.0
sh           randconfig-2002-20261218    gcc-10.5.0
sh           randconfig-2003-20261217    gcc-9.5.0
sh           randconfig-2003-20261218    gcc-10.5.0
sh           randconfig-2004-20261217    gcc-9.5.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2005-20261217    gcc-9.5.0
sh           randconfig-2005-20261218    gcc-10.5.0
sh           randconfig-2006-20261217    clang-21
sh           randconfig-2006-20261218    gcc-9.5.0
sh           randconfig-2007-20261217    clang-21
sh           randconfig-2007-20261218    gcc-9.5.0
sh           randconfig-2200-20261217    gcc-16.2.0 smatch
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh          randconfig-r2100-20261217    clang-24   cocci
sh          randconfig-r2105-20261218    clang-24   cocci
sh          randconfig-r2106-20261217    clang-23   cocci
sh          randconfig-r2110-20261218    gcc-8.5.0  cocci
sh          randconfig-r2306-20261217    gcc-16.2.0 sparse
sh                  rsk7201_defconfig    gcc-16.2.0
sh                   se7780_defconfig    gcc-16.2.0
sparc                     allnoconfig    clang-19
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261217    clang-24
sparc        randconfig-2000-20261218    clang-22
sparc        randconfig-2001-20261217    clang-24
sparc        randconfig-2001-20261218    clang-22
sparc        randconfig-2002-20261217    gcc-14
sparc        randconfig-2002-20261218    clang-17
sparc        randconfig-2003-20261217    gcc-14
sparc        randconfig-2003-20261218    clang-17
sparc        randconfig-2200-20261217    gcc-11.5.0 smatch
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc       randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2107-20261217    gcc-13.5.0 cocci
sparc       randconfig-r2108-20261217    gcc-14.4.0 cocci
sparc       randconfig-r2108-20261218    gcc-8.5.0  cocci
sparc       randconfig-r2110-20261217    gcc-14.4.0 cocci
sparc       randconfig-r2300-20261217    clang-19   sparse
sparc       randconfig-r2303-20261217    clang-19   sparse
sparc               sparc32_defconfig    clang-17
sparc               sparc64_defconfig    gcc-16.2.0
sparc64      randconfig-2000-20261217    clang-24
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2001-20261217    clang-24
sparc64      randconfig-2001-20261218    clang-22
sparc64      randconfig-2002-20261217    gcc-14
sparc64      randconfig-2002-20261218    clang-17
sparc64      randconfig-2003-20261217    gcc-14
sparc64      randconfig-2003-20261218    clang-17
sparc64      randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64     randconfig-r2105-20261217    gcc-16.2.0 cocci
sparc64     randconfig-r2105-20261217    gcc-8.5.0  cocci
sparc64     randconfig-r2108-20261217    gcc-13.5.0 cocci
sparc64     randconfig-r2109-20261217    gcc-10.5.0 cocci
sparc64     randconfig-r2301-20261217    clang-24   sparse
sparc64     randconfig-r2302-20261217    clang-20   sparse
sparc64     randconfig-r2311-20261218    gcc-16.2.0 sparse
um                        allnoconfig    clang-19
um           randconfig-2000-20261217    clang-24
um           randconfig-2000-20261218    clang-22
um           randconfig-2001-20261217    clang-24
um           randconfig-2001-20261218    clang-22
um           randconfig-2002-20261217    gcc-14
um           randconfig-2002-20261218    clang-17
um           randconfig-2003-20261217    gcc-14
um           randconfig-2003-20261218    clang-17
um           randconfig-2200-20261217    gcc-14     smatch
um           randconfig-2200-20261218    clang-17   smatch
um          randconfig-r2101-20261217    gcc-16.2.0 cocci
um          randconfig-r2101-20261217    gcc-8.5.0  cocci
um          randconfig-r2102-20261217    clang-17   cocci
um          randconfig-r2104-20261217    gcc-10.5.0 cocci
um          randconfig-r2107-20261217    clang-23   cocci
um          randconfig-r2110-20261217    clang-23   cocci
um          randconfig-r2110-20261217    gcc-8.5.0  cocci
um          randconfig-r2300-20261217    clang-24   sparse
um          randconfig-r2301-20261217    clang-24   sparse
um          randconfig-r2302-20261217    clang-24   sparse
um          randconfig-r2305-20261217    clang-19   sparse
um          randconfig-r2310-20261217    gcc-16.2.0 sparse
x86_64                    allnoconfig    clang-19
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261217    clang-23
x86_64       randconfig-2001-20261217    clang-23
x86_64       randconfig-2002-20261217    clang-23
x86_64       randconfig-2003-20261217    clang-23
x86_64       randconfig-2004-20261217    clang-23
x86_64       randconfig-2005-20261217    clang-23
x86_64       randconfig-2006-20261217    gcc-14
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2007-20261217    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2008-20261217    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2009-20261217    gcc-14
x86_64       randconfig-2009-20261218    gcc-14
x86_64       randconfig-2010-20261217    gcc-14
x86_64       randconfig-2010-20261218    gcc-14
x86_64       randconfig-2011-20261217    gcc-14
x86_64       randconfig-2011-20261218    gcc-14
x86_64       randconfig-2100-20261217    gcc-12     cocci
x86_64       randconfig-2100-20261218    clang-23   cocci
x86_64       randconfig-2101-20261217    gcc-12     cocci
x86_64       randconfig-2101-20261218    clang-23   cocci
x86_64       randconfig-2102-20261217    gcc-12     cocci
x86_64       randconfig-2102-20261218    clang-23   cocci
x86_64       randconfig-2103-20261217    gcc-12     cocci
x86_64       randconfig-2103-20261218    clang-23   cocci
x86_64       randconfig-2104-20261217    gcc-12     cocci
x86_64       randconfig-2104-20261218    clang-23   cocci
x86_64       randconfig-2105-20261217    gcc-12     cocci
x86_64       randconfig-2105-20261218    clang-23   cocci
x86_64       randconfig-2200-20261217    clang-23   smatch
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2300-20261217    gcc-14     sparse
x86_64       randconfig-2301-20261217    gcc-14     sparse
x86_64       randconfig-2302-20261217    gcc-14     sparse
x86_64      randconfig-r2108-20261217    gcc-14.4.0 cocci
x86_64      randconfig-r2111-20261217    clang-23   cocci
x86_64      randconfig-r2301-20261217    clang-19   sparse
x86_64      randconfig-r2311-20261217    gcc-12.5.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    clang-19
xtensa          audio_kc705_defconfig    clang-19
xtensa          audio_kc705_defconfig    gcc-16.2.0
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa                  iss_defconfig    clang-24
xtensa       randconfig-2000-20261217    gcc-13.5.0
xtensa       randconfig-2000-20261218    gcc-16.2.0
xtensa       randconfig-2001-20261217    gcc-13.5.0
xtensa       randconfig-2001-20261218    gcc-16.2.0
xtensa       randconfig-2002-20261217    gcc-14
xtensa       randconfig-2002-20261218    clang-17
xtensa       randconfig-2003-20261217    gcc-14
xtensa       randconfig-2003-20261218    clang-17
xtensa       randconfig-2200-20261217    gcc-13.5.0 smatch
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa      randconfig-r2104-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2108-20261217    clang-22   cocci
xtensa      randconfig-r2111-20261217    gcc-16.2.0 cocci
xtensa      randconfig-r2111-20261218    gcc-8.5.0  cocci
xtensa      randconfig-r2304-20261217    clang-20   sparse
xtensa            smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

