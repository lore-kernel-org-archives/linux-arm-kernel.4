Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B807E606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rrLuTdBn;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HONh+8m4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HqFD/oYwT39CgkFTi/7EX6EI/HRzntoN62+B9cXB/pI=; b=rrLuTdBnU++uk/
	JjOfwJ2fa3DwoJPSggD4OJSQ1yB6XedEkcG9GqpYQ8kpPAW/g9Vdkqz4oBu398oP3ByhK8PiSx/Yf
	cHyv19pmq1J8YCzn8wMZKpPL+1bVsFjRx52eghNNTQXAD7l2zgo7HAnVRvH6zl0WhY7tmq45OrNPI
	oAEa4QUQw7eEv/P5/zyCpiEexuuF9FsOV8SpisRZ4kP6rJO7W+kIzeiblBn/Q70FWrZV8uQX1yre+
	+mdJgz4CZaiq4yVUAHm8ryDEMGW9Nv7YPrXn5tcJCRbTLuSrvtSgT/1dTTa4qulvwP7n4r9+RxIOa
	MYIccxaV88OZJi9x3F3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Ar-0000000A1C3-1cGW;
	Tue, 08 Dec 2026 18:44:25 +0000
Received: from mgamail.intel.com ([192.198.163.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Am-0000000A194-3CFm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:44:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796755460; x=1828291460;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HqFD/oYwT39CgkFTi/7EX6EI/HRzntoN62+B9cXB/pI=;
  b=HONh+8m4gMyEooQImtb/s5HXBmSFgBWcTOwYRFk+6eCNxIuikH2hPVAf
   7nZFF0vXr/Hjz5X+odUFpcHT2pKh9UweCO3H4QAgmibsJ9ilKJgcogDQJ
   lwZOlV5oOevuXmY7R8U9DQWEQW1v/TaeD2RbT1r4GcPf6eVeSvXWlaPTG
   AOPzCcS4ezxMazvKpTxaovSvb2YDAT0rBKlvk66pml30Awb0hS+Ctal7p
   BtZmnpKuAdgFn07I5lb2xhPUIo94+dlzZxXr1HaQysslCHZFRMg91bkso
   lp1Nzu/zYvZSBvoxq42uDu9J/q3y29sG2+CKajHgEhg2pUIxFIYTHGr5G
   Q==;
X-CSE-ConnectionGUID: OjIaQZXuQGSIVnELdcV6NA==
X-CSE-MsgGUID: ljkq/RzsQ/a0aTCHpws4NQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5719852"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5719852"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: QHd57iajTGmQogvH/9CErw==
X-CSE-MsgGUID: H5xkGOs6QqqoHaFEcERVBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15000541"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 08 Dec 2026 10:44:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 98AA49E; Tue, 08 Dec 2026 19:44:13 +0100 (CET)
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
Subject: [PATCH v2 3/4] pinctrl: ma35: Replace open coded fwnode_is_gpiochip()
Date: Tue,  8 Dec 2026 19:35:12 +0100
Message-ID: <20261208184412.470788-4-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_104420_833142_379687CA 
X-CRM114-Status: GOOD (  10.76  )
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

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/pinctrl/nuvoton/pinctrl-ma35.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/nuvoton/pinctrl-ma35.c b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
index c20350bc1cdb..7fcdb54baaee 100644
--- a/drivers/pinctrl/nuvoton/pinctrl-ma35.c
+++ b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
@@ -1130,7 +1130,7 @@ static int ma35_pinctrl_probe_dt(struct platform_device *pdev, struct ma35_pinct
 	int ret;
 
 	device_for_each_child_node(dev, child) {
-		if (fwnode_property_present(child, "gpio-controller"))
+		if (fwnode_is_gpiochip(child))
 			continue;
 
 		npctl->nfunctions++;
@@ -1151,7 +1151,7 @@ static int ma35_pinctrl_probe_dt(struct platform_device *pdev, struct ma35_pinct
 		return -ENOMEM;
 
 	device_for_each_child_node(dev, child) {
-		if (fwnode_property_present(child, "gpio-controller"))
+		if (fwnode_is_gpiochip(child))
 			continue;
 
 		ret = ma35_pinctrl_parse_functions(child, npctl, idx++);
-- 
2.50.1


