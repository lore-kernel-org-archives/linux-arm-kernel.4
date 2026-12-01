Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA12D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4mgSOgsE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvaB08n1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=; b=4mgSOgsETYq5oHxKtHcduhvFLH
	HZFyonaluYbTCInprVdB+S9AhRFYopJ74Y0akYx2jxL7vNEyTX8ZRtzX5D3x2waUC3KyenUStUjMN
	robYn1GWA9vCw59aCgow4CBnPu7o7LuXN9fj6AXFdxdNaoruPGw/4VWJN5cjJ9ehVbD/2ojuHcXbZ
	tgGZY8/VLjshqgKx4xrEsTXYH72l2HxnVBZo/qOA49ke/IXiASj0QpaatJo1YXWJ0pu/2BCKT8LLr
	XGrFEWE63ZxNlXZ1srA2x2nbWhU/Z+PqZ3Dnjwj0L2suhHTjcJaZK/qmKL6OlvByY5qq/cBaNU8Fs
	iaFimuhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJO1-000000073kS-3IMu;
	Tue, 01 Dec 2026 08:38:53 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJNz-000000073jf-3qP1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:38:53 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so53558075e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114330; x=1796719130; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
        b=PvaB08n1Qswo+jOcWgn8pNnFFBGbTQ8kyCsev/3r24EM9HI6p8SkOoy1AhVI6AU+Q3
         hhaLdKhEaKUGouqdjIqi0Q7pUnpgBzbq166/2lGH11Pymp6wu+M/hH5c8tozyqWlcDB8
         ukxWP67xV+C2HKQDJsRZ4qrY7Oma3xakC8vcPuGE+hmeudfhIkYaRUICOdcMvhWGHOvJ
         6zr1TiX+dKoJ62TE6QyROFGD1Vu0KQM9kiXRir5Pd0sXA+fLTEoR9nxVbRtZxKZaIq0g
         frYKiicZSbPEDY5cje8hCHkR27QnqWTqc/fJhwy680nC0BYpPNz662zZFo28wyfgp8UP
         2c3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114330; x=1796719130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
        b=PKadAlb51GQZbQm2fIJHqoV2gmZ0KiFdhiyxnXe5cwfnG4dA/jP0HX+2KCItzPvhX8
         xK17Nx5UYCEq8aZ2rxknftl1LdI/eCUcxuA0PMTIIdLJKdrsWQzsg4scT3zBvqCk7QOE
         tgl5rESdoirQjohvl0qV793BVGFj6GAT3NDElbkbOTPMMQA8eQCZvvSLRADy7t+g3UEx
         XRoadR4HSnXzeZWPrVfMPx0uQ7abwhJPHjZMGT9rUEg+EoBcc5TVyP8NSaqQbLDn1Mjq
         17ylutFosP1CFJfDdOAvvS9cTfVsKnKW+ftRZsQ5VijuT/utArj1P6pY/pd+jdF7+AoR
         CrQg==
X-Forwarded-Encrypted: i=1; AL+hErEf/2OrwVf8Iv98X+jmzm7SeN8O0Tpg2Y0rglpDeyRB/6SWxQEadd0f8/TTprjnwiDh74rzRQ/lH+c18n3AhNZK@lists.infradead.org
X-Gm-Message-State: APuU4Z8/lN8+ED7utFfHE9I0i4vSsu8HKDB3dNB/9Lxf/benHkUpqTqF
	77Y5k7agN1/8fo5VRA86O9q/VHpeXSZOjw+XLFuqvlc8QRF2/l6zF8Dp
X-Gm-Gg: AZFdTZfR/xUsYSWLsuDVTgZcQHG8SuaIYvlgI1/SSx+gzJVLnNJ/+vNBCQqq1+u5rNV
	EoDCw/ldSzm5/7aqaQuggU+WtGIkKiW6MZ+5n6rrpoMdhV5CNqT7p2howAT2XXAbc19kCCGMtrr
	r1WePrqtOLbX9Te9CZ+HXzMTHrbKbpH+K/mGffTwKwlgMREuT5EN07CpKgzqqKVCiQMRDfsKH0d
	6nAG6a7ItlYvtjkcBH8HnFm5QifgdFlAi/RPi+t2MwLkG9UpquXd1rXkWuJJCwezbRo+mT3sfuh
	eeUZ2LPE1CbL5rxzOtKZMieprGZPQwN18I71PU9GzXp8ctHL6eDyD4eOs204yxZ4HyGTxC6Ob9L
	ofAwj/U551TpaMKII6M4dPqMpWuhPQJL7Jd3H8gI5vRFx3onMMrooMfgFa2dc6WBZBbkKIrD4fW
	B5ZBiUUQ2iNpWsonV4tX2wPOM4PsaaL8GUyyw6owYdX8tH7IDWljfRgMYg8+IQ4vTXb9DhZd2U/
	alN/mrtUJuEMejRjiwHH8CSD3aco1xZIJYK6RrxgiCvk7QeCWETaD/WgsBWQH4n6PNIFebrM2dP
	jfZy2mZ+EHun1kvTKjkH7i7qGnSc/i8r/c5KXuqRUbSTMCoOG+d7WRFDQcs09BT9t1ABuglAozO
	ln4gOR0W4l80jAvVS3x5pL8gdn5/kN38TmTbOSRs=
X-Received: by 2002:a05:600c:670b:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bb88922df3mr676084885e9.12.1796114329414;
        Tue, 01 Dec 2026 00:38:49 -0800 (PST)
Received: from vitor-21h1cto1ww.corp.toradex.com (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1015999825e9.5.2026.12.01.00.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:38:48 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>,
	linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: imx8mp-toradex-smarc: Add PCIe WAKE# GPIO
Date: Tue,  1 Dec 2026 08:38:38 +0000
Message-ID: <20261201083839.25423-2-ivitro@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003852_024399_432E5507 
X-CRM114-Status: GOOD (  10.47  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vitor Soares <vitor.soares@toradex.com>

Add the wake-gpios property to the pcie0_port0 Root Port node,
describing the SMARC PCIE_WAKE# signal (S146) routed to GPIO4_IO00.
The pin is already muxed in pinctrl_pcie.

This allows the PCI core to use WAKE# as a wake-up source, so a PCIe
device can wake the system from suspend.

Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
index f3d21d788b85..46e2c164b56f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
@@ -664,6 +664,10 @@ &pcie {
 	reset-gpios = <&gpio4 19 GPIO_ACTIVE_LOW>;
 };
 
+&pcie0_port0 {
+	wake-gpios = <&gpio4 0 GPIO_ACTIVE_LOW>;
+};
+
 &pcie_phy {
 	clocks = <&hsio_blk_ctrl>;
 	clock-names = "ref";
-- 
2.53.0


