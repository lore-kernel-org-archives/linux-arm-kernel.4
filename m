Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB6F606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=stYlg/cu;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RPaM8zLE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HOug1KxMe3yjsNPHfWqynYY4MTHd6k9sbjufGOxfd+c=; b=stYlg/cuD4+4xFTqJmQAoZFymG
	3gMZw9oMVL0JySjJGSUMuW1oycrr8Hz1dQKHHOuRFU1QKQ4XatWTcpYVwnxYp4sOIp2jk0JzUj2hj
	IP/TOJ8zj5nEtkC6EIyIpeY10vweMUJlPqlEwh91NKF3k89gKW5NTAbMOOUndMnuHqUMmOM0DtnVW
	Iq46mqetEyNFWvqa6RDDYa+Q3h6ygyCCf6pbeJE2HpnyLLeMdkWk+ElxMxgdN29VeUw+JRDDkCi5H
	UY1wdm6jYo8voDjBUdooSttgD9Ntrxe9GYZu1/FRASsbN5p3atow237gurhT6R450Ajscc0+pK9IB
	NQCaRzyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbujT-0000000HV3V-2Ku9;
	Fri, 11 Dec 2026 07:07:55 +0000
Received: from mgamail.intel.com ([192.198.163.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbujQ-0000000HV2p-0mDQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:07:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796972872; x=1828508872;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=HOug1KxMe3yjsNPHfWqynYY4MTHd6k9sbjufGOxfd+c=;
  b=RPaM8zLEvkvoS1Md/sZSliritgTLwwDNLptHs+IRoKJtkezcP1kX6DJL
   MILfvirHChT76tlai9hJomtfVw4KID4jduIwFBhSt0cpM521YJnTjW7tK
   8PwgfafZr/ykfO7x/KKivvfBQjKIrDgDJPVm0Jal123M4jvSMjzRIcGgi
   hmJsUJsH8ee/0CckHjleIuaSxfxW2HVYPUhY+sAbCVJ3Bud7aN0xofquE
   1RwlhI+Dfw0Sty366ZoRyH/jmxQxtqxNQSbjlraH0RXjPfInk8R0orAea
   e60TeWpIrBk31H5i/QUqpxzxaiqAm2At6aPREz17f8e2airfz+uFP0YJu
   Q==;
X-CSE-ConnectionGUID: hp9DQ7/8SBOy98J3YSYSXQ==
X-CSE-MsgGUID: d1olbMTRSpacvzw6306rJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5967920"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5967920"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:07:51 -0800
X-CSE-ConnectionGUID: Z0cE4RjdS1eLu6VcbGnlPQ==
X-CSE-MsgGUID: vt1HxE4GQTCFA+0Vg+PD1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15678474"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 23:07:47 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbujI-000000008gJ-0ny4;
	Fri, 11 Dec 2026 07:07:44 +0000
Date: Fri, 11 Dec 2026 15:07:23 +0800
From: kernel test robot <lkp@intel.com>
To: Sven Schnelle <svens@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Hendrik Brueckner <brueckner@linux.ibm.com>,
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator
 driver
Message-ID: <20261211145945.UMqILlEU-lkp@intel.com>
References: <20261210144240.351272-4-svens@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210144240.351272-4-svens@linux.ibm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_230752_264483_EC6F7312 
X-CRM114-Status: GOOD (  10.71  )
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

Hi Sven,

kernel test robot noticed the following build errors:

[auto build test ERROR on linux-review/Arnd-Bergmann/arm64-kvm-save-and-restore-ACCDATA_EL1-if-used-by-host/20261203-105700]

url:    https://github.com/intel-lab-lkp/linux/commits/Sven-Schnelle/iommu-sva-allow-SVA-without-PASID/20261210-154235
base:   https://github.com/intel-lab-lkp/linux Arnd-Bergmann/arm64-kvm-save-and-restore-ACCDATA_EL1-if-used-by-host/20261203-105700
patch link:    https://lore.kernel.org/r/20261210144240.351272-4-svens%40linux.ibm.com
patch subject: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator driver
config: m68k-allmodconfig (https://download.01.org/0day-ci/archive/20261211/20261211145945.UMqILlEU-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211145945.UMqILlEU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211145945.UMqILlEU-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   In file included from arch/m68k/include/asm/mmu_context.h:5,
                    from include/linux/mmu_context.h:5,
                    from drivers/iommu/iommu-sva.c:5:
>> include/asm-generic/mm_hooks.h:10:40: warning: 'struct mm_struct' declared inside parameter list will not be visible outside of this definition or declaration
      10 | static inline int arch_dup_mmap(struct mm_struct *oldmm,
         |                                        ^~~~~~~~~
   include/asm-generic/mm_hooks.h:16:42: warning: 'struct mm_struct' declared inside parameter list will not be visible outside of this definition or declaration
      16 | static inline void arch_exit_mmap(struct mm_struct *mm)
         |                                          ^~~~~~~~~
>> include/asm-generic/mm_hooks.h:20:15: error: unknown type name 'bool'
      20 | static inline bool arch_vma_access_permitted(struct vm_area_struct *vma,
         |               ^~~~
   include/asm-generic/mm_hooks.h:1:1: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
     +++ |+#include <stdbool.h>
       1 | /* SPDX-License-Identifier: GPL-2.0 */
   include/asm-generic/mm_hooks.h:21:17: error: unknown type name 'bool'
      21 |                 bool write, bool execute, bool foreign)
         |                 ^~~~
   include/asm-generic/mm_hooks.h:21:17: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
   include/asm-generic/mm_hooks.h:21:29: error: unknown type name 'bool'
      21 |                 bool write, bool execute, bool foreign)
         |                             ^~~~
   include/asm-generic/mm_hooks.h:21:29: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
   include/asm-generic/mm_hooks.h:21:43: error: unknown type name 'bool'
      21 |                 bool write, bool execute, bool foreign)
         |                                           ^~~~
   include/asm-generic/mm_hooks.h:21:43: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'


vim +/bool +20 include/asm-generic/mm_hooks.h

d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02   9  
c10e83f598d0804 Thomas Gleixner     2017-12-14 @10  static inline int arch_dup_mmap(struct mm_struct *oldmm,
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  11  				struct mm_struct *mm)
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  12  {
c10e83f598d0804 Thomas Gleixner     2017-12-14  13  	return 0;
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  14  }
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  15  
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  16  static inline void arch_exit_mmap(struct mm_struct *mm)
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  17  {
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  18  }
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  19  
1b2ee1266ea6477 Dave Hansen         2016-02-12 @20  static inline bool arch_vma_access_permitted(struct vm_area_struct *vma,

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

