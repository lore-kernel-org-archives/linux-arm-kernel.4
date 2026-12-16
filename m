Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D711606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yQO7gOHt;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G1la2rWo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ie1RngXA1wkdouzaFSmaVM2EE5zw3uCqnKzZLKopl34=; b=yQO7gOHth+m92gHwCZ9iq29F3A
	CKj945E2Ja4LIjwVOj4GoKQl+F0NJBuaf+eFIUIDWjb5yKrFJK/9iwHVqdd8QiCi8VsGDd5kibR3d
	pJfljfmzRntfW+7aasFiDqF3GSUjUtshVGmS6rZHs6aeoRE7bZQvKEpk0fhVdTO3g1d79xW9ONTyN
	O00L/apSZtrrxHFjR8DLnoL8Dg4DD6LYS4D0uF5PCi2Qk72SDkGGka/Rvp0SiNVeGuJ5CWzAMgGyX
	x4uF5MeEJajd89wG7GUSe9bJ2xCM7oz8JpxSTWcWjZpLJMjvlz0Hc0exIS26KhQzXsygVe+JO+N8j
	rI/YlJFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddTd-0000000C0VW-0SFz;
	Wed, 16 Dec 2026 01:06:41 +0000
Received: from mgamail.intel.com ([198.175.65.20])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddTU-0000000C0Sd-43hh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:06:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797383193; x=1828919193;
  h=date:from:to:cc:subject:message-id;
  bh=ie1RngXA1wkdouzaFSmaVM2EE5zw3uCqnKzZLKopl34=;
  b=G1la2rWoqQ9NqV2+uDq83t+IWpuwsWQt9YZx/zexu1ZYyuVElzTbZFEL
   ebctWKALL+wIu/bjQH7Qo+ka3bKtyYgl+P5vYArpa/ibJ39QldBShpI+g
   PYHmcRdAazi6qrQ1m7ApoCUaGG31iuHe6GVlfX+hVqTIVLjvutzc0tK4v
   UPsodHtuvqYvEDqKZuiiIKLEIOpBpmnamVvhL2CPXHmu/MFFr7AeFK72K
   R/BVmfdl8uAHpE4G0WNJicRbVFNnzfHIWenMH1C/CaNqmcMrSqooznteI
   Ph5hUn5tVU8cSdy8Iytfu5o8rh6p2fcgPAP37+IX93cKDE25f43mJFGon
   g==;
X-CSE-ConnectionGUID: kOzlGxaXTsOy5T7obsEGfA==
X-CSE-MsgGUID: G0iGfU9ORXCMFKyXylxDIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6495845"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6495845"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:06:30 -0800
X-CSE-ConnectionGUID: cQmUW8+eSyCMTv1v0gyBfQ==
X-CSE-MsgGUID: Z3H1Nh4lSGK0450Tyksu1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17129401"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 15 Dec 2026 17:06:28 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xddTN-00000000K8n-2DkJ;
	Wed, 16 Dec 2026 01:06:25 +0000
Date: Wed, 16 Dec 2026 09:05:50 +0800
From: kernel test robot <lkp@intel.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, arm@kernel.org
Subject: [soc:soc:dt] BUILD SUCCESS
 45bf610069a96b8cd9f612c307b770d9645530b5
