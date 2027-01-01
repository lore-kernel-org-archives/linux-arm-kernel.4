Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E96606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 20:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BR4048zN;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O/ai6j/8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UUBQwq/SfSy9thagoPlPNZkwoU/zbQowI11OaxPITe8=; b=BR4048zNIU8AwvHSejZi7ie/wo
	C1ioK72xdfrZ6CX/Ts9P/l5ms22L8t5uN4g1EIRH/0NmL7JnrKcfRsFe0rS8OrdaHPCh2Qwh8HecU
	TbmxQgtfsmaXoIWRsIhvrEnRps0V02TDNnJFJItGcTm1rsa35j8U+w0eKonOP4mbo0NouU/kdtTED
	RHOOTccNF8ZD46ZEUj77QzgQADV7JJfenMYfuC9l1Sr0/yUPCPkK011TA0VwS9EEapxKhBhg1JJAO
	7ZuuA5B+SiuX8/uqcZcLWLxAZ9C2nyP0sJP77nvVQw2TdVORkZPuiKlgUjQi1s6AZhIvRVR84sBYM
	ATeIuphA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjjcT-00000001tCF-1gwM;
	Fri, 01 Jan 2027 20:53:01 +0000
Received: from mgamail.intel.com ([192.198.163.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjjcQ-00000001tBr-3UQQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 20:53:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798836779; x=1830372779;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UUBQwq/SfSy9thagoPlPNZkwoU/zbQowI11OaxPITe8=;
  b=O/ai6j/80inzsAuNeaSA5DBzB62GN01mKmbD3ZqRITD1eGSqWYXtsrP/
   J7EK5lLBZbnGl118gU+N5Cl/MucVertIElXhaIOnvb8XjiOfiP72MdQyk
   a3FK6bM7k7e9DhaF3JlngtsC/l2RFObhdCWm3MQv3zVsyMGmKuUjln8gz
   DSX+zKy7eZ0D1itKvhwbQTmEf6mgAHVsZwoFtaijZOEaajDQQh292Hd8P
   4H63/SJTZ7i5RaMkkiobJ/ixB7MOIsPLVWwkXnkYwdJvtfur0EmOMSQum
   A5Q5EI0c6TZ/s+f5KHWfOwbcmC2dYduMM/1Is+QnaWYFxgkEwCarifCBV
   A==;
X-CSE-ConnectionGUID: A3U1rks9T8SqxU/XiTQhcQ==
X-CSE-MsgGUID: wlUDVy5rQmivvzcXHekj6A==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7689254"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7689254"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 12:52:57 -0800
X-CSE-ConnectionGUID: RjjznBDYThaVP/kTR4dTlQ==
X-CSE-MsgGUID: OJcaCJOsQMyidXoSbIs2BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21168331"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 01 Jan 2027 12:52:54 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjjcJ-00000000123-1D7X;
	Fri, 01 Jan 2027 20:52:51 +0000
Date: Fri, 1 Jan 2027 21:52:20 +0100
From: kernel test robot <lkp@intel.com>
To: Conley Lee <conleylee@foxmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org,
	Corentin Labbe <clabbe.montjoie@gmail.com>
Subject: Re: [PATCH] net: sun4i-emac: add TX DMA support
Message-ID: <20270101214943.MHWZLF5I-lkp@intel.com>
References: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_125258_910682_53F14BCA 
X-CRM114-Status: GOOD (  13.48  )
X-Spam-Score: -5.5 (-----)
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Conley,

kernel test robot noticed the following build warnings:

[auto build test WARNING on sunxi/sunxi/for-next]
[also build test WARNING on v7.4]
[cannot apply to net-next/main net/main linus/master next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Conley-Lee/net-sun4i-emac-add-TX-DMA-support/20261229-183207
base:   https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git sunxi/for-next
patch link:    https://lore.kernel.org/r/tencent_32965FD37C812A1B82C7C4BB70816129C706%40qq.com
patch subject: [PATCH] net: sun4i-emac: add TX DMA support
config: arm-defconfig (https://download.01.org/0day-ci/archive/20270101/20270101214943.MHWZLF5I-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101214943.MHWZLF5I-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101214943.MHWZLF5I-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/net/ethernet/allwinner/sun4i-emac.c:1240:26: warning: unused variable 'db' [-Wunused-variable]
    1240 |         struct emac_board_info *db = netdev_priv(ndev);
         |                                 ^~
   1 warning generated.


vim +/db +1240 drivers/net/ethernet/allwinner/sun4i-emac.c

492205050d77bc Stefan Roese 2013-05-30  1236  
492205050d77bc Stefan Roese 2013-05-30  1237  static int emac_resume(struct platform_device *dev)
492205050d77bc Stefan Roese 2013-05-30  1238  {
492205050d77bc Stefan Roese 2013-05-30  1239  	struct net_device *ndev = platform_get_drvdata(dev);
492205050d77bc Stefan Roese 2013-05-30 @1240  	struct emac_board_info *db = netdev_priv(ndev);
492205050d77bc Stefan Roese 2013-05-30  1241  
492205050d77bc Stefan Roese 2013-05-30  1242  	emac_init_device(ndev);
492205050d77bc Stefan Roese 2013-05-30  1243  	netif_device_attach(ndev);
492205050d77bc Stefan Roese 2013-05-30  1244  
492205050d77bc Stefan Roese 2013-05-30  1245  	return 0;
492205050d77bc Stefan Roese 2013-05-30  1246  }
492205050d77bc Stefan Roese 2013-05-30  1247  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

