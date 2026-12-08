Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3EA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 23:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ABuHnExb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddfVSDnc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tNCMkk1ND33RcGjjxFeAAKyU71OAaUwRlYL9VuW8Ggk=; b=ABuHnExbJoo+b9pzWA18t+n+MH
	F8ck5N+xA9MerRT9nUQtEMCLh/jGhZ/K0+NXVHEvBw2IbcXTMfPMS6WhdQOFeDIa1hHmvT0wxSAbN
	LKeWMSg3qESk+jNimruUCgPaY6YFVU0lz0t2PjPYY3hadrHa0BYv6Gfz0s8a7wxPWenFCw812JJXE
	p89Z+R98jLwg0oQW/eRdfpMn9+UMQ4Jb9s4QVDHqCDYuIJKWiUxeo4PxuJBJsi7WxmrjkizdxyH9r
	EcV4E4bonAxLhXVwKwmmEi3T3Gmqec898wn87WsTetKhJZxw3MUMu1U4qH8UHq0Nubd6fc82D4RB7
	Hqlk2oew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4sU-0000000AaqN-3qdX;
	Tue, 08 Dec 2026 23:45:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4sU-0000000AaqH-0k1I
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 23:45:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9E5C141693;
	Tue,  8 Dec 2026 23:45:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 451F11F0092B;
	Tue,  8 Dec 2026 23:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773545;
	bh=tNCMkk1ND33RcGjjxFeAAKyU71OAaUwRlYL9VuW8Ggk=;
	h=From:To:Cc:Subject:Date;
	b=ddfVSDncBkQA2owznXzMM1TMbpjXruOSgnnXYzHn1wEDXo0t3hAEnQAbi23NEPTdt
	 2wq53Fo7IwncertjPIk3XdJAVrLlTe6lm83HqA0ly8vcjNg+Og/c8o2tEcM6ao9tKu
	 ujj8RMgQNHS11pZ1RMzPOqErStzABfJI7hureRGdpYo/jxTjJ/ztxS3ESz2m68TMZN
	 AF3KURT6ntWECfvxHh4fqzCKb6YKCYcgM33WXh8ZZb9GJTJ7nU5PoIcsx771CumjBH
	 dGIfGgilMYWvhAqTLtaHGKzj5mgx/Uq0a9heSNlTwEt3DKKCvsf0ReP24IJKcey2WB
	 sTexRBuqU/skw==
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Conor Dooley <conor@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH] arm64: dts: microchip: sparx5: Disable switch nodes by default
Date: Tue,  8 Dec 2026 17:45:39 -0600
Message-ID: <20261208234541.2804592-1-robh@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SoC switch node is incomplete as it is missing an "ethernet-ports" child
node which is required. The node is added by the board level .dtsi files.
Fix the issue by disabling the node by default as disabled nodes don't have
to be complete.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
 arch/arm64/boot/dts/microchip/sparx5.dtsi              | 2 ++
 arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi | 2 ++
 arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/sparx5.dtsi b/arch/arm64/boot/dts/microchip/sparx5.dtsi
index c1fb5f459dd5..53e8d226af6a 100644
--- a/arch/arm64/boot/dts/microchip/sparx5.dtsi
+++ b/arch/arm64/boot/dts/microchip/sparx5.dtsi
@@ -478,6 +478,8 @@ switch: switch@600000000 {
 				     <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH>;
 			resets = <&reset 0>;
 			reset-names = "switch";
+
+			status = "disabled";
 		};
 	};
 };
diff --git a/arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi b/arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi
index e60acc74e822..bf037bc3c355 100644
--- a/arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi
+++ b/arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi
@@ -715,6 +715,8 @@ phy64: ethernet-phy@64 {
 };
 
 &switch {
+	status = "okay";
+
 	ethernet-ports {
 		#address-cells = <1>;
 		#size-cells = <0>;
diff --git a/arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi b/arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi
index 196868898f49..8a5351f4a76f 100644
--- a/arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi
+++ b/arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi
@@ -357,6 +357,8 @@ phy64: ethernet-phy@64 {
 };
 
 &switch {
+	status = "okay";
+
 	ethernet-ports {
 		#address-cells = <1>;
 		#size-cells = <0>;
-- 
2.53.0