Message-ID: <20261216090550.Yfw6vY0l-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_170633_084358_79787689 
X-CRM114-Status: UNSURE (   4.93  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.9 (-----)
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git soc/dt
branch HEAD: 45bf610069a96b8cd9f612c307b770d9645530b5  Merge tag 'mtk-dts64-for-v7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/mediatek/linux into soc/dt

elapsed time: 1618m

configs tested: 685
configs skipped: 238

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261214    gcc-13.5.0
alpha        randconfig-2000-20261215    gcc-13.5.0
alpha        randconfig-2001-20261214    gcc-13.5.0
alpha        randconfig-2001-20261215    gcc-13.5.0
alpha        randconfig-2200-20261214    gcc-12.5.0 smatch
alpha        randconfig-2200-20261215    gcc-13.5.0 smatch
alpha       randconfig-r2101-20261215    gcc-8.5.0  cocci
alpha       randconfig-r2104-20261215    gcc-14.4.0 cocci
alpha       randconfig-r2106-20261215    gcc-9.5.0  cocci
alpha       randconfig-r2107-20261214    gcc-14.4.0 cocci
alpha       randconfig-r2108-20261215    gcc-8.5.0  cocci
alpha       randconfig-r2110-20261214    gcc-11.5.0 cocci
alpha       randconfig-r2300-20261215    clang-23   sparse
alpha       randconfig-r2301-20261215    gcc-15.3.0 sparse
alpha       randconfig-r2306-20261214    gcc-11.5.0 sparse
alpha       randconfig-r2307-20261214    gcc-8.5.0  sparse
alpha       randconfig-r2307-20261215    gcc-11.5.0 sparse
alpha       randconfig-r2307-20261215    gcc-16.2.0 sparse
alpha       randconfig-r2308-20261214    gcc-10.5.0 sparse
arc                         defconfig    gcc-16.2.0
arc                    hsdk_defconfig    gcc-16.2.0
arc         nsimosci_hs_smp_defconfig    gcc-16.2.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2000-20261215    gcc-13.5.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2001-20261215    gcc-13.5.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2002-20261215    gcc-13.5.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2003-20261215    gcc-13.5.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2004-20261215    gcc-13.5.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2005-20261215    gcc-13.5.0
arc          randconfig-2006-20261214    gcc-8.5.0
arc          randconfig-2006-20261215    clang-17
arc          randconfig-2007-20261214    gcc-8.5.0
arc          randconfig-2007-20261215    clang-17
arc          randconfig-2200-20261214    gcc-16.2.0 smatch
arc          randconfig-2200-20261215    gcc-9.5.0  smatch
arc         randconfig-r2100-20261214    gcc-13.5.0 cocci
arc         randconfig-r2101-20261214    clang-24   cocci
arc         randconfig-r2102-20261215    gcc-8.5.0  cocci
arc         randconfig-r2104-20261214    clang-24   cocci
arc         randconfig-r2104-20261214    gcc-11.5.0 cocci
arc         randconfig-r2105-20261214    gcc-10.5.0 cocci
arc         randconfig-r2300-20261214    gcc-13.5.0 sparse
arc         randconfig-r2300-20261214    gcc-16.2.0 sparse
arc         randconfig-r2301-20261214    gcc-11.5.0 sparse
arc         randconfig-r2302-20261215    gcc-8.5.0  sparse
arc         randconfig-r2306-20261214    gcc-11.5.0 sparse
arc         randconfig-r2309-20261214    gcc-11.5.0 sparse
arc         randconfig-r2310-20261214    gcc-8.5.0  sparse
arc         randconfig-r2311-20261214    gcc-11.5.0 sparse
arm                      alldefconfig    gcc-16.2.0
arm               aspeed_g4_defconfig    gcc-16.2.0
arm                clps711x_defconfig    gcc-16.2.0
arm             davinci_all_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    gcc-16.2.0
arm                   h3600_defconfig    gcc-16.2.0
arm              integrator_defconfig    gcc-16.2.0
arm                  pxa168_defconfig    gcc-16.2.0
arm                  pxa3xx_defconfig    gcc-16.2.0
arm          randconfig-2000-20261214    gcc-11.5.0
arm          randconfig-2000-20261215    clang-24
arm          randconfig-2001-20261214    gcc-11.5.0
arm          randconfig-2001-20261215    clang-24
arm          randconfig-2002-20261214    gcc-11.5.0
arm          randconfig-2002-20261215    clang-24
arm          randconfig-2003-20261214    gcc-8.5.0
arm          randconfig-2003-20261215    clang-17
arm          randconfig-2004-20261214    gcc-8.5.0
arm          randconfig-2004-20261215    clang-17
arm          randconfig-2005-20261214    gcc-8.5.0
arm          randconfig-2005-20261215    clang-17
arm          randconfig-2006-20261214    gcc-8.5.0
arm          randconfig-2006-20261215    clang-17
arm          randconfig-2200-20261214    gcc-8.5.0  smatch
arm          randconfig-2200-20261215    clang-17   smatch
arm         randconfig-r2102-20261214    clang-24   cocci
arm         randconfig-r2104-20261214    gcc-9.5.0  cocci
arm         randconfig-r2105-20261215    gcc-11.5.0 cocci
arm         randconfig-r2107-20261214    gcc-8.5.0  cocci
arm         randconfig-r2109-20261214    gcc-11.5.0 cocci
arm         randconfig-r2110-20261215    gcc-9.5.0  cocci
arm         randconfig-r2111-20261214    clang-22   cocci
arm         randconfig-r2111-20261215    gcc-8.5.0  cocci
arm         randconfig-r2301-20261214    clang-20   sparse
arm         randconfig-r2302-20261214    clang-24   sparse
arm         randconfig-r2303-20261214    clang-24   sparse
arm         randconfig-r2305-20261214    gcc-10.5.0 sparse
arm         randconfig-r2310-20261215    gcc-9.5.0  sparse
arm                     rpc_defconfig    gcc-16.2.0
arm                   u8500_defconfig    gcc-16.2.0
arm64                    alldefconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261214    gcc-11.5.0
arm64        randconfig-2000-20261215    clang-24
arm64        randconfig-2001-20261214    gcc-11.5.0
arm64        randconfig-2001-20261215    clang-24
arm64        randconfig-2002-20261214    gcc-11.5.0
arm64        randconfig-2002-20261215    clang-24
arm64        randconfig-2003-20261214    gcc-16.2.0
arm64        randconfig-2003-20261215    gcc-16.2.0
arm64        randconfig-2004-20261214    gcc-16.2.0
arm64        randconfig-2004-20261215    gcc-16.2.0
arm64        randconfig-2005-20261214    gcc-16.2.0
arm64        randconfig-2005-20261215    gcc-16.2.0
arm64        randconfig-2006-20261214    gcc-16.2.0
arm64        randconfig-2006-20261215    gcc-16.2.0
arm64        randconfig-2200-20261214    gcc-8.5.0  smatch
arm64        randconfig-2200-20261215    clang-21   smatch
arm64       randconfig-r2105-20261215    gcc-10.5.0 cocci
arm64       randconfig-r2105-20261215    gcc-8.5.0  cocci
arm64       randconfig-r2108-20261215    gcc-16.2.0 cocci
arm64       randconfig-r2110-20261214    clang-22   cocci
arm64       randconfig-r2111-20261214    gcc-8.5.0  cocci
arm64       randconfig-r2303-20261214    gcc-11.5.0 sparse
arm64       randconfig-r2303-20261215    gcc-8.5.0  sparse
arm64       randconfig-r2304-20261215    clang-23   sparse
arm64       randconfig-r2304-20261215    gcc-8.5.0  sparse
arm64       randconfig-r2306-20261214    gcc-8.5.0  sparse
arm64       randconfig-r2306-20261215    gcc-9.5.0  sparse
arm64       randconfig-r2309-20261214    clang-24   sparse
arm64       randconfig-r2309-20261214    gcc-8.5.0  sparse
arm64       randconfig-r2310-20261214    clang-24   sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261214    gcc-14.4.0
csky         randconfig-2000-20261215    gcc-15.3.0
csky         randconfig-2001-20261214    gcc-14.4.0
csky         randconfig-2001-20261215    gcc-15.3.0
csky         randconfig-2002-20261214    gcc-16.2.0
csky         randconfig-2002-20261215    gcc-16.2.0
csky         randconfig-2003-20261214    gcc-16.2.0
csky         randconfig-2003-20261215    gcc-16.2.0
csky         randconfig-2200-20261214    gcc-12.5.0 smatch
csky         randconfig-2200-20261215    gcc-9.5.0  smatch
csky        randconfig-r2100-20261214    gcc-10.5.0 cocci
csky        randconfig-r2100-20261214    gcc-8.5.0  cocci
csky        randconfig-r2102-20261214    gcc-11.5.0 cocci
csky        randconfig-r2104-20261214    gcc-8.5.0  cocci
csky        randconfig-r2105-20261214    clang-24   cocci
csky        randconfig-r2105-20261214    gcc-13.5.0 cocci
csky        randconfig-r2107-20261214    gcc-11.5.0 cocci
csky        randconfig-r2302-20261214    clang-24   sparse
csky        randconfig-r2302-20261214    gcc-13.5.0 sparse
csky        randconfig-r2302-20261214    gcc-16.2.0 sparse
csky        randconfig-r2304-20261215    gcc-15.3.0 sparse
csky        randconfig-r2307-20261215    gcc-9.5.0  sparse
csky        randconfig-r2309-20261214    gcc-10.5.0 sparse
csky        randconfig-r2310-20261214    gcc-10.5.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261214    gcc-14.4.0
hexagon      randconfig-2000-20261215    gcc-15.3.0
hexagon      randconfig-2001-20261214    gcc-14.4.0
hexagon      randconfig-2001-20261215    gcc-15.3.0
hexagon      randconfig-2002-20261214    clang-18
hexagon      randconfig-2002-20261215    clang-17
hexagon      randconfig-2003-20261214    clang-18
hexagon      randconfig-2003-20261215    clang-17
hexagon      randconfig-2200-20261214    clang-24   smatch
hexagon      randconfig-2200-20261215    clang-24   smatch
hexagon     randconfig-r2101-20261214    gcc-13.5.0 cocci
hexagon     randconfig-r2102-20261214    gcc-10.5.0 cocci
hexagon     randconfig-r2106-20261214    gcc-11.5.0 cocci
hexagon     randconfig-r2108-20261214    gcc-11.5.0 cocci
hexagon     randconfig-r2301-20261214    gcc-16.2.0 sparse
hexagon     randconfig-r2303-20261215    clang-23   sparse
hexagon     randconfig-r2309-20261214    gcc-8.5.0  sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261214    gcc-14
i386         randconfig-2000-20261215    clang-23
i386         randconfig-2001-20261214    gcc-14
i386         randconfig-2001-20261215    clang-23
i386         randconfig-2002-20261214    gcc-14
i386         randconfig-2002-20261215    clang-23
i386         randconfig-2003-20261214    gcc-14
i386         randconfig-2003-20261215    clang-23
i386         randconfig-2004-20261214    gcc-14
i386         randconfig-2004-20261215    clang-23
i386         randconfig-2005-20261214    gcc-14
i386         randconfig-2005-20261215    clang-23
i386         randconfig-2006-20261214    gcc-14
i386         randconfig-2006-20261215    clang-23
i386         randconfig-2007-20261214    gcc-14
i386         randconfig-2007-20261215    clang-23
i386         randconfig-2008-20261214    gcc-14
i386         randconfig-2008-20261215    clang-23
i386         randconfig-2009-20261214    gcc-14
i386         randconfig-2009-20261215    clang-23
i386         randconfig-2010-20261214    gcc-14
i386         randconfig-2010-20261215    clang-23
i386         randconfig-2011-20261214    gcc-14
i386         randconfig-2011-20261215    clang-23
i386         randconfig-2012-20261214    gcc-14
i386         randconfig-2012-20261215    clang-23
i386         randconfig-2100-20261214    clang-23   cocci
i386         randconfig-2100-20261215    clang-23   cocci
i386         randconfig-2101-20261214    clang-23   cocci
i386         randconfig-2101-20261215    clang-23   cocci
i386         randconfig-2102-20261214    clang-23   cocci
i386         randconfig-2102-20261215    clang-23   cocci
i386         randconfig-2103-20261214    clang-23   cocci
i386         randconfig-2103-20261215    clang-23   cocci
i386         randconfig-2104-20261214    clang-23   cocci
i386         randconfig-2104-20261215    clang-23   cocci
i386         randconfig-2105-20261214    clang-23   cocci
i386         randconfig-2105-20261215    clang-23   cocci
i386         randconfig-2200-20261214    clang-23   smatch
i386         randconfig-2200-20261215    gcc-14     smatch
i386         randconfig-2300-20261214    clang-23   sparse
i386         randconfig-2300-20261215    clang-23   sparse
i386         randconfig-2301-20261214    clang-23   sparse
i386         randconfig-2301-20261215    clang-23   sparse
i386         randconfig-2302-20261214    clang-23   sparse
i386         randconfig-2302-20261215    clang-23   sparse
i386        randconfig-r2103-20261214    gcc-10.5.0 cocci
i386        randconfig-r2105-20261214    gcc-12.5.0 cocci
i386        randconfig-r2109-20261214    gcc-14.4.0 cocci
i386        randconfig-r2109-20261215    gcc-9.5.0  cocci
i386        randconfig-r2110-20261214    gcc-8.5.0  cocci
i386        randconfig-r2301-20261214    gcc-8.5.0  sparse
i386        randconfig-r2305-20261215    gcc-15.3.0 sparse
i386        randconfig-r2308-20261214    gcc-11.5.0 sparse
i386        randconfig-r2310-20261214    gcc-11.5.0 sparse
i386        randconfig-r2311-20261214    gcc-11.5.0 sparse
i386        randconfig-r2311-20261214    gcc-8.5.0  sparse
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2000-20261215    gcc-9.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261215    gcc-9.5.0
loongarch    randconfig-2002-20261214    clang-18
loongarch    randconfig-2002-20261215    clang-17
loongarch    randconfig-2003-20261214    clang-18
loongarch    randconfig-2003-20261215    clang-17
loongarch    randconfig-2200-20261215    clang-18   smatch
loongarch   randconfig-r2100-20261215    gcc-14.4.0 cocci
loongarch   randconfig-r2103-20261214    gcc-13.5.0 cocci
loongarch   randconfig-r2103-20261215    gcc-11.5.0 cocci
loongarch   randconfig-r2107-20261214    gcc-14.4.0 cocci
loongarch   randconfig-r2108-20261214    clang-23   cocci
loongarch   randconfig-r2302-20261214    gcc-10.5.0 sparse
loongarch   randconfig-r2304-20261214    gcc-16.2.0 sparse
loongarch   randconfig-r2307-20261214    gcc-11.5.0 sparse
m68k                  amiga_defconfig    gcc-16.2.0
m68k                m5272c3_defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k                    mac_defconfig    gcc-16.2.0
m68k                mvme147_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261214    gcc-13.5.0
m68k         randconfig-2000-20261215    gcc-13.5.0
m68k         randconfig-2001-20261214    gcc-13.5.0
m68k         randconfig-2001-20261215    gcc-13.5.0
m68k         randconfig-2200-20261214    gcc-13.5.0 smatch
m68k         randconfig-2200-20261215    gcc-12.5.0 smatch
m68k        randconfig-r2100-20261214    gcc-12.5.0 cocci
m68k        randconfig-r2103-20261215    gcc-10.5.0 cocci
m68k        randconfig-r2107-20261214    clang-22   cocci
m68k        randconfig-r2110-20261215    gcc-16.2.0 cocci
m68k        randconfig-r2301-20261214    clang-24   sparse
m68k        randconfig-r2302-20261214    gcc-11.5.0 sparse
m68k        randconfig-r2303-20261214    clang-24   sparse
m68k        randconfig-r2304-20261214    gcc-13.5.0 sparse
m68k        randconfig-r2308-20261214    gcc-11.5.0 sparse
m68k        randconfig-r2310-20261214    gcc-15.3.0 sparse
microblaze   randconfig-2000-20261214    gcc-13.5.0
microblaze   randconfig-2000-20261215    gcc-13.5.0
microblaze   randconfig-2001-20261215    gcc-13.5.0
microblaze   randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze   randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze  randconfig-r2104-20261214    gcc-14.4.0 cocci
microblaze  randconfig-r2110-20261214    clang-22   cocci
microblaze  randconfig-r2111-20261214    gcc-14.4.0 cocci
microblaze  randconfig-r2300-20261214    gcc-10.5.0 sparse
microblaze  randconfig-r2303-20261214    gcc-13.5.0 sparse
microblaze  randconfig-r2303-20261215    gcc-15.3.0 sparse
microblaze  randconfig-r2305-20261214    gcc-11.5.0 sparse
microblaze  randconfig-r2306-20261214    clang-24   sparse
microblaze  randconfig-r2307-20261214    gcc-8.5.0  sparse
microblaze  randconfig-r2308-20261215    gcc-11.5.0 sparse
microblaze  randconfig-r2309-20261215    gcc-9.5.0  sparse
microblaze  randconfig-r2310-20261215    gcc-11.5.0 sparse
mips          cavium_octeon_defconfig    gcc-16.2.0
mips                 db1xxx_defconfig    gcc-16.2.0
mips             decstation_defconfig    gcc-16.2.0
mips                  eyeq5_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-24
mips                   ip32_defconfig    gcc-16.2.0
mips              maltasmvp_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    gcc-16.2.0
mips         randconfig-2000-20261214    clang-17
mips         randconfig-2000-20261215    gcc-8.5.0
mips         randconfig-2001-20261214    clang-17
mips         randconfig-2001-20261215    gcc-8.5.0
mips         randconfig-2002-20261214    clang-17
mips         randconfig-2002-20261215    gcc-8.5.0
mips         randconfig-2200-20261215    clang-17   smatch
mips        randconfig-r2100-20261214    gcc-8.5.0  cocci
mips        randconfig-r2101-20261214    clang-24   cocci
mips        randconfig-r2101-20261215    gcc-14.4.0 cocci
mips        randconfig-r2102-20261214    clang-24   cocci
mips        randconfig-r2103-20261214    gcc-8.5.0  cocci
mips        randconfig-r2104-20261214    gcc-10.5.0 cocci
mips        randconfig-r2104-20261214    gcc-13.5.0 cocci
mips        randconfig-r2104-20261215    gcc-10.5.0 cocci
mips        randconfig-r2105-20261214    clang-24   cocci
mips        randconfig-r2106-20261214    gcc-14.4.0 cocci
mips        randconfig-r2109-20261214    gcc-8.5.0  cocci
mips        randconfig-r2111-20261215    gcc-9.5.0  cocci
mips        randconfig-r2300-20261215    gcc-15.3.0 sparse
mips        randconfig-r2301-20261214    gcc-13.5.0 sparse
mips        randconfig-r2305-20261214    gcc-13.5.0 sparse
mips        randconfig-r2306-20261215    gcc-12.5.0 sparse
mips        randconfig-r2308-20261214    clang-24   sparse
mips        randconfig-r2308-20261214    gcc-8.5.0  sparse
mips        randconfig-r2309-20261214    gcc-8.5.0  sparse
mips        randconfig-r2311-20261214    gcc-8.5.0  sparse
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2000-20261215    gcc-9.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2001-20261215    gcc-9.5.0
nios2        randconfig-2002-20261214    clang-18
nios2        randconfig-2002-20261215    clang-17
nios2        randconfig-2003-20261214    clang-18
nios2        randconfig-2003-20261215    clang-17
nios2        randconfig-2200-20261214    gcc-8.5.0  smatch
nios2        randconfig-2200-20261215    gcc-9.5.0  smatch
nios2       randconfig-r2100-20261215    gcc-10.5.0 cocci
nios2       randconfig-r2104-20261214    gcc-12.5.0 cocci
nios2       randconfig-r2106-20261214    gcc-8.5.0  cocci
nios2       randconfig-r2106-20261215    gcc-16.2.0 cocci
nios2       randconfig-r2111-20261214    gcc-14.4.0 cocci
nios2       randconfig-r2301-20261214    gcc-10.5.0 sparse
nios2       randconfig-r2303-20261214    gcc-16.2.0 sparse
nios2       randconfig-r2309-20261214    gcc-15.3.0 sparse
nios2       randconfig-r2310-20261214    gcc-8.5.0  sparse
nios2       randconfig-r2311-20261215    gcc-9.5.0  sparse
openrisc     randconfig-2000-20261214    clang-17
openrisc     randconfig-2000-20261215    gcc-8.5.0
openrisc     randconfig-2001-20261214    clang-17
openrisc     randconfig-2001-20261215    gcc-8.5.0
openrisc     randconfig-2002-20261214    clang-17
openrisc     randconfig-2002-20261215    gcc-8.5.0
openrisc     randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc    randconfig-r2100-20261214    clang-24   cocci
openrisc    randconfig-r2104-20261215    gcc-11.5.0 cocci
openrisc    randconfig-r2105-20261214    gcc-8.5.0  cocci
openrisc    randconfig-r2109-20261215    gcc-8.5.0  cocci
openrisc    randconfig-r2301-20261215    gcc-8.5.0  sparse
openrisc    randconfig-r2304-20261214    gcc-11.5.0 sparse
openrisc    randconfig-r2306-20261214    gcc-8.5.0  sparse
openrisc    randconfig-r2308-20261214    gcc-15.3.0 sparse
openrisc    randconfig-r2309-20261215    gcc-16.2.0 sparse
openrisc               virt_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2000-20261215    gcc-9.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2001-20261215    gcc-9.5.0
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2002-20261215    gcc-10.5.0
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2003-20261215    gcc-10.5.0
parisc       randconfig-2200-20261214    gcc-10.5.0 smatch
parisc       randconfig-2200-20261215    gcc-11.5.0 smatch
parisc      randconfig-r2100-20261215    gcc-8.5.0  cocci
parisc      randconfig-r2105-20261214    gcc-11.5.0 cocci
parisc      randconfig-r2107-20261214    clang-23   cocci
parisc      randconfig-r2108-20261214    gcc-8.5.0  cocci
parisc      randconfig-r2111-20261215    gcc-16.2.0 cocci
parisc      randconfig-r2300-20261214    clang-24   sparse
parisc      randconfig-r2300-20261214    gcc-8.5.0  sparse
parisc      randconfig-r2301-20261214    clang-24   sparse
parisc      randconfig-r2301-20261215    clang-23   sparse
parisc      randconfig-r2311-20261215    gcc-12.5.0 sparse
powerpc            adder875_defconfig    gcc-16.2.0
powerpc            amigaone_defconfig    clang-24
powerpc           bluestone_defconfig    clang-24
powerpc         mpc832x_rdb_defconfig    clang-24
powerpc              pcm030_defconfig    gcc-16.2.0
powerpc             powernv_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2000-20261215    clang-23
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261215    clang-23
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261215    clang-23
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261215    gcc-10.5.0
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261215    gcc-10.5.0
powerpc      randconfig-2200-20261214    gcc-9.5.0  smatch
powerpc      randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc     randconfig-r2100-20261214    clang-24   cocci
powerpc     randconfig-r2100-20261214    gcc-11.5.0 cocci
powerpc     randconfig-r2101-20261215    gcc-11.5.0 cocci
powerpc     randconfig-r2102-20261215    gcc-14.4.0 cocci
powerpc     randconfig-r2305-20261214    gcc-8.5.0  sparse
powerpc     randconfig-r2305-20261215    clang-23   sparse
powerpc     randconfig-r2307-20261214    clang-24   sparse
powerpc     randconfig-r2311-20261215    gcc-11.5.0 sparse
powerpc          storcenter_defconfig    gcc-16.2.0
powerpc             stx_gp3_defconfig    gcc-16.2.0
powerpc             tqm8540_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2000-20261215    clang-23
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261215    clang-23
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261215    clang-23
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261215    gcc-10.5.0
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261215    gcc-10.5.0
powerpc64    randconfig-2200-20261214    gcc-11.5.0 smatch
powerpc64    randconfig-2200-20261215    clang-17   smatch
powerpc64   randconfig-r2101-20261214    gcc-10.5.0 cocci
powerpc64   randconfig-r2103-20261215    gcc-8.5.0  cocci
powerpc64   randconfig-r2104-20261215    gcc-8.5.0  cocci
powerpc64   randconfig-r2107-20261214    gcc-14.4.0 cocci
powerpc64   randconfig-r2303-20261214    gcc-10.5.0 sparse
powerpc64   randconfig-r2303-20261214    gcc-8.5.0  sparse
powerpc64   randconfig-r2305-20261214    clang-24   sparse
powerpc64   randconfig-r2306-20261215    gcc-16.2.0 sparse
powerpc64   randconfig-r2309-20261215    gcc-9.5.0  sparse
powerpc64   randconfig-r2310-20261215    gcc-9.5.0  sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261214    clang-20
riscv        randconfig-2000-20261215    clang-24
riscv        randconfig-2001-20261214    clang-20
riscv        randconfig-2001-20261215    clang-24
riscv        randconfig-2002-20261214    clang-20
riscv        randconfig-2002-20261215    clang-24
riscv        randconfig-2003-20261214    clang-20
riscv        randconfig-2003-20261215    clang-24
riscv        randconfig-2004-20261214    clang-20
riscv        randconfig-2004-20261215    clang-24
riscv        randconfig-2005-20261214    clang-20
riscv        randconfig-2005-20261215    clang-24
riscv        randconfig-2006-20261214    gcc-13.5.0
riscv        randconfig-2006-20261215    gcc-8.5.0
riscv        randconfig-2007-20261214    gcc-13.5.0
riscv        randconfig-2007-20261215    gcc-8.5.0
riscv        randconfig-2200-20261214    gcc-8.5.0  smatch
riscv        randconfig-2200-20261215    gcc-12.5.0 smatch
riscv       randconfig-r2102-20261214    gcc-13.5.0 cocci
riscv       randconfig-r2103-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2103-20261215    gcc-14.4.0 cocci
riscv       randconfig-r2104-20261214    clang-24   cocci
riscv       randconfig-r2106-20261215    gcc-8.5.0  cocci
riscv       randconfig-r2108-20261214    clang-22   cocci
riscv       randconfig-r2109-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2110-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2300-20261214    clang-24   sparse
riscv       randconfig-r2305-20261214    gcc-16.2.0 sparse
riscv       randconfig-r2307-20261214    gcc-8.5.0  sparse
riscv       randconfig-r2308-20261214    gcc-8.5.0  sparse
riscv       randconfig-r2311-20261214    gcc-10.5.0 sparse
s390         randconfig-2000-20261214    clang-24
s390         randconfig-2000-20261215    gcc-10.5.0
s390         randconfig-2001-20261214    clang-24
s390         randconfig-2001-20261215    gcc-10.5.0
s390         randconfig-2002-20261214    clang-24
s390         randconfig-2002-20261215    gcc-10.5.0
s390         randconfig-2003-20261214    clang-24
s390         randconfig-2003-20261215    gcc-10.5.0
s390         randconfig-2004-20261214    clang-24
s390         randconfig-2004-20261215    gcc-10.5.0
s390         randconfig-2005-20261214    clang-24
s390         randconfig-2005-20261215    gcc-10.5.0
s390         randconfig-2006-20261214    gcc-13.5.0
s390         randconfig-2006-20261215    gcc-8.5.0
s390         randconfig-2007-20261214    gcc-13.5.0
s390         randconfig-2007-20261215    gcc-8.5.0
s390         randconfig-2200-20261214    gcc-13.5.0 smatch
s390         randconfig-2200-20261215    gcc-8.5.0  smatch
s390        randconfig-r2101-20261215    gcc-10.5.0 cocci
s390        randconfig-r2102-20261214    gcc-8.5.0  cocci
s390        randconfig-r2103-20261214    gcc-11.5.0 cocci
s390        randconfig-r2106-20261214    clang-22   cocci
s390        randconfig-r2106-20261214    clang-23   cocci
s390        randconfig-r2107-20261215    gcc-8.5.0  cocci
s390        randconfig-r2109-20261215    gcc-16.2.0 cocci
s390        randconfig-r2111-20261214    clang-22   cocci
s390        randconfig-r2300-20261214    clang-20   sparse
s390        randconfig-r2304-20261214    clang-24   sparse
s390        randconfig-r2304-20261214    gcc-8.5.0  sparse
s390        randconfig-r2306-20261215    gcc-11.5.0 sparse
s390        randconfig-r2307-20261214    gcc-10.5.0 sparse
s390        randconfig-r2309-20261214    gcc-11.5.0 sparse
s390        randconfig-r2311-20261214    clang-24   sparse
s390        randconfig-r2311-20261215    gcc-9.5.0  sparse
sh                dreamcast_defconfig    gcc-16.2.0
sh           randconfig-2000-20261214    gcc-10.5.0
sh           randconfig-2000-20261215    gcc-15.3.0
sh           randconfig-2001-20261214    gcc-10.5.0
sh           randconfig-2001-20261215    gcc-15.3.0
sh           randconfig-2002-20261214    gcc-10.5.0
sh           randconfig-2002-20261215    gcc-15.3.0
sh           randconfig-2003-20261214    gcc-10.5.0
sh           randconfig-2003-20261215    gcc-15.3.0
sh           randconfig-2004-20261214    gcc-10.5.0
sh           randconfig-2004-20261215    gcc-15.3.0
sh           randconfig-2005-20261214    gcc-10.5.0
sh           randconfig-2005-20261215    gcc-15.3.0
sh           randconfig-2006-20261214    gcc-13.5.0
sh           randconfig-2006-20261215    gcc-8.5.0
sh           randconfig-2007-20261214    gcc-13.5.0
sh           randconfig-2007-20261215    gcc-8.5.0
sh           randconfig-2200-20261215    gcc-13.5.0 smatch
sh          randconfig-r2101-20261214    gcc-12.5.0 cocci
sh          randconfig-r2102-20261214    gcc-12.5.0 cocci
sh          randconfig-r2102-20261215    gcc-11.5.0 cocci
sh          randconfig-r2107-20261215    gcc-9.5.0  cocci
sh          randconfig-r2108-20261214    gcc-14.4.0 cocci
sh          randconfig-r2108-20261215    gcc-9.5.0  cocci
sh          randconfig-r2111-20261214    clang-23   cocci
sh          randconfig-r2305-20261214    clang-20   sparse
sh          randconfig-r2306-20261214    gcc-15.3.0 sparse
sh          randconfig-r2307-20261215    gcc-9.5.0  sparse
sh          randconfig-r2308-20261215    gcc-9.5.0  sparse
sh          randconfig-r2310-20261215    gcc-16.2.0 sparse
sh                   se7721_defconfig    clang-24
sh           sh7724_generic_defconfig    clang-24
sparc        randconfig-2000-20261214    clang-20
sparc        randconfig-2000-20261215    clang-21
sparc        randconfig-2001-20261214    clang-20
sparc        randconfig-2001-20261215    clang-21
sparc        randconfig-2002-20261214    gcc-14
sparc        randconfig-2002-20261215    gcc-14
sparc        randconfig-2003-20261214    gcc-14
sparc        randconfig-2003-20261215    gcc-14
sparc        randconfig-2200-20261214    gcc-12.5.0 smatch
sparc        randconfig-2200-20261215    gcc-8.5.0  smatch
sparc       randconfig-r2100-20261214    gcc-9.5.0  cocci
sparc       randconfig-r2101-20261214    gcc-8.5.0  cocci
sparc       randconfig-r2103-20261214    gcc-12.5.0 cocci
sparc       randconfig-r2104-20261214    gcc-8.5.0  cocci
sparc       randconfig-r2105-20261214    gcc-8.5.0  cocci
sparc       randconfig-r2108-20261214    gcc-14.4.0 cocci
sparc       randconfig-r2109-20261214    clang-22   cocci
sparc       randconfig-r2110-20261215    gcc-8.5.0  cocci
sparc       randconfig-r2300-20261215    gcc-8.5.0  sparse
sparc       randconfig-r2302-20261215    clang-23   sparse
sparc       randconfig-r2302-20261215    gcc-15.3.0 sparse
sparc       randconfig-r2306-20261214    gcc-10.5.0 sparse
sparc       randconfig-r2307-20261214    gcc-11.5.0 sparse
sparc       randconfig-r2307-20261215    gcc-12.5.0 sparse
sparc       randconfig-r2308-20261215    gcc-16.2.0 sparse
sparc       randconfig-r2309-20261215    gcc-11.5.0 sparse
sparc       randconfig-r2310-20261214    gcc-11.5.0 sparse
sparc64      randconfig-2000-20261214    clang-20
sparc64      randconfig-2000-20261215    clang-21
sparc64      randconfig-2001-20261214    clang-20
sparc64      randconfig-2001-20261215    clang-21
sparc64      randconfig-2002-20261214    gcc-14
sparc64      randconfig-2002-20261215    gcc-14
sparc64      randconfig-2003-20261214    gcc-14
sparc64      randconfig-2003-20261215    gcc-14
sparc64      randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64      randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64     randconfig-r2103-20261214    gcc-9.5.0  cocci
sparc64     randconfig-r2105-20261214    gcc-9.5.0  cocci
sparc64     randconfig-r2107-20261215    gcc-16.2.0 cocci
sparc64     randconfig-r2108-20261214    clang-22   cocci
sparc64     randconfig-r2109-20261214    clang-23   cocci
sparc64     randconfig-r2111-20261214    gcc-11.5.0 cocci
sparc64     randconfig-r2300-20261214    gcc-11.5.0 sparse
sparc64     randconfig-r2310-20261214    gcc-8.5.0  sparse
um           randconfig-2000-20261214    clang-20
um           randconfig-2000-20261215    clang-21
um           randconfig-2001-20261214    clang-20
um           randconfig-2001-20261215    clang-21
um           randconfig-2002-20261214    gcc-14
um           randconfig-2002-20261215    gcc-14
um           randconfig-2003-20261214    gcc-14
um           randconfig-2003-20261215    gcc-14
um           randconfig-2200-20261215    gcc-14     smatch
um          randconfig-r2101-20261214    gcc-9.5.0  cocci
um          randconfig-r2102-20261214    gcc-14.4.0 cocci
um          randconfig-r2103-20261214    clang-24   cocci
um          randconfig-r2304-20261214    clang-20   sparse
um          randconfig-r2306-20261215    gcc-9.5.0  sparse
um          randconfig-r2308-20261215    gcc-9.5.0  sparse
um          randconfig-r2311-20261215    gcc-16.2.0 sparse
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261214    gcc-14
x86_64       randconfig-2000-20261215    gcc-14
x86_64       randconfig-2001-20261214    gcc-14
x86_64       randconfig-2001-20261215    gcc-14
x86_64       randconfig-2002-20261214    gcc-14
x86_64       randconfig-2002-20261215    gcc-14
x86_64       randconfig-2003-20261214    gcc-14
x86_64       randconfig-2003-20261215    gcc-14
x86_64       randconfig-2004-20261214    gcc-14
x86_64       randconfig-2004-20261215    gcc-14
x86_64       randconfig-2005-20261214    gcc-14
x86_64       randconfig-2005-20261215    gcc-14
x86_64       randconfig-2006-20261214    gcc-14
x86_64       randconfig-2006-20261215    gcc-14
x86_64       randconfig-2007-20261214    gcc-14
x86_64       randconfig-2007-20261215    gcc-14
x86_64       randconfig-2008-20261214    gcc-14
x86_64       randconfig-2008-20261215    gcc-14
x86_64       randconfig-2009-20261214    gcc-14
x86_64       randconfig-2009-20261215    gcc-14
x86_64       randconfig-2010-20261214    gcc-14
x86_64       randconfig-2010-20261215    gcc-14
x86_64       randconfig-2011-20261214    gcc-14
x86_64       randconfig-2011-20261215    gcc-14
x86_64       randconfig-2100-20261214    clang-23   cocci
x86_64       randconfig-2100-20261215    gcc-14     cocci
x86_64       randconfig-2101-20261214    clang-23   cocci
x86_64       randconfig-2101-20261215    gcc-14     cocci
x86_64       randconfig-2102-20261214    clang-23   cocci
x86_64       randconfig-2102-20261215    gcc-14     cocci
x86_64       randconfig-2103-20261214    clang-23   cocci
x86_64       randconfig-2103-20261215    gcc-14     cocci
x86_64       randconfig-2104-20261214    clang-23   cocci
x86_64       randconfig-2104-20261215    gcc-14     cocci
x86_64       randconfig-2105-20261214    clang-23   cocci
x86_64       randconfig-2105-20261215    gcc-14     cocci
x86_64       randconfig-2200-20261214    gcc-14     smatch
x86_64       randconfig-2200-20261215    clang-23   smatch
x86_64       randconfig-2300-20261214    clang-23   sparse
x86_64       randconfig-2300-20261215    clang-23   sparse
x86_64       randconfig-2301-20261214    clang-23   sparse
x86_64       randconfig-2301-20261215    clang-23   sparse
x86_64       randconfig-2302-20261214    clang-23   sparse
x86_64       randconfig-2302-20261215    clang-23   sparse
x86_64      randconfig-r2101-20261214    gcc-11.5.0 cocci
x86_64      randconfig-r2101-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2102-20261214    gcc-8.5.0  cocci
x86_64      randconfig-r2102-20261215    gcc-10.5.0 cocci
x86_64      randconfig-r2103-20261214    clang-24   cocci
x86_64      randconfig-r2105-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2105-20261215    gcc-14.4.0 cocci
x86_64      randconfig-r2106-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2109-20261214    clang-22   cocci
x86_64      randconfig-r2109-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2110-20261214    clang-23   cocci
x86_64      randconfig-r2302-20261214    gcc-8.5.0  sparse
x86_64      randconfig-r2303-20261214    clang-20   sparse
x86_64      randconfig-r2305-20261215    gcc-8.5.0  sparse
x86_64      randconfig-r2307-20261214    gcc-15.3.0 sparse
x86_64      randconfig-r2308-20261215    gcc-12.5.0 sparse
x86_64      randconfig-r2310-20261215    gcc-12.5.0 sparse
x86_64      randconfig-r2311-20261214    gcc-15.3.0 sparse
x86_64      randconfig-r2311-20261214    gcc-8.5.0  sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                   alldefconfig    clang-24
xtensa       randconfig-2000-20261214    gcc-14.4.0
xtensa       randconfig-2000-20261215    gcc-15.3.0
xtensa       randconfig-2001-20261214    gcc-14.4.0
xtensa       randconfig-2001-20261215    gcc-15.3.0
xtensa       randconfig-2002-20261214    gcc-14
xtensa       randconfig-2002-20261215    gcc-14
xtensa       randconfig-2003-20261214    gcc-14
xtensa       randconfig-2003-20261215    gcc-14
xtensa       randconfig-2200-20261214    gcc-10.5.0 smatch
xtensa       randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa      randconfig-r2100-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2100-20261215    gcc-11.5.0 cocci
xtensa      randconfig-r2102-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2103-20261214    gcc-8.5.0  cocci
xtensa      randconfig-r2107-20261214    clang-22   cocci
xtensa      randconfig-r2108-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2110-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2111-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2302-20261214    clang-20   sparse
xtensa      randconfig-r2304-20261214    gcc-10.5.0 sparse
xtensa      randconfig-r2305-20261214    clang-24   sparse
xtensa      randconfig-r2306-20261214    gcc-8.5.0  sparse
xtensa      randconfig-r2309-20261215    gcc-12.5.0 sparse
xtensa                 virt_defconfig    clang-24

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

