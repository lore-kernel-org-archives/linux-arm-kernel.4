Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1C3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 15:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eqqPscRL;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9ZvadDY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cx3DAKyUTxST5iOeIXsUk7es7yDzx8Yo4bNJwDZIqe8=; b=eqqPscRLc9KmThnw3s4YMdViPi
	GxCje6NSzEAq1Oc8gdNzzWnbHEFnIjKg4vdZRfEe3vGyoBzEboKbtLMlbWlIvokbeMRKxbLVhTBMU
	xHF6XD8kxpyKO1uBeQMIsD8T4EUnVE5IAeG7+3SBSJRNyUFyeWzDxHqi7F7gVku6R1bh8e8edJ2P0
	oWpQ0Hm9kMVylyFjGjXD3Ybg5lHLGZQlUnpWW3q2GAb+pXf7GpAj5E+iLOvXmkQX8q91oGUzJG0/K
	9j6OZXPvJHBfyr9jZ7IGLs7q7AgPF1wNLm0FeTAqEspGdVF6KBJE6Zk4kg18APAEg2bXi/WIZipz+
	vxhspO0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCbP-00000002VtY-2IbA;
	Mon, 28 Dec 2026 15:25:35 +0000
Received: from mgamail.intel.com ([198.175.65.21])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCbM-00000002Vst-0Spj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 15:25:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798471532; x=1830007532;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cx3DAKyUTxST5iOeIXsUk7es7yDzx8Yo4bNJwDZIqe8=;
  b=A9ZvadDY3Td8ALbl1rVRXqhV6eg/ab9ymEapjipNqkar82KvC1aKOISk
   1EEfSYkHWby3VUP/a84g8gRUzNLA+UyF93mBI+6PM8tD6d+kQmq/7nvgY
   2fgjxTPevR25HeKOyHsUwXGeRPkVfrgV6u3UaW5OYzC2gGue9tNACFxYK
   5bNNITp9dSBmCfwd3fJ0hFWmXiGOHL9A3N5upDe2MiYqfbvKaLlIoWWLl
   +q7Lph8Ii2OR41XS4PnrJ0s1SzhkbzcVQ3OvUQX5zM7ZLjiMzC3X6dPu+
   f9RlbekN19FzkrK638z7arZNBm7Wl9HWDThxX8v45G0dYxJbIh/J1AqxZ
   w==;
X-CSE-ConnectionGUID: S3Us7PjfSU60rTEJ+yU/Cw==
X-CSE-MsgGUID: pMZQEtsVSIS+hfiaAN6DlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7546612"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7546612"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 07:25:31 -0800
X-CSE-ConnectionGUID: uRpkOcHqT1yovAbVOquLfg==
X-CSE-MsgGUID: AYHUdhCQR02HoJBoUcoVuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="22206351"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 28 Dec 2026 07:25:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiCbC-000000003l5-2yFD;
	Mon, 28 Dec 2026 15:25:22 +0000
Date: Mon, 28 Dec 2026 16:25:04 +0100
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
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 6/7] watchdog: add cross-CPU idle diagnostics and
 nohz_full heartbeat monitor
Message-ID: <20261228162355.WOG1AQKF-lkp@intel.com>
References: <20261228055646.13626-7-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228055646.13626-7-xiehongyu1@kylinos.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_072532_212475_2F089A0E 
X-CRM114-Status: GOOD (  13.39  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hongyu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linus/master]
[also build test WARNING on next-20261221]
[cannot apply to groeck-staging/hwmon groeck-staging/hwmon-next groeck-staging/watchdog groeck-staging/watchdog-next arm64/for-next/core v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongyu-Xie/watchdog-add-touch-budget-limit-to-detect-touch_nmi_watchdog-livelocks/20261228-135640
base:   linus/master
patch link:    https://lore.kernel.org/r/20261228055646.13626-7-xiehongyu1%40kylinos.cn
patch subject: [PATCH 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
config: i386-randconfig-2002-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228162355.WOG1AQKF-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228162355.WOG1AQKF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228162355.WOG1AQKF-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/watchdog.c:509:22: warning: 'watchdog_nohz_heartbeat_read_beats' defined but not used [-Wunused-function]
     509 | VISIBLE_IF_KUNIT u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
         |                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> kernel/watchdog.c:501:23: warning: 'watchdog_nohz_heartbeat_is_registered' defined but not used [-Wunused-function]
     501 | VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
         |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/watchdog_nohz_heartbeat_read_beats +509 kernel/watchdog.c

   500	
 > 501	VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
   502	{
   503		if (cpu >= nr_cpu_ids)
   504			return false;
   505		return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_mons, cpu)->registered);
   506	}
   507	EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_is_registered);
   508	
 > 509	VISIBLE_IF_KUNIT u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
   510	{
   511		if (cpu >= nr_cpu_ids)
   512			return 0;
   513		return atomic64_read(&per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu)->beats);
   514	}
   515	EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_read_beats);
   516	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

