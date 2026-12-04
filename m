Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737EC606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xamcHOwq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1Ht4hcs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OmYvrk70HOhmdcTLj1sUQ7ohQ8C0dQzLT9pRzuSGOAU=; b=xamcHOwqEVSIcn
	W3afwa4rwXtSJYKDLjKvy7bIiASeGfewCxkfqZL9zCe8rWp71yUj+9+xczICgSamB/J6GwP2NJdl8
	PzmAG/p/SP0PsJ+6v6gU1P/CI/GPSSe9OZ/ZzRFigl4QE1LVRmNbi+lKjegZO5iXzW48rIiZ/Zm/9
	cf29WZewZJdmuFlC3AusM7XOvDjsBjcm7MrtYQyyPJl2PAdDc9BiQ0CJvxA/E4nMW3DtzcHgId21G
	e0LV7tPLLwk65w50a5CoVHfgnSoXds3uS1kVeFYlw6MGPaefY4qU61xoCQQWP8JFtf6ePkQz17t1T
	9IFST9oenkATm+BP+cug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUJG-00000000bFW-27Ql;
	Fri, 04 Dec 2026 14:30:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUHu-00000000aK2-1c5H
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:29:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D33D06302E
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 14:29:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4057F1F00935;
	Fri,  4 Dec 2026 14:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394565;
	bh=OmYvrk70HOhmdcTLj1sUQ7ohQ8C0dQzLT9pRzuSGOAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a1Ht4hcs+9MiYKdJLRA1+QxpwD7Dk3p5gy+7uBqVfHDk/WGVCjEjrtI7WMh2Cxn/c
	 HS+q9vIwXcHA3ELlCpMia6k44USBBJ2CoCKngfZXc1OSjtWenp2KHEjjVXhWRThHjF
	 2Vtv038gqaGuOpDS5P19s1LkBYsFVayxmP54KIJYWqhGbyGI2ZbOvLNhrHIb2zbKcl
	 VuRec61QAQ/AFc045aAEj/Lfq8uBThy17hCB+LTTA9VW2de47nF02EwA08LpZkHv1E
	 01Li99rUkmUmtFjiDf0GtKk6wJhjOjknRU9F7wDzBV+WHaWRloO/3/a2uaN3hVgwus
	 Y4f8IQsi1vOBQ==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:29:04 +0100
Subject: [PATCH v2 20/20] ARM: dts: ux500: Connect the AB8500 ULP PLL
 supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-20-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Connect the AB8500 clock controller to its VintCore12 regulator. The
ULP PLL draws power from this rail regardless of which board uses the
PMIC, so describe the connection in the common AB8500 include.

Codex assisted with the device tree update.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-ab8500.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/st/ste-ab8500.dtsi b/arch/arm/boot/dts/st/ste-ab8500.dtsi
index 03cee37ae478..30c3870c6cea 100644
--- a/arch/arm/boot/dts/st/ste-ab8500.dtsi
+++ b/arch/arm/boot/dts/st/ste-ab8500.dtsi
@@ -34,6 +34,7 @@ ab8500 {
 				ab8500_clock: clock-controller {
 					compatible = "stericsson,ab8500-clk";
 					#clock-cells = <1>;
+					vintcore-supply = <&ab8500_ldo_intcore_reg>;
 				};
 
 				ab8500_gpio: gpio {

-- 
2.56.1


