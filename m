Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47308606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uVvVmua2;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=XOXDITEH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bzLeqEdSXI9oBgMKj+uikEJcpxyrF3Iegj5RbKp+dDM=; b=uVvVmua2VakD63
	BS4aFqwXid5YQE/oZmAslPpJ2fqd9Al3K3XO2gi+oxRes8AFpcXQ7FXDiwi8wkTIpkEWUZ5JkrbBD
	iEyVp4v0GkyMEORLgPWtJJNCml27dWC15y9c6YHv4ZKFFHDSda0VXVgnfhx5glogdrjyD1Fmys0rP
	GL2EbAG52YkFS0e8l0hsy0yKZriYxU92SNoPczLmfONhVA1nyIlAMKBxCS0p/H5J8bXSM0fiS3TrS
	A3NqZwkaVvKsTHlc8xYnIQ0HFSm3PaHpm9N5DfoCuE/UBMkpVAiKA0wFVJXA7ngUnh7Mk0osm3Dgv
	8HQRIOvlLlydAcehfLug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKqD-00000002ujy-14sS;
	Sat, 12 Dec 2026 11:00:38 +0000
Received: from mr-2006k-snip6-1.eps.apple.com ([2a01:b747:3000:204::68] helo=outbound.mr.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKq7-00000002udB-3ycK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:00:34 +0000
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 5DE6718002BB;
	Sat, 12 Dec 2026 11:00:27 +0000 (UTC)
X-ICL-RepId: 01a269e9-4de0-7400-937e-d4be4a1acd1a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073231; x=1828609231; bh=bzLeqEdSXI9oBgMKj+uikEJcpxyrF3Iegj5RbKp+dDM=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=XOXDITEHUd1PzrGEh2WUY716X57UPhtLuzYclbeHKjF4EH30h8ZyJ6MFbSyu4CQPIvZUUHckL45jKasyV4GGI5x3eT3kLSu+o9W9/d1PC/YdXnvd9dvGwRi+lhRZIPLHxMx+HqwRkUFkmeBdKSEvuQd4tuzGuiAETBHRg4I46xBRshUJc51AwjGmkWMhNPRlqWQC9OOFy+ujjAJr13js2dih1IdY3EBlmtoG1H1FgviJBZVBxyGde8I3zl19+ejoQLe4EmRUAyK9u1ZiZ1I8H5BUKgce/Xh3qGiFkUaVCCM8UUCl5I8b6O10QdxL1BkY5cboXn/yY8bE2RAefHL6Xw==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id D5DE918002B3;
	Sat, 12 Dec 2026 11:00:23 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:10 +1100
Subject: [PATCH 7/9] arm64: dts: apple: t8140: Add the two radio debug
 UARTs on MacBook Neo
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-7-54315d7a72ec@aurorasilicon.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfXygy766MOve8B
 gxAJI+AazCksxErLLBGT7ecmyLw5WwboUNEfz1W4Bzg/dnSulRCKtNYXKi6itiyTS/mz+lcNVRQ
 dC3xljvtGPjRblnQ8YWzoFzeNA7NV9U=
X-Proofpoint-GUID: lu9IbvRnxq6_5FXI6bIpEDn2e3UEAw75
X-Proofpoint-ORIG-GUID: lu9IbvRnxq6_5FXI6bIpEDn2e3UEAw75
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX9dWakfDtMiFX
 aLDYxvJDIMB7+3+eBxwYW5DmWjxXv4ziwZyVXCw3gHk779EOw0sB8Y1d8XsEVkVfyQkRG1E/6uh
 iG/bF7UezIDo4IbfEhkn4mdWVawulnGrYcCs7GIbQ2GXp5ujkMZqJQz3OiuQTdd3cXmRHkqZK1d
 InxMHx8S3YXOJz/pnYFEkYyhWytm6+DNZ7mdFfuZPruTIZ9iRNxPhp+qIcOUPSL4dNN7DFs3pRQ
 b23GMgFyiGiymN8He4X6fkrK43/qDeNBRwiQ62uGdCQmN+BMtE2iVa5IRF8rOigYE9NmB6C7M0u
 jqC9bn74JAFmqV/stFH68yLjNDvAYrbZodc8E9Fza3oAMNp1qGzYwOyBCRD5Lo=
X-Authority-Info-Out: v=2.4 cv=NsBE4MdJ c=1 sm=1 tr=0 ts=6b1d294d
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22 a=NVRLzpS9o0UsCidzZbzm:22
 a=CKCxWeCRAAAA:8 a=gK_ts1EqA0MqSu49i7EA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-JNJ: AAAAAAABPCcshny2+rcOJ1r45GXd+3ZqIOsGAVeyXGur3DHM4ajBA/e01ApZ0OaZr4v0wR
 cqYYKhl5TKUC+kzan5w41w2H//JTBw2pM2/KbufbNPbFpgig5xpDPoH+sprXTweCrrr397
 EipSCkPR0U6N5QycqvYg4XjueobRgd3BOG/Ia5Q7jk1krHdJ8qXaGX4Lp8PkpYPdMTBNm7
 1Ib3pkYI/tE9Oiv+yWc4kmTni9Zq3dLVv4IRVzGUPH+FNge/zAlY+C3Kq60jQ2Fbp2fnR5
 dGMX5jAxILeXuo4bzQSekrq6VycCNi6P9cwWyE7ULbdpPX/LTjtVR7h1USjczALgPFB1dM
 NsbXzFY6s5bjy9ctda4FaPP6RG39t7w/iNdn9SKTCTHcejR3y3ARcaa/FqoON7f/cqCEGu
 5e8rpTtUMZGCn9p80WQFwBWPiKMr+gAgzeDuZfIp0v9eImtY7RZkoSgjlO3vRD10FymV5x
 S5SajlJMqntBuoVGSidCkCt1rfoLSSbUzolEsQTt8KuqzufH328K0zOPD5wvLgIbRLoz5e
 ZUjXMazQfciXqNUEQoif+KV4fznlTSa6fSjRF+WasbSUYg9Wl+JHxeTHJnn0ZF1qcjMl53
 REp09g1/2kqUY4Wt2YwH7iwUOzgNrpXOqir2zpS45dKEck1VuE/rg2k5/62C9Qjqmc+SCN
 VaQFdks+nXCJe3h2VJoQLOnCHxsRAQQY1buDPW3MPxn0k4xfxQqxxT0KSgHUWqyFIHgQP/
 qYylHmu6H0Wh0geYyuQywyyx2y9hwG5HzyEW7Np1sTsjWWoYdjsLvh/YoIirXMd3V120+Z
 K1o74c92SDskUwra7G+nyCTDu8OtKas8dSrjN9/W4OaseEWKbQDubi5tTU1XIGAJAl/2bq
 OAUpUcUDkSpKg8Yo0wpOQ=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_030032_166706_CEDA3F2F 
X-CRM114-Status: UNSURE (   8.97  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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

The Wi-Fi and Bluetooth chips on J700 send debug output to UART4
and UART5 respectively. Only the receive pins are routed to the SoC.
Describe the two S5L controllers alongside UART0 and select the RX
pins on J700. Preserve the hardware numbering in the serial aliases
and leave the console on UART0.

Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8140-j700.dts | 28 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/apple/t8140.dtsi     | 26 ++++++++++++++++++++++++++
 2 files changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8140-j700.dts b/arch/arm64/boot/dts/apple/t8140-j700.dts
index 07a272275..8d4ecbc61 100644
--- a/arch/arm64/boot/dts/apple/t8140-j700.dts
+++ b/arch/arm64/boot/dts/apple/t8140-j700.dts
@@ -17,6 +17,8 @@ / {
 
 	aliases {
 		serial0 = &serial0;
+		serial4 = &serial4;
+		serial5 = &serial5;
 	};
 
 	chosen {
@@ -50,6 +52,32 @@ reserved-memory {
 	};
 };
 
+&pinctrl_ap {
+	uart4_rx_pins: uart4-rx-pins {
+		pinmux = <APPLE_PINMUX(85, 2)>;
+	};
+
+	uart5_rx_pins: uart5-rx-pins {
+		pinmux = <APPLE_PINMUX(169, 3)>;
+	};
+};
+
 &serial0 {
 	status = "okay";
 };
+
+/* Wi-Fi debug output */
+&serial4 {
+	pinctrl-0 = <&uart4_rx_pins>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+/* Bluetooth debug output */
+&serial5 {
+	pinctrl-0 = <&uart5_rx_pins>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/apple/t8140.dtsi b/arch/arm64/boot/dts/apple/t8140.dtsi
index 091b65df6..848b881a2 100644
--- a/arch/arm64/boot/dts/apple/t8140.dtsi
+++ b/arch/arm64/boot/dts/apple/t8140.dtsi
@@ -351,6 +351,32 @@ serial0: serial@385200000 {
 
 			status = "disabled";
 		};
+
+		serial4: serial@385210000 {
+			compatible = "apple,s5l-uart";
+			reg = <0x3 0x85210000 0x0 0x4000>;
+			clocks = <&clkref>, <&clkref>;
+			clock-names = "uart", "clk_uart_baud0";
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 1096 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&ps_uart4>;
+			reg-io-width = <4>;
+
+			status = "disabled";
+		};
+
+		serial5: serial@385214000 {
+			compatible = "apple,s5l-uart";
+			reg = <0x3 0x85214000 0x0 0x4000>;
+			clocks = <&clkref>, <&clkref>;
+			clock-names = "uart", "clk_uart_baud0";
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 1097 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&ps_uart5>;
+			reg-io-width = <4>;
+
+			status = "disabled";
+		};
 	};
 
 	timer {

-- 
2.56.1


