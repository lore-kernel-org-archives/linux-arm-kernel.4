Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E267606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZeHahDaT;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c9hDCa00
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qFDahaihMxA85TCpm8HCAHP2ePuk75syfUsjrZb8+34=; b=ZeHahDaTQuw73F
	kpf2gOp1Hfpkk2cvrjb8O+MLYGLqQgSfB+uzIuOGMx1M6Ame4H+TiMrsLBX6NjAQcjNvgmnLXlvmD
	zW3DeiVKmrzYzO1E3++9GwNtxIjW/y1vLNMmY2RMc6JlQKuMh3Z/LtT4jLtikqZRq0t2O12O1pq/i
	ZYFkzAvAgnkN6uPBYJqWvlQHeIQoLecEh3Y7Ynmtk/pXolA0yso1r3IyCaRDlQyysJQem2XOfD0fs
	S4mT6gzO7pBTx7ABxzcTWDo7QofPFxXZZY8Hb31el8oeU0WRpOVkbqrsZ8BVUUCtiBEv8usscBwq4
	BuSiYGqStW+ds6oCtENg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4am-00000001UoY-1o0X;
	Fri, 11 Dec 2026 17:39:36 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4ag-00000001Ulp-3cbt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:39:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797010771; x=1828546771;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qFDahaihMxA85TCpm8HCAHP2ePuk75syfUsjrZb8+34=;
  b=c9hDCa001mRF2TY5sDyROVBYksr9yPnxrr46U6ExgHhknHrLym8yov2l
   kEOPI/nIKlquNwiAFQvvyC2X0htIg3NXh5E+0LgbhOvICOilV11K5STUj
   iDB4a5xNGiAmbJvYeAShj7G6/KyGViVpCBrMuSb3+I5nXptd2BoZX34L1
   g6QJd3+0QIQyEP+yhp11IM0/9IoonwZuWf7LKLJZWnwOCUM3KnB8BVTmp
   sdNEQI5OA5IfJx7RGLnj4DFYq7zwzZldfQ3sTaqbiNg9vJKgaEXsu5e2p
   Pq9VOwwEDQFkBWYT+UnkCTk97gg5zRkLnOwKBkUj0/0tXvqP7lI+2Kovz
   w==;
X-CSE-ConnectionGUID: zvRsRyaHSZ+7ou/efj60KQ==
X-CSE-MsgGUID: TINHXQpPTo+YeJTry/S93g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5943918"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5943918"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:39:28 -0800
X-CSE-ConnectionGUID: VeOkkymaRbeMaTNgOA4HRw==
X-CSE-MsgGUID: CcG4gEstQtOrBx74AYUaQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15881760"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 09:39:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id A72B8A1; Fri, 11 Dec 2026 18:39:24 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v4 4/4] pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()
Date: Fri, 11 Dec 2026 18:37:29 +0100
Message-ID: <20261211173923.1607892-5-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093930_956727_31B2BA33 
X-CRM114-Status: GOOD (  10.53  )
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
 drivers/pinctrl/pinctrl-pistachio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-pistachio.c b/drivers/pinctrl/pinctrl-pistachio.c
index e2f30b48beb5..77d4aedc24c6 100644
--- a/drivers/pinctrl/pinctrl-pistachio.c
+++ b/drivers/pinctrl/pinctrl-pistachio.c
@@ -1383,7 +1383,7 @@ static int pistachio_gpio_register(struct pistachio_pinctrl *pctl)
 			goto err;
 		}
 
-		if (!fwnode_property_present(child, "gpio-controller")) {
+		if (!fwnode_is_gpiochip(child)) {
 			fwnode_handle_put(child);
 			dev_err(pctl->dev,
 				"No gpio-controller property for bank %u\n", i);
-- 
2.50.1


