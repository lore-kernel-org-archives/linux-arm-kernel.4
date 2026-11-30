Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47167606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 05:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZHgLQS7a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=e2weQ1Hd;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=2zWVfVie
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uICpPy46156Qop/jp3ZmypF9lqZQuvSym7JHzzWuGSk=; b=ZHgLQS7a/28wq0
	HXru5GePULfqfHuO2HcZjY/6XQOAblQMTOPYq5bFcJdhw7zOzE566TmiYG2EO6QU8jXvJSrOP9w2a
	J1SKCZ5X6tAHSldSdh4t+Q78Nv7Qip68NzVYxTJrpQJoZ8tC4KeSkW/iX9UykhTW7dn1dz9HUzO46
	wGJRgTZzsNQChExXYCRIjXiVClGSobzTqHqMWrnl8y5OdSbVFDqOkStrEz3nivuF7YmoLFYVXC/ap
	xkYd0pEo7Pfw2phKq8QjXqrHy0jh9JM+MhiocxGo7odZjNr+CTtSny3aq1zBjB3fAsl4z40pnEAET
	iVNteILxRKP3Wp8JsTJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXu4E-00000003Jeg-0aMc;
	Mon, 30 Nov 2026 05:36:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXu3X-00000003JEY-1rly;
	Mon, 30 Nov 2026 05:36:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=uICpPy46156Qop/jp3ZmypF9lqZQuvSym7JHzzWuGSk=; b=e2weQ1HdD6HAcWuCpobR4PWAqL
	lrP92MMwEex/SAmaoGddlkHAWdl7QBj3yhk4aHQs4wVFiu7tJ7jduGB5Ud1tYJsotkIx//2/GL8cY
	a3qwb0q1noHZCEhtDZfdB4/HyRBEicCvt9trZxSlIsGZItE65MRZHh4BGKgKd9IdQMa4pfrCfNc9N
	P7n+2EuBuc7ReybZybXJjLdjfsH/z5uG+A9Q/4WnKE/Abp39ETlU79C6o2oudD1J6PCEGuWRMcpRq
	ynC8AJ+zpOi8Wnpnn/h9Fl47yX7Mb8rAZdNY7vFjhetzT2XImvTCOxs/ZkL98r8mXh4lFvpRMqRz4
	EZtKAA1Q==;
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXu3S-00000009XjI-3k6I;
	Mon, 30 Nov 2026 05:36:02 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id A82C345861;
	Mon, 30 Nov 2026 16:35:47 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uICpPy46156Qop/jp3ZmypF9lqZQuvSym7JHzzWuGSk=;
	b=2zWVfViePCgVmYbHkweBIAFwVakIJ73W9+F9Sy3Y9on167yXQLqz0xsN6FkSQmkJGLM22e
	J3FY47e7F5OJFHQkd9LXRi5cS9yC2EDP9ZwwHJPXx9agaXeNWG29hcS0DuF74j31NIRdiC
	QiJlRxSZ69uY1roRmiTVvvUJP+I1HFaRLS+zpPisPfePeWViwUzs5u42oOocsCZEh0fSkg
	Z0cHTdUqNQKEihVX7YypwkWpccN+MarYUoBrEplj1/VUJNhZGMOPb/NKQEOhAwpYj1xsZ9
	D+/SEbOWfs3ewDA1FjGYxOnioaNIpBpbhlE+246n/p/VoVGu3Sg/k09VwzAyRA==
X-GPT-Reason: This email is classified as legitimate personal/professional
	correspondence. The content is a technical patch description regarding
	hardware drivers (Orange Pi 4 Pro) which aligns perfectly with
	the sender's identity (Alastair D'Silva) and his personal domain
	(alastair@d-silva.org). There are no phishing indicators, no urgency
	tactics, no suspicious URLs, and the From domain matches the sender's
	profile.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 11/14] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 3.0
Date: Mon, 30 Nov 2026 16:34:06 +1100
Message-ID: <20261130053428.253765-12-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130053428.253765-1-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_053559_379390_D4437C4D 
X-CRM114-Status: UNSURE (   9.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable dwc3, u2phy, combophy0, and VBUS regulator on Orange Pi 4 Pro.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index 374287d962a8..0e66e4761454 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -21,6 +21,33 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	reg_serdes1v8: regulator-serdes1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "serdes1v8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		regulator-always-on;
+	};
+
+	reg_usb1_vbus: regulator-usb1-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb1-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpios = <&pio 1 7 GPIO_ACTIVE_LOW>; /* PB7 */
+	};
+};
+
+&combophy0 {
+	phy-supply = <&reg_serdes1v8>;
+	status = "okay";
+};
+
+&dwc3 {
+	vbus-supply = <&reg_usb1_vbus>;
+	dr_mode = "host";
+	status = "okay";
 };
 
 &hosc {
@@ -68,6 +95,10 @@ reg_dldo1: dldo1 {
 	};
 };
 
+&u2phy {
+	status = "okay";
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.53.0


