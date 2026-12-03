Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1044606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x8MHj4t3;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QoDd5CM5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oO73bg3SA6TzAbj/9uq0GSc5PHOYb2esIP4fLLj1/1s=; b=x8MHj4t3lyBSyyUjfzflDKHs9y
	+RqkEkMAHaJ/se3TXHdmI+3UGlmIMAM8mTOkbYMseqc3owQ3WKcdyHx9zFYDCrB+quaCna86/zzqa
	q8dWKEtxM59KfZ1/8beiLRDbQj7qE96DAON4TXZnu+5D8NXmywLWpHNJHPkdmKnTdINPtUJwNbhnQ
	2niDMQX1vaEpNsdGCSJ0qBj8paGpy89dzy2M9HJIWkxPq4dRznAJ5OZ+2IBG1ZWT9rurA/MV2iJAg
	GYyWmWgeoWw19n5kEqfjIe7qWurczMmRjpafhSwESrGT5NfhxdA4zjLkySF7N+ugTQwHlLsDf81Kn
	4tKUWMMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8he-0000000F7hu-3Rgq;
	Thu, 03 Dec 2026 15:26:34 +0000
Received: from mgamail.intel.com ([192.198.163.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8hb-0000000F7gm-1SVq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:26:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796311591; x=1827847591;
  h=date:from:to:cc:subject:message-id;
  bh=rnDFsNZXQ7QC2LLPLUeGxUvnYpcVrwjZ2FsEvTpyfuU=;
  b=QoDd5CM5bg/cLIxVI6vjnJHF+47dmp/kYwm4omK9XL7vHurXek+qziNm
   VGqcJhjcuPpg2KJTZRBK3t7P+eG88Xev8VTaND87uLYf7v9kFhTZmRybV
   0rDiQhd2pz407HyhA4SF3W93FNNFlBrrDinVeiBnc5wmktYy7Q4YNF8Q2
   OuYd1F82raHaEq6YvCTkohcdpOGV8trJYw815B3wY5Q8gsJ06CZcoH4Wa
   WTcVuY8otP1eAQSiUVFtM//wWs4zLdO1nGXBeIIcHcCx0i+GiMAirrivN
   yqPfQS68C+n9/Cc5JqLFjp65oXvqNRvYmXj7xrIKVyvgmvtmc5nDUaluI
   A==;
X-CSE-ConnectionGUID: Yf9DJ/PdT2uOG7PekK/WEQ==
X-CSE-MsgGUID: A1UCXhbWSnC5PPt+7y4g+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="28113"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="28113"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:26:31 -0800
X-CSE-ConnectionGUID: +son6QB7Q+SKgKmLmjGsog==
X-CSE-MsgGUID: jan9aqmCScazawTS+2xzoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14075856"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 07:26:29 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ8hW-00000001i2P-084X;
	Thu, 03 Dec 2026 15:26:26 +0000
Date: Thu, 03 Dec 2026 23:25:33 +0800
From: kernel test robot <lkp@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Subject: [linusw-nomadik:b4:ux500-epod-regulator-removal] BUILD
 SUCCESS 083a8bb6eab1824f9b530b4444c97370cdb36116
Message-ID: <20261203232533.mWtvx1Pz-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_072632_031659_5E36BE34 
X-CRM114-Status: UNSURE (   5.00  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.3 (--)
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
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-nomadik.git b4/ux500-epod-regulator-removal
branch HEAD: 083a8bb6eab1824f9b530b4444c97370cdb36116  mfd/regulator: db8500-prcmu: Remove EPOD regulators

elapsed time: 876m

configs tested: 643
configs skipped: 9

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261202    gcc-11.5.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261202    gcc-11.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261202    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261202    gcc-8.5.0  cocci
alpha                randconfig-r2103-20261202    clang-24   cocci
alpha                randconfig-r2107-20261202    gcc-14     cocci
alpha                randconfig-r2109-20261202    gcc-16.2.0 cocci
alpha                randconfig-r2303-20261202    gcc-8.5.0  sparse
alpha                randconfig-r2304-20261202    gcc-14.4.0 sparse
alpha                randconfig-r2305-20261202    gcc-9.5.0  sparse
alpha                randconfig-r2307-20261202    clang-18   sparse
alpha                randconfig-r2308-20261202    gcc-9.5.0  sparse
alpha                randconfig-r2309-20261202    gcc-13.5.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261202    gcc-8.5.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261202    gcc-8.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261202    gcc-8.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261202    gcc-8.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261202    gcc-8.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261202    gcc-8.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261202    gcc-8.5.0  smatch
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2105-20261202    gcc-14.4.0 cocci
arc                  randconfig-r2106-20261202    gcc-15.3.0 cocci
arc                  randconfig-r2106-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2108-20261202    gcc-13.5.0 cocci
arc                  randconfig-r2109-20261202    gcc-15.3.0 cocci
arc                  randconfig-r2109-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2302-20261202    gcc-8.5.0  sparse
arc                  randconfig-r2306-20261202    gcc-8.5.0  sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261202    gcc-13.5.0
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2001-20261202    gcc-13.5.0
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2002-20261202    gcc-13.5.0
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2200-20261202    gcc-8.5.0  smatch
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2100-20261202    clang-24   cocci
arm                  randconfig-r2101-20261202    clang-24   cocci
arm                  randconfig-r2103-20261202    clang-19   cocci
arm                  randconfig-r2104-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2105-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261202    gcc-12.5.0 cocci
arm                  randconfig-r2106-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2107-20261202    gcc-15.3.0 cocci
arm                  randconfig-r2108-20261202    clang-24   cocci
arm                  randconfig-r2111-20261202    gcc-15.3.0 cocci
arm                  randconfig-r2111-20261203    gcc-9.5.0  cocci
arm                  randconfig-r2300-20261202    clang-24   sparse
arm                  randconfig-r2300-20261202    gcc-8.5.0  sparse
arm                  randconfig-r2306-20261202    gcc-11.5.0 sparse
arm                  randconfig-r2307-20261202    clang-24   sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261203    clang-24
arm64                 randconfig-1001-20261203    clang-24
arm64                 randconfig-1002-20261203    clang-24
arm64                 randconfig-1003-20261203    clang-24
arm64                 randconfig-2000-20261202    gcc-13.5.0
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2001-20261202    gcc-13.5.0
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2002-20261202    gcc-13.5.0
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2200-20261202    clang-19   smatch
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                randconfig-r2102-20261202    clang-24   cocci
arm64                randconfig-r2103-20261202    clang-24   cocci
arm64                randconfig-r2109-20261202    gcc-8.5.0  cocci
arm64                randconfig-r2110-20261202    clang-17   cocci
arm64                randconfig-r2304-20261202    gcc-8.5.0  sparse
arm64                randconfig-r2305-20261202    gcc-11.5.0 sparse
arm64                randconfig-r2306-20261202    gcc-13.5.0 sparse
arm64                randconfig-r2308-20261202    gcc-13.5.0 sparse
arm64                randconfig-r2309-20261203    gcc-16.2.0 sparse
arm64                randconfig-r2310-20261202    gcc-9.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261203    clang-24
csky                  randconfig-1001-20261203    clang-24
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2200-20261202    gcc-16.2.0 smatch
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2100-20261202    clang-19   cocci
csky                 randconfig-r2101-20261202    gcc-14.4.0 cocci
csky                 randconfig-r2104-20261202    gcc-14.4.0 cocci
csky                 randconfig-r2105-20261202    gcc-8.5.0  cocci
csky                 randconfig-r2106-20261202    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261202    gcc-12.5.0 cocci
csky                 randconfig-r2109-20261202    gcc-9.5.0  cocci
csky                 randconfig-r2110-20261202    gcc-15.3.0 cocci
csky                 randconfig-r2110-20261202    gcc-8.5.0  cocci
csky                 randconfig-r2111-20261202    gcc-13.5.0 cocci
csky                 randconfig-r2111-20261202    gcc-16.2.0 cocci
csky                 randconfig-r2111-20261202    gcc-9.5.0  cocci
csky                 randconfig-r2300-20261202    gcc-11.5.0 sparse
csky                 randconfig-r2300-20261202    gcc-14.4.0 sparse
csky                 randconfig-r2302-20261202    gcc-11.5.0 sparse
csky                 randconfig-r2303-20261202    clang-24   sparse
csky                 randconfig-r2303-20261202    gcc-11.5.0 sparse
csky                 randconfig-r2308-20261202    gcc-11.5.0 sparse
csky                 randconfig-r2309-20261202    gcc-16.2.0 sparse
csky                 randconfig-r2310-20261202    gcc-9.5.0  sparse
csky                 randconfig-r2311-20261202    clang-18   sparse
csky                 randconfig-r2311-20261202    gcc-8.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261203    gcc-11.5.0
hexagon               randconfig-1001-20261203    gcc-11.5.0
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2200-20261202    clang-17   smatch
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2101-20261202    clang-19   cocci
hexagon              randconfig-r2101-20261202    gcc-8.5.0  cocci
hexagon              randconfig-r2102-20261202    clang-24   cocci
hexagon              randconfig-r2102-20261202    gcc-8.5.0  cocci
hexagon              randconfig-r2104-20261202    clang-24   cocci
hexagon              randconfig-r2106-20261202    gcc-14     cocci
hexagon              randconfig-r2107-20261202    clang-24   cocci
hexagon              randconfig-r2108-20261203    gcc-9.5.0  cocci
hexagon              randconfig-r2110-20261202    gcc-16.2.0 cocci
hexagon              randconfig-r2110-20261203    gcc-9.5.0  cocci
hexagon              randconfig-r2111-20261202    clang-24   cocci
hexagon              randconfig-r2111-20261202    gcc-12.5.0 cocci
hexagon              randconfig-r2111-20261202    gcc-14     cocci
hexagon              randconfig-r2305-20261202    gcc-8.5.0  sparse
hexagon              randconfig-r2306-20261202    gcc-9.5.0  sparse
hexagon              randconfig-r2308-20261202    clang-24   sparse
hexagon              randconfig-r2309-20261202    gcc-9.5.0  sparse
hexagon              randconfig-r2311-20261202    gcc-9.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1005-20261203    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261203    clang-22
i386                  randconfig-1001-20261203    clang-22
i386                  randconfig-1002-20261203    clang-22
i386                  randconfig-1003-20261203    clang-22
i386                  randconfig-1004-20261203    clang-22
i386                  randconfig-1005-20261203    clang-22
i386                  randconfig-1006-20261203    clang-22
i386                  randconfig-2000-20261202    gcc-14
i386                  randconfig-2001-20261202    gcc-14
i386                  randconfig-2002-20261202    gcc-14
i386                  randconfig-2003-20261202    gcc-14
i386                  randconfig-2004-20261202    gcc-14
i386                  randconfig-2005-20261202    gcc-14
i386                  randconfig-2100-20261202    clang-22   cocci
i386                  randconfig-2101-20261202    clang-22   cocci
i386                  randconfig-2102-20261202    clang-22   cocci
i386                  randconfig-2103-20261202    clang-22   cocci
i386                  randconfig-2104-20261202    clang-22   cocci
i386                  randconfig-2105-20261202    clang-22   cocci
i386                  randconfig-2200-20261202    clang-22   smatch
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2300-20261202    gcc-14     sparse
i386                  randconfig-2301-20261202    gcc-14     sparse
i386                  randconfig-2302-20261202    gcc-14     sparse
i386                 randconfig-r2102-20261202    clang-19   cocci
i386                 randconfig-r2102-20261202    clang-22   cocci
i386                 randconfig-r2105-20261202    gcc-8.5.0  cocci
i386                 randconfig-r2106-20261202    gcc-11.5.0 cocci
i386                 randconfig-r2110-20261202    gcc-14     cocci
i386                 randconfig-r2111-20261203    gcc-13.5.0 cocci
i386                 randconfig-r2301-20261202    clang-24   sparse
i386                 randconfig-r2301-20261202    gcc-14.4.0 sparse
i386                 randconfig-r2308-20261202    gcc-13.5.0 sparse
i386                 randconfig-r2308-20261202    gcc-16.2.0 sparse
i386                 randconfig-r2310-20261202    clang-18   sparse
i386                 randconfig-r2310-20261202    gcc-13.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261203    gcc-11.5.0
loongarch             randconfig-1001-20261203    gcc-11.5.0
loongarch             randconfig-2000-20261202    clang-24
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261202    clang-24
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2200-20261202    clang-18   smatch
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2100-20261202    clang-24   cocci
loongarch            randconfig-r2100-20261202    gcc-14.4.0 cocci
loongarch            randconfig-r2105-20261202    gcc-14.4.0 cocci
loongarch            randconfig-r2106-20261202    gcc-10.5.0 cocci
loongarch            randconfig-r2110-20261202    gcc-11.5.0 cocci
loongarch            randconfig-r2300-20261202    clang-24   sparse
loongarch            randconfig-r2300-20261202    gcc-8.5.0  sparse
loongarch            randconfig-r2300-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2301-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2303-20261202    gcc-11.5.0 sparse
loongarch            randconfig-r2303-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2305-20261202    clang-24   sparse
loongarch            randconfig-r2305-20261202    gcc-11.5.0 sparse
loongarch            randconfig-r2306-20261202    clang-18   sparse
loongarch            randconfig-r2309-20261202    clang-18   sparse
loongarch            randconfig-r2310-20261202    clang-18   sparse
loongarch            randconfig-r2310-20261202    gcc-16.2.0 sparse
loongarch            randconfig-r2310-20261202    gcc-8.5.0  sparse
loongarch            randconfig-r2311-20261202    gcc-13.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    gcc-11.5.0
m68k                  randconfig-2000-20261202    gcc-11.5.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261202    gcc-11.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261202    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                 randconfig-r2102-20261202    gcc-14.4.0 cocci
m68k                 randconfig-r2103-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2104-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2106-20261202    gcc-9.5.0  cocci
m68k                 randconfig-r2108-20261202    gcc-9.5.0  cocci
m68k                 randconfig-r2304-20261202    clang-24   sparse
m68k                 randconfig-r2307-20261203    gcc-16.2.0 sparse
m68k                 randconfig-r2308-20261202    clang-18   sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261202    gcc-11.5.0
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261202    gcc-11.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze           randconfig-r2108-20261202    gcc-15.3.0 cocci
microblaze           randconfig-r2109-20261202    gcc-8.5.0  cocci
microblaze           randconfig-r2110-20261202    gcc-10.5.0 cocci
microblaze           randconfig-r2304-20261202    gcc-11.5.0 sparse
microblaze           randconfig-r2305-20261202    gcc-14.4.0 sparse
microblaze           randconfig-r2306-20261202    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-11.5.0
mips                         bcm63xx_defconfig    gcc-11.5.0
mips                            ip30_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261202    gcc-13.5.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261202    gcc-13.5.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261202    gcc-13.5.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261202    gcc-8.5.0  smatch
mips                  randconfig-2200-20261203    clang-17   smatch
mips                 randconfig-r2102-20261202    gcc-8.5.0  cocci
mips                 randconfig-r2104-20261202    gcc-8.5.0  cocci
mips                 randconfig-r2108-20261202    gcc-11.5.0 cocci
mips                 randconfig-r2109-20261203    gcc-13.5.0 cocci
mips                 randconfig-r2111-20261202    gcc-11.5.0 cocci
mips                 randconfig-r2300-20261202    clang-18   sparse
mips                 randconfig-r2303-20261202    clang-24   sparse
mips                 randconfig-r2304-20261202    clang-24   sparse
mips                 randconfig-r2311-20261202    gcc-16.2.0 sparse
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261203    gcc-11.5.0
nios2                 randconfig-1001-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261202    clang-24
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261202    clang-24
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2200-20261202    gcc-11.5.0 smatch
nios2                randconfig-r2107-20261202    clang-17   cocci
nios2                randconfig-r2107-20261202    gcc-11.5.0 cocci
nios2                randconfig-r2109-20261202    clang-17   cocci
nios2                randconfig-r2301-20261202    clang-18   sparse
nios2                randconfig-r2301-20261202    clang-24   sparse
nios2                randconfig-r2302-20261202    gcc-11.5.0 sparse
nios2                randconfig-r2304-20261202    clang-24   sparse
nios2                randconfig-r2305-20261202    clang-18   sparse
nios2                randconfig-r2305-20261202    clang-24   sparse
nios2                randconfig-r2306-20261202    clang-24   sparse
nios2                randconfig-r2307-20261202    clang-18   sparse
nios2                randconfig-r2308-20261202    clang-22   sparse
nios2                randconfig-r2308-20261202    gcc-9.5.0  sparse
nios2                randconfig-r2309-20261202    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261202    gcc-13.5.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261202    gcc-13.5.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261202    gcc-13.5.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261202    gcc-15.3.0 smatch
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc             randconfig-r2101-20261202    clang-24   cocci
openrisc             randconfig-r2106-20261202    gcc-16.2.0 cocci
openrisc             randconfig-r2107-20261202    gcc-16.2.0 cocci
openrisc             randconfig-r2109-20261202    gcc-13.5.0 cocci
openrisc             randconfig-r2109-20261203    gcc-9.5.0  cocci
openrisc             randconfig-r2301-20261202    clang-24   sparse
openrisc             randconfig-r2309-20261202    clang-24   sparse
openrisc             randconfig-r2309-20261202    gcc-8.5.0  sparse
openrisc             randconfig-r2310-20261202    gcc-13.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-2000-20261202    clang-24
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2001-20261202    clang-24
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2200-20261202    gcc-9.5.0  smatch
parisc               randconfig-r2103-20261202    gcc-14.4.0 cocci
parisc               randconfig-r2105-20261202    gcc-14     cocci
parisc               randconfig-r2108-20261202    gcc-8.5.0  cocci
parisc               randconfig-r2111-20261202    gcc-10.5.0 cocci
parisc               randconfig-r2302-20261202    gcc-9.5.0  sparse
parisc               randconfig-r2307-20261202    gcc-9.5.0  sparse
parisc               randconfig-r2310-20261202    gcc-9.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                  linkstation_defconfig    gcc-11.5.0
powerpc                  mpc8313_rdb_defconfig    gcc-11.5.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261202    gcc-8.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261202    gcc-8.5.0
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261202    gcc-8.5.0
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2200-20261202    clang-18   smatch
powerpc              randconfig-r2102-20261202    clang-24   cocci
powerpc              randconfig-r2102-20261202    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261203    gcc-9.5.0  cocci
powerpc              randconfig-r2108-20261202    gcc-14     cocci
powerpc              randconfig-r2303-20261202    gcc-14.4.0 sparse
powerpc              randconfig-r2304-20261202    gcc-11.5.0 sparse
powerpc              randconfig-r2307-20261202    gcc-8.5.0  sparse
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261202    gcc-8.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261202    gcc-8.5.0
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261202    gcc-8.5.0
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2200-20261202    clang-17   smatch
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64            randconfig-r2104-20261202    clang-19   cocci
powerpc64            randconfig-r2104-20261202    gcc-14.4.0 cocci
powerpc64            randconfig-r2107-20261202    gcc-12.5.0 cocci
powerpc64            randconfig-r2108-20261202    clang-17   cocci
powerpc64            randconfig-r2301-20261202    gcc-8.5.0  sparse
powerpc64            randconfig-r2302-20261202    clang-24   sparse
powerpc64            randconfig-r2303-20261202    clang-18   sparse
powerpc64            randconfig-r2304-20261202    clang-18   sparse
powerpc64            randconfig-r2304-20261202    gcc-9.5.0  sparse
powerpc64            randconfig-r2309-20261202    gcc-13.5.0 sparse
powerpc64            randconfig-r2310-20261203    gcc-16.2.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261203    gcc-13.5.0
riscv                 randconfig-1001-20261203    gcc-13.5.0
riscv                 randconfig-2000-20261202    clang-24
riscv                 randconfig-2001-20261202    clang-24
riscv                 randconfig-2002-20261202    clang-24
riscv                 randconfig-2003-20261202    clang-24
riscv                 randconfig-2004-20261202    clang-24
riscv                 randconfig-2005-20261202    clang-24
riscv                 randconfig-2200-20261202    gcc-14.4.0 smatch
riscv                randconfig-r2100-20261202    gcc-8.5.0  cocci
riscv                randconfig-r2104-20261202    clang-24   cocci
riscv                randconfig-r2105-20261202    clang-24   cocci
riscv                randconfig-r2107-20261202    gcc-9.5.0  cocci
riscv                randconfig-r2108-20261202    gcc-10.5.0 cocci
riscv                randconfig-r2109-20261202    clang-24   cocci
riscv                randconfig-r2109-20261202    gcc-10.5.0 cocci
riscv                randconfig-r2110-20261202    clang-24   cocci
riscv                randconfig-r2302-20261202    clang-18   sparse
riscv                randconfig-r2307-20261202    clang-22   sparse
riscv                randconfig-r2308-20261203    gcc-16.2.0 sparse
riscv                randconfig-r2309-20261202    clang-18   sparse
riscv                randconfig-r2310-20261202    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261203    gcc-13.5.0
s390                  randconfig-1001-20261203    gcc-13.5.0
s390                  randconfig-2000-20261202    clang-21
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2001-20261202    clang-21
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2002-20261202    clang-21
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2003-20261202    clang-21
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2004-20261202    clang-21
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2005-20261202    clang-21
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2200-20261202    gcc-10.5.0 smatch
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2101-20261202    gcc-8.5.0  cocci
s390                 randconfig-r2107-20261202    gcc-13.5.0 cocci
s390                 randconfig-r2108-20261202    gcc-16.2.0 cocci
s390                 randconfig-r2111-20261202    gcc-8.5.0  cocci
s390                 randconfig-r2300-20261202    clang-24   sparse
s390                 randconfig-r2303-20261202    clang-24   sparse
s390                 randconfig-r2305-20261202    clang-24   sparse
s390                 randconfig-r2307-20261202    gcc-11.5.0 sparse
s390                 randconfig-r2308-20261202    clang-18   sparse
s390                 randconfig-r2308-20261202    gcc-8.5.0  sparse
s390                 randconfig-r2311-20261202    clang-24   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261203    gcc-13.5.0
sh                    randconfig-1001-20261203    gcc-13.5.0
sh                    randconfig-2000-20261202    gcc-16.2.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2001-20261202    gcc-16.2.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2002-20261202    gcc-16.2.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2003-20261202    gcc-16.2.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2004-20261202    gcc-16.2.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2005-20261202    gcc-16.2.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2200-20261202    gcc-15.3.0 smatch
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                   randconfig-r2105-20261202    clang-22   cocci
sh                   randconfig-r2107-20261202    gcc-10.5.0 cocci
sh                   randconfig-r2111-20261202    gcc-8.5.0  cocci
sh                   randconfig-r2307-20261202    gcc-13.5.0 sparse
sh                   randconfig-r2309-20261202    gcc-9.5.0  sparse
sh                   randconfig-r2310-20261202    gcc-11.5.0 sparse
sh                   randconfig-r2311-20261202    clang-18   sparse
sh                   randconfig-r2311-20261202    clang-22   sparse
sh                   randconfig-r2311-20261202    gcc-13.5.0 sparse
sh                            se7206_defconfig    gcc-11.5.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261203    gcc-14
sparc                 randconfig-1001-20261203    gcc-14
sparc                 randconfig-2000-20261202    gcc-14
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2001-20261202    gcc-14
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2200-20261202    gcc-11.5.0 smatch
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                randconfig-r2102-20261202    gcc-14     cocci
sparc                randconfig-r2104-20261202    clang-24   cocci
sparc                randconfig-r2104-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2105-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2106-20261202    clang-17   cocci
sparc                randconfig-r2106-20261202    gcc-13.5.0 cocci
sparc                randconfig-r2109-20261202    gcc-14     cocci
sparc                randconfig-r2110-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2111-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2301-20261202    gcc-8.5.0  sparse
sparc                randconfig-r2302-20261202    clang-24   sparse
sparc                randconfig-r2306-20261202    clang-22   sparse
sparc                randconfig-r2307-20261202    gcc-13.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261203    gcc-14
sparc64               randconfig-1001-20261203    gcc-14
sparc64               randconfig-2000-20261202    gcc-14
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2001-20261202    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64              randconfig-r2100-20261202    clang-24   cocci
sparc64              randconfig-r2100-20261202    gcc-14.4.0 cocci
sparc64              randconfig-r2100-20261202    gcc-8.5.0  cocci
sparc64              randconfig-r2103-20261202    clang-24   cocci
sparc64              randconfig-r2104-20261202    clang-22   cocci
sparc64              randconfig-r2105-20261202    clang-19   cocci
sparc64              randconfig-r2105-20261202    clang-24   cocci
sparc64              randconfig-r2106-20261202    clang-24   cocci
sparc64              randconfig-r2107-20261202    gcc-8.5.0  cocci
sparc64              randconfig-r2107-20261203    gcc-9.5.0  cocci
sparc64              randconfig-r2108-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2109-20261202    gcc-11.5.0 cocci
sparc64              randconfig-r2110-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2111-20261202    clang-17   cocci
sparc64              randconfig-r2306-20261202    clang-18   sparse
sparc64              randconfig-r2306-20261203    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261202    gcc-9.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261203    gcc-14
um                    randconfig-1001-20261203    gcc-14
um                    randconfig-2000-20261202    gcc-14
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2001-20261202    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2200-20261202    gcc-12     smatch
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2100-20261202    gcc-14     cocci
um                   randconfig-r2102-20261202    gcc-14.4.0 cocci
um                   randconfig-r2103-20261202    clang-22   cocci
um                   randconfig-r2105-20261202    clang-24   cocci
um                   randconfig-r2107-20261202    gcc-8.5.0  cocci
um                   randconfig-r2109-20261202    gcc-12.5.0 cocci
um                   randconfig-r2110-20261202    gcc-13.5.0 cocci
um                   randconfig-r2110-20261202    gcc-8.5.0  cocci
um                   randconfig-r2301-20261202    gcc-11.5.0 sparse
um                   randconfig-r2302-20261202    gcc-14.4.0 sparse
um                   randconfig-r2307-20261202    gcc-16.2.0 sparse
um                   randconfig-r2309-20261202    clang-22   sparse
um                   randconfig-r2309-20261202    gcc-9.5.0  sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261203    gcc-13
x86_64      buildonly-randconfig-1001-20261203    gcc-13
x86_64      buildonly-randconfig-1002-20261203    gcc-13
x86_64      buildonly-randconfig-1003-20261203    gcc-13
x86_64      buildonly-randconfig-1004-20261203    gcc-13
x86_64      buildonly-randconfig-1005-20261203    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261203    clang-22
x86_64                randconfig-1001-20261203    clang-22
x86_64                randconfig-1002-20261203    clang-22
x86_64                randconfig-1003-20261203    clang-22
x86_64                randconfig-1004-20261203    clang-22
x86_64                randconfig-1005-20261203    clang-22
x86_64                randconfig-2000-20261202    clang-22
x86_64                randconfig-2001-20261202    clang-22
x86_64                randconfig-2002-20261202    clang-22
x86_64                randconfig-2003-20261202    clang-22
x86_64                randconfig-2004-20261202    clang-22
x86_64                randconfig-2005-20261202    clang-22
x86_64                randconfig-2100-20261202    clang-22   cocci
x86_64                randconfig-2101-20261202    clang-22   cocci
x86_64                randconfig-2102-20261202    clang-22   cocci
x86_64                randconfig-2103-20261202    clang-22   cocci
x86_64                randconfig-2104-20261202    clang-22   cocci
x86_64                randconfig-2105-20261202    clang-22   cocci
x86_64                randconfig-2200-20261202    clang-22   smatch
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261202    gcc-14     sparse
x86_64                randconfig-2301-20261202    gcc-14     sparse
x86_64                randconfig-2302-20261202    gcc-14     sparse
x86_64               randconfig-r2100-20261202    clang-22   cocci
x86_64               randconfig-r2101-20261202    clang-22   cocci
x86_64               randconfig-r2103-20261202    gcc-14.4.0 cocci
x86_64               randconfig-r2103-20261202    gcc-8.5.0  cocci
x86_64               randconfig-r2104-20261202    gcc-14     cocci
x86_64               randconfig-r2107-20261203    gcc-13.5.0 cocci
x86_64               randconfig-r2110-20261202    gcc-12.5.0 cocci
x86_64               randconfig-r2302-20261202    gcc-8.5.0  sparse
x86_64               randconfig-r2305-20261202    gcc-8.5.0  sparse
x86_64               randconfig-r2308-20261202    gcc-9.5.0  sparse
x86_64               randconfig-r2310-20261202    clang-22   sparse
x86_64               randconfig-r2311-20261202    gcc-11.5.0 sparse
x86_64               randconfig-r2311-20261202    gcc-9.5.0  sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261203    gcc-14
xtensa                randconfig-1001-20261203    gcc-14
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2200-20261202    gcc-9.5.0  smatch
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2101-20261202    gcc-14     cocci
xtensa               randconfig-r2101-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2103-20261202    gcc-14     cocci
xtensa               randconfig-r2106-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2110-20261202    gcc-9.5.0  cocci
xtensa               randconfig-r2306-20261202    gcc-16.2.0 sparse
xtensa               randconfig-r2306-20261202    gcc-9.5.0  sparse
xtensa               randconfig-r2311-20261202    gcc-9.5.0  sparse
xtensa               randconfig-r2311-20261203    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

