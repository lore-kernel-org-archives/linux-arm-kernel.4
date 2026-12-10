Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6887760A261B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C0IE3d73;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RvilQxeR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5GIShz3nZGQL/PN2kPRxAK0q6xoHYrZ7WuYLiK1Idoo=; b=C0IE3d73bLKAKo
	+7uMuzGAvWdQS2GztAkpqnbHT49xjfty7dfmJiKbPwVB7zladcDc6c7PCem3mTftUX1SX/bbDTbA3
	Vwn6cSmi4OsoCeI8zMQk6fFCbv7/KO0OQDdC0CSH2dHbW6buNw8h4LGypmeEF+icjLel08nLml81a
	5ygAqRPWfroUM7RyHyXsiW2FSHPoTc4yQHwcxnDINO7UFnIguw2rb71WN40t5ogr9nA/qHslTA1cH
	GwxmQtj55bDINiRkrgXqjPq8BKEWRvSsvKs7ctIcodIaDd3K2lEczN6sma3acnzme+hkty29YBimv
	iNAW6b0u9HD0cW9w4ePg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaU6-0000000EMmf-2keX;
	Thu, 10 Dec 2026 09:30:42 +0000
Received: from mgamail.intel.com ([192.198.163.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTu-0000000EMfG-405V
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:30:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895031; x=1828431031;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5GIShz3nZGQL/PN2kPRxAK0q6xoHYrZ7WuYLiK1Idoo=;
  b=RvilQxeR+WTtSlsqd4s3zOSn3Tk1ZEhSejfXlpTkSsPokHLOvzbDvRYz
   h0a1tULkPuRUJ3kCFozjg4VhmTWu6UM6bHzs1qYT2crbF/+WefciChOft
   qn6QnQ8keLy9ZEhJXTMXkHa/6f6Iill+CDfX5wFmhqtMBcLRJtFU1aGpM
   rravRdgrMLHNDRDlVeYGYiDgWQtRNbhfI9aNuE1U8LfRmX3H+nonGKwlb
   m7XqluwW53FrjaHKJiOnnR+gapfhgNHN+yPDMjDQGkTk11wCggpumDtRJ
   BYB+wmTmyf9//vK9KK+8Q59aO8M254DmwEPKiBp/KEYqE58NiTpi2V+MV
   g==;
X-CSE-ConnectionGUID: QeE3pj3nQeKgc9cyewQ5Lg==
X-CSE-MsgGUID: LVeEij8tSa6fC/Rt3Oa58w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5900108"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5900108"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:30:31 -0800
X-CSE-ConnectionGUID: SkKv27bPRGWthTRJzF1KZQ==
X-CSE-MsgGUID: d/A8rMi2RreiJIH9uY5qdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15650905"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 01:30:29 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 2E5929E; Thu, 10 Dec 2026 10:30:28 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v3 2/4] gpio: shared: Replace open coded fwnode_is_gpiochip()
Date: Thu, 10 Dec 2026 10:06:09 +0100
Message-ID: <20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_013031_037050_9B794DDE 
X-CRM114-Status: GOOD (  11.36  )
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

Since GPIOLIB provides a helper, no need to open code it, hence
replace that piece by fwnode_is_gpiochip().

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/gpio/gpiolib-shared.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7625f0ba1683..2d61cf21ab52 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -153,7 +153,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 {
 	struct gpio_shared_entry *entry;
 	size_t con_id_len, suffix_len;
-	struct fwnode_handle *fwnode;
 	struct of_phandle_args args;
 	struct gpio_shared_ref *ref;
 	struct property *prop;
@@ -187,7 +186,7 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			continue;
 
 		for (i = 0; i < count; i++) {
-			struct device_node *np __free(device_node) = NULL;
+			struct fwnode_handle __free(fwnode_handle) *fwnode = NULL;
 			char *con_id __free(kfree) = NULL;
 			struct fwnode_handle *curr_fwnode;
 
@@ -197,9 +196,8 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			if (ret)
 				continue;
 
-			np = args.np;
-
-			if (!of_property_present(np, "gpio-controller"))
+			fwnode = of_fwnode_handle(args.np);
+			if (!fwnode_is_gpiochip(fwnode))
 				continue;
 
 			/*
@@ -216,7 +214,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			if (args.args_count != 2)
 				continue;
 
-			fwnode = of_fwnode_handle(args.np);
 			offset = args.args[0];
 
 			entry = gpio_shared_find_entry(fwnode, offset);
-- 
2.50.1


