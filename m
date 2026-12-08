Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2225B606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CPfESeNa;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TAuvuoye
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XDv4s2fQ95+bfikHMkJRYkmyiZ8iPQo5RBMKOvFN/wk=; b=CPfESeNa3yVxEm4gGJgpGM5zXO
	Zm9TApt1Ihj7gjA7Mq3h7/2pTZ785REzpJCYzRbreLCioIMbwGvUp1VMAPVv/4eOIHB6FbObhQCCQ
	mPwQRw88cKzJvyrLD79hxsbScpQ1XMLuFo+r/fz6LTF3xYi5BGb8KXTjN9Yf3/XbRJtze1oFwgxAz
	QrG+BAMEfsH+X4b53HMuwsaS9OHTqtWOhMt68MiEtDRjNj6Ux144xwxzle4fWnMRy1InBCpk14Kbu
	0ESzW+BLgUwII3iQid8DpRZqh2xlIpqCUMFxV8dojdA61Pk2OBb+RqOA6PVxVtmIw6zO7/3mTubgJ
	dh9tU6Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Aq-0000000A1B4-3EnG;
	Tue, 08 Dec 2026 18:44:24 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Al-0000000A17z-34IR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:44:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796755460; x=1828291460;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XDv4s2fQ95+bfikHMkJRYkmyiZ8iPQo5RBMKOvFN/wk=;
  b=TAuvuoyeh08a7cnyZIwURrhNOuwQtpg2UKysypJo44Sl2Z+OOx7eBPhN
   WqOn+/H8uK4wo/xAJXXiVzvq/9BdENBRMsU3D7u3iCJcGHl/hR3PmmbkN
   SZ5S7VOM7GghXXaxWaZARn6Uc+GYql9J8iWKGcJk/6UMSHNnE2vyuvE+r
   81FPlmNlw/MOV5q4cjroX3jkK25aJ8bzz2YJS0aLhbryEnKAfAXFf/kKC
   IbDpaeKw3nHWaRExmPpLtrCYpNCiKyxhWcdJW7qnLBPqRCRrlL8+fEkAE
   652RyjoRReSuNdYgur84hkq4YF7OJRg+RoqJTMrsMRh+v2F8ZBIDM8acT
   g==;
X-CSE-ConnectionGUID: amLXjexFTIyvik5Q108bLw==
X-CSE-MsgGUID: yY8JuMdaRq2y6nhHZgf28Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5617321"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5617321"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: RBL5+17fSLWtG8BCL2qM4g==
X-CSE-MsgGUID: XbwgSXJFSn+J+ZDBMp7wow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15372663"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 08 Dec 2026 10:44:14 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 8E0A799; Tue, 08 Dec 2026 19:44:13 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Date: Tue,  8 Dec 2026 19:35:09 +0100
Message-ID: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_104419_822238_22325A5D 
X-CRM114-Status: UNSURE (   6.97  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There are handful of drivers perform the same check in different variations
over and over with a potential to make subtle mistakes. Unify the check by
providing a new helper and convert a few users as an example.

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

-- 
2.50.1


