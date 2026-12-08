Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A69B606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=23Q5/QlG;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SfwLYdAZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MyibIHVcY2vCcPXcDRHvSA8vK7HGnozC9eQzLNzPt5A=; b=23Q5/QlGG2e2AO
	nDMedcWTEq8jNYktIbrQG5UZps1/H6nWh+bofFgKCPum4CIvkMGJd6EEM02y8z3TEPR321LUcWW1o
	AS1uJ5QhGcOmQeiLAyC1g0BIoaIVYcUFoUC0e79lvuVqCosCUwIC5aUa6ri6Oeoir0ZS1r4wcVvva
	IjN4XhA4htzDGGkk0Rt+sHiYrMAg4f64ubZmMGQd09YdDLk9kEp6h61GvilAny2CQ0IpNtFFXYIkm
	M4jiwAT7jF4hwRUhkgK5AGDqW1vFOnQc1WA187sI5NcruRr6bpI9/PclghQa3qSApSYQouRYKDfQx
	rUFsZqK+6BhzWYFX+BzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Aq-0000000A1B0-2V0W;
	Tue, 08 Dec 2026 18:44:24 +0000
Received: from mgamail.intel.com ([192.198.163.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Ak-0000000A17y-0fAV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:44:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796755458; x=1828291458;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MyibIHVcY2vCcPXcDRHvSA8vK7HGnozC9eQzLNzPt5A=;
  b=SfwLYdAZMFgbvY5XuhHK8eOoa6JkQjMU4CiDoy1aT49p92mBZdGTItv3
   r1QJ3JxBspmGUf9XHoKyBNwzInrSSc4KMwufJWeMgOYBceiVHhyHMu6gF
   HghJmQDBwj7YZCQOcMpBV2sllImGze7WTvCW9SJZKcU/3vk1z7SRgIa8q
   MNg0dQaanJuY9B5lax7rQNr7C0g8m2T7Ov4NEfdJJMc1GuwGkcB/oLNOp
   7yMOtFGWC/OnPVgrHZCd2NcxFUFVg1On20YaPv/yBoJYAjYP39lJjQHQ4
   je4UYxZeuT3FpYzz24EyfmMgSFQf2ecVSLFNWeDCTqAavdNDb1DKLjevk
   A==;
X-CSE-ConnectionGUID: HTXGQPUPStO5BWZIfjMfOw==
X-CSE-MsgGUID: kBOxz21nRaKwHbmoGyetQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5719842"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5719842"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: RPw0raHNTISVpOwPWf8MHg==
X-CSE-MsgGUID: 5sxrARAETg+hmQkQRELLUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15000540"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 08 Dec 2026 10:44:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 9C61AA1; Tue, 08 Dec 2026 19:44:13 +0100 (CET)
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
Subject: [PATCH v2 4/4] pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()
Date: Tue,  8 Dec 2026 19:35:13 +0100
Message-ID: <20261208184412.470788-5-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_104418_205929_542FC080 
X-CRM114-Status: GOOD (  10.51  )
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


