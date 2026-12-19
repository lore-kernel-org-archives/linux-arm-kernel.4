Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6D1606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lNk+FlId;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mgU4letG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xqNvS/5I23BjFKHz03wxjlaK4Pv8pTmGPZm0XN+eReU=; b=lNk+FlIdpMiQdYQpBXJisid2xM
	pHvRjnLwrMMOLnqdlxCUr+qy86RCgyfM+zpWOvDESHtepVU+IjS6qFpvJZteqbTEn+4Mszfm0EvaC
	ZJ/elveQl5nHKxQS0QDba5JoW3oZNSzxHYauOditt3/v4pFyo1hXFL07ix7ECqLSc5+e2lquOYJgY
	X0P63SuB/WT7CQu0wZS6N4HtS6WdpzHxF2LGeyuTNzH2Xdreyn0EbYGzb+lZ7xwvcQRgec3SViMMt
	tqYFMZt7XOFJO1R71EyX/8XvLkNePMnCobKS1m7gx7M0XzDnXAeir1lF9+rWzqLwG/ziEXK+J01YM
	pCqXMMFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesTZ-00000004f9S-3dYi;
	Sat, 19 Dec 2026 11:19:45 +0000
Received: from mgamail.intel.com ([192.198.163.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesTW-00000004f8C-3MTB
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:19:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797679183; x=1829215183;
  h=date:from:to:cc:subject:message-id;
  bh=xqNvS/5I23BjFKHz03wxjlaK4Pv8pTmGPZm0XN+eReU=;
  b=mgU4letG4j9BhAI7mYmwPcHgv+aDb7m+UNmXaAJz4DTKBGr9T1hSw/LU
   XaZMqxgpO4AZGkW74BwYejcQqgW7PC10q0orIp26GRo8ukDwGpIJ+L5tf
   oIY4SUJCUrD1W0SsAyKeZgzM2mdR2/P63s91HwnuI8oW+cMwmk5OtcsmF
   ALrG2i3MEjXWuRWdRn58G1gQE5WSw/ta3OxXui/9md2j9+gbQpCCHpFrx
   Cz3uVlqIc+fqOgGB8tSRm0XMnmzjpYHbFRVPiSs1utaj08eG6cjTQw6ub
   62R/sQcHz0/s6gQFkxLb7y0rR9eRRgRQsu8i7A1vn81bEw6qIeQWOOJr3
   w==;
X-CSE-ConnectionGUID: sPpbIkoyQeGkSPHSCgw9MQ==
X-CSE-MsgGUID: O3LkY48xRdq57g70qf7miA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6827182"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6827182"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 03:19:42 -0800
X-CSE-ConnectionGUID: SI02u2HhSvKU+CMzl1TQPQ==
X-CSE-MsgGUID: k1eeNtDsRaSXTuaF2W1v3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18985660"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 19 Dec 2026 03:19:41 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xesTR-00000000T49-2w3p;
	Sat, 19 Dec 2026 11:19:37 +0000
Date: Sat, 19 Dec 2026 19:19:27 +0800
From: kernel test robot <lkp@intel.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: linux-arm-kernel@lists.infradead.org, arm@kernel.org
Subject: [soc:soc:drivers] BUILD SUCCESS
 68ab942374ed99a17bba38906cf993c8b5fc3013
Message-ID: <20261219191927.bK5vNKoo-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_031942_938022_7C4F03ED 
X-CRM114-Status: UNSURE (   5.39  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git soc/drivers
branch HEAD: 68ab942374ed99a17bba38906cf993c8b5fc3013  Merge tag 'arm-soc/for-7.5/drivers' of https://github.com/Broadcom/stblinux into soc/drivers

elapsed time: 2451m

configs tested: 510
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261218    gcc-16.2.0
alpha        randconfig-2000-20261219    gcc-13.5.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2001-20261219    gcc-13.5.0
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha       randconfig-r2103-20261219    clang-24   cocci
alpha       randconfig-r2107-20261218    clang-24   cocci
alpha       randconfig-r2107-20261218    gcc-13     cocci
alpha       randconfig-r2109-20261218    clang-24   cocci
alpha       randconfig-r2307-20261218    clang-24   sparse
alpha       randconfig-r2308-20261218    gcc-13.5.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261218    gcc-8.5.0
arc          randconfig-2000-20261219    gcc-13.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2001-20261219    gcc-13.5.0
arc          randconfig-2002-20261218    gcc-8.5.0
arc          randconfig-2002-20261219    gcc-13.5.0
arc          randconfig-2003-20261218    gcc-8.5.0
arc          randconfig-2003-20261219    gcc-13.5.0
arc          randconfig-2004-20261218    gcc-8.5.0
arc          randconfig-2004-20261219    gcc-13.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2006-20261218    clang-24
arc          randconfig-2006-20261219    gcc-8.5.0
arc          randconfig-2007-20261218    clang-24
arc          randconfig-2007-20261219    gcc-8.5.0
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc          randconfig-2200-20261219    gcc-13.5.0 smatch
arc         randconfig-r2100-20261218    gcc-13.5.0 cocci
arc         randconfig-r2103-20261218    clang-18   cocci
arc         randconfig-r2107-20261218    gcc-11.5.0 cocci
arc         randconfig-r2303-20261218    gcc-14     sparse
arc         randconfig-r2303-20261219    gcc-8.5.0  sparse
arc         randconfig-r2305-20261218    gcc-14     sparse
arc         randconfig-r2309-20261219    gcc-8.5.0  sparse
arc                   tb10x_defconfig    gcc-16.2.0
arc                vdk_hs38_defconfig    gcc-16.2.0
arm               aspeed_g4_defconfig    clang-17
arm                         defconfig    gcc-16.2.0
arm                keystone_defconfig    clang-17
arm                multi_v7_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261218    clang-18
arm          randconfig-2000-20261219    gcc-16.2.0
arm          randconfig-2001-20261218    clang-18
arm          randconfig-2001-20261219    gcc-16.2.0
arm          randconfig-2002-20261218    clang-18
arm          randconfig-2002-20261219    gcc-16.2.0
arm          randconfig-2003-20261218    clang-24
arm          randconfig-2003-20261219    gcc-8.5.0
arm          randconfig-2004-20261218    clang-24
arm          randconfig-2004-20261219    gcc-8.5.0
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2005-20261219    gcc-8.5.0
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2006-20261219    gcc-8.5.0
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm         randconfig-r2108-20261218    clang-24   cocci
arm         randconfig-r2109-20261218    gcc-11.5.0 cocci
arm                vexpress_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261218    clang-18
arm64        randconfig-2000-20261219    gcc-16.2.0
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2001-20261219    gcc-16.2.0
arm64        randconfig-2002-20261218    clang-18
arm64        randconfig-2002-20261219    gcc-16.2.0
arm64        randconfig-2003-20261218    gcc-16.2.0
arm64        randconfig-2003-20261219    gcc-9.5.0
arm64        randconfig-2004-20261218    gcc-16.2.0
arm64        randconfig-2004-20261219    gcc-9.5.0
arm64        randconfig-2005-20261218    gcc-16.2.0
arm64        randconfig-2005-20261219    gcc-9.5.0
arm64        randconfig-2006-20261218    gcc-16.2.0
arm64        randconfig-2006-20261219    gcc-9.5.0
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-2200-20261219    clang-17   smatch
arm64       randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2301-20261219    gcc-8.5.0  sparse
arm64       randconfig-r2307-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2308-20261218    gcc-13.5.0 sparse
csky                        defconfig    clang-24
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2000-20261219    gcc-15.3.0
csky         randconfig-2001-20261218    gcc-16.2.0
csky         randconfig-2001-20261219    gcc-15.3.0
csky         randconfig-2002-20261218    gcc-16.2.0
csky         randconfig-2002-20261219    gcc-9.5.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2003-20261219    gcc-9.5.0
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky        randconfig-r2105-20261219    clang-24   cocci
csky        randconfig-r2305-20261219    gcc-8.5.0  sparse
hexagon                  alldefconfig    clang-17
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261218    gcc-16.2.0
hexagon      randconfig-2000-20261219    gcc-15.3.0
hexagon      randconfig-2001-20261218    gcc-16.2.0
hexagon      randconfig-2001-20261219    gcc-15.3.0
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2002-20261219    gcc-8.5.0
hexagon      randconfig-2003-20261218    clang-24
hexagon      randconfig-2003-20261219    gcc-8.5.0
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon     randconfig-r2104-20261218    clang-18   cocci
hexagon     randconfig-r2300-20261219    gcc-8.5.0  sparse
hexagon     randconfig-r2311-20261218    clang-24   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2000-20261219    gcc-14
i386         randconfig-2001-20261218    clang-23
i386         randconfig-2001-20261219    gcc-14
i386         randconfig-2002-20261218    clang-23
i386         randconfig-2002-20261219    gcc-14
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2003-20261219    gcc-14
i386         randconfig-2004-20261218    clang-23
i386         randconfig-2004-20261219    gcc-14
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2005-20261219    gcc-14
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2006-20261219    clang-23
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2007-20261219    clang-23
i386         randconfig-2008-20261218    gcc-14
i386         randconfig-2008-20261219    clang-23
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2009-20261219    clang-23
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2010-20261219    clang-23
i386         randconfig-2011-20261218    gcc-14
i386         randconfig-2011-20261219    clang-23
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2012-20261219    clang-23
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2100-20261219    gcc-14     cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2101-20261219    gcc-14     cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2102-20261219    gcc-14     cocci
i386         randconfig-2103-20261218    clang-23   cocci
i386         randconfig-2103-20261219    gcc-14     cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2104-20261219    gcc-14     cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2105-20261219    gcc-14     cocci
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2200-20261219    clang-23   smatch
i386         randconfig-2300-20261218    clang-23   sparse
i386         randconfig-2300-20261219    gcc-14     sparse
i386         randconfig-2301-20261218    clang-23   sparse
i386         randconfig-2301-20261219    gcc-14     sparse
i386         randconfig-2302-20261218    clang-23   sparse
i386         randconfig-2302-20261219    gcc-14     sparse
i386        randconfig-r2106-20261218    gcc-11.5.0 cocci
i386        randconfig-r2111-20261218    clang-24   cocci
i386        randconfig-r2301-20261218    gcc-14     sparse
i386        randconfig-r2304-20261218    gcc-14     sparse
i386        randconfig-r2306-20261219    gcc-8.5.0  sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261218    gcc-12.5.0
loongarch    randconfig-2000-20261219    gcc-15.3.0
loongarch    randconfig-2001-20261218    gcc-12.5.0
loongarch    randconfig-2001-20261219    gcc-15.3.0
loongarch    randconfig-2002-20261218    clang-24
loongarch    randconfig-2002-20261219    gcc-8.5.0
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2003-20261219    gcc-8.5.0
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch   randconfig-r2103-20261218    gcc-13.5.0 cocci
loongarch   randconfig-r2108-20261218    gcc-11.5.0 cocci
loongarch   randconfig-r2309-20261218    gcc-13.5.0 sparse
loongarch   randconfig-r2311-20261219    gcc-8.5.0  sparse
m68k                        defconfig    clang-22
m68k         randconfig-2000-20261218    gcc-16.2.0
m68k         randconfig-2000-20261219    gcc-13.5.0
m68k         randconfig-2001-20261218    gcc-16.2.0
m68k         randconfig-2001-20261219    gcc-13.5.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
m68k        randconfig-r2101-20261218    clang-18   cocci
m68k        randconfig-r2105-20261218    gcc-13.5.0 cocci
m68k        randconfig-r2108-20261218    gcc-13     cocci
m68k        randconfig-r2303-20261218    gcc-14     sparse
m68k        randconfig-r2306-20261218    clang-24   sparse
m68k                   sun3_defconfig    clang-24
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261218    gcc-16.2.0
microblaze   randconfig-2000-20261219    gcc-13.5.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261219    gcc-13.5.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2303-20261218    gcc-10.5.0 sparse
microblaze  randconfig-r2308-20261219    gcc-8.5.0  sparse
microblaze  randconfig-r2309-20261218    clang-24   sparse
microblaze  randconfig-r2310-20261218    gcc-13.5.0 sparse
mips                  eyeq6_defconfig    clang-17
mips                   ip22_defconfig    gcc-16.2.0
mips              loongson1_defconfig    clang-17
mips             loongson2k_defconfig    clang-17
mips              loongson3_defconfig    gcc-16.2.0
mips                  malta_defconfig    clang-17
mips              maltaaprp_defconfig    clang-24
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261218    clang-24
mips         randconfig-2000-20261219    gcc-11.5.0
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2001-20261219    gcc-11.5.0
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2002-20261219    gcc-11.5.0
mips         randconfig-2200-20261218    clang-21   smatch
mips         randconfig-2200-20261219    gcc-8.5.0  smatch
mips        randconfig-r2102-20261219    clang-24   cocci
nios2                 10m50_defconfig    gcc-16.2.0
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261218    gcc-12.5.0
nios2        randconfig-2000-20261219    gcc-15.3.0
nios2        randconfig-2001-20261218    gcc-12.5.0
nios2        randconfig-2001-20261219    gcc-15.3.0
nios2        randconfig-2002-20261218    clang-24
nios2        randconfig-2002-20261219    gcc-8.5.0
nios2        randconfig-2003-20261218    clang-24
nios2        randconfig-2003-20261219    gcc-8.5.0
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-2200-20261219    gcc-8.5.0  smatch
nios2       randconfig-r2101-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2102-20261218    gcc-13.5.0 cocci
nios2       randconfig-r2106-20261218    gcc-13     cocci
nios2       randconfig-r2110-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2300-20261218    gcc-14     sparse
nios2       randconfig-r2306-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2307-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2308-20261218    clang-24   sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261218    clang-24
openrisc     randconfig-2000-20261219    gcc-11.5.0
openrisc     randconfig-2001-20261218    clang-24
openrisc     randconfig-2001-20261219    gcc-11.5.0
openrisc     randconfig-2002-20261218    clang-24
openrisc     randconfig-2002-20261219    gcc-11.5.0
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc    randconfig-r2103-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2105-20261218    clang-18   cocci
openrisc    randconfig-r2105-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2302-20261218    gcc-10.5.0 sparse
openrisc    randconfig-r2310-20261219    gcc-16.2.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2000-20261219    gcc-15.3.0
parisc       randconfig-2001-20261218    gcc-12.5.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2002-20261218    clang-18
parisc       randconfig-2002-20261219    clang-23
parisc       randconfig-2003-20261218    clang-18
parisc       randconfig-2003-20261219    clang-23
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc       randconfig-2200-20261219    gcc-15.3.0 smatch
parisc64                    defconfig    clang-22
powerpc             mpc512x_defconfig    clang-24
powerpc      randconfig-2000-20261218    gcc-8.5.0
powerpc      randconfig-2000-20261219    clang-24
powerpc      randconfig-2001-20261218    gcc-8.5.0
powerpc      randconfig-2001-20261219    clang-24
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261219    clang-24
powerpc      randconfig-2003-20261218    clang-18
powerpc      randconfig-2003-20261219    clang-23
powerpc      randconfig-2004-20261218    clang-18
powerpc      randconfig-2004-20261219    clang-23
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc     randconfig-r2102-20261218    gcc-11.5.0 cocci
powerpc     randconfig-r2300-20261218    gcc-10.5.0 sparse
powerpc     randconfig-r2300-20261218    gcc-14     sparse
powerpc     randconfig-r2307-20261219    gcc-8.5.0  sparse
powerpc     randconfig-r2311-20261219    gcc-16.2.0 sparse
powerpc                warp_defconfig    clang-17
powerpc                warp_defconfig    clang-24
powerpc64    randconfig-2000-20261218    gcc-8.5.0
powerpc64    randconfig-2000-20261219    clang-24
powerpc64    randconfig-2001-20261218    gcc-8.5.0
powerpc64    randconfig-2001-20261219    clang-24
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261219    clang-24
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2003-20261219    clang-23
powerpc64    randconfig-2004-20261218    clang-18
powerpc64    randconfig-2004-20261219    clang-23
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261219    clang-21   smatch
powerpc64   randconfig-r2100-20261218    clang-18   cocci
powerpc64   randconfig-r2100-20261219    clang-24   cocci
powerpc64   randconfig-r2102-20261218    clang-18   cocci
powerpc64   randconfig-r2106-20261218    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261218    gcc-13     cocci
powerpc64   randconfig-r2304-20261218    gcc-14     sparse
powerpc64   randconfig-r2304-20261219    gcc-8.5.0  sparse
powerpc64   randconfig-r2310-20261218    clang-24   sparse
riscv                       defconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261218    clang-17
riscv        randconfig-2000-20261219    gcc-16.2.0
riscv        randconfig-2001-20261218    clang-17
riscv        randconfig-2001-20261219    gcc-16.2.0
riscv        randconfig-2002-20261218    clang-17
riscv        randconfig-2002-20261219    gcc-16.2.0
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2003-20261219    gcc-16.2.0
riscv        randconfig-2004-20261218    clang-17
riscv        randconfig-2004-20261219    gcc-16.2.0
riscv        randconfig-2005-20261218    clang-17
riscv        randconfig-2005-20261219    gcc-16.2.0
riscv        randconfig-2006-20261218    gcc-9.5.0
riscv        randconfig-2006-20261219    gcc-16.2.0
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2007-20261219    gcc-16.2.0
riscv        randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
riscv       randconfig-r2107-20261218    gcc-8.5.0  cocci
riscv       randconfig-r2301-20261218    gcc-10.5.0 sparse
riscv       randconfig-r2310-20261218    gcc-13.5.0 sparse
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261218    clang-24
s390         randconfig-2000-20261219    gcc-12.5.0
s390         randconfig-2001-20261218    clang-24
s390         randconfig-2001-20261219    gcc-12.5.0
s390         randconfig-2002-20261218    clang-24
s390         randconfig-2002-20261219    gcc-12.5.0
s390         randconfig-2003-20261218    clang-24
s390         randconfig-2003-20261219    gcc-12.5.0
s390         randconfig-2004-20261218    clang-24
s390         randconfig-2004-20261219    gcc-12.5.0
s390         randconfig-2005-20261218    clang-24
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2006-20261218    gcc-9.5.0
s390         randconfig-2006-20261219    gcc-16.2.0
s390         randconfig-2007-20261218    gcc-9.5.0
s390         randconfig-2007-20261219    gcc-16.2.0
s390         randconfig-2200-20261218    clang-17   smatch
s390         randconfig-2200-20261219    clang-17   smatch
s390        randconfig-r2104-20261218    gcc-13.5.0 cocci
s390        randconfig-r2105-20261218    gcc-13.5.0 cocci
s390        randconfig-r2302-20261218    gcc-14     sparse
s390        randconfig-r2305-20261218    gcc-10.5.0 sparse
s390        randconfig-r2305-20261218    gcc-14     sparse
s390        randconfig-r2308-20261219    gcc-16.2.0 sparse
sh                          defconfig    gcc-14
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2000-20261219    gcc-16.2.0
sh           randconfig-2001-20261218    gcc-10.5.0
sh           randconfig-2001-20261219    gcc-16.2.0
sh           randconfig-2002-20261218    gcc-10.5.0
sh           randconfig-2002-20261219    gcc-16.2.0
sh           randconfig-2003-20261218    gcc-10.5.0
sh           randconfig-2003-20261219    gcc-16.2.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2004-20261219    gcc-16.2.0
sh           randconfig-2005-20261218    gcc-10.5.0
sh           randconfig-2005-20261219    gcc-16.2.0
sh           randconfig-2006-20261218    gcc-9.5.0
sh           randconfig-2006-20261219    gcc-16.2.0
sh           randconfig-2007-20261218    gcc-9.5.0
sh           randconfig-2007-20261219    gcc-16.2.0
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh          randconfig-r2101-20261219    clang-24   cocci
sh          randconfig-r2106-20261218    clang-24   cocci
sh          randconfig-r2110-20261218    gcc-8.5.0  cocci
sh          randconfig-r2111-20261218    gcc-13     cocci
sh          randconfig-r2311-20261218    gcc-13.5.0 sparse
sh                  rsk7201_defconfig    gcc-16.2.0
sh                sh7763rdp_defconfig    clang-24
sparc                    alldefconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261218    clang-22
sparc        randconfig-2000-20261219    gcc-14
sparc        randconfig-2001-20261218    clang-22
sparc        randconfig-2001-20261219    gcc-14
sparc        randconfig-2002-20261218    clang-17
sparc        randconfig-2002-20261219    gcc-15.3.0
sparc        randconfig-2003-20261218    clang-17
sparc        randconfig-2003-20261219    gcc-15.3.0
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc        randconfig-2200-20261219    gcc-16.2.0 smatch
sparc       randconfig-r2100-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc       randconfig-r2108-20261218    gcc-8.5.0  cocci
sparc       randconfig-r2110-20261218    clang-24   cocci
sparc       randconfig-r2309-20261218    gcc-13.5.0 sparse
sparc       randconfig-r2310-20261219    gcc-8.5.0  sparse
sparc               sparc64_defconfig    clang-24
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  alldefconfig    clang-24
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2000-20261219    gcc-14
sparc64      randconfig-2001-20261218    clang-22
sparc64      randconfig-2001-20261219    gcc-14
sparc64      randconfig-2002-20261218    clang-17
sparc64      randconfig-2002-20261219    gcc-15.3.0
sparc64      randconfig-2003-20261218    clang-17
sparc64      randconfig-2003-20261219    gcc-15.3.0
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64      randconfig-2200-20261219    clang-24   smatch
sparc64     randconfig-r2302-20261219    gcc-8.5.0  sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261218    clang-22
um           randconfig-2000-20261219    gcc-14
um           randconfig-2001-20261218    clang-22
um           randconfig-2001-20261219    gcc-14
um           randconfig-2002-20261218    clang-17
um           randconfig-2002-20261219    gcc-15.3.0
um           randconfig-2003-20261218    clang-17
um           randconfig-2003-20261219    gcc-15.3.0
um           randconfig-2200-20261218    clang-17   smatch
um           randconfig-2200-20261219    gcc-14     smatch
um          randconfig-r2102-20261218    gcc-13.5.0 cocci
um          randconfig-r2104-20261219    clang-24   cocci
um          randconfig-r2110-20261218    gcc-13     cocci
um          randconfig-r2111-20261218    gcc-11.5.0 cocci
um          randconfig-r2301-20261218    gcc-14     sparse
um          randconfig-r2304-20261218    gcc-10.5.0 sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261218    clang-23
x86_64       randconfig-2000-20261219    gcc-14
x86_64       randconfig-2001-20261218    clang-23
x86_64       randconfig-2001-20261219    gcc-14
x86_64       randconfig-2002-20261218    clang-23
x86_64       randconfig-2002-20261219    gcc-14
x86_64       randconfig-2003-20261218    clang-23
x86_64       randconfig-2003-20261219    gcc-14
x86_64       randconfig-2004-20261218    clang-23
x86_64       randconfig-2004-20261219    gcc-14
x86_64       randconfig-2005-20261218    clang-23
x86_64       randconfig-2005-20261219    gcc-14
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2006-20261219    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2007-20261219    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2008-20261219    gcc-14
x86_64       randconfig-2009-20261218    gcc-14
x86_64       randconfig-2009-20261219    gcc-14
x86_64       randconfig-2010-20261218    gcc-14
x86_64       randconfig-2010-20261219    gcc-14
x86_64       randconfig-2011-20261218    gcc-14
x86_64       randconfig-2011-20261219    gcc-14
x86_64       randconfig-2100-20261218    clang-23   cocci
x86_64       randconfig-2100-20261219    gcc-14     cocci
x86_64       randconfig-2101-20261218    clang-23   cocci
x86_64       randconfig-2101-20261219    gcc-14     cocci
x86_64       randconfig-2102-20261218    clang-23   cocci
x86_64       randconfig-2102-20261219    gcc-14     cocci
x86_64       randconfig-2103-20261218    clang-23   cocci
x86_64       randconfig-2103-20261219    gcc-14     cocci
x86_64       randconfig-2104-20261218    clang-23   cocci
x86_64       randconfig-2104-20261219    gcc-14     cocci
x86_64       randconfig-2105-20261218    clang-23   cocci
x86_64       randconfig-2105-20261219    gcc-14     cocci
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2300-20261219    gcc-14     sparse
x86_64       randconfig-2301-20261218    clang-23   sparse
x86_64       randconfig-2301-20261219    gcc-14     sparse
x86_64       randconfig-2302-20261218    clang-23   sparse
x86_64       randconfig-2302-20261219    gcc-14     sparse
x86_64      randconfig-r2100-20261218    gcc-11.5.0 cocci
x86_64      randconfig-r2302-20261218    gcc-14     sparse
x86_64      randconfig-r2306-20261218    gcc-13.5.0 sparse
x86_64      randconfig-r2306-20261219    gcc-16.2.0 sparse
x86_64      randconfig-r2307-20261219    gcc-16.2.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa          nommu_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261218    gcc-16.2.0
xtensa       randconfig-2000-20261219    gcc-15.3.0
xtensa       randconfig-2001-20261218    gcc-16.2.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2002-20261218    clang-17
xtensa       randconfig-2002-20261219    gcc-15.3.0
xtensa       randconfig-2003-20261218    clang-17
xtensa       randconfig-2003-20261219    gcc-15.3.0
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa      randconfig-r2103-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2104-20261218    gcc-11.5.0 cocci
xtensa      randconfig-r2104-20261218    gcc-13.5.0 cocci
xtensa      randconfig-r2111-20261218    gcc-8.5.0  cocci
xtensa      randconfig-r2309-20261219    gcc-16.2.0 sparse
xtensa            smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

