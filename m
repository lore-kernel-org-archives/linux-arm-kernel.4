Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D75606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2jy9/9L1;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgEyETj6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tb+CjTRqWnaTsfFlgQGlHgjFI2cydf5mVYZeVLVsvH8=; b=2jy9/9L1hC7Z8dkXudaBdPN7Ua
	a2wrKta7REiQlz7IaBKvSpRyAwN+kXJ/A66v4QbiCyZejT7AQ4Sx4dRr3DEcJQhMKYOXAB2wsl0Aa
	IVlvb4CVWSdpLMVDhz9S+l+DG9xKiJAeGTfxs/dpaGSiSjjLaiw4DdC4/z2FVzDHHRz80N1t48XZn
	A5h8guR/JoG7KiFR+XeKdq6tE1VyNQ8HwzKe7aFdJBMhg0cGR3DNAmWEcD4tXbujLWkK3zFFo0vdX
	GrR1QIxFAQHoYur431adAw4p/DYYaWUL5WJXUC9LUoe7+H0vJsn2ckW3oMM/G7Zf3nNPBlhXbtUTI
	ye5qihdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTx-0000000EMhN-2BIs;
	Thu, 10 Dec 2026 09:30:33 +0000
Received: from mgamail.intel.com ([192.198.163.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTt-0000000EMeP-2TmT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:30:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895030; x=1828431030;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=o85+ANxnIStSV8dke64EVH08vm3QSkeSMLAYU+OXIu4=;
  b=WgEyETj6E9rGD2cpOFl8gP9pMOUYy14w3WzIkwTryJcZXhDHwO7UJ/7E
   oEbKdkiaWpz5gnsX/Y7QT0A/PSkDrBRHX/FqyKoHYwAB4TzKt2WVifO9k
   IkloIio1vAgVicHQPhc1cETQepyKxvnVrrTHgXdBtnwORrded1YaLdkSX
   jbMWIkOfUtb8jWdB6cUPrmTe6FajBLOhoojf71t12eZn2ZIKIzdsJ7mac
   IZx1b1MV+vppiGyl6Ru9Eu/fk9iY/hmOxXYR9xBAddbYRtmgMLgYcIrXG
   MD6oq2vsfihXSrImZxUB2BweLyA7fmvLQe8lW0Gkafe4m+kmJVD+xaBMT
   g==;
X-CSE-ConnectionGUID: pszvImdIQt6B3hsKRp5oGQ==
X-CSE-MsgGUID: PA5Qp/aGTnuTqE4Jos/AkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="360697"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="360697"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:30:29 -0800
X-CSE-ConnectionGUID: xb5vlAO6T6GLK0v8Hh3vwg==
X-CSE-MsgGUID: +KR5Kd5BTseTuBDZVT9s1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15652411"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 10 Dec 2026 01:30:27 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id D45C89B; Thu, 10 Dec 2026 10:30:25 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH v3 0/4] gpio: Unify the GPIO controller node check
Date: Thu, 10 Dec 2026 10:06:07 +0100
Message-ID: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_013029_646151_28776B64 
X-CRM114-Status: UNSURE (   7.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.7 (--)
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

Cc: Roman Gushchin <roman.gushchin@linux.dev>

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


