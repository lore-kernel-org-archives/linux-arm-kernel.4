Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E2D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 22:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GQ0Ep0/u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbw11c8Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WcHiidAQPgcpCgRMQ5Nrq+LpolHoss9hZG0QdvSgG9A=; b=GQ0Ep0/uTWDunysa8xxoJuvGiM
	VT3eQbxRZ62aRlhDMj1cHjQtt/PgKnvip+seYnvON3I+FazjEDkXZ8IrK1LB/uYamhY7UDrcGYpke
	Sy76qQrHQmH8z6EMLewlX3EHtIFM0GH12CjJaecu1+O7sI8tTYgutlUh2+UbJz8D8gEHwluTRDfF0
	lb/Fo+MBjAbDKSvC0Y6GNcCJQaEmL7NxSjtg1MgysWXa27fsTNQd57Ivs8sra+bUSDcZelqkKxjvp
	XMOpW1JDT5o3lcTYEIfhi+kYcRGExsWKTV28Uk2R4KRx1ZU9YyqcnRw9Kt/nUqzM7ijovD8qMDZ/w
	rnj6+3iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxcV-00000002uc8-0NHx;
	Sat, 05 Dec 2026 21:48:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxcT-00000002ubX-3TjE;
	Sat, 05 Dec 2026 21:48:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 32EB7418DB;
	Sat,  5 Dec 2026 21:48:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796507317;
	b=T2lN8vT3EzjgboOisexsyu+p7ZU0PGEWSnSKJqJO2acSsCMtdBT0OpGno3Z4DHULsKFq
	 WC61t+pUtYL7xL34LUiMK9NMR/iZerWLIj9rQxUhY5VOirbrKIi5NjNMX8SsR/yDIi4U+
	 KyR/EX7lhSHWTPiXw3ggGJCBHiS3r8XPFCxVamhq0XsSCckSIqH4CaX8VOO7vgz8bdazK
	 cwI4csj/8fmsn/m7E2lPIt5PArvDihmjagcdNrVNewC4JQpWZCNMy2eZnbX9xq7hMaqIE
	 qMUQjvGtpZ8x8BqRR8/qC2mnPKgUChTe3OA+pyDsMrAEjUmABIgFfxuS6SXDRW9Qsxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796507317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WcHiidAQPgcpCgRMQ5Nrq+LpolHoss9hZG0QdvSgG9A=;
	b=BgR7Rc9HBkonXnpx91Sfj7ZBlwrANyTRZv/wcN5/1hmLfZRurB9TJsoBuXlbSSQ+vWWu
	 6aD7rU2P4iBOo/5AgVbhLdVJ7ac+lzSZX9F4pvHPLyNbVWC3eRxnuMRdKZo7BF4Z6qSqZ
	 fxVFn8muIAaoyD796eHlnPzEyGqg18QU+G/85onfQqIVCPVmn/5lydRUyYa0VTyCBRACu
	 FUPAAx85FSnK7OUP1JJbK1P5x8AlEY8JBN5T6H3TGXL91d6f1YGF4jw9Jl+Yx3vQgkBS8
	 BOZyuYigJiyNQUMioTeXsQbfSUYOCJEJQYjgK8sY/O8XC6Wr/dsKDnl4TVMWj9J6Hfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 932AA1F00936;
	Sat,  5 Dec 2026 21:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507317;
	bh=WcHiidAQPgcpCgRMQ5Nrq+LpolHoss9hZG0QdvSgG9A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gbw11c8YYy/GFGxMUVEPIqSyqHpdR8H51xnRH4QT4G0ykbNEeHHcNtI9fIfOd1qAh
	 zjBE/dK8xGS1BbGYHTMDOKu+oatsehcDOjS4bt+yMvuPh/2v4Kg+0WoJBcyD27CL1l
	 XO6qGyF+yG3ELp55mYPrdzLtJHnKdTeFoSBCmtSu1JtYCZQi4DT3c593LWpOSzF47c
	 93zLAE1QcuKYbTcgEtx+VifnGwLX6HWreHXLfCBBNNE9IirPGgKn0sFlA3U1m5qjqT
	 dqvs/WYnM3flegxCGcx+SgANqBMsdYLAXS35Hequ+XrET5yQRMzy1MTmHHnmipIr18
	 eKn11CTdCx5fw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F40E504C2;
	Sat,  5 Dec 2026 21:48:36 +0000 (UTC)
From: Sylvain LE FLOCH via B4 Relay <devnull+vantom.protonmail.ch@kernel.org>
Date: Sat, 05 Dec 2026 22:45:34 +0100
Subject: [PATCH 1/2] arm64: dts: rockchip: Enable PCIe for the M.2 slot on
 NanoPi Zero2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-zero2-dts-v1-1-eb08c4eb5ab3@protonmail.ch>
References: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
In-Reply-To: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Sylvain LE FLOCH <vantom@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796507315; l=1592;
 i=vantom@protonmail.ch; s=20261205; h=from:subject:message-id;
 bh=K6J8fs9x+pIe7kRyTz5GwPQlQsbxH1SMGSKMVrKy2Cw=;
 b=4ondFVEHYvFBKQrmy3F41ZVEZbJcpbQ250RH5A+6k2dGTaTAGkwklSskv4KXAKe3cDqPzJuF7
 1qoHmSV8Dg3B27sJuK9h2P//Lfcr3qk0VPdow+GYacDBUjAKrrPlREK
X-Developer-Key: i=vantom@protonmail.ch; a=ed25519;
 pk=ORBr5XNfveJmgl+kBwhJe88MWmutg2SXHQM+1fWxdMk=
X-Endpoint-Received: by B4 Relay for vantom@protonmail.ch/20261205 with
 auth_id=1756
X-Original-From: Sylvain LE FLOCH <vantom@protonmail.ch>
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
Reply-To: vantom@protonmail.ch
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sylvain LE FLOCH <vantom@protonmail.ch>

The NanoPi Zero2 has an M.2 Key-E 2230 slot for Wi-Fi/Bluetooth cards,
wired to the RK3528's PCIe 2.1 x1 controller through the combo PHY, on
the PCIe pins of mux 1: CLKREQ# GPIO1_A0, WAKE# GPIO1_A1 and PERST#
GPIO1_A2.

Enable the combo PHY and the PCIe controller with the pciem1_pins group,
PERST# driven as a GPIO, and the slot powered from vcc_3v3, as on the
Radxa E20C, which uses the same pins.

Tested on two boards: with an empty slot, the controller probes and
reports that no device is found; with a Realtek RTL8822CE card, the link
comes up at 2.5 GT/s x1, the card's limit, and rtw88_8822ce brings up
its Wi-Fi.

Signed-off-by: Sylvain LE FLOCH <vantom@protonmail.ch>
---
 arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts
index 05ae03622e85..2e43f1f4c2f3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts
@@ -45,12 +45,24 @@ usb2_host_5v: regulator-5v0-usb2-host {
 	};
 };
 
+&combphy {
+	status = "okay";
+};
+
 &led1 {
 	default-state = "on";
 	function = LED_FUNCTION_STATUS;
 	linux,default-trigger = "default-on";
 };
 
+&pcie {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pciem1_pins>;
+	reset-gpios = <&gpio1 RK_PA2 GPIO_ACTIVE_HIGH>;
+	vpcie3v3-supply = <&vcc_3v3>;
+	status = "okay";
+};
+
 &pinctrl {
 	usb {
 		usb20_host1_pwren: usb20-host1-pwren {

-- 
2.53.0



