Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE33606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vngKlCHo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAjEF7Pi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wEfBG4r7Ld57LrkUQqHqMkQKXK0Ho63nkRwKwD7X8Po=; b=vngKlCHod04POg8g38DKXuPrUM
	5g0iPj+Mhbrefhg9N+YUUmD/QbaI0RsTG4X5gRsrWYpuJUi652+rKK43qznSeCida+z4hp+MDTZKM
	zXYCADP1ztH+ZRSVkcgUBcH+OX+Sl+CbaMenZbCMlMG39Y5AyWFNRdMin0EflBJW/29ihDlvkqP6q
	Rc8nmyF2Z/i0Wi0I9mkq6qaE7W66JY4fmZqUeB3c3zm02GUhQNgkwthCygr+QnqAANon1dXECCD8l
	mE1Zk77354lMVOmAy6F7d6jkQamvsQ59jQlLj3H0N3Px2FsIGFmkPkE8AjziyLEOvFl3m0VplQH6r
	GtoHe1Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXCO-0000000DvvX-0aWf;
	Thu, 10 Dec 2026 06:00:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXCM-0000000Dvup-10qD;
	Thu, 10 Dec 2026 06:00:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F24D240543;
	Thu, 10 Dec 2026 06:00:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796882409;
	b=n4L701SmBeehQK3uL3DqtHEubMG4mq0guyRoj4quaLTLXwXi5odoYlD4GGNRa7teoGWn
	 y5ZE/JeIwu7onV5EIb3UcEA1SJxvAXi2q63fN6RHty53xaBtAk6b2b+Dr8JeMlfF87nVX
	 djPqynNHW0C7HlZqs/UVSvsHSH0nrVNrS/V/b6QOu4M5WAqovWIh/vVxeW1s0iLGGYgEg
	 ZLk6bCMfeEYUq5rw0QFBWD9Gjdi904xiMEbm9wZyQ/jwVDVb+pp/3tGxF6ytmKRCcR42g
	 oM6IY5aJO5bpymhckNw0+olQVsuDnnNZVIT1obUrl2y1lyepKEHvwE1QnEqw9R22JUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796882409;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wEfBG4r7Ld57LrkUQqHqMkQKXK0Ho63nkRwKwD7X8Po=;
	b=ft7Z/447PtvDI0dVgd0bZeUC/XARpnXyfWaopU6WcaFGBd4EIFSOu+RotqIqqFmNK2qz
	 xABPMfgKWAioxfCCCKS3fwf68JBDKVQAH6YO3d2E3YySzuLgoZtqxTwHAwAmOTh+WZ26s
	 IWOuBWte/7TF/27fl3OIXQnc4h0McAiBhHHAZ3A8+frjV8Kh6ANTuFXVG2O+CAcYH1jrE
	 gqgOvuOd7aLY8j7gxSQw1ymKMXGJ1y3afSbuta4QTEnHhmM62WjK8PUjM9owDlM2ON/BC
	 mEmBd5Etfm9Jn5Dh79nb9U9SY95BdXDZFeD/MVxU3VScPodiN5amuXnetKoz90mRkEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E02A11F00A04;
	Thu, 10 Dec 2026 06:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796882409;
	bh=wEfBG4r7Ld57LrkUQqHqMkQKXK0Ho63nkRwKwD7X8Po=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AAjEF7PiwiCiJbgIZywXGUGkJOa1gA4Nre1qtvGH2tQSaefY30Viev1gDmtRsIT1C
	 oGPoyFfUIAwgkdQfjRf/xZn/bUH6pRIDaxmskh4V5dIwgh/VG0c0KqffG46Rr0fIAL
	 xh2L+W5tsxSDnXr5nixU1tA4F/hmrVdgFOz0Qv3b/eUrlrOl5tppQRWI5b4kY6xB2S
	 eY54dZnGfKEe7dRnkCXLVIJrroVA7eI4fmDN/dcNsDIBblnJSJqGsVsHTjfRpvZQBc
	 U/ScecQ/OE1OF/Icv09bg2JHlpyq+/OfPsp4pX58vyIeMq122VNwEkp4Xd8+c1mSOv
	 QvKZrP6kitPTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6629851DF8;
	Thu, 10 Dec 2026 06:00:08 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 05:59:50 +0000
Subject: [PATCH v4 2/2] arm64: dts: amlogic: c3: Add tempsensor controller
 node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-c3-thermal-v4-2-ed58dd074bd0@amlogic.com>
References: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
In-Reply-To: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796882404; l=1409;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=3aTZk4U1QXxxuVcKTJjaRFP23YhDUFuWtSImD6kWl9g=;
 b=DCJtrHoJMiWp18M0ST/lD3EwDpQkZ4jaibKC9+DQN5Rwx0MsVcQnhkq2w3iBM9DAs41m2tp6t
 6gLjB/RECdjCXFA3GPKiY66wNxHjNrk7lfEPeE9AfEMxlXgdn9XdPVc
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add the CPU temperature sensor node for the C3 SoC.

Use amlogic,c3-cpu-thermal with amlogic,t7-thermal as a fallback
compatible, allowing the existing T7 thermal driver implementation to
support C3 without additional driver changes.

Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
index 4e6757a57fb9..7535c7dd4aa9 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
@@ -757,6 +757,19 @@ clkc_pll: clock-controller@8000 {
 					      "fix";
 			};
 
+			temperature-sensor@20000 {
+				compatible = "amlogic,c3-cpu-thermal",
+					     "amlogic,t7-thermal";
+				reg = <0x0 0x20000 0x0 0x50>;
+				interrupts = <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clkc_periphs CLKID_SYS_TS_PLL>, <&clkc_periphs CLKID_TS>;
+				clock-names = "bus", "core";
+				assigned-clocks = <&clkc_periphs CLKID_TS>;
+				assigned-clock-rates = <500000>;
+				amlogic,secure-monitor = <&sm 1>;
+				#thermal-sensor-cells = <0>;
+			};
+
 			eth_phy: mdio-multiplexer@28000 {
 				compatible = "amlogic,g12a-mdio-mux";
 				reg = <0x0 0x28000 0x0 0xa4>;

-- 
2.52.0



