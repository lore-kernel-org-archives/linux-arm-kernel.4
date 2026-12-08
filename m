Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C89606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JSRqcR2b;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEI+lncy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Xfn+PWC+KRcPDJAoUiLLplRiNFGqHVM6EudUzYIBfG4=; b=JSRqcR2bMBJgy6THhdylSJA1nO
	1ABRgS6GkGvQHLU3jTlleNJS1WlDYOo73Gl/FY6hprC83e2tbYYX/AIbKAzmmdLwAoUpaRR5+34OY
	uAdNWxOFX0B1w/F/BQN1pqWxGXpoIVXTAL1g9tSIaLsA8Sy+wru1NJHpogyvqkWU2GavvuH704CjE
	Jp6ZJQBpgPoQ/+IDp+2OdLdVYneCT12YjvcFza5VP0sMRDzZQpb+P9Nqc6G4JP2OkQabf9XDWvs/1
	2zapUZuASiNMmJji9SfHaiZ0IfPP+XodJhlIPAcfAMqOXQNoSw2sMqztM9RQzo6BnfFSR6fLuP2QI
	QlM117eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2if-0000000APuO-0TXO;
	Tue, 08 Dec 2026 21:27:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2iZ-0000000APuA-40qL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 21:27:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 59AB444D48;
	Tue,  8 Dec 2026 21:27:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1DBE1F0092B;
	Tue,  8 Dec 2026 21:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765243;
	bh=Xfn+PWC+KRcPDJAoUiLLplRiNFGqHVM6EudUzYIBfG4=;
	h=From:To:Cc:Subject:Date;
	b=XEI+lncys7LL5iWPcY4QWtmaGlSXHO4wjFEKT5vtYqQ5Y9Y4o53UYd4XVzDHpDg8H
	 4pETyf389JAOgSpt7TuE3F7vqff4upZd5ld4i0jNZ3yv3v1elmu0biXAGY2EG3W8Mg
	 WHcrOzoSquuwvvOv+e0pNBdUvPzdaniEjHZ2DPPvoCtfQxAyPhrsSOyj1xITe4N5OM
	 nekoTU0UWceDCqIfSbG3+4GrZokHoAk2Q8vauoHJVma1HT5C4AbvQycKvPRzVRI0WL
	 W/6jt7YR/MIbYrSZUhpKEhjWIra9wk4gnpm9LY58dQ1W1pXRv4erBio5Nz+vvs/yYJ
	 bPJ08qcbC1yXw==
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
Subject: [PATCH] arm64: dts: microchip: sparx5: Fix spi-mux mux control
Date: Tue,  8 Dec 2026 15:27:14 -0600
Message-ID: <20261208212715.2577794-1-robh@kernel.org>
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

The "mux" provider for spi-mux mux-controls has 0 arg cells, so drop the
erroneous 0 cell.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
 arch/arm64/boot/dts/microchip/sparx5_pcb125.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/microchip/sparx5_pcb125.dts b/arch/arm64/boot/dts/microchip/sparx5_pcb125.dts
index dbf8c1d48a02..7919b41b020a 100644
--- a/arch/arm64/boot/dts/microchip/sparx5_pcb125.dts
+++ b/arch/arm64/boot/dts/microchip/sparx5_pcb125.dts
@@ -55,7 +55,7 @@ flash@9 {
 	};
 	spi@1 {
 		compatible = "spi-mux";
-		mux-controls = <&mux 0>;
+		mux-controls = <&mux>;
 		#address-cells = <1>;
 		#size-cells = <0>;
 		reg = <1>; /* CS1 */
-- 
2.53.0


