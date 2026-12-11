Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C011606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NtoeqnsO;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cvjmUS+c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qmoOw7CLgvHOUNKxaAkL9B5TjPcJD+RStxfsCUtOhiw=; b=NtoeqnsO81l+/I
	qBajeoDb1mchzlarLbnAQZGIwkXv1sGZur2cT8JeKThW4N6WQWw9Ck6/kuypvtS+6ZBLC5rwtjYtH
	74JyMwsv9oK5QDSwZCBl2nOjc3XNmjsJLpvOYRDlXfdD/sH4mICkErV8RyMQJV5mcLxF6Yc72CSEk
	KPqQ/lyhN2uOklmqHHEievgx1PWKEvsVJvwFRXcQ2MOG+QB7Gh5F07PsAHPp5rePXxax/a/OJn6BE
	PdcRcGGEuIBEd4aQ31hGW3y8mtpwEf0Zqy1NvmATHFH5DjrflRRIE8gwFV1MYctZ384rcUY4HbAY+
	pEFD5Gy6SWTP2j3SURHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4af-00000001UlX-3qS5;
	Fri, 11 Dec 2026 17:39:29 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4ae-00000001Ukb-169T
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:39:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797010768; x=1828546768;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qmoOw7CLgvHOUNKxaAkL9B5TjPcJD+RStxfsCUtOhiw=;
  b=cvjmUS+cFI5vDgLcSTIlHP7Gi1GUBoHDDwn5+ENWFDaxaDegLNRtye3y
   z7yGj+StFOb4NBlLpundFwlz31Y+LtebghTeCrEqrUAJ3wA2yo3SHKpdW
   olSQ0rB6dphMLwkcjG+hotITz9QI0DSSiYZ4cDrWuHf5oe9XbyYFkwVgM
   9/K88B7L7NBd4v3Y7chYmmTE7apbMVZxmvpyDDp5yeGZxbR4BpbRgWv3s
   l5VSnTQ0Xppk7ZI9eNfDh1LXtbfoHzj71SvOI/Z5rl/PtG/1ITLbqtl5D
   Zh9/lyjj0CF/PUCIkrpuB4tuuDFjNxmX6eEinPgHHukCEpu85oMWTn8ca
   Q==;
X-CSE-ConnectionGUID: XnukkMLtQzCDGx8IORb7Rg==
X-CSE-MsgGUID: aPaAg/a0Q/GmbVkUwwP1Ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5913672"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5913672"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:39:27 -0800
X-CSE-ConnectionGUID: k5FYvy4hQJqlNy/AOxzNng==
X-CSE-MsgGUID: ojgDcp6hRJqYoUzdFBqNlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16122745"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 09:39:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 99BEC9B; Fri, 11 Dec 2026 18:39:24 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v4 1/4] gpio: Split fwnode_is_gpiochip() helper
Date: Fri, 11 Dec 2026 18:37:26 +0100
Message-ID: <20261211173923.1607892-2-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093928_339186_1ACB907F 
X-CRM114-Status: GOOD (  10.20  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Many drivers repeat the same over and over. For clarity and robustness
split fwnode_is_gpiochip() helper.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 include/linux/gpio/driver.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 37e552bab309..caea551802ad 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -890,9 +890,14 @@ static inline struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode
 }
 #endif /* CONFIG_GPIOLIB */
 
+static inline bool fwnode_is_gpiochip(const struct fwnode_handle *fwnode)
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


