Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB014606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 06:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O1sw9DBM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAlSPPIW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ADYJG5mjHdyxAzJ4u00VSIuAvrDtqi2ZfhM3Si9jL0k=; b=O1sw9DBMBUNAPaXnwdg2l8A6yY
	FlGbm624wBPS8WZvmG5qNqSNayk8xehz6a+PSrXck+GiXyt4UwJp3lNkNBMYqlKwcc5GoPtCXfs1H
	+hKa22HFU0apozsy33xUp+/YQm3Eh2yq1hoaPuT2bGZsnx/iH8SjyCX3wmVSzi8Y6xbs39I0xawDS
	Dhfuw3NPoHM22GrbyQMrSF+3n5wFv9qPFQEfwiyE29YT6NfXC1wbQCkUsyygVW4ZwoCcrJMhjRs5O
	vejOu9aqzrmMz+wE5z5podNLM0PqwZhdmX+x3b1j1bFjKlzpG4jhncHh6VOYXbRrJ2qE6NMBqGrpG
	hWvHzYVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBCz-0000000AxyQ-2x8W;
	Wed, 09 Dec 2026 06:31:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBCv-0000000Axx1-1Kw7;
	Wed, 09 Dec 2026 06:31:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC26045428;
	Wed,  9 Dec 2026 06:31:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796797876;
	b=NdforsjZIbGp5gOx5yFdDq0w0v87lFyk9ObSWdjrr8pn7nP7GODWeivmaAikxHSSY4xR
	 vTFhXeDbJklxb5fWmScgrzd+aAS1umu/gdcFzb9UJnx1+FQGip5Befe8PdkxHrOchnzGV
	 1Eq43W8UoZovlw8p6Iuf3RBEnC2ZvX18AYeMgkLmwEWwRAQPnLCbyC/wvmZrg0IsDRNs+
	 CE9r1BP5Vb7VPFTuk5CeyjV7vu2Gz0aY8Bc/TtfI635NH1VY2sVudpIz9Tm3JjRd4QRDn
	 LsqBf6hBJpk/NxD6j1c7fPSZ+Y6Lu0Q276AJ1+whF3FijpRsiXqiuQQ7T4Ai+k7NHpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796797876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ADYJG5mjHdyxAzJ4u00VSIuAvrDtqi2ZfhM3Si9jL0k=;
	b=EEOUNhIgl0Ehswat98zVbnqfeLV+EAcppy6W5B356sgYe440v8xZuya9Wd4+CIaxmmjI
	 j/qkt+3jSf3QA6gGAYF4YoNwmZQyw0zvUwOzNJ0Z0m5zxKXIsnuCvK5cQawedBUQsUSXi
	 rLDMFDXJuVn+4HwU3tud9W4bK+OLI+Pp0v3amLcLqVABj7IjoYNueqqs69O05Gcp7MqjS
	 G4LbOIVzbCRteb0NxyFN1HOiKR7SAKRe7G0EGIUt3sDBtiPzpUq+0SG6U5kIaLIGxpjsR
	 0DI2QsMsf2Ii7SKE2tdQY3NZ9CKNXQv5KSKExP1u9Tq3j7olCPtzvYyiokID3neWkvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C2A51F00A10;
	Wed,  9 Dec 2026 06:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797876;
	bh=ADYJG5mjHdyxAzJ4u00VSIuAvrDtqi2ZfhM3Si9jL0k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZAlSPPIWvUiyJLbkcSO4JgoWFj4x5HX4F/QCli8+9DnIGt/vzWMjL3aoX1Ub00HDc
	 ejnUOx2oBXo03J+Gl3f4W+ISuB8Gc44DnlSmm+8ZiysaSLjHm6O9wM/SJB8+5+ygrh
	 xE8adSxV0OuIr229aUPdFhNEeI3qIbB1CzZklfTC1jBH5Ce6SUK1u+FQDPRKyd10PQ
	 +azTmNkfbIcuADw7bJAdg2P0Rw3MbW6fxgNyNjyefkjzONeD3mlsyMN722XhO2uXns
	 s4Lq5cQ69hTXOev6n9RD3ZOT7Wg9wR89l0/u7J6h3duuvZz8V23SK5VlzHYpJFfaXO
	 0AfU0mZeI2V0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DF4151766;
	Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Wed, 09 Dec 2026 06:30:53 +0000
Subject: [PATCH v3 2/3] thermal: amlogic: Support C3 thermal controller
 driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-c3-thermal-v3-2-cbf64958257c@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797873; l=1574;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=jvNzJ5dY9+0SO9+ih+uLyBkUQQKXlz08i/5HFaNNCrg=;
 b=cWyBtMLao9cmhGm8esizCR+o56EVpDWRDQdkbwi1XFfFynXiyWL1awqc6LrEtTOFCk9kRxFmM
 XG+PVGTmY1GDsCWPa2L3gnfQz00413OFe7LQmtLarwbGBUgeDdcSWrX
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

Add the thermal controller driver for the C3 SoC family.

The main difference compared to other Amlogic chips lies in the
offset of the sec_ao base (referred to as u_efuse_off), which is
handled differently. Everything else remains consistent.

Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 drivers/thermal/amlogic_thermal.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_thermal.c
index 60728de6968a..a01ad3c54be0 100644
--- a/drivers/thermal/amlogic_thermal.c
+++ b/drivers/thermal/amlogic_thermal.c
@@ -279,6 +279,12 @@ static const struct amlogic_thermal_data amlogic_thermal_t7_param = {
 	.regmap_config		= &amlogic_thermal_regmap_config_g12a,
 };
 
+static const struct amlogic_thermal_data amlogic_thermal_c3_cpu_param = {
+	.u_efuse_off = 0x108,
+	.calibration_parameters = &amlogic_thermal_g12a,
+	.regmap_config = &amlogic_thermal_regmap_config_g12a,
+};
+
 static const struct of_device_id of_amlogic_thermal_match[] = {
 	{
 		.compatible = "amlogic,g12a-ddr-thermal",
@@ -296,6 +302,10 @@ static const struct of_device_id of_amlogic_thermal_match[] = {
 		.compatible = "amlogic,t7-thermal",
 		.data = &amlogic_thermal_t7_param,
 	},
+	{
+		.compatible = "amlogic,c3-cpu-thermal",
+		.data = &amlogic_thermal_c3_cpu_param,
+	},
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, of_amlogic_thermal_match);

-- 
2.52.0



