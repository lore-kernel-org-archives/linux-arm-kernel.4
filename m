Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5851B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iFReYMg4;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=dxCZLHry
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zZYlfQWQ0GI+kCeDX21jm3v63EQZzDDKN/kNltZ31QY=; b=iFReYMg46dZoiT
	MCpPfUN61fq6XrREokNYWuacECVnVZ/BOP9siC71qsDxD3ecqTddOutUL0Btzef+rN3fMjxZykkfX
	BIpqYt/W8sUdx002qYC7KzVaZEt2P1Rk0i2kuNNH+oiKN3D1Zqmw7RKM56qiRzdySaRrfHnt3ywEv
	pEmvlT9h76nJDUxDZPUcgGg3WWQFm9RamflPfUVdEnwONiaCTIBFMPcWXEUEH9a4fcy5WdUIAET7K
	M8qJ9EohpSubwI3LrapFn3muUg0golpEZ/GjvBgj/9PJEknf1RIjpiDWH/6Q1nKZkr8nReToI9j4n
	uXrL+Q3kwXk2dT0odFyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKri-00000002vOb-3PnV;
	Sat, 12 Dec 2026 11:02:10 +0000
Received: from mr-2006b-snip6-3.eps.apple.com ([2a01:b747:3000:204::17] helo=outbound.mr.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKqB-00000002ui4-2kwF
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:00:39 +0000
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 65B8718002A7;
	Sat, 12 Dec 2026 11:00:31 +0000 (UTC)
X-ICL-RepId: 01a269e9-5db3-731a-ab28-3281cfb22de2
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073235; x=1828609235; bh=zZYlfQWQ0GI+kCeDX21jm3v63EQZzDDKN/kNltZ31QY=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=dxCZLHryhb7f3oOMk4foqVQhs/rpr8QC/4i7bKZYlFG5A22c4Vodljmf1zTTW3ZxjUtRXCHqe+BZmhUYFGp6l9ThsyNPj/f9K+ZpLU2KvuPM7FlOppN0ltOt47EI+w02Kq9EQ6bwuVQhSDiSeG+Ao9LL78b4tM97+lJ+Ug6bMc8rJJ8j2R2yR4ByxzRURpmgXGRzHdw2VVM86b0zj06qZkVG8WMGDdOZk3IjCA9O68JCetoCPnwmX/SR8xFRwjhzXZh6yqD3U2EbWsxXT8ZnZPr6+nx7pL/85M4S5Hzf1L7yFQQDwazSOV7H3INPEHP8jXeIRlQIir9X1XuFwKA42g==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id 7673118002AE;
	Sat, 12 Dec 2026 11:00:28 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:12 +1100
Subject: [PATCH 9/9] arm64: dts: apple: t8142: Add the CS42L84 headphone
 codec on M5 laptops
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-9-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dj@aurorasilicon.org, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: JjDoOyOaHKDVmrVaXTxxI-eKOqTE_sXq
X-Proofpoint-GUID: JjDoOyOaHKDVmrVaXTxxI-eKOqTE_sXq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX/EOH+lC9StRt
 JXSGldFGruyTu8Og8unf4NEYxTtOaIt3Q37b29M95crsIazPNPE1pFOkycokRyAQlit07gwjFjd
 ez84Rr9M2sNSpYRpqRa2RBsigOzRfsVzwjyndgQoDWdGtjvrc/h7icc50HdYoz0ZL2R1uSCOgjm
 SFGT1c8PgZS2Sut4qluojwW2E1QWx1AiPTEQ4e9DA1H3JhVgKbNo7fa5trjG7Dhu3fZyhVa1KRk
 rPRzCGW1cvWmL//AlkztYtnueM8MLNHCSfyQuquUmN8MLNZr6/HQWZnSrWYZDmDbl6+WIG0qqcJ
 YSDD6lrcvvIzbamqRznWRIfJj1OhsSFroOK5RaJwFZbHC5pvtlW3pjAgTdZZjs=
X-Authority-Info-Out: v=2.4 cv=U/UHnuru c=1 sm=1 tr=0 ts=6b1d2951
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22 a=umCF9qffkTw3Y9rqVfUS:22
 a=CKCxWeCRAAAA:8 a=_mVO27qx-jTKMx5EWMMA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX2CFG5fh9m3CP
 kICoG9qJAihrJ5FCRoKsiq+tbsmgKpBzKWKqGBH3t4Iqo3+cn7sVUSJE46EhCJbIiwrkRqUJ9RS
 g14ons8CC1hBDh1a6kE/W3/DiRLgP+0=
X-JNJ: AAAAAAABy5W9r98ox54VEEYVP2tojaGOpBw2fIXGIAUN8aU9bDJh1u0o4przHKT+/0lK7c
 woYizsMdSKaT3a4UQBtt6R6VyuoQox4B6cpWLZK1nla/l5akIszvoJmS8OIcRGJGWWcSvU
 dcUgsIquhgXP74XeSdVtycFx4nR0Qqz30EdHQFzmnHgpe9ycARHoBWaL5yYrFgtkXmZseE
 paIcqEZmv+hf0pu+HURLYARX7cNkZ8incYi7ddtjXXFFJ+P5X7rlTJnq6j6NRmI0mTUgrA
 b3bqEFT15ZpYmbVx6YZFxOJ4cXXVTvKz2T4E2MoZJg9mlnl9sVpoNLN8/gGA07h02flO0E
 j5Onaor6IukhuDR1FHBi6bNEgPcAM6caTo7TQGNDJPctFgvfVRGehhYAMf1cy1RMSP8zL4
 aNmVglIauCaENx82Vk6AkHgqVYNCsVeHXggO5uVKp/NgWqKJSHLSDQ0vXRKGdhcBYY8qPT
 96krCShbbD0YDwJC2QpbOKCZZ5Z4e7ay+1C2tAkOox4xIQEkD1BGbHbbOhlxpV/sIC/ID9
 mQULRaXaBu6AVIBIJ7xNvTw4K4mQQYyBuvu5p9CSU2/JSCkZeNS17BdtTywZd6YJX9m4Yo
 JQSPS8+n92IIbOGU2I8eZ1TP75btfP8t4zK8M9RtsdBnF2GwFrDCfUDcfTJwHw3SBmKH4Q
 jiQ2IIht8wjmnBeREpbCqZUl+N4mg4R+h4WTkaSb20jypmpyKs6/vU22KDR6lhsL4QIqtg
 /qhSsqB/oB9Aen7Xc+1o6viwDR6RmHIRcYTSdKjna92PTnaXbkJOZ+ceM6Tr7P7IQolNrE
 Xsr2XwTtleQy7gaO0xiGF1lQvmNCbazxhEB82SUlptmPowQrpW/Tavokdvpea22f8Ss7KB
 4i9njZFKDbUyW6oXRG6A==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_030035_725847_13FDE3BA 
X-CRM114-Status: UNSURE (   8.46  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

J704, J813 and J815 all have a CS42L84 at address 0x4b on I2C1.
The reset line is on the NUB GPIO controller while the interrupt
goes to the main GPIO controller. Describe that wiring once in the
common board include and enable I2C1 at the highest supported rate
below the 400 kHz limit of the devices on the bus.

Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8142-jxxx.dtsi | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi b/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
index a5a01ec23..54a901b42 100644
--- a/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
+++ b/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
@@ -9,6 +9,8 @@
  * Copyright The Asahi Linux Contributors
  */
 
+#include <dt-bindings/gpio/gpio.h>
+
 / {
 	aliases {
 		serial0 = &serial0;
@@ -45,6 +47,20 @@ reserved-memory {
 	};
 };
 
+&i2c1 {
+	clock-frequency = <375000>;
+
+	status = "okay";
+
+	jack_codec: codec@4b {
+		compatible = "cirrus,cs42l84";
+		reg = <0x4b>;
+		interrupts-extended = <&pinctrl_ap 100 IRQ_TYPE_LEVEL_LOW>;
+		reset-gpios = <&pinctrl_nub 18 GPIO_ACTIVE_HIGH>;
+		#sound-dai-cells = <0>;
+	};
+};
+
 &serial0 {
 	status = "okay";
 };

-- 
2.56.1


