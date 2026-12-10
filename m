Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20228606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DrE+XQ3Y;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbwXVXem
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uQdiaA/gTMx7aWboKbm3K0/RUjt2Dkdrnw/UxX9M9X4=; b=DrE+XQ3YA6GhkW
	3J6Lpk+IkIcP7SnFMQgdZjM78nTN3no6mIJtQ+14TiTJLEXe5K+q6AgqRZQI1dd0mnphZ1HVo0dZu
	pj5lq9Du0+wN/sBKlf3hE/Ahu/UBOL2wC2kCgDP4hsjvfDD7VQz/xAloxq81LvGwdnNXR5nHoNyTr
	xk7Vax+PivyRY3l36wl4BzsIg4x9Yw5+DtaZXEKz1b+Qhvaw2paxa3d0eA8lMfbfhy8c6jujpn6x7
	TuWuti1NDt8RQwqeMamcKeewJJRKQ5RhffxYlLkgDbM86+I09S42kqtTQl5vyyRGXw/vcTj45+LBe
	54PIqS5eg90xLUJjDdJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTx-0000000EMhD-139h;
	Thu, 10 Dec 2026 09:30:33 +0000
Received: from mgamail.intel.com ([192.198.163.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTu-0000000EMer-0aML
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:30:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895031; x=1828431031;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=po/yGDgYJrRWWx/5EtyratZSH+QIhkjD+ogOKaYymQ8=;
  b=PbwXVXemYhH0O4+rRjqBw+mrtpCJIPtozzUndiXckfUZi4xJSpSG8yST
   xZhdUwiClzdObN59nfQVkOPJrgDOjqeWVfDz1oEHKjzeV+VNadyS/wkDx
   O9omRbEAs4LFoaSFC/P9Q3YQtlhKjCxqtLsoL9No/1ek375pDvPIsEkwx
   y8tTo5E5vZAPZRBTxw4CA6VA7kNeQy+MlXM366G5CmClr8+x0gwq44aIf
   QPyP+6WYq6Wj/SkVTHy1L9WTnkzkW8URYIoXD/fccHqxAFZWdd9nQ00Kf
   8cMRylgk4z0i/zE9E73YHAL8RpnrM0AClJrP2JcmBWUbh439xb+zlge7Y
   Q==;
X-CSE-ConnectionGUID: 5rb3SEQpTu2aKE+rR4PXOQ==
X-CSE-MsgGUID: rCMykHDCSwCAzXMi0WYuLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="360701"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="360701"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:30:30 -0800
X-CSE-ConnectionGUID: SKiyXYefRguflBI2qzP8sg==
X-CSE-MsgGUID: 57DQvFRQSvuezmCzlEI/8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15652415"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 10 Dec 2026 01:30:28 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 905719D; Thu, 10 Dec 2026 10:30:27 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v3 1/4] gpio: Split fwnode_is_gpiochip() helper
Date: Thu, 10 Dec 2026 10:06:08 +0100
Message-ID: <20261210093024.842770-2-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_013030_196109_947BE2C6 
X-CRM114-Status: UNSURE (   9.66  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Many drivers repeat the same over and over. For clarity and robustness
split fwnode_is_gpiochip() helper.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 include/linux/gpio/driver.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 37e552bab309..bea418d9144d 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -890,9 +890,14 @@ static inline struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode
 }
 #endif /* CONFIG_GPIOLIB */
 
+static inline bool fwnode_is_gpiochip(struct fwnode_handle *fwnode)
+{
+	return fwnode_property_present(fwnode, "gpio-controller");
+}
+
 #define for_each_gpiochip_node(dev, child)					\
 	device_for_each_child_node(dev, child)					\
-		for_each_if(fwnode_property_present(child, "gpio-controller"))
+		for_each_if(fwnode_is_gpiochip(child))
 
 static inline unsigned int gpiochip_node_count(struct device *dev)
 {
-- 
2.50.1


