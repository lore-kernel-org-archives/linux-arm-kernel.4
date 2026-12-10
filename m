Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A129E606A682
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C574v6l3;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MCPb0r7D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ScSOW96WF6xZTRvuXk2ht+BnCvlkHVHwh9YVvpp1JeE=; b=C574v6l3/kVkeW
	+pf7LtLv0W0Efz/lvcu+vFA+u4vzjA///3XvPXIuRDUVKq8EvPdCmqBHlg/8hApv3RiftdeLYAcGI
	LULsqaoMrEHowrKZarZgtdZe0hD0+moqDlmPk+txPJmSvqR8wyswmkaJEi+heL/kIM4mWt2Vw8IGv
	Dq4b1gKCNSp9DWI2W44Y2/2ZlwAf+wKQAZOJ2Nw5iIO5Mh1QwkaKds2dKE/hsFHWijst46eeW3/16
	Ut/FL4EAMVyW4DwUdFtAGrElWC3cLIWg9IKut1W4J6IF77aBjpe7qERew5RA0JjL92yLPGMPhIZZN
	yBRzu3u1BsuqVsEsyIRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaU7-0000000EMn8-0Hx2;
	Thu, 10 Dec 2026 09:30:43 +0000
Received: from mgamail.intel.com ([192.198.163.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTy-0000000EMfG-3NJr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:30:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895035; x=1828431035;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ScSOW96WF6xZTRvuXk2ht+BnCvlkHVHwh9YVvpp1JeE=;
  b=MCPb0r7D7AcPR9J+e1gccllxHORe/celugRlbPrPORIObfxPnl/oQ8+B
   7DCVMwLlSSg7jPEB89HEWkJk6HtZm+rNtiyBfxQLp4EYNOWq8nQIyflX8
   ivCsydtNMjaBNesSWAZYkAvpZLqzGW0NBDmQxPfh3ryoe9Tg7SOBLlZWa
   v9ZAHkt0tPCVzVGN0FDhS1RxjjV74hAdRprbVACbXpMeAbnQ8OIZMTcmo
   ESH9Ppcl3xFUO44QgAVEALAQ5JGYNs2wtw1Z24YgUTTsnkmvxWvqAk8r2
   1zTXOwN3Q5ZDYZwzhjUo+K5BbdDTlavoTmwsUl04oCnW+iWbrNbQZuOKs
   w==;
X-CSE-ConnectionGUID: LklTUBb4R4eCw46V7zlwuA==
X-CSE-MsgGUID: IRf06+EwRCK5ow3lwG9oZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5900115"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5900115"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:30:31 -0800
X-CSE-ConnectionGUID: 1Wqf5+asR7OFqCX+o0a2rQ==
X-CSE-MsgGUID: EtK2feWsQvCTlccC4C7ePA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15650906"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 01:30:29 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id C117A9B; Thu, 10 Dec 2026 10:30:28 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v3 3/4] pinctrl: ma35: Replace open coded fwnode_is_gpiochip()
Date: Thu, 10 Dec 2026 10:06:10 +0100
Message-ID: <20261210093024.842770-4-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_013034_919434_49302395 
X-CRM114-Status: GOOD (  10.41  )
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
 drivers/pinctrl/nuvoton/pinctrl-ma35.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/nuvoton/pinctrl-ma35.c b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
index 564ec0aa4287..8f157c2050e0 100644
--- a/drivers/pinctrl/nuvoton/pinctrl-ma35.c
+++ b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
@@ -1082,7 +1082,7 @@ static int ma35_pinctrl_probe_dt(struct platform_device *pdev, struct ma35_pinct
 	int ret;
 
 	device_for_each_child_node(dev, child) {
-		if (fwnode_property_present(child, "gpio-controller"))
+		if (fwnode_is_gpiochip(child))
 			continue;
 
 		npctl->nfunctions++;
@@ -1103,7 +1103,7 @@ static int ma35_pinctrl_probe_dt(struct platform_device *pdev, struct ma35_pinct
 		return -ENOMEM;
 
 	device_for_each_child_node(dev, child) {
-		if (fwnode_property_present(child, "gpio-controller"))
+		if (fwnode_is_gpiochip(child))
 			continue;
 
 		ret = ma35_pinctrl_parse_functions(child, npctl, idx++);
-- 
2.50.1


