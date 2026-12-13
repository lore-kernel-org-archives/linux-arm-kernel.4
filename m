Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBC4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 15:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wGGmlvSH;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kB2LkJ+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jyU1gY/aXQ3Uw2MSZkwzs8rdw66dHIcpAal9UIezAJ0=; b=wGGmlvSHos5jwS/BoUdfMVyvQP
	cWusq217n0Ax9hYfNsTTv3KI2/CoMB1jVEDKcKFox8piA+pYvGFW0b16JoJR8rnO5DRd0cQzNQIyn
	y3HlOYgrZRid/tspKtV+dVixBfH2hd/u+sHaxaFTdwnhajUIBVZbwzMQND2eq//Nz7N9Flwwl+Si3
	pwPVaIWHRmlKKczWuxb87TCmNEfZ18tAmqPhPW6Vt2BHQHMDVYS8yulTs0TvPhx54LrC2iqRx7q2h
	J8MxaHVUm1SWckN9vYyNJFmPiNxol18ASSI1NU+E25W2giFETTKb11hGFeTq7UgTIv2yr5bjeaGWG
	bnRDwGuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclkb-00000005FgY-0dxJ;
	Sun, 13 Dec 2026 15:44:37 +0000
Received: from mgamail.intel.com ([192.198.163.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclkY-00000005FgC-1qbe
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 15:44:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797176674; x=1828712674;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=W76OQfLuhvrc9ahtG943XsDQ6Af3afqQ8VziRaT/GIE=;
  b=kB2LkJ+bwL8FDh+mmJQBB9c35retZdL5Nz7xB0AR0lkDCoaq6XlAV+T9
   LzTqR0ZdfH9O5SX3rzPjxX6HN50YMC/wQSVZMJOeS6EB3CtrjfseDzPMu
   h3/AtgMEtKHBDFmrRdn2FBOPEmWggCAEb+UCu3wX7hWevkiPz9nZXqsnh
   5nZYd0fNOWlY3WNxAQC47gh6AcKMUMtO0H6ocr7frXtRYToHWSI0YvjvU
   LzNoxVTysaSBKQzLx8B3pENUC+e4ymCLBSPLluIyBtoLLgpEdCSdoYyXq
   BE1Srt1CV+Vg8JXTvCsY3bz+SEYh0n/gO5ESx3Wq2hprZIRieEKW2a8Sf
   g==;
X-CSE-ConnectionGUID: fzshXc9xQuCTF3yz+9ACVw==
X-CSE-MsgGUID: XAScIsXdTN65c4lMpjCsMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="545671"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="545671"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 07:44:33 -0800
X-CSE-ConnectionGUID: j0/tqQHMRvKcOuaqSu4nSg==
X-CSE-MsgGUID: 1uHhgzH2R8u7Dl8nXXzA7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16849075"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 13 Dec 2026 07:44:32 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xclkT-000000002ZR-2IgO;
	Sun, 13 Dec 2026 15:44:29 +0000
Date: Sun, 13 Dec 2026 16:43:44 +0100
From: kernel test robot <lkp@intel.com>
To: =?utf-8?Q?"Iv=C3=A1n?= Ezequiel Rodriguez" <ivanrwcm25@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 Will Deacon <will@kernel.org>, Mark Brown <broonie@kernel.org>
Subject: [arm64:for-next/selftests 11/13]
 usr/include/linux/io_uring.h:865:9: error: expected specifier-qualifier-list
 before '__DECLARE_FLEX_ARRAY'
Message-ID: <20261213164226.arke3T0x-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_074434_494523_7932AD05 
X-CRM114-Status: UNSURE (   6.99  )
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-next/selftests
head:   8883e24372eccbdea6487b0737f3d4e4ee7800e0
commit: e2c22fcab26af2070c95f7ae2899b47b052c4c54 [11/13] selftests/arm64: GCS must survive io_uring SQPOLL worker exit
config: arm64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261213/20261213164226.arke3T0x-lkp@intel.com/config)
compiler: aarch64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213164226.arke3T0x-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213164226.arke3T0x-lkp@intel.com/

Note: the arm64/for-next/selftests HEAD 8883e24372eccbdea6487b0737f3d4e4ee7800e0 builds fine.
      It only hurts bisectability.

All errors (new ones prefixed by >>):

   In file included from gcs-uring-worker.c:20:
>> usr/include/linux/io_uring.h:865:9: error: expected specifier-qualifier-list before '__DECLARE_FLEX_ARRAY'
     865 |         __DECLARE_FLEX_ARRAY(struct io_uring_restriction, restrictions);
         |         ^~~~~~~~~~~~~~~~~~~~
   usr/include/linux/io_uring.h:906:17: error: expected specifier-qualifier-list before '__DECLARE_FLEX_ARRAY'
     906 |                 __DECLARE_FLEX_ARRAY(struct io_uring_buf, bufs);
         |                 ^~~~~~~~~~~~~~~~~~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

