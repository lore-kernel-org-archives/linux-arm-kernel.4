Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701CE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 14:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E51I7QYg;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z8eiZmc4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w2v0MDgq4No8dsIUZNIepU72K6+KdKZRff9DEFp1lNI=; b=E51I7QYgvgc9GzmME/SP6C5Yxj
	6nyMwg7eBDptd8i4hHCxlWY7LejqNtsiwUDcu/NPmXaGqnvi53GDqU3oXv5NaCKLUCAWAfSVmTNKk
	NoYCZ94PC38caEon4gQzNsaz+nbEVimqkowIh0zbZa7ENb9miEH00VhKDUbkx2ijFOeq4jcm2LeRh
	xMAvNvRW8Du4PkJGfbQ8QsqvBiRZNn2n29z7jTBPWCiE8e6IZG4lxefFO902plB0JiNvGyzlGr5Nn
	SbK19uUvIKg2FMpl5kOZL9JzCS2/8YIpafjusLxiZ1wxIoiu136M5m7GRMrRV9BvXxBFLBPU0vFwo
	0VbUqsQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHch-00000000EEm-2xdH;
	Thu, 31 Dec 2026 14:59:23 +0000
Received: from mgamail.intel.com ([192.198.163.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHce-00000000EEC-1dI4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 14:59:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798729160; x=1830265160;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bZrFhteVtuEbH5dTzm5JztCbujXvJ7qb/FLEBqsoFiM=;
  b=Z8eiZmc47u967t/XRoYxMnbLEablM/+ipd1J8J4SxAYx4zBZuGfosPBa
   HnDfF9cTauiYsm/da0aQynvITzx5SW1Zxiw/w0iPx+qdySy3pt9LRzATB
   l9DDDUb70kaLCTcV+hSvgA7O7bHp2vt3z3RwMgLqalT6XFTtwyhtUyMvW
   xWKlpUFidJFoir89RV6nJ1yhxoGh8f2LB3loePf54rS5haPGhBn8oa2OT
   d7QOxzM0y10v5bP7L5luMXEgIvWvye6j4EdQuKM/9kwmpesScXHZu1uPT
   T0RsHqcHnPL8Gg9fAgppcqql+thHvuvyMpisXFoBKemhVru62RjKsBlJV
   g==;
X-CSE-ConnectionGUID: JN72Y2hnTkGPqKgxTuVjKA==
X-CSE-MsgGUID: jchDt0eWTQqP7gXXgL9/Jw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2382244"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="2382244"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:59:19 -0800
X-CSE-ConnectionGUID: cY4Ri3EjS1WsVeCHe9Y8/A==
X-CSE-MsgGUID: 1KLe09YfSg6qGtTDn/DYTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="18732094"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 31 Dec 2026 06:59:13 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjHcV-000000000UB-0DIz;
	Thu, 31 Dec 2026 14:59:11 +0000
Date: Thu, 31 Dec 2026 15:59:09 +0100
From: kernel test robot <lkp@intel.com>
To: Hongyu Xie <xiehongyu1@kylinos.cn>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Tejun Heo <tj@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev
Subject: Re: [PATCH v5 2/7] arm64: paravirt: implement
 kvm_check_and_clear_guest_paused() via PV_TIME_ST
Message-ID: <20261231155006.QnW7BTvK-lkp@intel.com>
References: <20261231073111.22366-3-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231073111.22366-3-xiehongyu1@kylinos.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_065920_468387_9FFE4C94 
X-CRM114-Status: GOOD (  11.94  )
X-Spam-Score: -3.7 (---)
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hongyu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongyu-Xie/watchdog-add-touch-budget-limit-to-detect-touch_nmi_watchdog-livelocks/20261231-153105
base:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
patch link:    https://lore.kernel.org/r/20261231073111.22366-3-xiehongyu1%40kylinos.cn
patch subject: [PATCH v5 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
config: arm64-defconfig (https://download.01.org/0day-ci/archive/20261231/20261231155006.QnW7BTvK-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231155006.QnW7BTvK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231155006.QnW7BTvK-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/kernel/paravirt.c:481:23: warning: 'arm64_pv_steal_check_pause' defined but not used [-Wunused-function]
     481 | VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
         |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/arm64_pv_steal_check_pause +481 arch/arm64/kernel/paravirt.c

   480	
 > 481	VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
   482							 u64 *last_steal,
   483							 u64 *last_mono,
   484							 u64 *accum_ns,
   485							 bool *inited, u64 thresh_ns)
   486	{
   487		return __arm64_pv_steal_eval_pause(now_steal, now_mono, last_steal,
   488						   last_mono, accum_ns, inited,
   489						   thresh_ns, NULL);
   490	}
   491	EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_check_pause);
   492	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

