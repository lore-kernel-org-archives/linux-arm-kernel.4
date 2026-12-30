Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C9E606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 06:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D/zqL5ej;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RFnwB9yv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=v+7WVwwqMg8muk2hfEfN4+4p3m5YZvw53xvEviyMtNw=; b=D/zqL5ejDnafsqMVRD26m62zfw
	BF76thvnm9tS5bafqtCITCPVz9/hf+ThjxXWX+kXtLOAJ1hhmVnmuT03CvrrJb1veevazHeP2nYuT
	Rq+wSmCmRxE4DRrlWV1QH7Uag22WQxVWa06IXgBBRw3XZkOKs2g4+oAAcO1zFX9T/oa/x1SIM2CEi
	X9suUajccRYIqcpi/0z1Ebg4eYTozlH5fQtVB3buzHY1bOXQv0GlLY8jPHxaRHF3pW0ERT1DNKhL6
	8tqvok7yi4kg8LI5rY0uJxh0EUmzIGAZSANZqAJdDxvqqs7/CArNhPPuQ71R5P0ZH2+3ZPSeZYbm2
	N4Z7yspw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xin8D-000000056qf-3j8K;
	Wed, 30 Dec 2026 06:25:53 +0000
Received: from mgamail.intel.com ([198.175.65.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xin89-000000056qK-3XLz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 06:25:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798611950; x=1830147950;
  h=date:from:to:cc:subject:message-id;
  bh=v+7WVwwqMg8muk2hfEfN4+4p3m5YZvw53xvEviyMtNw=;
  b=RFnwB9yvvUmC+EAnLv1KN0VXj+G1pBWohPE7oes+CFmbH4XnGzPjW9jr
   hWD699g2W1DcnRBSppFG+sYG5Hcg7kUYjD9VfL0i4CmdAVOy4pgZu+jk6
   wp4X8ER1W2y94UCv2LJWmqZJjE+qIWKQEhtzm2f1Qv504QaM/Yeyy4om/
   X/YuWAR7f7H/OUk9uDaEiE5wzZy9O5PW3fLgvDnD+HjrFuPHyKiHlbqOj
   2dvf2UXhgy/PSxpwT28s9RolPx49lHATQNyTRekagg1SKuN2FrTr7ys7y
   hhg483HMmXp/t/XVjL/Ki2Ydc2GShbWHXsKD6hB7JYYnS24qDWUPzRbyU
   A==;
X-CSE-ConnectionGUID: mAxWab/tSxiMxIf7WTIrmA==
X-CSE-MsgGUID: d/Vl7K+TQ2yyXtL0whQwdg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7496674"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7496674"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 22:25:49 -0800
X-CSE-ConnectionGUID: NqJNUPZWTKOi94nUSRiBgw==
X-CSE-MsgGUID: 8o0bhvfUSLO2VtZufzlpqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20481487"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 29 Dec 2026 22:25:47 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xin84-000000004X7-0Rui;
	Wed, 30 Dec 2026 06:25:44 +0000
Date: Wed, 30 Dec 2026 07:25:19 +0100
From: kernel test robot <lkp@intel.com>
To: Kairui Song <kasong@tencent.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 barry.song@csr.com, "Barry Song (Xiaomi)" <baohua@kernel.org>,
 Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [baohua:kairui_chuanhua_mglru_pagewalk 9/14]
 include/linux/mmzone.h:665:9: error: unknown type name 'pmd_t'; did you mean
 'pgd_t'?
Message-ID: <20261230071539.WVh9EBw9-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_222549_977169_D4753539 
X-CRM114-Status: UNSURE (   9.95  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Kairui,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/baohua/linux.git kairui_chuanhua_mglru_pagewalk
head:   b9dac2e2d5048d892de0bd39278602f181a769ab
commit: dfd38cc94f1a9496d6769b3ab7f9639beda9ce7b [9/14] mm/vmscan: merge MGLRU page table walk into mm/pagewalk.c
config: openrisc-randconfig-2200-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230071539.WVh9EBw9-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230071539.WVh9EBw9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230071539.WVh9EBw9-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/gfp.h:7,
                    from include/linux/mm.h:8,
                    from include/linux/pid_namespace.h:7,
                    from include/linux/ptrace.h:10,
                    from arch/openrisc/kernel/asm-offsets.c:29:
>> include/linux/mmzone.h:665:9: error: unknown type name 'pmd_t'; did you mean 'pgd_t'?
     665 |         pmd_t *pmd_batch;
         |         ^~~~~
         |         pgd_t
   make[3]: *** [scripts/Makefile.build:198: arch/openrisc/kernel/asm-offsets.s] Error 1 shuffle=2231571982
   make[3]: Target 'prepare' not remade because of errors.
   make[3]: Target 'prepare_checks' not remade because of errors.
   make[2]: *** [Makefile:1414: prepare0] Error 2 shuffle=2231571982
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=2231571982
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=2231571982
   make: Target 'prepare' not remade because of errors.


vim +665 include/linux/mmzone.h

   656	
   657	struct lru_gen_mm_walk {
   658		/* the lruvec under reclaim */
   659		struct lruvec *lruvec;
   660		/* max_seq from lru_gen_folio: can be out of date */
   661		unsigned long seq;
   662		/* the next address within an mm to scan */
   663		unsigned long next_addr;
   664		/* batched PMD entries pending PMD lock */
 > 665		pmd_t *pmd_batch;
   666		unsigned long pmd_first;
   667		DECLARE_BITMAP(pmd_bitmap, MIN_LRU_BATCH);
   668		/* to batch the mm stats */
   669		int mm_stats[NR_MM_STATS];
   670		/* total batched items */
   671		int batched;
   672		int swappiness;
   673		bool force_scan;
   674		/* to batch activated pages */
   675		int nr_activated[ANON_AND_FILE][MAX_NR_ZONES];
   676		/* to batch promoted pages */
   677		int nr_pages[MAX_NR_GENS][ANON_AND_FILE][MAX_NR_ZONES];
   678	};
   679	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

