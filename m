Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45157606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dR2HMbZv;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1PZepqH7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EXayeNrXm53XQ2gbWapTcd1UeoK26XOCg53Obx2dBdA=; b=dR2HMbZvYOImCv
	/vXTfDA85FmVy17GMWtcnQ7qoPDJxFUeWT3H76I5VP/WfzzGQnnx3htgQV2AhIJl/Kjeu7p9T4bPk
	lFtCuab6POAxuQQA5LYscuhMlpEsHqEB4sp4OtjcG1/mGXWcfJ1fu02sG4Qzpt8wvJtI5X/j4Sagr
	MXousv4F315fMlQEjV7Lh+DPxEYKKuxcKN0kN1YanXaOPNMV76rGseEu/Ug5sNnwqiQxitTOlJRyh
	CXFxxjaBhknxpQ47IyoMfIHphSKRDCgd7aDIqLre/mbR/IkL42AUqfKtpBhEhHElN6UQLlNHRYEWq
	hqSmFliuFdTId5Zj8/hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYRP-00000003qMt-2pQm;
	Sun, 13 Dec 2026 01:31:56 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYRN-00000003qKd-1WqY
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:31:54 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 375F840A9B;
	Sun, 13 Dec 2026 12:31:44 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125504;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EXayeNrXm53XQ2gbWapTcd1UeoK26XOCg53Obx2dBdA=;
	b=1PZepqH7aTs87Cfl4im+11CVZW/gZhgfTHliLkIpEeRK37c+R2P/wirGaiYEf5UyWH42/X
	gWVuCUJrxRR+k789Ur20Qs6q654UYdV4ae0g/xJDEf+JVyoBsyVdUueBGGpk2pfFR7iW+K
	TWEjrH2QJ7Ctj9uTXkijZPlMR3RvJ6Ex7MFY8u50eHvswBMTg6rJJasSZc4AmDdYAlZpdU
	ba+uqiLDQO/9HIBSk/jqVdJzjcP7uDJKrZiyHdThzV8MINMRhqRxhyBpRC/SzJeYSkRaCt
	veEYRs21pK63D4tXU9pWP0A0q2lZsnzRwHTQI67lqiG9syP0voFbN83TMAHBtA==
X-GPT-Reason: legitimate. This is a technical kernel patch submission
	that perfectly aligns with the mailbox purpose (alastair@d-silva.org),
	the sender's identity (alastair@d-silva.org) matches the From
	and Reply-To domains, and the content is a standard "Signed-off-by" technical
	commit with no marketing, urgency, or suspicious links.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 2/8] usb: ehci-platform: Add Allwinner A733 support
Date: Sun, 13 Dec 2026 12:31:21 +1100
Message-ID: <20261213013127.3204917-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_173153_555370_53923EC3 
X-CRM114-Status: GOOD (  10.60  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Allwinner A733 EHCI controllers require five clocks (USB subsystem
AHB, companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2
MBUS DMA) and use the standalone allwinner,sun60i-a733-ehci compatible.

Increase EHCI_MAX_CLKS from 4 to 5 and match allwinner,sun60i-a733-ehci.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/ehci-platform.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/host/ehci-platform.c b/drivers/usb/host/ehci-platform.c
index b749de080a1a..ca26dac579ff 100644
--- a/drivers/usb/host/ehci-platform.c
+++ b/drivers/usb/host/ehci-platform.c
@@ -40,7 +40,7 @@
 #include "ehci.h"
 
 #define DRIVER_DESC "EHCI generic platform driver"
-#define EHCI_MAX_CLKS 4
+#define EHCI_MAX_CLKS 5
 #define hcd_to_ehci_priv(h) ((struct ehci_platform_priv *)hcd_to_ehci(h)->priv)
 
 #define BCM_USB_FIFO_THRESHOLD	0x00800040
@@ -509,6 +509,7 @@ static int __maybe_unused ehci_platform_resume(struct device *dev)
 }
 
 static const struct of_device_id vt8500_ehci_ids[] = {
+	{ .compatible = "allwinner,sun60i-a733-ehci", },
 	{ .compatible = "via,vt8500-ehci", },
 	{ .compatible = "wm,prizm-ehci", },
 	{ .compatible = "generic-ehci", },
-- 
2.53.0


