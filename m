Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995A8606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 23:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a+7PEnoh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9JgAOhg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Mk4O3uRVgek4LENBSroBahNTQws81lgoUowHMIkBjes=; b=a+7PEnohn4q8oBB7qU5MX65TJo
	3MUsXRpdaEUEtf+jDQD4jW4V2w9d5Kz33fYn+DTMlYuaN6Y+qn6n6P8AJOoOLdBRBVrapYODx/rZ/
	zPpx1c86As7PSPvGbV3y+7enq8Z5Rn2YedVq5+E5IGFBtcUtqSrQQuQHy5tJvqlfhctd7tni4i9Vj
	iDxMd3eR5cugKZnfcAT6NZCaWpCbgCt5TQk7PhEdxT8qN+vvyeYfXY7d/uzR03F0NrmnEJ110WPO3
	fRCS/gGY4PjRWOHgI2dG7mRabAmVJIKjN23nD6Bq3MGw8cL8ynAFDKbuVieRr8bTCAxH8tByDHdAI
	EcesnLhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4sf-0000000AarZ-2qmS;
	Tue, 08 Dec 2026 23:45:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4sf-0000000AarP-0vmX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 23:45:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 00CC84077A;
	Tue,  8 Dec 2026 23:45:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB4C1F0092B;
	Tue,  8 Dec 2026 23:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773556;
	bh=Mk4O3uRVgek4LENBSroBahNTQws81lgoUowHMIkBjes=;
	h=From:To:Cc:Subject:Date;
	b=m9JgAOhggwdFe0xIa+p4ODSDMo6/qnSIg5c0jIT0xxOWtXr2BsPMQ/XENlKUzq/T2
	 AByiGhqkTY1J+4Ra3pIx655xVLo9HfFe8NmL/zTAh11jm4S6J7HIY6UENE8KcIOOSQ
	 nSDFBZ5/AYA1JaiuRFRBKVPijZga0bDif/i4LTev0OF/Jf/O/pIg6uXH6xhwkBrSzO
	 K+NLFhxtrv/kn2AlOJAG5B7n+JlKxDF/IFWlg5xiPHGQKOJoxShAWfxFqASDxrunfn
	 rlBc0+yGJaNaGt4muePMz0yFyhJAcM14ax/+89gMqJRvC1BqceszOw/1EQqPuqT4Ti
	 SW3dmpbf+/g2g==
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
Subject: [PATCH] arm64: dts: microchip: sparx5: Correct switch "reg-names" entry "devices"
Date: Tue,  8 Dec 2026 17:45:49 -0600
Message-ID: <20261208234549.2804894-1-robh@kernel.org>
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

The 2nd "reg-names" entry should be "devices", not "dev". The driver
doesn't use the names.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
 arch/arm64/boot/dts/microchip/sparx5.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/microchip/sparx5.dtsi b/arch/arm64/boot/dts/microchip/sparx5.dtsi
index 53e8d226af6a..0b8b574d0b61 100644
--- a/arch/arm64/boot/dts/microchip/sparx5.dtsi
+++ b/arch/arm64/boot/dts/microchip/sparx5.dtsi
@@ -471,7 +471,7 @@ switch: switch@600000000 {
 			reg = <0x6 0 0x401000>,
 			      <0x6 0x10004000 0x7fc000>,
 			      <0x6 0x11010000 0xaf0000>;
-			reg-names = "cpu", "dev", "gcb";
+			reg-names = "cpu", "devices", "gcb";
 			interrupt-names = "xtr", "fdma", "ptp";
 			interrupts = <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.0


