Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7C6606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zN7kohBh;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=llkt119j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0mgBwVnAAGR1sKvhuDhSH7NK1XjxhsZ5mt1V3+7BAik=; b=zN7kohBh3HU3o8
	uPslp3CPKVcJD03wfLchMlVHqDwBx2kNC3ESxtzldE9UfaGu2OzB43Fh9F/Xu37J2LUiRUvhnsSMF
	IzWJkmmVpOsc9emvmEoTNlT4egWrNzu/PZbPxorHvpml10kRmLkuOfqU/c5g4KCJzGlyaj7Oh8HF6
	SSHLtLUea2PJfQ204JdrQiru+hGiiVAFI9SarOOdYtB9A5+L579Li6x2mxpOIxre4yk+LxTazgEtz
	HozCzNeoFE7YmpZzIFbsyqWMEiA9g3BsUlN3/PG2TeU234WQ4r4L1ZvNupCangQsDs2DyolN7UweV
	cT6+WVVAGF21jYqxHF5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0An-0000000A19l-25b2;
	Tue, 08 Dec 2026 18:44:21 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Ak-0000000A17z-00Jo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:44:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796755458; x=1828291458;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0mgBwVnAAGR1sKvhuDhSH7NK1XjxhsZ5mt1V3+7BAik=;
  b=llkt119jb9NccfhT7tNKerH2zxzGtlpFsocPB7UwHSmaDWYKZ7XvZAwN
   oQCts8GsRcrPhTJh4HQ1IU43Nmc+j70Y1GoBtJoT5xtzok1wvffH6Iazp
   5rTbE7/SBEk2ZWiXL50W6tvzXUtv8FdoUnHt5dnAPNekkWv5UGm4zePhw
   d3nVGH673800ZL2y7DfRozaZt/yJrtCykUuYtwwAbUDf9R2bdau0anhn3
   TDNfKBqxBwR+FkdwqjJWPLAjF+IHeHP/6JqzJ80LE6O8mC6xAHss/T1Cb
   ZGYSNopZt5umNBn4INrpBVeOc8kbWM/WNkbwVR1Uj6161BE6z4H0lrmh2
   Q==;
X-CSE-ConnectionGUID: XT+K6eYxSvaj1kTtnsPmLQ==
X-CSE-MsgGUID: nww1jl+BRu2T9/VjbLigxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5617316"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5617316"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: YtDP3UZhS9+FFarfvExcVA==
X-CSE-MsgGUID: Coj753slQnaUQ3PQn6tMAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15372662"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 08 Dec 2026 10:44:14 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 948659D; Tue, 08 Dec 2026 19:44:13 +0100 (CET)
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
Subject: [PATCH v2 2/4] gpio: shared: Replace open coded fwnode_is_gpiochip()
Date: Tue,  8 Dec 2026 19:35:11 +0100
Message-ID: <20261208184412.470788-3-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_104418_115666_B2F6BD30 
X-CRM114-Status: GOOD (  11.31  )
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

Since GPIOLIB provides a helper, no need to open code it, hence
replace that piece by fwnode_is_gpiochip().

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/gpio/gpiolib-shared.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 73ffa4418396..9c970e4d308f 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -155,7 +155,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 {
 	struct gpio_shared_entry *entry;
 	size_t con_id_len, suffix_len;
-	struct fwnode_handle *fwnode;
 	struct of_phandle_args args;
 	struct gpio_shared_ref *ref;
 	struct property *prop;
@@ -189,7 +188,7 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			continue;
 
 		for (i = 0; i < count; i++) {
-			struct device_node *np __free(device_node) = NULL;
+			struct fwnode_handle __free(fwnode_handle) *fwnode = NULL;
 			char *con_id __free(kfree) = NULL;
 			struct fwnode_handle *curr_fwnode;
 
@@ -199,9 +198,8 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			if (ret)
 				continue;
 
-			np = args.np;
-
-			if (!of_property_present(np, "gpio-controller"))
+			fwnode = of_fwnode_handle(args.np);
+			if (!fwnode_is_gpiochip(fwnode))
 				continue;
 
 			/*
@@ -218,7 +216,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			if (args.args_count != 2)
 				continue;
 
-			fwnode = of_fwnode_handle(args.np);
 			offset = args.args[0];
 
 			entry = gpio_shared_find_entry(fwnode, offset);
-- 
2.50.1


