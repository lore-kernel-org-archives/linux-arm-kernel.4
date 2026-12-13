Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FF4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d/cTPpT5;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=Gwv1K+iQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q8bfElxRUr/gDo8oPtYVzHzk9ZI/H7xc29XmJh/0TyE=; b=d/cTPpT52nTFsh
	HVxu3D7PHtZonogTjlnpwtJeTilD/YuBbjes/5Zol7ZoXeRVNh+w0I76TcP6efp5mNE98XfRBBEqv
	0hRSREpg9a7WlOBCqkqmLS36RmQIzMsYdeU60/sYYxWEtvA91Iq6ENMfZUtBbUX8XF0pm1MVeHYvA
	b63F37+TwiNdFHziOJF3zMvy74FI5mtCYCTI0Ccxy9msYpEqoVjxSafOr3+n1ykKyynZepO90cMYO
	V8UwU3b+icN4UbjvdsMJw4US2tslu5h7JTekOOXefdNmfp6hyREZFi1gy0NVqyDU1sNF617qZ23co
	Qe54rczG8WNaY4ceAHSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYRa-00000003qSL-1TYK;
	Sun, 13 Dec 2026 01:32:06 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYRX-00000003qQ3-2enx
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:32:05 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id B6D8840AE5;
	Sun, 13 Dec 2026 12:31:51 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125511;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q8bfElxRUr/gDo8oPtYVzHzk9ZI/H7xc29XmJh/0TyE=;
	b=Gwv1K+iQ9Q8Hap7DX9LD0lM6a8Akzqa8J90xJ5R8rkjXYt1zdkXZhXjzxHDO3ajdATAbot
	Wf+gw8API+Qd9BY0PLObbfLn9jEq8zeHa2vjl43IQONMQ5oDitdV3KFUKtPck5J225zCM0
	6Mfg1n5KEgkVFdPF58axyWUQ/vx7LxGAdEmbuJisuRIXDCH6yP69y1nYPnABCti2Mtfx9z
	9n3UC4rGii4mXW7yT68eICs8NYJnT8UyTzvt42Ji/gl1fgkZL8HcM0uFFldWKplfIQL7h6
	w/Qz8VP1WHUSEhBAyicl1OQOlbDaA0LrJpejRWSqv54sIZLxYng9blSYJzvQ7Q==
X-GPT-Reason: legitimate; This is a technical, non-marketing email
	regarding a Linux kernel patch (usb: ohci-platform) that aligns
	with the sender's domain (alastair@d-silva.org) and the recipient's
	domain (alastair@d-silva.org), indicating a personal/professional
	correspondence between known entities. There are no signs of urgency,
	marketing copy, or phishing; the content is strictly functional
	code-related information, and there are no URLs or suspicious calls
	to action. The sender identity is consistent across the From and
	Signed-off-by headers.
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
Subject: [PATCH v3 3/8] usb: ohci-platform: Add Allwinner A733 support
Date: Sun, 13 Dec 2026 12:31:22 +1100
Message-ID: <20261213013127.3204917-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_173203_828374_EA66A09B 
X-CRM114-Status: GOOD (  10.41  )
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

The Allwinner A733 OHCI controllers use the standalone
allwinner,sun60i-a733-ohci compatible.

Add allwinner,sun60i-a733-ohci to ohci_platform_ids.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/ohci-platform.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/host/ohci-platform.c b/drivers/usb/host/ohci-platform.c
index c2a90a4ed793..8fbdc3598f2f 100644
--- a/drivers/usb/host/ohci-platform.c
+++ b/drivers/usb/host/ohci-platform.c
@@ -334,6 +334,7 @@ static int ohci_platform_restore(struct device *dev)
 #endif /* CONFIG_PM_SLEEP */
 
 static const struct of_device_id ohci_platform_ids[] = {
+	{ .compatible = "allwinner,sun60i-a733-ohci", },
 	{ .compatible = "generic-ohci", },
 	{ .compatible = "cavium,octeon-6335-ohci", },
 	{ .compatible = "ti,ohci-omap3", },
-- 
2.53.0


