Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F377606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zp/VCISm;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ksp/CAcR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MngFOE09pQTx95vcsxU71mSH35h+tMJXa9YK0TCvsxo=; b=zp/VCISmJ0nVUY
	aQIaGCL3idFyaVwuIYcUpCy43W/XigD6QFOUNDYCDr3XlE0yPw2OJoQyAIv/kBhivwJlxNkuUikT7
	+1ebGGbdh491r80QEWeW3r9kiV4EXfKpvFieHzrJ/KkPKaIHFchR8h/UBF9WKVNN4FQfOXyZZrsOb
	MLqd6XjkqeHQ8vnmHo79laHVBEinuw9WFT95ju4saRWK+8OlMxLywr4rQ+1chG1yYHXREQeiGg7cg
	25JEU7vbmAx6Agcs+ZoMin33B8t/MSwjA3x/EWzRMHkN7CwBuzZbATTYc7qNUKEbPUo1f5RnWH7hA
	ohFdki4pSSMqqWBCLEJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4am-00000001UoO-16Uy;
	Fri, 11 Dec 2026 17:39:36 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4ag-00000001Ukc-34R6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:39:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797010771; x=1828546771;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MngFOE09pQTx95vcsxU71mSH35h+tMJXa9YK0TCvsxo=;
  b=ksp/CAcRhMGvKY4HJ00FKa6Tmgab58ZGE7qLewqPgAZ6HlY5zkVNRp0V
   5/kzEyQ9PhZuvsd3v/QpiwqN+CFLJIrfRjnul8eWulfP31VPGuRW/qXeS
   wTmaWKkvQ6tX4IhwXDPy9E3jJiy5FUJ5zIm59qmlX06/3nf5Nsmx8Fp0z
   ZmfUomq9v74cY3aySrgVbYhlMVB0UJ0eHB6DyS4JdnXlIYIClwnik97zK
   ITrILwqjIO6m3zlRoIjf6+nu/zbfcRrLS/rwVEoNfJZO8iJ9kkd1kCdvv
   Aqt556FNA5twKH3dzbACEFuwOyvCjPdmpJ/Bhd/zR0rJCTcCn03KR6bQR
   g==;
X-CSE-ConnectionGUID: hBeK7HCtRve8InNzHtM8Fw==
X-CSE-MsgGUID: di0iUNeATGOcdEUgX0pRuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5943914"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5943914"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:39:28 -0800
X-CSE-ConnectionGUID: chWq/+6HRCyZRBVz4G1xcg==
X-CSE-MsgGUID: /nmgpqNuR0K2ZHr4NH9cRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15881759"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 09:39:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 9E3219D; Fri, 11 Dec 2026 18:39:24 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v4 2/4] gpio: shared: Replace open coded fwnode_is_gpiochip()
Date: Fri, 11 Dec 2026 18:37:27 +0100
Message-ID: <20261211173923.1607892-3-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093930_831745_F9BF8F50 
X-CRM114-Status: GOOD (  11.28  )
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

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/gpio/gpiolib-shared.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7625f0ba1683..8736045ef551 100644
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
@@ -187,7 +186,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			continue;
 
 		for (i = 0; i < count; i++) {
-			struct device_node *np __free(device_node) = NULL;
 			char *con_id __free(kfree) = NULL;
 			struct fwnode_handle *curr_fwnode;
 
@@ -197,9 +195,9 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			if (ret)
 				continue;
 
-			np = args.np;
-
-			if (!of_property_present(np, "gpio-controller"))
+			struct fwnode_handle __free(fwnode_handle) *fwnode =
+				of_fwnode_handle(args.np);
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


