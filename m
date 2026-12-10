Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCE2606A6B4
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uhnxEnR8;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wo5ba3wg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MyibIHVcY2vCcPXcDRHvSA8vK7HGnozC9eQzLNzPt5A=; b=uhnxEnR8olfiSs
	I21uycfj47SOKx9T5/BtNUoEI/B6rl0X25EOyqP/SJlRufppr2aUtnG3biUX0OHdbNfRFi0E76nuV
	kzea3swhMk3Ti0JQuha8eJvVf7NYTaSFgBeuPdInQJjgjOCte9qtiVnwgnB+tSXzqAyXKzhAtz0bX
	tLWlOuUYY1rBr5cprEV/UVLMGWa0qJ8VfNB/aWrFIsKa7ImKcLL+vfaABKX3+n2c+84312rUK6erJ
	U1MW1NaQ/f5znKLePs+8YtQpICtnIZHdfT1nLnrKhGcXVTXdHPi57ACCAu38ohBtEuceVwOX311hB
	0PjoLHzV3+koAOdEWVJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaU6-0000000EMn0-3vTM;
	Thu, 10 Dec 2026 09:30:42 +0000
Received: from mgamail.intel.com ([192.198.163.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTv-0000000EMfy-3t8U
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:30:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895032; x=1828431032;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RYvD7vdPjb7lTlyY8/z8zQYsdgBuKJpHXcGcjLkq5oE=;
  b=Wo5ba3wgQYWxixo0afz5Q8RyYc0uPPr4hPRPJblPSyQnFi4L9F8iP6k/
   avpP61ZcEDL4ml8jfth0xJg3BmUbvFCdWOPp2DE4k43ChJTnD5nEISPQT
   HvFVMMnN/tXG/cO7En2onPb+YNsGBkj9UhDg/H4WP5ZvOO1NYaC71F1/y
   /QWm9ZCdiwLXNN2SxdLf/6oKOUAEFUG0Hv9sDO5t6mdUmbMGoR1bFTN5S
   nFX4urD4QrpAg7kIVKkV11CsWXiOGmX22bJ8tmP4GywPaf/NIiIJmesuR
   PoIY4ls1wECERnMtcL9Pq9PK/DyTNnJEnb18CB7RuRe2MffjBQSzZ0JqF
   Q==;
X-CSE-ConnectionGUID: T3WSPvZkQHeo/eoLZewTHQ==
X-CSE-MsgGUID: 8msHLXXQRxCfNjQe8TVw+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="360710"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="360710"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:30:32 -0800
X-CSE-ConnectionGUID: hAKWQThTSpKDgPvDeXB+NA==
X-CSE-MsgGUID: TK+V4KEYTYuH1nsk2UIX0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15652420"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 10 Dec 2026 01:30:30 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 5FDC8A1; Thu, 10 Dec 2026 10:30:29 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v3 4/4] pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()
Date: Thu, 10 Dec 2026 10:06:11 +0100
Message-ID: <20261210093024.842770-5-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_013031_994297_A60EF0B0 
X-CRM114-Status: GOOD (  10.38  )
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

Since GPIOLIB provides a helper, no need to open code it, hence
replace that piece by fwnode_is_gpiochip().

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


