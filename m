Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AC5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 04:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kR1yBWnX;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hKVebV6v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qNJUkbETiVjOivUaP/rfeZjDssPttMUCYujp+a/kypc=; b=kR1yBWnXPcK49Fr0XFj0wo/Ua3
	/9TLFUyRGp8uwjLlY1aCqBlc2HLEV+cMYfXxnHDeoUgY/UA04V9IBz1zNhC6Yr48J4h6ibqp6u4Z5
	VpV0gZv8ZaM3pfC344/CofOZQUHY+0v+aQDQHvSY0NQmCJWOf3+7z6dpxyDD/bGEC3Mmjio2Pti6n
	ozceZhrtiwREwzxb1dQXR9xhbW5u2fL8Y8BAxjNL5o7fSRZ5UYLJY/l/t1faKVr/8YnsHvIN4sBV5
	TP9eU+i5fVKxUVvUfvcCxy17Hgl12DecliRS8IhDcfeizZ+BqTAHwrjsF3QcG1p8D8Q8wqTaxpu4f
	nD4XBulw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjUGs-00000000sKi-0uqH;
	Fri, 01 Jan 2027 04:29:42 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjUGq-00000000sKL-00In
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 04:29:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798777780; x=1830313780;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=qNJUkbETiVjOivUaP/rfeZjDssPttMUCYujp+a/kypc=;
  b=hKVebV6vn2uscHqzvJd1kGH9H/uTqnblvHNOH07Y9t7JF1spxAJH1J7A
   FIiRz/FdcHqmO4YcCvxbsv2QH/Yhx5XihpahuXd3gEYvDElBtmwadBxK1
   8n4w3wA3jjDJax7KBGT9hXs3GI1+nEG5PfpgDqAt2keDKJz6vjAQltO16
   nuCVMpp+S1o908F3yCLf+h1wp/Vav7RYT4n45vw5iriDLMmxSN3tT1ujY
   dKTjU8hkRARpIMgCJ3b6VNKTVknQnPc5UuwdQ5V65AgYrai0E5VQL+B9z
   i5/9mX71DFcemROWr4teZEtnZHANqmtoBF3JJb/3OcXIyye6X+T6htnq7
   g==;
X-CSE-ConnectionGUID: VpdFAzraQiuRKCOa1U0KRQ==
X-CSE-MsgGUID: x4wcxp8YQBqDWrYhVBWafw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7631607"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7631607"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 20:29:37 -0800
X-CSE-ConnectionGUID: hcly0fw+Q8qCMXyF1w8Z8g==
X-CSE-MsgGUID: NaFTgbKkQEiB5z6ZVMXA4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20858436"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 31 Dec 2026 20:29:35 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjUGi-000000000nn-1O4l;
	Fri, 01 Jan 2027 04:29:32 +0000
Date: Fri, 1 Jan 2027 05:29:29 +0100
From: kernel test robot <lkp@intel.com>
To: Yuansheng Yang <0xbeac@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] crypto: atmel - quiesce hardware and free IRQ on
 remove and probe error
Message-ID: <20270101052838.stZWbflG-lkp@intel.com>
References: <20261231073653.2236148-1-0xbeac@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231073653.2236148-1-0xbeac@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_202940_079329_052884BB 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -6.0 (------)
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

Hi Yuansheng,

kernel test robot noticed the following build warnings:

[auto build test WARNING on f69035c81d74357401522b7e4275fa6d7f482a85]

url:    https://github.com/intel-lab-lkp/linux/commits/Yuansheng-Yang/crypto-atmel-quiesce-hardware-and-free-IRQ-on-remove-and-probe-error/20261231-153653
base:   f69035c81d74357401522b7e4275fa6d7f482a85
patch link:    https://lore.kernel.org/r/20261231073653.2236148-1-0xbeac%40gmail.com
patch subject: [PATCH v3] crypto: atmel - quiesce hardware and free IRQ on remove and probe error
config: hexagon-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101052838.stZWbflG-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101052838.stZWbflG-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/crypto/atmel-aes.c:429:1-20: atmel_aes_is_quiesced() asserts &dd->lock is held but lacks __must_hold(&dd->lock) or __must_hold_shared(&dd->lock)
--
>> drivers/crypto/atmel-sha.c:290:1-20: atmel_sha_is_quiesced() asserts &dd->lock is held but lacks __must_hold(&dd->lock) or __must_hold_shared(&dd->lock)

vim +429 drivers/crypto/atmel-aes.c

   426	
   427	static bool atmel_aes_is_quiesced(struct atmel_aes_dev *dd)
   428	{
 > 429		lockdep_assert_held(&dd->lock);
   430	
   431		return dd->stopping && !dd->active &&
   432		       !(dd->flags & AES_FLAGS_BUSY) &&
   433		       !crypto_queue_len(&dd->queue);
   434	}
   435	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

