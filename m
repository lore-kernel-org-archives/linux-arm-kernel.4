Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291A3606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 06:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tdnEEkA4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftE++d24
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pJXnIzQEgkuV7JH2y6H2LpeDZgpP+nXjsW/3AIW7ZlM=; b=tdnEEkA4qXh/bSTxIGv43rgmzp
	g8Tasev4BS+NoJxM5EnXLTCNQa6+h8bPejWJpU6TAkfBtUkuCPib5OghLdlwQXH7FfmP96CjwPoxm
	if2moac9fTcewjFE8Wq98Oz0M6zGZYnN0yzy6Qgdsoc9HfYlJmZcggXnfe69Cuun9GHmGoY3aete/
	biHRnklRIiRHMhq4POO470kCLWMVXm+EA1IzbH3c+KCy8lEgy5sl1hoEv6Rnsas+oUr4I06tgCPgx
	SzdP+VxVNjHJZ1QksfY95J3rVRUag4VoEqdtzovs9gwy8jkd8Tb/HksOLrdI/wSbqZE1eHWYytaFK
	MVjJR9Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBD3-0000000Ay2a-1qqf;
	Wed, 09 Dec 2026 06:31:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBCv-0000000AxxM-40WG;
	Wed, 09 Dec 2026 06:31:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B33E9449D7;
	Wed,  9 Dec 2026 06:31:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796797877;
	b=EKCVndLKpa3gtvzZdkvZqhVLZZH0lx26AAKQvNvsIl2d47VXdYgT9/AyXVN0hvr+4K3Y
	 fvJPQW8I7navJFIDCw9JkJGxHDuEsreVUiE13txqVUAjxkMWVxAGHJYiyBN5jjnJsXhIr
	 T4Tlt1SJ/XNmHebJsC0kZk0fzA1LLpQJI5JUlTCAFgSnN7ouCJQo5JQaiwmmJ6V92+O39
	 sWrqt8K2MQ6+CUhRTLITC+yeXFlgIvIIHlnAxn0g7BkFftehQM5ZQc3Q26Wch01vqxUd5
	 KLVnEN96NERjaBvJXAo5FNp+M6yZZTMHxgrS+i5JXGurHUmUx3sxoE0ESEWFmj/unMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796797877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pJXnIzQEgkuV7JH2y6H2LpeDZgpP+nXjsW/3AIW7ZlM=;
	b=QIckCoPLBSE0rlfC/hPLtUjxX4mVHFSoyd3F/UhRM8bMTZKUte9oOZSp5VORl5Tf2JQU
	 UKryE4ilLYyGAfLwTs1o9owqWIgkvKr3zCemc7qk9iKezKsTZfHmBPk/e2dAY83rIyz5a
	 wtsGC0hGSBnjxxhyqgeIYQ+uijMqOdC8JvHlcTC8FBS/HzE3ddntzLpSvGKIoYAN13PIs
	 M937F5v/MHqMMyoBfxNQOuV3IergQ0xyTnWg9LpRKLV6HpK9OBzf7y3tRkY7xoWfYVC66
	 l0xF0NK/qvMqpsLZaQaOmND690cwEdsOnPO2Sy24BF5KYEbqAGE0w7H2bw6SA8I7Xpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FEA91F0092B;
	Wed,  9 Dec 2026 06:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797877;
	bh=pJXnIzQEgkuV7JH2y6H2LpeDZgpP+nXjsW/3AIW7ZlM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ftE++d24DBLDnu3Vc09aPshhTrK9GvQJBudlALewp8w9lW7WwtJSbWgtq5OVw3r/r
	 EqD4AOT86jV+PKUltiOtME3GNhYBSPmO/1cgjvZ7ZmT4zQgh05h0m3We3K6GCe9jdY
	 KCAOfIam3z+fj9uDiwGkt3T2r7G33qSPHZ5m6vXjVlpek505v/iUfrfRArbVAL22h9
	 1w/rA6LolCheZEWz8nIfOtdUUktbFl28F07op9SlNuXSpFHcnlmdnpYWUR/s74fZXJ
	 xRKWdD7aYHF5QjNk/2EEZV1ZGh33hszrYgL+HUePNyHSMNEh7DF9rP+/qiDlLJPDB5
	 Yptnn27Qwiz3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D166B5176A;
	Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Wed, 09 Dec 2026 06:30:54 +0000
Subject: [PATCH v3 3/3] arm64: dts: amlogic: c3: Add tempsensor controller
 node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-c3-thermal-v3-3-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
In-Reply-To: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797873; l=1174;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=yp2RpExLv3I+j9jUmfyogz7Kc64QZ7pxtsrpixP9O+8=;
 b=PMEncmsGnu5mTDVhxbt6WU4oh79sJyaXfGaz0uB+OmOASCPmcbUO2fJvGaerl5p7Q8I/8Ls73
 HOsimdmUOzgDmz1cRgNmV5OJStSyWjbz4E8y5yisp3yvkzvmBt0euaB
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

Add the Tempsensor controller node for C3 SoC family.

Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
index 4e6757a57fb9..0a57d4716e31 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
@@ -757,6 +757,17 @@ clkc_pll: clock-controller@8000 {
 					      "fix";
 			};
 
+			temperature-sensor@20000 {
+				compatible = "amlogic,c3-cpu-thermal";
+				reg = <0x0 0x20000 0x0 0x50>;
+				interrupts = <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clkc_periphs CLKID_TS>;
+				assigned-clocks = <&clkc_periphs CLKID_TS>;
+				assigned-clock-rates = <500000>;
+				amlogic,ao-secure = <&sec_ao>;
+				#thermal-sensor-cells = <0>;
+			};
+
 			eth_phy: mdio-multiplexer@28000 {
 				compatible = "amlogic,g12a-mdio-mux";
 				reg = <0x0 0x28000 0x0 0xa4>;

-- 
2.52.0



