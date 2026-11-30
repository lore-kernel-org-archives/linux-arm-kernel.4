Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1073E606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vYuA2apk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SGbPDr7L;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=MjCFQwxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eII4VEZd1DBzTvl/ECZlU9GtaeX0+mdZLvF2NPQgbdw=; b=vYuA2apkDNfHvL
	IDNsT0CvV8UoYvPkHzypA7oRGdxQGcH0W54SbK1gE9rmySZKpfMdjybTgPgrX7/8UeVOjxYrFl/Mj
	QEvmoH30x6b8SsiY9NeFrWLPp0XeZ5PBwOARm6D2lY3NzOt6Wgnn/ml8llxW9jdPiZT1+z6ShwcDI
	9GMRrWBwGDHcj6S/yKpBB7qPDvQkeTtHHWOBLaMT5pCwj5TTnGxIdRyH5tbJgU7VqIntkkmjIovEK
	61ZIDA4OBiOy5RWO6NxZyHm1ngLT2QH7eCBBQxvEuQpSBtcOkb/oKolbtuLjq3DhQPknSSOwq09GA
	jTCLUftD2Ied4iwzPEfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXq2l-00000002oB9-1GUA;
	Mon, 30 Nov 2026 01:18:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXq1h-00000002nYH-0MJd;
	Mon, 30 Nov 2026 01:17:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=eII4VEZd1DBzTvl/ECZlU9GtaeX0+mdZLvF2NPQgbdw=; b=SGbPDr7LjnDYPpSnnJGThl+dTM
	vg5MFLSxxkHpM78WpkERnNSLVPAf790d4Q9SeC31iqo/6sEWA/7rXitJ+bCx/jSiMBeenJciPAUQr
	Szz591yQiiWZ7U77a308biuewuTlwO6Oc0pUfC/Qb/hKGlcu3LA5YiklmpmauJT1gPYT4LJ0Dof/l
	euvlkvHGBjmy/yUDpoH6SZOa2L5NP4y3lHG1YUNG5B2E9z2XhqupcN61aLD76C5gwT8ZtiJPA90so
	MxG3F/WOuInCHRXpQPQ01BgLF7iKF+deC2zkE1wA5DhZoikBXu3R4ld8HsuSYk+e7Mih+Kb/ZVX+p
	CZ7tya/A==;
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXq1Y-00000009Ml5-24Pq;
	Mon, 30 Nov 2026 01:17:50 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5546444BB3;
	Mon, 30 Nov 2026 12:17:24 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796001444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eII4VEZd1DBzTvl/ECZlU9GtaeX0+mdZLvF2NPQgbdw=;
	b=MjCFQwxX1bg/ikXAlyzUEBj/jdqcy5gyIbnnpkF8Ym87fFrIPR0Oq2AKAJcKwDf1jdRHYm
	iTmySSxmKnyV3DVXK3sfOyIzNCog99wboNAlOc1APuFfAYBJmOZ0QGY+hm45Ixl9vBK31I
	bvGL6UnZ6PNN/Ah60zhnHvPG0HV0OcuoCoqbCqr0DbVOYaJjwJ7jihtxvpOmAD2xkbHvn9
	PE510XSTfNUABcblVfv7FwommyFKOFPpqNpfBmXVK4BxFfgQ0djZ2yvhVabQxIRcoYH8cr
	kG3sMgP07Ph1SITtch7QzxJ5TDh0jGOkLZnrua2Dp43yUOZrzZnF+Zk8nln4Mg==
X-GPT-Reason: legitimate; the email is a technical patch submission
	for a Linux kernel (arm64: dts: allwinner) which aligns perfectly
	with the personal/professional mailbox of alastair@d-silva.org;
	the sender domain (d-silva.org) matches the recipient domain, indicating
	a trusted internal or personal communication; there are no phishing
	indicators, no malicious URLs, and the content is a standard technical
	"Signed-off-by" contribution.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 9/9] arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host
Date: Mon, 30 Nov 2026 12:16:23 +1100
Message-ID: <20261130011623.3475209-10-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130011623.3475209-1-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_011748_854333_174AC627 
X-CRM114-Status: GOOD (  10.29  )
X-Spam-Score: -0.2 (/)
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

Enable usbphy, ehci1, and ohci1 for the onboard USB Wi-Fi/BT bus on the
Radxa Cubie A7Z.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../boot/dts/allwinner/sun60i-a733-cubie-a7z.dts     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 049e6b67c23a..b5dd25981a5f 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -102,6 +102,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -117,6 +121,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	/* VCC-IO */
 	vcc-pb-supply = <&reg_swout2>;
@@ -347,3 +355,7 @@ &uart0 {
 	pinctrl-0 = <&uart0_pb_pins>;
 	status = "okay";
 };
+
+&usbphy {
+	status = "okay";
+};
-- 
2.53.0


