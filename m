Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18836606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mm5OEDVe;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=yG2zQwCC;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=As/V6NS6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CYlseyBwc3Pc58lG39SOeZH9nuYAnxN1x7qIa4uUXSU=; b=Mm5OEDVebpP+3f
	FSnreUB8KDiuxT8XXuEQMP7Vt7TBOKYqaVjzIIu/ANnYf+x0djLJ2Hi6MRCcVK/vtLHIM5xZu3S90
	pz4reasMnYoK/XsPd8cM+ouCjHbH8ovitAddqGZK64Yj0SEjK2jZPdsNSyxEWmeoBNY4kh8g044Jk
	mN6Pp5XNXceHbZwrL0PWWM6OUmt7/E/w7azkpqUQ/vGm8szrYT3Xit9oVywf1JgcmNid6EfM71y8X
	DZsDQRSI4qYE5bprIhWoW/GzNz7epVYxwaG1Eg9v6BYnxSF4tYyHomFWGx+vsF4AQ9GPWjmntwAGy
	zzjZFnxAUhZ77yU38XLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQk3-00000001Gul-0via;
	Sat, 28 Nov 2026 22:17:59 +0000
Received: from smtp.forwardemail.net ([149.28.215.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQjZ-00000001Gf6-0vkD
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:17:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-e1b5cab7be; t=1795904248;
 bh=CYlseyBwc3Pc58lG39SOeZH9nuYAnxN1x7qIa4uUXSU=;
 b=yG2zQwCCDqvq+vCrRoasMMRnb8SzoyxTn3Rj5sL9+g0G63orr9gQaA16MhJW+jr8fRWJdh2Ma
 6DA9RV0rXaVYIe4Pn+Z8OHMlEQurZjEl7HBDkgi4T7Mv9rQHxEYehugn7QVisyFqGheFZezEiOn
 O5QcpKPxqaOCyNbMXw5kywYPuWrn2W/H81Ezl/hI2kaCqpn//L6tF2Tkv2bZH4GJxnHg3N7nuPj
 DUl2GDhAjjNjdxzXUi07LXDyMxYOSLapg7dDN+6EHXoDMdNCY1HpNpgRfDepJd5aKCN59Dkfk6Y
 YtUaSPJGwysajFaRDmsMh2zoNJakwSxWpc+iacb7RA0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1795904248;
 bh=CYlseyBwc3Pc58lG39SOeZH9nuYAnxN1x7qIa4uUXSU=;
 b=As/V6NS6U2DJS0H3AZchEFmAiBaSGsDJewcOzOVE9FRduQ+EglCX9cYMVxgpWQEL2WD75LXym
 +3jdIXi9SYlTSILR3x0iLYBPmH/iH9iYSLKu+NYCME8pZc9CKisBpD2omjFo6TgjjDSvC6gdSZC
 TTLN2IlUWE+8nQZgfjlgm34=
CFBL-Feedback-ID: 6b0b52f3265b4cf8ece3f84e:54c662e6e1eb3ae6da9780bd26a85bc5
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0b52f3265b4cf8ece3f84e
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.39
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Jonas Karlman <jonas@kwiboo.se>
To: Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jonas Karlman <jonas@kwiboo.se>
Subject: [PATCH 3/3] ARM: dts: rockchip: Enable OTP controller for RK3506
Date: Sat, 28 Nov 2026 22:17:12 +0000
Message-ID: <20261128221713.47445-4-jonas@kwiboo.se>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128221713.47445-1-jonas@kwiboo.se>
References: <20261128221713.47445-1-jonas@kwiboo.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_141729_287900_07593896 
X-CRM114-Status: UNSURE (   8.39  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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

Enable the One Time Programmable Controller (OTPC) in RK3506 and add
an initial nvmem fixed layout.

Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
---
 arch/arm/boot/dts/rockchip/rk3506.dtsi | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/arch/arm/boot/dts/rockchip/rk3506.dtsi b/arch/arm/boot/dts/rockchip/rk3506.dtsi
index 6e4d735bd32f..9972a58b5fd3 100644
--- a/arch/arm/boot/dts/rockchip/rk3506.dtsi
+++ b/arch/arm/boot/dts/rockchip/rk3506.dtsi
@@ -500,6 +500,49 @@ saradc: adc@ff4e8000 {
 			status = "disabled";
 		};
 
+		otp: efuse@ff4f0000 {
+			compatible = "rockchip,rk3506-otp";
+			reg = <0xff4f0000 0x4000>;
+			clocks = <&cru CLK_USER_OTPC_NS>, <&cru PCLK_OTPC_NS>,
+				 <&cru CLK_SBPI_OTPC_NS>;
+			clock-names = "otp", "apb_pclk", "sbpi";
+			resets = <&cru SRST_USER_OTPC_NS>, <&cru SRST_P_OTPC_NS>,
+				 <&cru SRST_SBPI_OTPC_NS>;
+			reset-names = "otp", "apb", "sbpi";
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				cpu_code: cpu-code@2 {
+					reg = <0x02 0x2>;
+				};
+
+				otp_cpu_version: cpu-version@5 {
+					reg = <0x05 0x1>;
+					bits = <3 3>;
+				};
+
+				otp_id: id@a {
+					reg = <0x0a 0x10>;
+				};
+
+				cpu_leakage: cpu-leakage@1e {
+					reg = <0x1e 0x1>;
+				};
+
+				logic_leakage: logic-leakage@1f {
+					reg = <0x1f 0x1>;
+				};
+
+				tsadc_trim: tsadc-trim@20 {
+					reg = <0x20 0x2>;
+					bits = <0 10>;
+				};
+			};
+		};
+
 		gic: interrupt-controller@ff581000 {
 			compatible = "arm,gic-400";
 			reg = <0xff581000 0x1000>,
-- 
2.56.1


