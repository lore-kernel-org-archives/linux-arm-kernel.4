Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E39606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 20:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XDoS+ran;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S81y8+eo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rLa6pnrvD7OEn9TQ7OphoTkgmpEgm/1I6jGzeBgg4pQ=; b=XDoS+ranVK8ubtGIXgdw2T5skl
	rAAPo2jDWfzef0PtI9Fg87n07IhLZlV7uAnADnHQ9X61vIJvp/dlmiiFAxpfGkgFdr7/VnBRkpnks
	RRie+5GfpGdMp9bF86Poo5ILJzcjGrk+oIsXkDiT8hbabUPyZU8iZnL7xaeDOKx1x/g+eG6M/sV4t
	2rP45tYkG0nDEPwM08UnjMrE2U05YrJ+OSD1zryKViYMNymXdHfmojiF+Bk/VNVz64gUNShFqxtVn
	xbH0ElgYzh0yUGn22JnZHG9Qh9ZaVAIWYe2inh1fNBp37g7NoU9ElNTzHLlGPjZQQeCkkrDnG1u4s
	bfPz7LCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeyZ-00000003egG-00cJ;
	Fri, 18 Dec 2026 20:54:51 +0000
Received: from mgamail.intel.com ([192.198.163.8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeyU-00000003efv-2DDr
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:54:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797627287; x=1829163287;
  h=date:from:to:cc:subject:message-id;
  bh=rLa6pnrvD7OEn9TQ7OphoTkgmpEgm/1I6jGzeBgg4pQ=;
  b=S81y8+eo2sSmGXxiN9bbAd9N6RKkaOn45LRSKhSV5tiAXeDyObTqPi//
   Jwrzuf4IHMFLtD0kM/Z5VD4+2uu33jzI/ygNWZBkAvYuFtnHIBUWAzTMj
   qency1zgH71PWRUciUkI8zOE+ZpQh/S0VLU+wIq9witiEq1kbisvZr2hz
   fSux0r4J6oTR96HH891wVJ3KdIiu7ZaQHgUjcUzEnBObq2e7cG4xwZg3V
   285ITdxvtv/H6WYWSp2LIP6sv2ovx7AUKricwb++M2XCeo0XuSS43JCvl
   iatW/taPgz0QfscTcYYG0SVhf2alNPNrOIAQ9pB7qnJJys1hv3qT3595N
   Q==;
X-CSE-ConnectionGUID: gtEJbu/GTiSZZUyMcR3IGg==
X-CSE-MsgGUID: sV5rbnwtTaScb2NZ+51h9w==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6681562"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6681562"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:54:46 -0800
X-CSE-ConnectionGUID: hYJEW8FWT6CGAgi9xPb8eg==
X-CSE-MsgGUID: R1qikehuQuK7dyI/GuBsEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18007148"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 18 Dec 2026 12:54:45 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeeyP-00000000Ruh-3vo3;
	Fri, 18 Dec 2026 20:54:41 +0000
Date: Sat, 19 Dec 2026 04:53:42 +0800
From: kernel test robot <lkp@intel.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: linux-arm-kernel@lists.infradead.org, arm@kernel.org
Subject: [soc:soc:arm] BUILD SUCCESS
 e1e83c74d8313076e6ba7ee872631c1e8cd87413
Message-ID: <20261219045342.UAV359Th-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_125446_590760_46013B1F 
X-CRM114-Status: UNSURE (   5.14  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.3 (-----)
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git soc/arm
branch HEAD: e1e83c74d8313076e6ba7ee872631c1e8cd87413  Merge tag 'arm-soc/for-7.5/soc' of https://github.com/Broadcom/stblinux into soc/arm

elapsed time: 1585m

configs tested: 434
configs skipped: 252

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261217    gcc-8.5.0
alpha        randconfig-2000-20261218    gcc-16.2.0
alpha        randconfig-2001-20261217    gcc-8.5.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha       randconfig-r2107-20261218    clang-24   cocci
alpha       randconfig-r2109-20261218    clang-24   cocci
alpha       randconfig-r2307-20261218    clang-24   sparse
alpha       randconfig-r2308-20261218    gcc-13.5.0 sparse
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
arc          randconfig-2006-20261218    clang-24
arc          randconfig-2007-20261218    clang-24
arc          randconfig-2200-20261217    gcc-8.5.0  smatch
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc         randconfig-r2100-20261218    gcc-13.5.0 cocci
arc         randconfig-r2103-20261218    clang-18   cocci
arc         randconfig-r2104-20261217    gcc-8.5.0  cocci
arc         randconfig-r2107-20261218    gcc-11.5.0 cocci
arc         randconfig-r2303-20261218    gcc-14     sparse
arc         randconfig-r2305-20261218    gcc-14     sparse
arc         randconfig-r2308-20261218    gcc-11.5.0 sparse
arc                   tb10x_defconfig    gcc-16.2.0
arm               aspeed_g5_defconfig    clang-17
arm                clps711x_defconfig    clang-19
arm                         defconfig    gcc-16.2.0
arm               imx_v6_v7_defconfig    clang-19
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261217    clang-17
arm          randconfig-2000-20261218    clang-18
arm          randconfig-2001-20261217    clang-17
arm          randconfig-2001-20261218    clang-18
arm          randconfig-2002-20261217    clang-17
arm          randconfig-2002-20261218    clang-18
arm          randconfig-2003-20261218    clang-24
arm          randconfig-2004-20261218    clang-24
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2200-20261217    gcc-13.5.0 smatch
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm         randconfig-r2100-20261218    clang-24   cocci
arm         randconfig-r2108-20261218    clang-24   cocci
arm         randconfig-r2109-20261218    gcc-11.5.0 cocci
arm         randconfig-r2303-20261218    clang-20   sparse
arm         randconfig-r2310-20261218    gcc-11.5.0 sparse
arm                   u8500_defconfig    clang-17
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
arm64       randconfig-r2106-20261217    gcc-14.4.0 cocci
arm64       randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2111-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2303-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2304-20261218    clang-20   sparse
arm64       randconfig-r2305-20261218    clang-20   sparse
arm64       randconfig-r2307-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2308-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2308-20261218    gcc-16.2.0 sparse
arm64       randconfig-r2309-20261218    gcc-11.5.0 sparse
arm64       randconfig-r2310-20261218    gcc-16.2.0 sparse
csky                        defconfig    clang-19
csky                        defconfig    clang-24
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2001-20261218    gcc-16.2.0
csky         randconfig-2002-20261217    gcc-16.2.0
csky         randconfig-2002-20261218    gcc-16.2.0
csky         randconfig-2003-20261217    gcc-16.2.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky        randconfig-r2103-20261218    clang-24   cocci
csky        randconfig-r2307-20261218    gcc-11.5.0 sparse
csky        randconfig-r2307-20261218    gcc-16.2.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261218    gcc-16.2.0
hexagon      randconfig-2001-20261218    gcc-16.2.0
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261218    clang-24
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon     randconfig-r2104-20261218    clang-18   cocci
hexagon     randconfig-r2105-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2107-20261217    gcc-14.4.0 cocci
hexagon     randconfig-r2311-20261218    clang-24   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2001-20261218    clang-23
i386         randconfig-2002-20261218    clang-23
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2004-20261218    clang-23
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261218    gcc-14
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261218    gcc-14
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2103-20261218    clang-23   cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2300-20261217    gcc-14     sparse
i386         randconfig-2300-20261218    clang-23   sparse
i386         randconfig-2301-20261217    gcc-14     sparse
i386         randconfig-2301-20261218    clang-23   sparse
i386         randconfig-2302-20261217    gcc-14     sparse
i386         randconfig-2302-20261218    clang-23   sparse
i386        randconfig-r2106-20261218    gcc-11.5.0 cocci
i386        randconfig-r2106-20261218    gcc-8.5.0  cocci
i386        randconfig-r2111-20261217    gcc-14.4.0 cocci
i386        randconfig-r2111-20261218    clang-24   cocci
i386        randconfig-r2301-20261218    gcc-14     sparse
i386        randconfig-r2304-20261218    gcc-14     sparse
loongarch    randconfig-2000-20261217    gcc-8.5.0
loongarch    randconfig-2000-20261218    gcc-12.5.0
loongarch    randconfig-2001-20261217    gcc-8.5.0
loongarch    randconfig-2001-20261218    gcc-12.5.0
loongarch    randconfig-2002-20261218    clang-24
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch   randconfig-r2103-20261218    gcc-13.5.0 cocci
loongarch   randconfig-r2104-20261218    clang-24   cocci
loongarch   randconfig-r2107-20261218    gcc-8.5.0  cocci
loongarch   randconfig-r2108-20261218    gcc-11.5.0 cocci
loongarch   randconfig-r2309-20261218    gcc-13.5.0 sparse
m68k         randconfig-2000-20261217    gcc-8.5.0
m68k         randconfig-2000-20261218    gcc-16.2.0
m68k         randconfig-2001-20261217    gcc-8.5.0
m68k         randconfig-2001-20261218    gcc-16.2.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k        randconfig-r2101-20261217    gcc-8.5.0  cocci
m68k        randconfig-r2101-20261218    clang-18   cocci
m68k        randconfig-r2103-20261217    gcc-8.5.0  cocci
m68k        randconfig-r2105-20261218    gcc-13.5.0 cocci
m68k        randconfig-r2109-20261217    gcc-14.4.0 cocci
m68k        randconfig-r2306-20261218    clang-24   sparse
m68k        randconfig-r2311-20261218    gcc-11.5.0 sparse
m68k                   sun3_defconfig    clang-24
microblaze   randconfig-2000-20261217    gcc-8.5.0
microblaze   randconfig-2000-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261217    gcc-8.5.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze  randconfig-r2108-20261218    gcc-8.5.0  cocci
microblaze  randconfig-r2303-20261218    gcc-10.5.0 sparse
microblaze  randconfig-r2309-20261218    clang-24   sparse
microblaze  randconfig-r2310-20261218    gcc-13.5.0 sparse
mips             cu1830-neo_defconfig    clang-17
mips                   ip22_defconfig    clang-19
mips                   ip32_defconfig    gcc-16.2.0
mips               lemote2f_defconfig    clang-19
mips              loongson3_defconfig    gcc-16.2.0
mips              maltaaprp_defconfig    clang-24
mips         randconfig-2000-20261217    gcc-9.5.0
mips         randconfig-2000-20261218    clang-24
mips         randconfig-2001-20261217    gcc-9.5.0
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2002-20261217    gcc-9.5.0
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2200-20261218    clang-21   smatch
mips        randconfig-r2100-20261217    gcc-8.5.0  cocci
mips        randconfig-r2301-20261218    clang-20   sparse
mips        randconfig-r2302-20261218    clang-20   sparse
mips        randconfig-r2306-20261218    gcc-16.2.0 sparse
mips                  rm200_defconfig    clang-17
nios2                 10m50_defconfig    gcc-16.2.0
nios2        randconfig-2000-20261217    gcc-8.5.0
nios2        randconfig-2000-20261218    gcc-12.5.0
nios2        randconfig-2001-20261217    gcc-8.5.0
nios2        randconfig-2001-20261218    gcc-12.5.0
nios2        randconfig-2002-20261218    clang-24
nios2        randconfig-2003-20261218    clang-24
nios2        randconfig-2200-20261217    gcc-8.5.0  smatch
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2       randconfig-r2102-20261218    clang-24   cocci
nios2       randconfig-r2102-20261218    gcc-13.5.0 cocci
nios2       randconfig-r2110-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2300-20261218    gcc-14     sparse
nios2       randconfig-r2301-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2306-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2307-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2308-20261218    clang-24   sparse
openrisc     randconfig-2000-20261217    gcc-9.5.0
openrisc     randconfig-2000-20261218    clang-24
openrisc     randconfig-2001-20261217    gcc-9.5.0
openrisc     randconfig-2001-20261218    clang-24
openrisc     randconfig-2002-20261217    gcc-9.5.0
openrisc     randconfig-2002-20261218    clang-24
openrisc     randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc    randconfig-r2101-20261218    clang-24   cocci
openrisc    randconfig-r2105-20261218    clang-18   cocci
openrisc    randconfig-r2110-20261218    gcc-8.5.0  cocci
openrisc    randconfig-r2302-20261218    gcc-10.5.0 sparse
parisc        generic-64bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261217    gcc-8.5.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2001-20261217    gcc-8.5.0
parisc       randconfig-2001-20261218    gcc-12.5.0
parisc       randconfig-2002-20261218    clang-18
parisc       randconfig-2003-20261218    clang-18
parisc       randconfig-2200-20261217    gcc-13.5.0 smatch
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc              cm5200_defconfig    clang-17
powerpc             mpc512x_defconfig    clang-24
powerpc          mpc885_ads_defconfig    clang-17
powerpc      randconfig-2000-20261218    gcc-8.5.0
powerpc      randconfig-2001-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2003-20261218    clang-18
powerpc      randconfig-2004-20261218    clang-18
powerpc      randconfig-2200-20261217    clang-21   smatch
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc     randconfig-r2300-20261218    gcc-10.5.0 sparse
powerpc     randconfig-r2306-20261218    gcc-11.5.0 sparse
powerpc     randconfig-r2309-20261218    gcc-16.2.0 sparse
powerpc                warp_defconfig    clang-24
powerpc64    randconfig-2000-20261218    gcc-8.5.0
powerpc64    randconfig-2001-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2004-20261218    clang-18
powerpc64    randconfig-2200-20261217    clang-17   smatch
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64   randconfig-r2100-20261218    clang-18   cocci
powerpc64   randconfig-r2102-20261217    gcc-8.5.0  cocci
powerpc64   randconfig-r2102-20261218    clang-18   cocci
powerpc64   randconfig-r2106-20261218    gcc-8.5.0  cocci
powerpc64   randconfig-r2305-20261218    gcc-13.5.0 sparse
powerpc64   randconfig-r2310-20261218    clang-24   sparse
riscv                       defconfig    clang-17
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
riscv       randconfig-r2107-20261218    gcc-8.5.0  cocci
riscv       randconfig-r2300-20261218    gcc-13.5.0 sparse
riscv       randconfig-r2301-20261218    gcc-10.5.0 sparse
riscv       randconfig-r2302-20261218    gcc-13.5.0 sparse
riscv       randconfig-r2310-20261218    gcc-13.5.0 sparse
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
s390         randconfig-2200-20261218    clang-17   smatch
s390        randconfig-r2104-20261218    gcc-13.5.0 cocci
s390        randconfig-r2105-20261218    gcc-13.5.0 cocci
s390        randconfig-r2302-20261218    gcc-14     sparse
s390        randconfig-r2304-20261218    gcc-13.5.0 sparse
s390        randconfig-r2305-20261218    gcc-10.5.0 sparse
sh                     espt_defconfig    gcc-16.2.0
sh                  r7780mp_defconfig    clang-17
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
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh          randconfig-r2105-20261218    clang-24   cocci
sh          randconfig-r2106-20261218    clang-24   cocci
sh          randconfig-r2110-20261218    gcc-8.5.0  cocci
sh          randconfig-r2311-20261218    gcc-13.5.0 sparse
sh                  rsk7201_defconfig    gcc-16.2.0
sh                   se7206_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh                sh7763rdp_defconfig    clang-24
sparc        randconfig-2000-20261218    clang-22
sparc        randconfig-2001-20261218    clang-22
sparc        randconfig-2002-20261217    gcc-14
sparc        randconfig-2002-20261218    clang-17
sparc        randconfig-2003-20261217    gcc-14
sparc        randconfig-2003-20261218    clang-17
sparc        randconfig-2200-20261217    gcc-11.5.0 smatch
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc       randconfig-r2100-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2108-20261218    gcc-8.5.0  cocci
sparc       randconfig-r2110-20261217    gcc-14.4.0 cocci
sparc       randconfig-r2110-20261218    clang-24   cocci
sparc       randconfig-r2300-20261218    clang-20   sparse
sparc       randconfig-r2309-20261218    gcc-13.5.0 sparse
sparc               sparc64_defconfig    clang-24
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  alldefconfig    clang-24
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2001-20261218    clang-22
sparc64      randconfig-2002-20261217    gcc-14
sparc64      randconfig-2002-20261218    clang-17
sparc64      randconfig-2003-20261217    gcc-14
sparc64      randconfig-2003-20261218    clang-17
sparc64      randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64     randconfig-r2311-20261218    gcc-16.2.0 sparse
um           randconfig-2000-20261218    clang-22
um           randconfig-2001-20261218    clang-22
um           randconfig-2002-20261217    gcc-14
um           randconfig-2002-20261218    clang-17
um           randconfig-2003-20261217    gcc-14
um           randconfig-2003-20261218    clang-17
um           randconfig-2200-20261217    gcc-14     smatch
um           randconfig-2200-20261218    clang-17   smatch
um          randconfig-r2102-20261218    gcc-13.5.0 cocci
um          randconfig-r2111-20261218    gcc-11.5.0 cocci
um          randconfig-r2304-20261218    gcc-10.5.0 sparse
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261217    clang-23
x86_64       randconfig-2000-20261218    clang-23
x86_64       randconfig-2001-20261217    clang-23
x86_64       randconfig-2001-20261218    clang-23
x86_64       randconfig-2002-20261217    clang-23
x86_64       randconfig-2002-20261218    clang-23
x86_64       randconfig-2003-20261217    clang-23
x86_64       randconfig-2003-20261218    clang-23
x86_64       randconfig-2004-20261217    clang-23
x86_64       randconfig-2004-20261218    clang-23
x86_64       randconfig-2005-20261217    clang-23
x86_64       randconfig-2005-20261218    clang-23
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2009-20261218    gcc-14
x86_64       randconfig-2010-20261218    gcc-14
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
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2301-20261217    gcc-14     sparse
x86_64       randconfig-2301-20261218    clang-23   sparse
x86_64       randconfig-2302-20261217    gcc-14     sparse
x86_64       randconfig-2302-20261218    clang-23   sparse
x86_64      randconfig-r2108-20261217    gcc-14.4.0 cocci
x86_64      randconfig-r2306-20261218    gcc-13.5.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa          audio_kc705_defconfig    clang-19
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa                  iss_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261218    gcc-16.2.0
xtensa       randconfig-2001-20261218    gcc-16.2.0
xtensa       randconfig-2002-20261217    gcc-14
xtensa       randconfig-2002-20261218    clang-17
xtensa       randconfig-2003-20261217    gcc-14
xtensa       randconfig-2003-20261218    clang-17
xtensa       randconfig-2200-20261217    gcc-13.5.0 smatch
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa      randconfig-r2103-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2104-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2111-20261218    gcc-8.5.0  cocci
xtensa            smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

