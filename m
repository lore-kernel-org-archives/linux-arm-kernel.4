Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2037C606A335
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4AwyBhJj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdD/oXTJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tbi2vc3SqSMDLHCg8Te6QgtUp7KZltcKCj3PZMnxid8=; b=4AwyBhJjAD7cY6
	/Vkodik66XJIPwS9SDy5GCWNL4lMUDStb61sLXCDQltGUkWEqY6QT3K3fBA9GWnqVzxTwtJcItcGh
	fT8dBpkNUyegc+PeczFDiZclrBjkHECvTVOtO5rc9Oe14DH996+7UHFP0O4fMCBNTTuINEsJeJEet
	B90ZHVqbaBEFmdGZKszYSV5BtA5to2xG0GaS91sY8S1mQhbVhYipBuEgf2bQoBxQK5aDLhhidJ766
	1+GCJ/zKuwTtu6Ar52MyQ6rxv8LYpnq/y15+T71wYslWfFSJFdftM+6IIH4cCLN/KKaFrG//ieCb1
	RJ8y42zc8ANG09795ivw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUIQ-00000000aiN-0DAF;
	Fri, 04 Dec 2026 14:29:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUHj-00000000aAB-0rnV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:29:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2CA260E67
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 14:29:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 191A51F0092C;
	Fri,  4 Dec 2026 14:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394554;
	bh=Tbi2vc3SqSMDLHCg8Te6QgtUp7KZltcKCj3PZMnxid8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SdD/oXTJ/cW+xwYDlKpeo+x2aGG3RUHylHQ6b0gCwiHQW8vod7J5FNjGZEpcw3VB9
	 iUzMXJnkMJPGcyKAcVqrJ0mheE/d+I3nlWotmqmLJEuBBw7SHI9v6/3VUMSfIvL3JJ
	 2RinCSVud+8Cc0x2xY9WxFmq7ZyiJknLhvQluFX2jUbK7uTlVyq0EpLgRp1POgSTh5
	 O4vCXf0rAycSYeLj53aGwjP2uxc4Rxia21PAeCIKB8QOHKnAk+U4GG8s5ZGxRazmpC
	 BLTl4ozK/2ajrRoPqhL1E71XOUMRlXHdt+y3AQbtXRQNrYJAERMaJHP4QBBBjgxY1v
	 MVuu6ahXMskjw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:58 +0100
Subject: [PATCH v2 14/20] ARM: dts: nomadik: Correct the camera I2C unit
 address
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-14-989e676de581@kernel.org>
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

The camera node has reg = <0x10>. Match its node name to that address
to fix the I2C bus warning exposed by the controller node rename.
Found with W=1 CHECK_DTBS=1.

Fixes: 09e02f4d1d3b ("ARM: nomadik: add I2C devices to the device tree")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi b/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi
index b90c15352c13..b7c3bb5717dd 100644
--- a/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi
+++ b/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi
@@ -728,7 +728,7 @@ i2c1 {
 		pinctrl-names = "default";
 		pinctrl-0 = <&i2c1_default_mux>, <&i2c1_default_mode>;
 
-		camera@2d {
+		camera@10 {
 			   compatible = "st,camera";
 			   reg = <0x10>;
 		};

-- 
2.56.1


