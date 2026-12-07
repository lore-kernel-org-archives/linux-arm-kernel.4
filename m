Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE66606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f70Rtool;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN9I9buU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RLS/jgeLOKWzdwCj4pd6cH1OV040FEIUeXWjXTT8HNQ=; b=f70RtoolSkKp80jHn4vfomVmca
	lKX3eipOUpLs9gHCZ5859fBOIDeWRCa6EFQe/FozBoP7S/0694LS4U0v5zxxsKu/tCqEiLweXRgZo
	TU3TK2YIYmIMmzU9iZm8tVgA26UA6UAFQT1ER3R97ggRCmPx0fGSqJUPBay9gfJyhEgQriIBp+tJo
	18ioxsL7Z39K/qNSeuPKOqi+fkkKcpOIeDJ6Ah/6JNYOXm0UpAK1rqB2V21ohi/UjIEX+Pi1TJDM9
	wYGr07x3rL/aEzsU/Tso61nOHj340VgdJiPXfzdvwKCVPDE/3Py5JpL64tgHRYJoaeolTgcfdboed
	IjuRNOYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVMe-000000059i4-2KIH;
	Mon, 07 Dec 2026 09:50:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVMd-000000059hO-0k9Z;
	Mon, 07 Dec 2026 09:50:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E87AC446CF;
	Mon,  7 Dec 2026 09:50:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796637030;
	b=dStheRNYT4tPkJEj2zBi4ZJPNazEf3pOQrRiK8SMLkquN1YtlRL5/gqOdWPee35BGtrU
	 6CsvPTP4C48yrYDqMXSNW1N3Ex92SIP7Z4N/uHJ17VH35FfoZaEkTDkCnfdJcRbfxuH62
	 lY7surjyVP3WE4qtvtWsy689vvodgVVEVJxLLAu5g3LG5q/LVggQHpszK66QPCFToebD4
	 tH7wX3eF7fWxcmXQYsg8wicygFlNdD+Soj86SMaWwpu94traMaezgBjPqGC/KmPPvqq0q
	 yV675pihlyhyibL7ausN5GmaeQ8t6Eij5doSczd9YbTj0QpOBQ0QDIoTfhbCyJwO8fA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637030;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RLS/jgeLOKWzdwCj4pd6cH1OV040FEIUeXWjXTT8HNQ=;
	b=V43m8e2Ij4+/8BR3Y9xjPt7nB6q4l0kuMPoGuj7yyglnMzJmW5tVhDyJS1RGyuEHsMq8
	 D9CFhwMKkbPFpqJgyUCYykEA38F5Qejzw2ohnXSTqsAJE7ojcKdpiu4/mk8SwobLfnRTM
	 D4RNbMP74z4p5tJu9QX12tuXuYTzOBxTAzT7vsMPUPMOApQniH5V80cNS92Z/JyX5t35X
	 iBVNIJ87izCQgwTYMUEQs/Ucm1kLN7YxqUxm4LW86NWVeqf49XDg0VOxXlGm1zPQK9KIE
	 eBhYbdXhXpOsX02IPedIkUFCzp21XUdmkWrNBV8uBGScSCSD4D2buUqhzEagd2gCfkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C86C1F00A07;
	Mon,  7 Dec 2026 09:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637030;
	bh=RLS/jgeLOKWzdwCj4pd6cH1OV040FEIUeXWjXTT8HNQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lN9I9buU1U6D7hczwUYM5GzI42ekH1bAMFPtvruV2x2knACLUhodYU9UBd2RdLSWt
	 NIG19pdNFcWW6XdWhsvX5DpCsXemz/S0gtFsfNB2HtJWYw7V2YPe7ZZzEwOxyLWVgg
	 OEm/IF8o+7V2eVaSQKs5BL3xMmyoknPTEogu/Gwxkfbx7qtRzQoXHD49NqwEoCi99w
	 28pGx/z3u6ecWq1WTNjBgdckkl6LEaHyhrPOgI6V+ePFPyRb+eyjnmPopXP0sT8rmA
	 vA3AN8YjQ9BxnBGouAn6Vg59dMy7++aKemNCWgwpJc1Gl1dC+frIO6ejenqDjwOuMp
	 8Sn5jeao0bmVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B791950C29;
	Mon,  7 Dec 2026 09:50:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 07 Dec 2026 09:50:23 +0000
Subject: [PATCH RESEND v4 2/2] arm64: dts: amlogic: a9: Add IR controller
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-a9-ir-v4-2-59697b0e7109@amlogic.com>
References: <20261207-a9-ir-v4-0-59697b0e7109@amlogic.com>
In-Reply-To: <20261207-a9-ir-v4-0-59697b0e7109@amlogic.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Xianwei Zhao <xianwei.zhao@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637027; l=2083;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=uVqKmngtre8D85X97L1agM7jjiKqs/7e0xWwzs/gfjw=;
 b=yaNpOYAXX+570f+PJBdA1of/2/LtmUO98geUJUVoe08kp/Objs+i5LIPL0c5XqtVnbexQe985
 z83KHJWn37pDwBo3UkpB6qXvse5WV9OGmnR4pnY6a2TS3i8HS43zkLy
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

Add the IR controller node for the Amlogic A9 SoC and describe the
corresponding remote input pin configuration.

Enable the IR controller on the Amlogic A9 A311Y3 BY401 board with the
proper pinctrl setting.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts |  6 ++++++
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi             | 14 ++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts b/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
index a6b380ca47a5..389c9de3dc3c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
@@ -38,3 +38,9 @@ secmon_reserved: secmon@5000000 {
 &uart_b {
 	status = "okay";
 };
+
+&ir {
+	status = "okay";
+	pinctrl-0 = <&remote_input_ao_pins>;
+	pinctrl-names = "default";
+};
diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
index 91f4cf319b0d..b1766ea57c2a 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
@@ -246,6 +246,13 @@ test_n: gpio@c0 {
 					#gpio-cells = <2>;
 					gpio-ranges = <&aobus_pinctrl 0 (AMLOGIC_GPIO_TEST_N<<8) 1>;
 				};
+
+				func-ir-in {
+					remote_input_ao_pins: group-remote-input-ao-pins {
+						pinmux = <AML_PINMUX(AMLOGIC_GPIO_D, 5, 1)>;
+						bias-disable;
+					};
+				};
 			};
 
 			gpio_ao_intc: interrupt-controller@4080 {
@@ -259,6 +266,13 @@ gpio_ao_intc: interrupt-controller@4080 {
 					394 395 396 397 398 399 400 401 402 403>;
 			};
 
+			ir: ir@14080 {
+				compatible = "amlogic,a9-ir", "amlogic,meson-s4-ir";
+				reg = <0x0 0x14080 0x0 0x30>;
+				interrupts = <GIC_SPI 413 IRQ_TYPE_EDGE_RISING>;
+				status = "disabled";
+			};
+
 			uart_b: serial@1e000 {
 				compatible = "amlogic,a9-uart",
 					     "amlogic,meson-s4-uart";

-- 
2.52.0



