Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD85606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=msB/9bdn;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xCBPcO+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qLvjUcx/o3K3HxXvuFaKnkumlrAJ8j8IdGdGF5oVI9Y=; b=msB/9bdnF7aQrd
	I5UcLdkyZpG6g5sU/2IR1O230IRZAKnGnvd+9+eig+/mPpJjQQ2Y1TQJ5kNwUS7QfVNHQNT4QLpWT
	1a/yNxUUg+5kMD83Iz10zgyEH6nLUnRcykzRQ5KEgh1MwwhOAYE5xRwsKK/+1bIQJwqBjV5bD3pEp
	xBTCDQgwJpiv2hRC3DuMMg4U7L8jXod9oXuwuGLEanCH857kcTzoenPxed36dOxdpFTU0jQdS0zo8
	AsCVvL9c4bs7TeMfff8ACARjCrYXoLFikaW1/Pc6bdIUFRLH5xOLxwDSLd/lauSpME5t1uuH1oPhn
	sgdXsc8iLqcUj9UZX30A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9JY-00000008HiX-0rPB;
	Mon, 14 Dec 2026 16:54:16 +0000
Received: from out-141.mta0.migadu.com ([2001:41d0:1004:224b::8d] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9JW-00000008Hg0-26rs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:54:15 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=RratADHA7AlWPdH0dvsvA0HZedcJu/OLouOw+1qNVKg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267252; v=1; x=1797872052;
 b=xCBPcO+WJvmXLJbTxqT9GRx/Z+Wy/mSPjEB6xiZzLV9EI+x3ajnX8K48sIUWZf13r4kLFnFW
 5ilx0JAQ/z13tCNBtKCfoG9+TS4psVfipYzwLy5gj2Zmwf1mDWfCrbpqnko7VNIy+ubRSggxxkg
 eepe4DhtROcZfaxvCsQBnqFY=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 170830bce145d655;
	Mon, 14 Dec 2026 16:54:12 +0000
X-Mizu-Trace-ID: 170830bce145d655
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: Stefan Wahren <wahrenst@gmx.net>,
	Phil Elwell <phil@raspberrypi.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH v3 4/4] arm64: dts: broadcom: rpi-5: Enable RP1 ADC
Date: Tue, 15 Dec 2026 00:52:55 +0800
Message-ID: <20261214165301.24998-5-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_085414_736239_6B959E70 
X-CRM114-Status: UNSURE (   9.65  )
X-CRM114-Notice: Please train this message.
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

From: Stanimir Varbanov <svarbanov@suse.de>

The RP1 ADC on the Raspberry Pi 5 takes its reference from the VREF_3V3
rail of the PMIC. The PMIC is controlled by the VideoCore firmware, so
describe that rail as a fixed regulator, and enable the ADC.

Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 .../arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index 75b262e292cd..aafd95e1f385 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -16,6 +16,18 @@ / {
 	aliases {
 		ethernet0 = &rp1_eth;
 	};
+
+	/*
+	 * The PMIC is controlled by the VideoCore firmware, so the RP1 ADC
+	 * reference rail is described as a fixed regulator.
+	 */
+	vref_3v3: regulator-vref-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "VREF_3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &pcie2 {
@@ -41,6 +53,11 @@ dev@0,0 {
 	};
 };
 
+&rp1_adc {
+	vref-supply = <&vref_3v3>;
+	status = "okay";
+};
+
 &rp1_eth {
 	assigned-clocks = <&rp1_clocks RP1_CLK_ETH_TSU>,
 			  <&rp1_clocks RP1_CLK_ETH>;
-- 
2.56.0


