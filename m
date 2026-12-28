Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E352B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 17:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fYnI5fvl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKINBemT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m3KN2gYczL8irLiCMh6vJsjTjWmr+nTb0Wgr/D32biY=; b=fYnI5fvlJ4xeLI3NOuQVF8BheY
	tyhg2RFXnEJNqrWB+FlS9tyq0uA8iLju94Uq16XxEUYrrRooYyOxgQMAKJjzmN5GqFxZlAxveC+R8
	5W0yI9E4evkHDfs5S+/v4BZmFpLFeC7YDQJmDuEiY7QOw3rcir/ogXX8mtEwAuq6DKCoGOhF7mFbJ
	idGwVSOdqUgpb+I7PLBZa2/Ew5yCAPmneAvfz9ni0s38P2hkI3XSxbJZL7XNfMRDPE1QmtJS0PlRV
	lDEEaJamJmusS3plSNPJQsr3zeMilW8JHJ8peTnKH7F6s3Q6a0zjMi6PqexNtycA32en2zwhGVudp
	AMgWh6DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEYr-00000002el5-3wx8;
	Mon, 28 Dec 2026 17:31:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEXX-00000002dYn-0rxD;
	Mon, 28 Dec 2026 17:29:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB76A42E91;
	Mon, 28 Dec 2026 17:29:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798478982;
	b=JH1c+0TMyJsOJw0TyO3TCnoakGewhKTxSjoOjW1JtXV0cF0TMeillTfqKgDr89U8AopB
	 XfgM8m0SNYLqjbU0/CWbaEF0QeUTQOhio+ny3w2AYet155be1RWSzQnRzbwfd7fsjQQHF
	 bk71f6awMPZ7M/IuqoiLPvJzy5g4NxQMEBpm4ChkTsnwuvjYX2895EkYmwuzaa0dQt3bo
	 nKNwUcbhKJDc9nAcb8EpL5SJVXE3nWLZP1clnrwPvhwrfJ7FIyHgutK/3R5WBWCR3ylOR
	 aWwVGAyTJeMejCyaYKR2alemoTzdJ1SbGtu1/sfF2JhvgVVYc5yJsTG4TYDJ3YPoJ9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m3KN2gYczL8irLiCMh6vJsjTjWmr+nTb0Wgr/D32biY=;
	b=RUf/E/iBvLD0GTjp9k6V0SmXggJl0MCYrKgMngCiGc2owCNJksq77Q7rYGi7R7ReIQxm
	 LCUEyQjH9Aj6vN7O+ga/JUgHBJELWcf0652LMfOfRSd/KFgjkjSvNyzFVoYVDnPd/tiuP
	 YsxYl4nQYj79vRj2bk8Tf36mYN+j1/Y2Nlm2/UAbRVruh4rC3NHPwklp3vERDLl+2GSrT
	 ioyCOZQ/SYPfFTbVgC8N26fHTHvtFKsXnxU+T7ruJcU5matTDDPwO0U/bgRBwAWnOHtLi
	 UTwqwX34wfEL1k6ryYolK4ggvEPxd+3GKfRhVNTDsIq4/84wfA26JICAIz3NKd8Cf5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 43CE31F000E8;
	Mon, 28 Dec 2026 17:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478982;
	bh=m3KN2gYczL8irLiCMh6vJsjTjWmr+nTb0Wgr/D32biY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DKINBemTK02nl7mAXA2vnnaLSyEwRF15XqHQOrFisoEOqoKPRw+iWctAGIFbnnSim
	 wF3ZIzzspOoER9+uII719y21kiOdFUswmy4ECO5+jbEq81s4K0+VC1DbARcy9lJAfH
	 UPnGCIaWRhUCbKvKF2qVxM/DCq41xuAAbmba8r4cltUQJVTMWN0C1x+28F0ZCLCvbT
	 GpOs8eN/nqQVTUKrZUifKljsJujoZgr36fI/MBHwyU/+wvKPsHNyHrrxJVh1icq0ip
	 2qAKJjxxQT0pHy68Wgl8zwcK0zajQQCyWi3thNRdbS4Qc1T9Izsztowsn5QJjaauVP
	 kej9vlkj6MgLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C76085843A;
	Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:48 +0100
Subject: [PATCH v7 11/11] arm64: dts: amlogic: Add HDMI TX PHY node for GXL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-11-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1255;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=Pc6fMck9yDqNMxgtKul9pGc+vBRYKQLUppdHyaBjVFA=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnFrPaOGs9cef+3goeE2Pvpb5YW2BWrdyxda0vIVz/
 rCu5wrpKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACaypJ3hn1XrR5HYtYxmO79O
 MLJ3KGn4W7uIufGsjUBQvNYCAcNYCUaG4/PUPPrvPxB59SOkly08r/+aVXqmypU/x4W8xNfM2r+
 fGQA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the HDMI TX PHY as a child of the HHI system controller, with
the amlogic,meson-gxl-hdmi-tx-phy compatible and reference
it from the HDMI TX node through "phys".

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index 59e7c6bb31e5..d3009e0bb84e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -328,6 +328,7 @@ &hdmi_tx {
 		 <&clkc CLKID_GCLK_VENCI_INT0>;
 	clock-names = "isfr", "iahb", "venci";
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
+	phys = <&hdmi_tx_phy>;
 
 	assigned-clocks = <&clkc CLKID_HDMI_SEL>,
 			  <&clkc CLKID_HDMI>;
@@ -336,12 +337,21 @@ &hdmi_tx {
 };
 
 &sysctrl {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
 	clkc: clock-controller {
 		compatible = "amlogic,gxl-clkc";
 		#clock-cells = <1>;
 		clocks = <&xtal>;
 		clock-names = "xtal";
 	};
+
+	hdmi_tx_phy: hdmi-phy@3a0 {
+		compatible = "amlogic,meson-gxl-hdmi-tx-phy";
+		reg = <0x3a0 0x18>;
+		#phy-cells = <0>;
+	};
 };
 
 &hwrng {

-- 
2.56.1



