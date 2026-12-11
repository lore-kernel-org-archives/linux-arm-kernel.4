Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE986606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bdviWcv8;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ki3DANAp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0xxRbkhARZkTSC5X1q7EFo83JQPKEC3xGg1TVNXT9hc=; b=bdviWcv87UnUR2HHwbnozR3b4E
	dq5ycu6M5nTNbLXDtI0Bl8/+MpgSOwsaGSIxS7C3neiCjBZTnM8Yf7tgtfc1Oqx7QNMJrPJnMEHrZ
	+uybpof1p6Lmdz8IeTIeBGzkTCgROAnKe8+tE6FlcVisDTtcHJOedGkmYctW+sx1saA7pCupglock
	K6tmH1d1A8TltZZDuRfeaK2txfdKQ+h0XTI952VuyeGGZnwQNpFOlACdKoQbbQRW5ykZjXZhstJzs
	/pJnpcwl9O9sdjbwom0U8i1JpMMwYG4slKOe9QNPY4CiEUuq8oRaz2RiT4e72mdIyc2Mp4IQY59XQ
	qLer4zCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4am-00000001Uns-04V0;
	Fri, 11 Dec 2026 17:39:36 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4ae-00000001Ukc-2e0E
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:39:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797010769; x=1828546769;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=0xxRbkhARZkTSC5X1q7EFo83JQPKEC3xGg1TVNXT9hc=;
  b=ki3DANApMffUtIMfRwATjghjtITya/LhNZRHdA3oFTIEqvABkSnSXgt0
   FjYOlpyJ1Sk5YcG5B0HuspJXgnTvjhoVGtNAx5TX8smXWrrnqy23QB4fi
   r0q2639768hXd/fwS8eUKEzlnEaoYA8cx48FiVrS45XtQn1ajfaGQ+LbG
   41/m90aqOfVeGddSoxZa0deAgVv19xISu3oFhKAOfh+42Ldyv39NP5sEd
   a3u8DH4YHHoi9bFBtotr1JGQ1LxzC98XeaROVAU84OFt03iUNSfOwpzP1
   LQ90hYU6vY/VrHybpygHFXvMBwxsLJbM/VAFL5kmWTjPk4O5XRTOskt1D
   Q==;
X-CSE-ConnectionGUID: 5OcSjELiSh+MiR1TrIDHPQ==
X-CSE-MsgGUID: PQFgX+m4T62RaBr1bKdpGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5943909"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5943909"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:39:28 -0800
X-CSE-ConnectionGUID: umysFSjSQayhbil20udlig==
X-CSE-MsgGUID: nKqIfnBoTDaNGpXJOYF6sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15881758"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 09:39:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 96D5099; Fri, 11 Dec 2026 18:39:24 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v4 0/4] gpio: Unify the GPIO controller node check
Date: Fri, 11 Dec 2026 18:37:25 +0100
Message-ID: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093928_715659_DD30E7D9 
X-CRM114-Status: UNSURE (   7.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.0 (-----)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There are handful of drivers perform the same check in different variations
over and over with a potential to make subtle mistakes. Unify the check by
providing a new helper and convert a few users as an example.

Changelog v4:
- made parameter const (Sashiko)
- followed cleanup.h recommendations (Jonathan, Sashiko)

v3: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>

Changelog v3:
- resent to restart Sashiko (Roman, is there any way to do that via Web?)
- added --base

v2: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>

Changelog v2:
- fixed typo in a new helper (LKP)
- fixed OF node cleanup in gpiolib-shared
- collected Linus' tag
- based on previous patch against gpiolib-shared
https://lore.kernel.org/r/20261208171828.403210-1-andriy.shevchenko@linux.intel.com

v1: <20260824074427.3226457-1-andriy.shevchenko@linux.intel.com>

Andy Shevchenko (4):
  gpio: Split fwnode_is_gpiochip() helper
  gpio: shared: Replace open coded fwnode_is_gpiochip()
  pinctrl: ma35: Replace open coded fwnode_is_gpiochip()
  pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()

 drivers/gpio/gpiolib-shared.c          | 9 +++------
 drivers/pinctrl/nuvoton/pinctrl-ma35.c | 4 ++--
 drivers/pinctrl/pinctrl-pistachio.c    | 2 +-
 include/linux/gpio/driver.h            | 7 ++++++-
 4 files changed, 12 insertions(+), 10 deletions(-)


base-commit: 7da9712c2b3ccf28eb0775bb21370fd9cee6d243
-- 
2.50.1


