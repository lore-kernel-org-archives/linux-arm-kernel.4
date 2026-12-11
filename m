Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987DB606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fekaiWuN;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M312Vlg+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BxNE0ZNxoH+9IEjNDNGTxtu13QS1jDeiD45jtljSYQM=; b=fekaiWuN/zwpeKkNLtkzB2G3iR
	TqIYJlInMrmfDTJK87btp9ZAur9PjbL6mcO4UpVvBbO0nTH/ly+ShVLC39hOdXGdAY+lXtxBxch0I
	icHiP2i61zyEXVZn8UIl9te3CsyUvlr+/ZhUFtdmk4g0PVRBdOHfzs/QW+3aqeWE2K+JZgLePqgAB
	XpqnnLQ861UKC6d67IgMREdBLqoFapxhkp6G2AGvNqlA+eiCpCFWxUQeyAxJvhcF9g6XalTAl5zp6
	L7Jwn1+K37fUmDfZwZK+n+6+yM2ZJRtYqHVhtnXRh7tnfzeV4MiGqLreudJSHroUUdjCgK4AygUXF
	kd3LZOuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsgu-0000000HIre-2Fgb;
	Fri, 11 Dec 2026 04:57:08 +0000
Received: from mgamail.intel.com ([198.175.65.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsgr-0000000HIqU-1t0h
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 04:57:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796965026; x=1828501026;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BxNE0ZNxoH+9IEjNDNGTxtu13QS1jDeiD45jtljSYQM=;
  b=M312Vlg+og/JGAV1JTYI8viIImELueOxzvVqSdnQSkgw8fC8DBpUD1QT
   7vQCpF4BvV5uaLdCG8oolYzUCyNKe1fMeXEKF8mtUifjIYbrqNO817IYs
   V2QZDfqTHO/TbgG7fE7CT7XVca2y4/xJ6V0882GJJDGX8xmKLGbym/ytM
   qjWQYxiUyrjVlviXhKsXvdG4CzJAdmz3FKmPDQUc2V+h6voFg2MbSXwKZ
   Ue+MT4qL5QTQa1g7XOX6pCiIyd05coYtJ48yzXMpDztt0xqDGFDarfySp
   1veQIf9D2hYSO7ZJ7q51Vs/SlZDj/2dtzQGVn19MntwSw6XAgsWNA7KQJ
   g==;
X-CSE-ConnectionGUID: WUI8/LKoQLOrh0LJS/Iakg==
X-CSE-MsgGUID: neCIuyA2R8uqm/HkBjdciw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5906573"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5906573"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 20:56:37 -0800
X-CSE-ConnectionGUID: M4HGvEDGRTK6Ursn551luw==
X-CSE-MsgGUID: Zc3h1VlcR6+mzEBiN5IO9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15539506"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 10 Dec 2026 20:56:32 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbsgH-000000008Pn-0LQT;
	Fri, 11 Dec 2026 04:56:29 +0000
Date: Fri, 11 Dec 2026 12:56:17 +0800
From: kernel test robot <lkp@intel.com>
To: Xu Kuohai <xukuohai@huaweicloud.com>, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Cc: oe-kbuild-all@lists.linux.dev, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Barry Song <baohua@kernel.org>
Subject: Re: [PATCH bpf-next v2 3/3] bpf, arm64: Remove instruction sync when
 invalidating freed image
Message-ID: <20261211124145.UvIgFAdW-lkp@intel.com>
References: <ab1180edf5f7b1292ad730016ad70ad5324e3279.1796919881.git.xukuohai@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ab1180edf5f7b1292ad730016ad70ad5324e3279.1796919881.git.xukuohai@huaweicloud.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_205705_577425_E3FC909D 
X-CRM114-Status: GOOD (  11.06  )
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

Hi Xu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on bpf-next/master]
[also build test WARNING on arm64/for-next/core bpf/master linus/master v7.4-rc6 next-20261210]
[cannot apply to linux-review/Xu-Kuohai/bpf-Defer-instruction-sync-to-the-end-of-load-time/20261206-092342 bpf-next/net]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Xu-Kuohai/arm64-cacheflush-Avoid-migration-between-ISB-and-sending-IPIs/20261210-162957
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/ab1180edf5f7b1292ad730016ad70ad5324e3279.1796919881.git.xukuohai%40huaweicloud.com
patch subject: [PATCH bpf-next v2 3/3] bpf, arm64: Remove instruction sync when invalidating freed image
config: arm64-defconfig (https://download.01.org/0day-ci/archive/20261211/20261211124145.UvIgFAdW-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211124145.UvIgFAdW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211124145.UvIgFAdW-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: arch/arm64/kernel/patching.c:193 expecting prototype for aarch64_insn_set(). Prototype was for aarch64_insn_set_nosync() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

