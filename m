Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F2C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e/EfVARO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNag1rJ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yjf1nlid2RxibMkFZUC9F480BQC7qNJljbiK4xF8UDk=; b=e/EfVAROD2nyDu
	4Tdm196JYbQfyk9tEn/eZ40MUs4Cr5NffoHHvcdwQ53ecJ9IycZb3EQlK7anghPX77ldIiO5My7oE
	lSPxrz/S+UsZclaMlg/7Z/+j6JHzqVBgP9hCuA/7xilZ73QxW7OTxBXYWJrwhaKG1BlnN0G6hkwoh
	p5raLYaEBweP8+C5w97cHAUXhXoiyBDJ9xHrcawG2Xeh/oe6HAmqS3pTBcvJoOs9BUj2jA82cK591
	4ejN4RE09rYXYylmuMAu6GnLmU0hSYldMO+cPGzvrB3ce+giPo+Ob/3GW69Hp8q91Jb4fQEyEmBiQ
	msrvLfeLZmCg5FKyhq+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUIP-00000000ahW-2VUz;
	Fri, 04 Dec 2026 14:29:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUHf-00000000a7Z-0xkf
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:29:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0331D40064
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 14:29:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9671F000C2;
	Fri,  4 Dec 2026 14:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394550;
	bh=Yjf1nlid2RxibMkFZUC9F480BQC7qNJljbiK4xF8UDk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FNag1rJ7sBRyPOFka+sFF7KU0TA/YXM6RRaRPKmN9AQIYlXy4A4AnxV2QFgkeRWgb
	 xOgWlPtfeuoRNPGysBqJd7JVb+yLBMT1iIcBt6qduS/hhRgrWzwzKNN9H5gmWWqeIL
	 091uQ1E7P+7naSNngDuWjgJnYX8KkZRhV6A8haUYkAz4TsxhMqieLFEilFtg7xKHP0
	 KM+flgzWclsYCgmUsgjVcXPH4Wv/FcscfUNNP20ODyYmarxq9NQqfEU8iScPQdUJqQ
	 Mvv2+lq/csOwhxdpu8AukfOdLXU9C5G/P5nLRun9PY6Bgkkts9Bq9hQhKE1M4JPm1L
	 5g7JNuI9BiyqA==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:56 +0100
Subject: [PATCH v2 12/20] ARM: dts: ux500: Correct the PL011 functional
 clock names
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-12-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PL011 binding calls the functional clock uartclk. Use that name
for all three UARTs; the clock specifiers stay unchanged. Found with
CHECK_DTBS=1.

Fixes: 5a323fb4f759 ("ARM: ux500: Supply the UART clocks lookup to the DBX500 DT")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
index 2682e250b23c..7bb09b45698d 100644
--- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
+++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
@@ -881,7 +881,7 @@ serial0: serial@80120000 {
 			dma-names = "rx", "tx";
 
 			clocks = <&prcc_kclk 1 0>, <&prcc_pclk 1 0>;
-			clock-names = "uart", "apb_pclk";
+			clock-names = "uartclk", "apb_pclk";
 			power-domains = <&pm_domains DOMAIN_VAPE>;
 			resets = <&prcc_reset DB8500_PRCC_1 DB8500_PRCC_1_RESET_UART0>;
 
@@ -898,7 +898,7 @@ serial1: serial@80121000 {
 			dma-names = "rx", "tx";
 
 			clocks = <&prcc_kclk 1 1>, <&prcc_pclk 1 1>;
-			clock-names = "uart", "apb_pclk";
+			clock-names = "uartclk", "apb_pclk";
 			power-domains = <&pm_domains DOMAIN_VAPE>;
 			resets = <&prcc_reset DB8500_PRCC_1 DB8500_PRCC_1_RESET_UART1>;
 
@@ -915,7 +915,7 @@ serial2: serial@80007000 {
 			dma-names = "rx", "tx";
 
 			clocks = <&prcc_kclk 3 6>, <&prcc_pclk 3 6>;
-			clock-names = "uart", "apb_pclk";
+			clock-names = "uartclk", "apb_pclk";
 			power-domains = <&pm_domains DOMAIN_VAPE>;
 			resets = <&prcc_reset DB8500_PRCC_3 DB8500_PRCC_3_RESET_UART2>;
 

-- 
2.56.1


