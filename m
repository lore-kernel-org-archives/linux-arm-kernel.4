Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E60A606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V0mTx9ns;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ljcupYEU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vSIJDm5wwTGnZZswjxsH77gJeVOSSBimvkYJZMky540=; b=V0mTx9ns9a56lz
	iClpdpV2rdhKhu/Cto9/+HH3Ok4cTbWK1rad1ePDVPgYhi85K14bGZdeB+mG7uYzM8izrkWnNrxss
	FTLzEG9pUSsIq3jE7Rk4dLYmUC4MFkEFLS3dr5eq9suZX5kjpTH75zb/cc1268ssr1dcq7bdFV+5N
	01HfcO60+rOIlBSbuI5VK3FQEKTFI4s8BoK1osu2/8kESwjYqo82Ule0eXlClq46pKJ3OPH6mWl4k
	37JuYmppljiDZCddINYgSTInfAH8RjX1lTkQquYt4CX6cHB2EsJA7NGijfPN8ERf3mQkKdCjr3j15
	woWPP8d8woEZdvcLeAog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Aq-0000000A1BX-43zh;
	Tue, 08 Dec 2026 18:44:25 +0000
Received: from mgamail.intel.com ([192.198.163.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Am-0000000A17y-2rpS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:44:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796755460; x=1828291460;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vSIJDm5wwTGnZZswjxsH77gJeVOSSBimvkYJZMky540=;
  b=ljcupYEUEv8TGvw2ShIQh6r47ZnIRXw0/ZZ9zrHnScM7yOg5Z6YMDzrH
   qh5kgRcSJ9JIFfgkBZn2z/0lFw4TxyUao6n9rE/SX43X1ej+gstBgzRgW
   pD67meU3tkVBsEDk8HiOFJQBLyT+QeYLB8IbO59qaRCiRnSlw6ATXdnuS
   +gn9enovdO2s9OxhFav2MyJbz57W8NXQu4Gnfyls8+QYTBmsLH/5zWaLV
   nOFJSL+u+UNrbRMQ+usU1YP+2lmVRE9Gyc59KGA478oA5KcGpPNt81he9
   DrXh9uXL3ZxIlSI7b4NFuj+Msuv/1ccssH8U5Wleitz0W1k7irNAdR21I
   g==;
X-CSE-ConnectionGUID: f9VlzoAOQDuGWEekQgNKKw==
X-CSE-MsgGUID: dci7qMqPSoK/gTTo96iwig==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5719847"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5719847"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: PfNrm84GQSmYvZ8R8Axv8Q==
X-CSE-MsgGUID: ffkTNG+GSuqOZqCCsx72Ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15000539"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 08 Dec 2026 10:44:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 90A639B; Tue, 08 Dec 2026 19:44:13 +0100 (CET)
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
Subject: [PATCH v2 1/4] gpio: Split fwnode_is_gpiochip() helper
Date: Tue,  8 Dec 2026 19:35:10 +0100
Message-ID: <20261208184412.470788-2-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_104420_736429_A55853EB 
X-CRM114-Status: GOOD (  10.09  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 92b8022cafff..e73705dc0ee3 100644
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


