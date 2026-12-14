Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB16606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 00:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BCWpBcuv;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NldCqUL+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WQ+HDfKOnAXvTfjrF/XoodoXDfsr1V7Hi9S5203qZiU=; b=BCWpBcuv42uBBtzgrW+/m2sp/M
	cvDmOecQ/z4lhgnzv+jhbC6SyxD4xG76DHhlMJ/TGbKkzt37oILuMEXARLNnsrNiCFVBsWoVvibeg
	RYiUuDQei7r8cvGZPtPnVi0gZA+8jFASyR6DL2iY7i6wVqgLHIDVYcoljqjwiCGwjeSBjumyWBPSI
	uYFUi4KFhzhOhgxG1GdkZTM5nkdzjfz1v+CcsG/2SgzE0IDvdAEhj2NnGq8CzwWVuwETR/KThI63O
	fKBIAcxrpXJKzHzlpThAgGXDCjdMA7TKgZf5uEESPR2yGb44pmyKDSaLVh6rRbWYcrfom4kzrVZiZ
	1JXDRZvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctyj-00000005ubf-05v2;
	Mon, 14 Dec 2026 00:31:45 +0000
Received: from mgamail.intel.com ([192.198.163.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctyg-00000005ubH-2Fq6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 00:31:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797208303; x=1828744303;
  h=date:from:to:cc:subject:message-id;
  bh=kWc92ckr0if5+8j82xAy4KImhrJsqNEix8FWzjYib7o=;
  b=NldCqUL+DsN+XmfS/uU9/wKkHqsnGvj2FWFqvJJqh67E6gP5OTO+z5Qh
   s39g+ysZylQnexDgKUfTJkFvYNfxHWxKgc4Vr6jU3d0aOHIfU1VwT+7r5
   Crld4eu86wGrJw5rfLJT2Tn+31xMPmCV0EtRnn4FyDonojLUjPbi+4lkC
   kF3a8xgGUG2RyJ0lljQ5rRGWfkJ/FEfMzfWdS2qWHr8XdFPnMxtEbHn1x
   NH5mVPDx8hRToPq6rQCSasxMKclFTYjea5OdpbdMMf22vq/P4kZppPzUy
   OtH6ZUMVOdnF7GVi0UhGNr7roBN7VOqdSZXtwWIdZA4ip6l/Dy4xa9RU4
   g==;
X-CSE-ConnectionGUID: gYNzR4juRtu/2E7m8Gl8ng==
X-CSE-MsgGUID: yEnruRIES6ao+L7WdHiKSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="974195"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="974195"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 16:31:42 -0800
X-CSE-ConnectionGUID: k7rseHXwSmK+0wlXWOFyFA==
X-CSE-MsgGUID: /tRn6VdNSg+uKRVtH16LhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16368798"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 13 Dec 2026 16:31:40 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xctyc-00000000Fh9-0THI;
	Mon, 14 Dec 2026 00:31:38 +0000
Date: Mon, 14 Dec 2026 08:30:49 +0800
From: kernel test robot <lkp@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Subject: [linusw-nomadik:b4:ux500-hash-fixes] BUILD SUCCESS
 5c334c2f361a09ee711e45878abb75decb788c6f
Message-ID: <20261214083049.RcHGa6wd-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_163142_598291_606AF65B 
X-CRM114-Status: UNSURE (   4.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.4 (---)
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-nomadik.git b4/ux500-hash-fixes
branch HEAD: 5c334c2f361a09ee711e45878abb75decb788c6f  ARM: dts: ux500: Use the HASH1 peripheral clock for HASH1

elapsed time: 1547m

configs tested: 615
configs skipped: 256

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261211    gcc-8.5.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2000-20261213    gcc-15.3.0
alpha        randconfig-2001-20261211    gcc-8.5.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261211    gcc-8.5.0  smatch
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha       randconfig-r2104-20261211    gcc-12.5.0 cocci
alpha       randconfig-r2105-20261212    gcc-8.5.0  cocci
alpha       randconfig-r2107-20261212    clang-24   cocci
arc                         defconfig    gcc-16.2.0
arc                nsim_700_defconfig    clang-17
arc          randconfig-2000-20261211    gcc-8.5.0
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2001-20261211    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2002-20261211    gcc-8.5.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2003-20261211    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2004-20261211    gcc-8.5.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2005-20261211    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2006-20261211    clang-19
arc          randconfig-2006-20261212    gcc-8.5.0
arc          randconfig-2007-20261211    clang-19
arc          randconfig-2007-20261212    gcc-8.5.0
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc         randconfig-r2103-20261212    gcc-9.5.0  cocci
arc         randconfig-r2307-20261212    clang-18   sparse
arc                   tb10x_defconfig    clang-21
arc                vdk_hs38_defconfig    gcc-16.2.0
arm                 bcm2835_defconfig    clang-17
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    clang-17
arm              footbridge_defconfig    clang-17
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    gcc-16.2.0
arm           milbeaut_m10v_defconfig    clang-21
arm                multi_v5_defconfig    gcc-16.2.0
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm               omap2plus_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261211    clang-21
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2001-20261211    clang-21
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2002-20261211    clang-21
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2003-20261211    clang-19
arm          randconfig-2003-20261212    gcc-8.5.0
arm          randconfig-2004-20261211    clang-19
arm          randconfig-2004-20261212    gcc-8.5.0
arm          randconfig-2005-20261211    clang-19
arm          randconfig-2005-20261212    gcc-8.5.0
arm          randconfig-2006-20261211    clang-19
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2200-20261211    gcc-8.5.0  smatch
arm          randconfig-2200-20261212    clang-17   smatch
arm          randconfig-2200-20261212    clang-24   smatch
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm         randconfig-r2101-20261212    gcc-8.5.0  cocci
arm         randconfig-r2104-20261212    gcc-8.5.0  cocci
arm         randconfig-r2104-20261212    gcc-9.5.0  cocci
arm         randconfig-r2111-20261211    gcc-11.5.0 cocci
arm         randconfig-r2310-20261212    clang-18   sparse
arm                     rpc_defconfig    gcc-16.2.0
arm                 socfpga_defconfig    gcc-16.2.0
arm                   spitz_defconfig    gcc-16.2.0
arm                   u8500_defconfig    clang-17
arm                vexpress_defconfig    clang-21
arm                vexpress_defconfig    gcc-16.2.0
arm64                    alldefconfig    clang-17
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261211    clang-21
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2001-20261211    clang-21
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261211    clang-21
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2003-20261211    gcc-9.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2004-20261211    gcc-9.5.0
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2005-20261211    gcc-9.5.0
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2006-20261211    gcc-9.5.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64       randconfig-r2100-20261212    gcc-11.5.0 cocci
arm64       randconfig-r2102-20261212    gcc-11.5.0 cocci
arm64       randconfig-r2102-20261212    gcc-9.5.0  cocci
arm64       randconfig-r2108-20261212    gcc-14     cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261211    gcc-11.5.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2001-20261211    gcc-11.5.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2002-20261211    gcc-9.5.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2003-20261211    gcc-9.5.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2200-20261211    gcc-9.5.0  smatch
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2102-20261212    gcc-10.5.0 cocci
csky        randconfig-r2103-20261211    gcc-12.5.0 cocci
csky        randconfig-r2104-20261213    gcc-13     cocci
csky        randconfig-r2105-20261211    gcc-12.5.0 cocci
csky        randconfig-r2107-20261212    gcc-14     cocci
csky        randconfig-r2108-20261212    gcc-11.5.0 cocci
csky        randconfig-r2109-20261212    gcc-15.3.0 cocci
csky        randconfig-r2305-20261212    gcc-11.5.0 sparse
csky        randconfig-r2308-20261212    gcc-16.2.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261211    gcc-11.5.0
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261211    gcc-11.5.0
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2002-20261211    clang-24
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2003-20261211    clang-24
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2003-20261213    clang-17
hexagon      randconfig-2200-20261212    clang-17   smatch
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon     randconfig-r2101-20261212    clang-24   cocci
hexagon     randconfig-r2103-20261212    gcc-8.5.0  cocci
hexagon     randconfig-r2106-20261212    gcc-11.5.0 cocci
hexagon     randconfig-r2109-20261212    gcc-14     cocci
hexagon     randconfig-r2300-20261212    clang-24   sparse
hexagon     randconfig-r2308-20261212    gcc-8.5.0  sparse
hexagon     randconfig-r2311-20261212    clang-18   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261211    clang-22
i386         randconfig-2000-20261212    clang-22
i386         randconfig-2000-20261212    clang-23
i386         randconfig-2001-20261211    clang-22
i386         randconfig-2001-20261212    clang-22
i386         randconfig-2001-20261212    clang-23
i386         randconfig-2002-20261211    clang-22
i386         randconfig-2002-20261212    clang-22
i386         randconfig-2002-20261212    clang-23
i386         randconfig-2003-20261211    clang-22
i386         randconfig-2003-20261212    clang-22
i386         randconfig-2003-20261212    clang-23
i386         randconfig-2004-20261211    clang-22
i386         randconfig-2004-20261212    clang-22
i386         randconfig-2004-20261212    clang-23
i386         randconfig-2005-20261211    clang-22
i386         randconfig-2005-20261212    clang-22
i386         randconfig-2005-20261212    clang-23
i386         randconfig-2006-20261211    gcc-14
i386         randconfig-2006-20261212    clang-22
i386         randconfig-2006-20261212    clang-23
i386         randconfig-2007-20261211    gcc-14
i386         randconfig-2007-20261212    clang-22
i386         randconfig-2007-20261212    clang-23
i386         randconfig-2008-20261211    gcc-14
i386         randconfig-2008-20261212    clang-22
i386         randconfig-2008-20261212    clang-23
i386         randconfig-2009-20261211    gcc-14
i386         randconfig-2009-20261212    clang-22
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2010-20261211    gcc-14
i386         randconfig-2010-20261212    clang-22
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2011-20261211    gcc-14
i386         randconfig-2011-20261212    clang-22
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2012-20261211    gcc-14
i386         randconfig-2012-20261212    clang-22
i386         randconfig-2012-20261212    clang-23
i386         randconfig-2100-20261211    clang-22   cocci
i386         randconfig-2100-20261212    clang-22   cocci
i386         randconfig-2100-20261212    clang-23   cocci
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2101-20261211    clang-22   cocci
i386         randconfig-2101-20261212    clang-22   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2102-20261211    clang-22   cocci
i386         randconfig-2102-20261212    clang-22   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2103-20261211    clang-22   cocci
i386         randconfig-2103-20261212    clang-22   cocci
i386         randconfig-2103-20261212    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2104-20261211    clang-22   cocci
i386         randconfig-2104-20261212    clang-22   cocci
i386         randconfig-2104-20261212    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2105-20261211    clang-22   cocci
i386         randconfig-2105-20261212    clang-22   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2200-20261211    clang-22   smatch
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2300-20261212    clang-22   sparse
i386         randconfig-2301-20261212    clang-22   sparse
i386         randconfig-2302-20261212    clang-22   sparse
i386        randconfig-r2103-20261212    gcc-11.5.0 cocci
i386        randconfig-r2103-20261213    gcc-13     cocci
i386        randconfig-r2105-20261212    gcc-11.5.0 cocci
i386        randconfig-r2110-20261212    gcc-14     cocci
i386        randconfig-r2305-20261212    clang-24   sparse
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2002-20261211    clang-24
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2002-20261213    clang-17
loongarch    randconfig-2003-20261211    clang-24
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2003-20261213    clang-17
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch   randconfig-r2102-20261212    clang-24   cocci
loongarch   randconfig-r2106-20261211    gcc-11.5.0 cocci
loongarch   randconfig-r2106-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2107-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2109-20261212    clang-24   cocci
loongarch   randconfig-r2111-20261212    gcc-14     cocci
loongarch   randconfig-r2310-20261212    gcc-8.5.0  sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-24
m68k                  hp300_defconfig    gcc-16.2.0
m68k                m5272c3_defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    clang-17
m68k               m5329evb_defconfig    gcc-16.2.0
m68k                    mac_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261211    gcc-8.5.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2000-20261213    gcc-15.3.0
m68k         randconfig-2001-20261211    gcc-8.5.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2001-20261213    gcc-15.3.0
m68k         randconfig-2200-20261211    gcc-16.2.0 smatch
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2101-20261212    gcc-10.5.0 cocci
m68k        randconfig-r2101-20261212    gcc-11.5.0 cocci
m68k        randconfig-r2105-20261212    clang-24   cocci
m68k        randconfig-r2111-20261212    gcc-8.5.0  cocci
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261211    gcc-8.5.0
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2000-20261213    gcc-15.3.0
microblaze   randconfig-2001-20261211    gcc-8.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze  randconfig-r2100-20261211    gcc-12.5.0 cocci
microblaze  randconfig-r2103-20261212    gcc-10.5.0 cocci
microblaze  randconfig-r2301-20261212    clang-24   sparse
mips             cu1000-neo_defconfig    clang-17
mips             cu1000-neo_defconfig    clang-21
mips                   ip30_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-21
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips              maltaaprp_defconfig    clang-17
mips            maltaup_xpa_defconfig    gcc-16.2.0
mips                omega2p_defconfig    clang-17
mips         randconfig-2000-20261212    clang-22
mips         randconfig-2000-20261212    clang-24
mips         randconfig-2001-20261212    clang-22
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2002-20261212    clang-22
mips         randconfig-2002-20261212    clang-24
mips         randconfig-2200-20261211    clang-24   smatch
mips         randconfig-2200-20261212    clang-19   smatch
mips         randconfig-2200-20261212    clang-20   smatch
mips         randconfig-2200-20261214    clang-24   smatch
mips        randconfig-r2100-20261212    gcc-10.5.0 cocci
mips        randconfig-r2102-20261212    gcc-8.5.0  cocci
mips        randconfig-r2107-20261212    clang-18   cocci
mips        randconfig-r2110-20261212    gcc-11.5.0 cocci
mips        randconfig-r2110-20261212    gcc-15.3.0 cocci
mips        randconfig-r2110-20261212    gcc-8.5.0  cocci
mips                  rb532_defconfig    clang-21
mips                 rt305x_defconfig    gcc-16.2.0
nios2                 10m50_defconfig    clang-21
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2002-20261211    clang-24
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2002-20261213    clang-17
nios2        randconfig-2003-20261211    clang-24
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2003-20261213    clang-17
nios2        randconfig-2200-20261211    gcc-8.5.0  smatch
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2107-20261212    gcc-8.5.0  cocci
nios2       randconfig-r2109-20261212    gcc-11.5.0 cocci
nios2       randconfig-r2304-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2305-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2309-20261212    clang-18   sparse
nios2       randconfig-r2311-20261212    gcc-8.5.0  sparse
openrisc           de0_nano_defconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    clang-22
openrisc     randconfig-2000-20261212    clang-24
openrisc     randconfig-2001-20261212    clang-22
openrisc     randconfig-2001-20261212    clang-24
openrisc     randconfig-2002-20261212    clang-22
openrisc     randconfig-2002-20261212    clang-24
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc    randconfig-r2102-20261213    gcc-13     cocci
openrisc    randconfig-r2104-20261212    gcc-10.5.0 cocci
openrisc    randconfig-r2105-20261213    gcc-13     cocci
openrisc    randconfig-r2106-20261212    clang-18   cocci
openrisc    randconfig-r2300-20261212    gcc-9.5.0  sparse
openrisc    randconfig-r2302-20261212    gcc-11.5.0 sparse
openrisc    randconfig-r2307-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2309-20261212    gcc-8.5.0  sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2002-20261211    gcc-10.5.0
parisc       randconfig-2002-20261212    clang-20
parisc       randconfig-2002-20261212    clang-24
parisc       randconfig-2003-20261211    gcc-10.5.0
parisc       randconfig-2003-20261212    clang-20
parisc       randconfig-2003-20261212    clang-24
parisc       randconfig-2200-20261211    gcc-15.3.0 smatch
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2101-20261212    gcc-9.5.0  cocci
parisc      randconfig-r2101-20261213    gcc-13     cocci
parisc      randconfig-r2302-20261212    gcc-9.5.0  sparse
parisc64                    defconfig    clang-24
powerpc            adder875_defconfig    gcc-16.2.0
powerpc         canyonlands_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc          iss476-smp_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    clang-21
powerpc         mpc837x_rdb_defconfig    gcc-16.2.0
powerpc              pcm030_defconfig    gcc-16.2.0
powerpc              ppc44x_defconfig    clang-17
powerpc              ppc64e_defconfig    clang-17
powerpc      randconfig-2000-20261211    gcc-16.2.0
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261211    gcc-16.2.0
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261211    gcc-16.2.0
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2003-20261211    gcc-10.5.0
powerpc      randconfig-2003-20261212    clang-20
powerpc      randconfig-2003-20261212    clang-24
powerpc      randconfig-2004-20261211    gcc-10.5.0
powerpc      randconfig-2004-20261212    clang-20
powerpc      randconfig-2004-20261212    clang-24
powerpc      randconfig-2200-20261211    clang-17   smatch
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc     randconfig-r2108-20261212    gcc-8.5.0  cocci
powerpc     randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc     randconfig-r2307-20261212    gcc-16.2.0 sparse
powerpc     randconfig-r2309-20261212    gcc-16.2.0 sparse
powerpc            sam440ep_defconfig    gcc-16.2.0
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc             tqm8555_defconfig    clang-17
powerpc             tqm8555_defconfig    gcc-16.2.0
powerpc                warp_defconfig    clang-17
powerpc64    randconfig-2000-20261211    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261211    gcc-16.2.0
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261211    gcc-16.2.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2003-20261211    gcc-10.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2003-20261212    clang-24
powerpc64    randconfig-2004-20261211    gcc-10.5.0
powerpc64    randconfig-2004-20261212    clang-20
powerpc64    randconfig-2004-20261212    clang-24
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64   randconfig-r2106-20261212    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261211    gcc-11.5.0 cocci
powerpc64   randconfig-r2109-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-24   cocci
powerpc64   randconfig-r2306-20261212    clang-18   sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2006-20261211    clang-24
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2007-20261211    clang-24
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv        randconfig-2200-20261213    clang-24   smatch
riscv       randconfig-r2101-20261211    gcc-12.5.0 cocci
riscv       randconfig-r2104-20261212    gcc-11.5.0 cocci
riscv       randconfig-r2105-20261212    gcc-10.5.0 cocci
riscv       randconfig-r2106-20261212    clang-24   cocci
riscv       randconfig-r2108-20261211    gcc-11.5.0 cocci
riscv       randconfig-r2304-20261212    clang-24   sparse
riscv       randconfig-r2306-20261212    gcc-16.2.0 sparse
s390                  debug_defconfig    clang-17
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261211    gcc-14.4.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2001-20261211    gcc-14.4.0
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2002-20261211    gcc-14.4.0
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2003-20261211    gcc-14.4.0
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2004-20261211    gcc-14.4.0
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2005-20261211    gcc-14.4.0
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2006-20261211    clang-24
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2007-20261211    clang-24
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2200-20261211    gcc-8.5.0  smatch
s390         randconfig-2200-20261212    clang-17   smatch
s390         randconfig-2200-20261212    clang-19   smatch
s390        randconfig-r2100-20261212    gcc-9.5.0  cocci
s390        randconfig-r2104-20261212    clang-24   cocci
s390        randconfig-r2107-20261211    gcc-11.5.0 cocci
sh                          defconfig    gcc-14
sh                  r7785rp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261211    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2001-20261211    gcc-16.2.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2001-20261213    gcc-13.5.0
sh           randconfig-2002-20261211    gcc-16.2.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2002-20261213    gcc-13.5.0
sh           randconfig-2003-20261211    gcc-16.2.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2003-20261213    gcc-13.5.0
sh           randconfig-2004-20261211    gcc-16.2.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2005-20261211    gcc-16.2.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2005-20261213    gcc-13.5.0
sh           randconfig-2006-20261211    clang-24
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2007-20261211    clang-24
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2100-20261213    gcc-13     cocci
sh          randconfig-r2108-20261212    clang-18   cocci
sh          randconfig-r2110-20261212    clang-24   cocci
sh          randconfig-r2302-20261212    clang-24   sparse
sh          randconfig-r2303-20261212    gcc-9.5.0  sparse
sh                  sdk7786_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh                   se7721_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh             sh7710voipgw_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    clang-17
sh          sh7785lcr_32bit_defconfig    gcc-16.2.0
sh                      ul2_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261211    clang-24
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2001-20261211    clang-24
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2002-20261213    gcc-14
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2003-20261213    gcc-14
sparc        randconfig-2200-20261211    gcc-13.5.0 smatch
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc       randconfig-r2100-20261212    clang-24   cocci
sparc       randconfig-r2102-20261211    gcc-12.5.0 cocci
sparc       randconfig-r2110-20261212    clang-18   cocci
sparc       randconfig-r2111-20261212    gcc-11.5.0 cocci
sparc       randconfig-r2303-20261212    clang-24   sparse
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261211    clang-24
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261211    clang-24
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2002-20261213    gcc-14
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2003-20261213    gcc-14
sparc64      randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64      randconfig-2200-20261212    clang-20   smatch
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64     randconfig-r2300-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2303-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2308-20261212    clang-18   sparse
sparc64     randconfig-r2310-20261212    gcc-16.2.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261211    clang-24
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2001-20261211    clang-24
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2002-20261212    clang-24
um           randconfig-2002-20261213    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2003-20261213    gcc-14
um           randconfig-2200-20261212    clang-24   smatch
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2106-20261212    gcc-14     cocci
um          randconfig-r2301-20261212    gcc-9.5.0  sparse
um          randconfig-r2304-20261212    gcc-11.5.0 sparse
um          randconfig-r2306-20261212    gcc-8.5.0  sparse
um                   x86_64_defconfig    gcc-14
um                   x86_64_defconfig    gcc-16.2.0
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261211    gcc-14
x86_64       randconfig-2000-20261212    clang-22
x86_64       randconfig-2000-20261212    clang-23
x86_64       randconfig-2001-20261211    gcc-14
x86_64       randconfig-2001-20261212    clang-22
x86_64       randconfig-2001-20261212    clang-23
x86_64       randconfig-2002-20261211    gcc-14
x86_64       randconfig-2002-20261212    clang-22
x86_64       randconfig-2002-20261212    clang-23
x86_64       randconfig-2003-20261211    gcc-14
x86_64       randconfig-2003-20261212    clang-22
x86_64       randconfig-2003-20261212    clang-23
x86_64       randconfig-2004-20261211    gcc-14
x86_64       randconfig-2004-20261212    clang-22
x86_64       randconfig-2004-20261212    clang-23
x86_64       randconfig-2005-20261211    gcc-14
x86_64       randconfig-2005-20261212    clang-22
x86_64       randconfig-2005-20261212    clang-23
x86_64       randconfig-2006-20261211    clang-22
x86_64       randconfig-2006-20261212    clang-22
x86_64       randconfig-2007-20261211    clang-22
x86_64       randconfig-2007-20261212    clang-22
x86_64       randconfig-2008-20261211    clang-22
x86_64       randconfig-2008-20261212    clang-22
x86_64       randconfig-2009-20261211    clang-22
x86_64       randconfig-2009-20261212    clang-22
x86_64       randconfig-2010-20261211    clang-22
x86_64       randconfig-2010-20261212    clang-22
x86_64       randconfig-2011-20261211    clang-22
x86_64       randconfig-2011-20261212    clang-22
x86_64       randconfig-2100-20261212    clang-22   cocci
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2101-20261212    clang-22   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2102-20261212    clang-22   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2103-20261212    clang-22   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2104-20261212    clang-22   cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2105-20261212    clang-22   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2200-20261211    gcc-14     smatch
x86_64       randconfig-2200-20261212    clang-22   smatch
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2300-20261212    clang-22   sparse
x86_64       randconfig-2301-20261212    clang-22   sparse
x86_64       randconfig-2302-20261212    clang-22   sparse
x86_64      randconfig-r2105-20261212    gcc-9.5.0  cocci
x86_64      randconfig-r2108-20261212    clang-24   cocci
x86_64      randconfig-r2108-20261212    gcc-15.3.0 cocci
x86_64      randconfig-r2109-20261212    gcc-8.5.0  cocci
x86_64      randconfig-r2311-20261212    gcc-16.2.0 sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261211    gcc-11.5.0
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261211    gcc-11.5.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2002-20261213    gcc-14
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2003-20261213    gcc-14
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa      randconfig-r2100-20261212    gcc-8.5.0  cocci
xtensa      randconfig-r2103-20261212    clang-24   cocci
xtensa      randconfig-r2107-20261212    gcc-11.5.0 cocci
xtensa      randconfig-r2111-20261212    gcc-15.3.0 cocci
xtensa      randconfig-r2301-20261212    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

