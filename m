Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F56606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1EOMOwZf;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=AOmwi8FL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8BxcIYB8383ylJ5BeUHyf3nN97IhWrLVqtkWKWoNArw=; b=1EOMOwZfG5KCVC
	iR7VnFzhPzVUsuio4WkByVhc+GVrXBwVzOHmQGTluDwj5rEcgamBcs5x3P9By5fcKvqUhCNaqWzkH
	k2Ggodiq2fkLOQOp6EQPi33aMPxyuqKrV8bSBuFg+N3sn9eeA5DbIbUaXLRw8b7p/oIS6NCmh+vn1
	vkXNGGaJDt7jblBP2iTRTqguIQaswaHO2hlXWiI+70k2TyNMAmhdgrJ52QnwaaLPVfWWhF8t5teFT
	YDYvdcJIQvgWrndtGSg1qDMT2sSuaBQu7jsfneG2WI9uReBzzivzctAbd1Tt0o/jjCIB8gSl/L+2Q
	DF6IWsZF7g0jL5R2HHcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPTw-00000006qpR-1Jee;
	Sun, 20 Dec 2026 22:34:20 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPTc-00000006qdn-3F1x
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:34:02 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id E5A3F44A23;
	Mon, 21 Dec 2026 09:33:50 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797806030;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8BxcIYB8383ylJ5BeUHyf3nN97IhWrLVqtkWKWoNArw=;
	b=AOmwi8FLHBOZ6cVXiPRAtes95WmCq6R6Z1vDhjB1Vq7PkN2uIghgkX0PkUpswyx82eOmBC
	rlQDZJqVz87DaBxlBdVDNpNSOmfee8VY9IPXSr2+O7ciDz9DoZH9WSTMcWKw2Wp9QDl4mK
	cBw+Vce/NNLR8H2Gqfe33712cKc+0ch+sru3I1IHJyCqZhWuQ947rBVgmjVbWzw4yLzJ01
	VdY2z0bXCO1GQlh0F7CRCpOpNlV8H+DPiu8wkhyX/GYWyoS18TDp0WMQ8c5fejZ64q9whG
	n5xPvcj+g0sSfa6VZl0unM5aPRF9RdSq1uIF1nD2S5uLvU+g0DVBmfs8jtBcvw==
X-GPT-Reason: Legitimate technical email: the message is a kernel
	patch submission ("[PATCH v4 8/8] arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host")
	with a Signed-off-by trailer, which is typical developer/mailing-list
	traffic rather than marketing. The sender domain d-silva.org matches
	the listed personal addresses (alastair@d-silva.org is one of
	them), and From and the sign-off identity are consistent with no
	brand impersonation. There are no URLs at all, so no link-domain
	mismatch or shortener can be flagged, and there are no credential,
	payment, or bank-detail requests. No urgency, countdown, or fear-tactic
	language ("act now", "device infected", "subscription expiring")
	appears, and no marketing copy about health, supplements, crypto,
	or gambling. Authentication results (SPF/DKIM/DMARC) are not shown
	in the provided headers, but nothing in the content suggests a
	spoofed or low-reputation promotional send, so spam probability
	is very low.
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
Subject: [PATCH v4 8/8] arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host
Date: Mon, 21 Dec 2026 09:32:54 +1100
Message-ID: <20261220223254.3478569-9-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220223254.3478569-1-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_143401_047485_CDB73E57 
X-CRM114-Status: GOOD (  10.33  )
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

Enable usbphy, ehci1, and ohci1 for the onboard USB Wi-Fi/BT bus on the
Radxa Cubie A7Z.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../boot/dts/allwinner/sun60i-a733-cubie-a7z.dts     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 7db69cb83ddc..eba5d0d49631 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -99,6 +99,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -114,6 +118,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	/* VCC-IO */
 	vcc-pb-supply = <&reg_swout2>;
@@ -338,3 +346,7 @@ &uart0 {
 	pinctrl-0 = <&uart0_pb_pins>;
 	status = "okay";
 };
+
+&usbphy {
+	status = "okay";
+};
-- 
2.53.0


