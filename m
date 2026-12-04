Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C4F606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cjrjC6S1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCQgryPR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=klz0ua7T6gOS3jTSOaOt3eR/Zr0NsCWeM1Q/VVaJnPE=; b=cjrjC6S1b/mJt3
	f5GKRPyk93FxHLRIUAlyxP224Cl7+0iBxQOioQSji6nuXSEmk8KZ2QqjT50JXh9GYdc60M7XBywB0
	Lr00ixgXC21CqbLUeoZ2QC/wOfWdHrbThuvLTX+gupcEEVtAhvPMoCgihv2pNrloU1CX76AGIvsdx
	yEfnpkrOdocPjL6n4hDuCnNGFx7LdbNV6qkF2ToClEJkmko/nuBRL0lbPSMSvb/On65eIEN/zBe78
	UBu+cO650PHuhC7Eio7qa0nXViEAdXG0Kp7bVXdjKWTFKR/qukDFSR6woCh6Hu5O+gz24NCESbRmN
	tmpCHTVroFCI7gf7juLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUIK-00000000aWr-1kIW;
	Fri, 04 Dec 2026 14:29:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUHU-00000000a4u-1rVS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:29:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3756040AD4
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 14:29:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC2481F00933;
	Fri,  4 Dec 2026 14:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394540;
	bh=klz0ua7T6gOS3jTSOaOt3eR/Zr0NsCWeM1Q/VVaJnPE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GCQgryPRCVkCejH0OsE0CQMiM6VvZpXV6/PNQa+lzEQjqh6VLAoWacpOWM9wZ8Dv9
	 bqYBt62iKzCh/36r7I1WeCHXsJycfqYM7mLQLeRLPTHG+qgotge+6MtAyhD94JJR/y
	 M8YFgNfAmZhK3c8T1bwp9jAO6neNbZc9N4BtjVECnongphCPhuWhhwgBuFpj+Gq6JS
	 3BRcEbSZU/+NIRb1p0Az07nTEkLOWv0Z7tAvcr+3g2bZcXqvYGMZrTNOL1BBB3hz27
	 4tj4hDXgcXHjbCIC/GhpFGZTXlRr7s5NmEd6pZB+kwmKhH52HKv4tLLFy/k1iyQvYG
	 bGKbPCNli1xAw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:50 +0100
Subject: [PATCH v2 06/20] ARM: dts: ux500: Correct STUIB magnetometer
 supply names
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-6-989e676de581@kernel.org>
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

The AK8974 driver and binding use avdd and dvdd for the analog and
digital supplies. Name the STUIB supplies accordingly so the driver
can request them. Found with CHECK_DTBS=1.

Fixes: df44ad87abcb ("ARM: ux500: add the sensors to the STUIB board")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-href-stuib.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-href-stuib.dtsi b/arch/arm/boot/dts/st/ste-href-stuib.dtsi
index 729e7e1fbfa7..a7a7146980bd 100644
--- a/arch/arm/boot/dts/st/ste-href-stuib.dtsi
+++ b/arch/arm/boot/dts/st/ste-href-stuib.dtsi
@@ -91,8 +91,8 @@ ak8974@f {
 				/* Magnetometer */
 				compatible = "asahi-kasei,ak8974";
 				reg = <0x0f>;
-				vdd-supply = <&ab8500_ldo_aux1_reg>;
-				vddio-supply = <&buck_vio18>;
+				avdd-supply = <&ab8500_ldo_aux1_reg>;
+				dvdd-supply = <&buck_vio18>;
 				pinctrl-names = "default";
 				pinctrl-0 = <&magneto_stuib_mode>;
 				interrupt-parent = <&gpio1>;

-- 
2.56.1


