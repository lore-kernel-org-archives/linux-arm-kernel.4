Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529DF606A335
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rZnEvqXS;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=0SEg/FX2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=40BjteCBIwDQkEIKEedM0jLdtbxeF8ZKWrYODWyD6k4=; b=rZnEvqXS4XvPn0
	WdL5lv5v73Z3WY/Am2iz5F2oaZ7doza2tDs/CPwMvUjVHp3yPnXZDcK9W80loI7H1+3pgebpcs1zc
	DvgV8Yypy7Xao+5EC1Oc3ohiMUko8ywPMqcp3sivkOv0+xkM/KWZF26Eq9jFHFLr1JyxcwLcoEKTG
	9E2CW5H/00CG3KT1qdcYH61ooRIj/+1T6yZ+Cnkfg96Nk6aTdGPoupYF48Z8U5KCofOrAYcoJP7va
	rNsBRp5I3E+QE2nz8cUEfIG5UwwO6PW9g9YLlkKIFTUeHcIJPnWEX+CzspB7RIeSTsNpQnfyYjdf4
	CwqhFfqJ8KF1+IsXDSbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPT2-00000006qLQ-1Zgf;
	Sun, 20 Dec 2026 22:33:24 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPSv-00000006qIH-1gW9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:33:18 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 27E5E4467B;
	Mon, 21 Dec 2026 09:33:08 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805988;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=40BjteCBIwDQkEIKEedM0jLdtbxeF8ZKWrYODWyD6k4=;
	b=0SEg/FX2cOuEDeTPGv5TRKIbDIRopXdK6UvSE9QUgow01jsIsp8Ea/J245tMtXnZMCdkt+
	fRKNmXENwiQ43VfI8Sn6ZzrJhSp8/rM/wrw7iG94jq+DiCmAHX/ME77YkSfWpEIlObO2RI
	1PFP9TzEhgO0kUNEaYqt6JnTCF7xhr194eaDyTIs07vBTql+bx1ZAqS/vETSO2JglwmqMh
	c/YWRiYfBpcpv1AzuUbT6/uT2/YCBm3NsNBJpo3dnsdKRl+Vsi888Pda6TYI/2uI932W33
	aecX5QRCzFQopPaxDjOmdpBAdsMOvvrbR2GJp3lxTAuufyaAsflErqks968srg==
X-GPT-Reason: Legitimate technical email — an Linux kernel patch
	series message ("[PATCH v4 2/8] usb: ehci-platform: Add Allwinner A733 support")
	sent by Alastair D'Silva <alastair@d-silva.org>, who is also the
	owner of the recipient address, so a self-addressed or mailing-list-style
	patch submission to a d-silva.org mailbox is entirely plausible.
	The body is a plain technical description ("Match the standalone allwinner,sun60i-a733-ehci compatible in ehci-platform so the Allwinner A733 EHCI controllers bind to this driver")
	with a Signed-off-by line matching the From header, showing no
	brand impersonation. No URLs at all were found, so there are no
	link-target mismatches, no shorteners, and no credential/payment/verification
	requests; there is likewise no urgency, countdown or scare-tactic
	language typical of marketing or phishing. SPF/DKIM/DMARC results
	are not shown, and no Reply-To mismatch or Return-Path anomaly
	is evident, so there is no supporting evidence pushing this toward
	spam.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	=?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 2/8] usb: ehci-platform: Add Allwinner A733 support
Date: Mon, 21 Dec 2026 09:32:48 +1100
Message-ID: <20261220223254.3478569-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220223254.3478569-1-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_143317_631554_EC4BFA0B 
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Match the standalone allwinner,sun60i-a733-ehci compatible in
ehci-platform so the Allwinner A733 EHCI controllers bind to this
driver.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/ehci-platform.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/host/ehci-platform.c b/drivers/usb/host/ehci-platform.c
index b749de080a1a..5582369d9b20 100644
--- a/drivers/usb/host/ehci-platform.c
+++ b/drivers/usb/host/ehci-platform.c
@@ -509,6 +509,7 @@ static int __maybe_unused ehci_platform_resume(struct device *dev)
 }
 
 static const struct of_device_id vt8500_ehci_ids[] = {
+	{ .compatible = "allwinner,sun60i-a733-ehci", },
 	{ .compatible = "via,vt8500-ehci", },
 	{ .compatible = "wm,prizm-ehci", },
 	{ .compatible = "generic-ehci", },
-- 
2.53.0


