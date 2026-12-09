Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D300606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 03:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EcFWfWfi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpAS077e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WdV8ibcOxDS2xRqqFqxqi5pJmR0bxstfycXiTwi461c=; b=EcFWfWfidcBuQo7HMONg4x1Ln1
	BRUCXMtiX2gZyfzPbLc6frxY8ihrQ7emmrnHkTGg6VxzAB7LwX1XII4o/bcC85gXRkiT62IdO+cza
	F+l/AMZFEbiWKK++mYeY/BrthCy1P0ed82dBx8t5GbP2IACmMm5pZoV0apvrdYw67B6OfzlvdNN8T
	a1f8YIpMroU2trRAKcHdt3OJ5z9hs9/6VpnogTE0RWQgAvwQv7bli7PADSNrxmqjufmeJTtd/YuTd
	pU49Kh5w472Bca82jDgIWtt6Ho8s8BLL/LGW4BiZWILgLSFF10hEcSvPLqZ85dwsvbtTiCmqXBSXV
	SbybO99A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8hB-0000000Ao8P-3QTY;
	Wed, 09 Dec 2026 03:50:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8h7-0000000Ao82-2LOw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 03:50:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69940601FA;
	Wed,  9 Dec 2026 03:50:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796788216;
	b=pZAjxDMem9buCO8MR/VfCH70OiGJ4H80w7bSAmciqnzFh6wfLPUyNnQZdTYzD3UYMmWm
	 YlOxdlgera1E9XrOS3oX3EiyBR8BzRCtLxzG2C5MuuGqzgEEY4Su3gh1yZqvm5ogBN22y
	 /8/Bx6kkgTxGMUaJsE+03waGB9YIlCTH/HhNp0qropBKLe7igC20klSYsPuvSVzUcU5F8
	 K3JZiJ4vCiGvQqqRLLefGbitexlSpGTi79zxNrMyX9tgZ3q9nfoGRx0oGoSDfV0cgMgLB
	 QUOvLOCCs0Dam2pkD3Jc/2zb7ad+X2kE1FHgyNk7c/J9XEgFtOrqnB+Tc4IwPB23k5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796788216;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WdV8ibcOxDS2xRqqFqxqi5pJmR0bxstfycXiTwi461c=;
	b=riK8UsHSNrmSMOga/yKOwjMh+SEtltCtWYnCpjxY7F+qlsB+Y8xBMQCT512cQ9LqqWDn
	 iBL8upbh8NKwgIKNMjP6/lOMhgnhUObJ2i3bu/fZhl5WXUj0inZgwatVNes2F2Iss16hm
	 2qEWi7cELQ2X2RK9KPkioeLz9/3LHskgjtlkHdOlac1HeSKwGvSonutXE7rxc+snba6JB
	 qHAU7NdxwFkJZY244KzANTh6cEOG/eLAik0BGEIetUkrWZRlmNcsd2t/teAVSS/UR5Hs6
	 z6ob15s0CTf8k+WPlp/J1R+/Zehko2twJPD3c+XWWbQu7ZTLW9D4b4Ay4/JhxzNG40Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A217E1F0092B;
	Wed,  9 Dec 2026 03:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796788216;
	bh=WdV8ibcOxDS2xRqqFqxqi5pJmR0bxstfycXiTwi461c=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YpAS077eOcraV8ZFqDrLwi3n7IZq/ztkFtjHKq+AOAvfzluEbFnBhxcGLxxEvdssJ
	 a5xmMlEGbRl+g9ephH59m9m4qVcey+b3yCzGQfMlxDsrjeQMA0ZwLz7dOFtEQJTytb
	 u61XI0sQI28q7bBe3UuqcqHTVskt0uDiViWPoEoxtmkvxy26XTCAvhzAavjHUXAn/h
	 pRVgsdczrkmxld7LU+Rpuz1fBZoHpycjmeIKgruvGxOmjXCHNmyz5sbbbuZPSgJTZv
	 LNj1jlh/0xTq2H77Rq8eOMkdQ/xmVNjYHhSRcpOE1m8w5UayNbRbgOJW5g/b0zkb1N
	 yyuEcOzdHDB1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02C24516D9;
	Wed,  9 Dec 2026 03:50:15 +0000 (UTC)
From: Myria Sarvay via B4 Relay <devnull+myrialsarvay.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 14:50:13 +1100
Subject: [PATCH] arm64: dts: apple: t8112-j473: Add wlan/bt PCIe device
 nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-m2-mac-mini-wifi-v1-1-6a2e0c0e7783@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf4XM2hHa+ORXDIsyDDLGAnaKmhD+3
 SouT3LuuTMoB2GFMpsh8FNUhj6B2WRAneuvjNIkBlvYg7HFCb1F7wi99IIvaQWNseddTeeCbAt
 pNgZu5f1LXqqVdapvTPHb+RuBH1P6iqsGtVNGGryXWGZOXSe5G8c7ow6UNxGP2z1Uy/IBclRdt
 K4AAAA=
X-Change-ID: 20261208-m2-mac-mini-wifi-11294bc90c2f
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Myria Sarvay <myrialsarvay@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1590;
 i=myrialsarvay@gmail.com; h=from:subject:message-id;
 bh=O6nyZgs6d0LQYMlUARYenIDZI5mvogk0GTtflfa/KBU=;
 b=owJ4nJvAy8zAJRbk4iixYu2/l4yn1ZIYsiXOf915Wz9woVlamfyFb1++3NzPca7yn0z7jz2Wl
 Sb/4pM/ce/sKGVhEONikBVTZNE3TdOezNZwqXSZ6xaYOaxMIEMYuDgFYCJGixkZplZ5+TxY0BJr
 4pX7kevQjrw8g67SshmrDKylnXlY20+fY2S4Yp+1sqBpGcOa7s233DVfWv1XOiflIXEl7Iiv8B+
 bW+0sACzaSko=
X-Developer-Key: i=myrialsarvay@gmail.com; a=openpgp;
 fpr=2F35662B930680D275A645B452444118A8ADFEE9
X-Endpoint-Received: by B4 Relay for myrialsarvay@gmail.com/default with
 auth_id=1027
X-Original-From: Myria Sarvay <myrialsarvay@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: myrialsarvay@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Janne Grunau <j@jannau.net>

Add the PCIe WIFI and Bluetooth nodes to the M2 Mac Mini devicetree.

Signed-off-by: Janne Grunau <j@jannau.net>
Co-developed-by: Myria Sarvay <myrialsarvay@gmail.com>
Signed-off-by: Myria Sarvay <myrialsarvay@gmail.com>
---
This wasn't sent earlier, as it uses the BCM7388 wifi card, support for
which was only added recently.
---
 arch/arm64/boot/dts/apple/t8112-j473.dts | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8112-j473.dts b/arch/arm64/boot/dts/apple/t8112-j473.dts
index 105a9d118980..3c18f686ea9c 100644
--- a/arch/arm64/boot/dts/apple/t8112-j473.dts
+++ b/arch/arm64/boot/dts/apple/t8112-j473.dts
@@ -18,7 +18,9 @@ / {
 	chassis-type = "desktop";
 
 	aliases {
+		bluetooth0 = &bluetooth0;
 		ethernet0 = &ethernet0;
+		wifi0 = &wifi0;
 	};
 };
 
@@ -48,6 +50,23 @@ &ps_disp0_fe {
  */
 &port00 {
 	bus-range = <1 1>;
+
+	wifi0: wifi@0,0 {
+		compatible = "pci14e4,4434";
+		reg = <0x10000 0x0 0x0 0x0 0x0>;
+		/* To be filled by the loader */
+		local-mac-address = [00 10 18 00 00 10];
+		apple,antenna-sku = "XX";
+		brcm,board-type = "apple,miyake";
+	};
+
+	bluetooth0: bluetooth@0,1 {
+		compatible = "pci14e4,5f72";
+		reg = <0x10100 0x0 0x0 0x0 0x0>;
+		/* To be filled by the loader */
+		local-bd-address = [00 00 00 00 00 00];
+		brcm,board-type = "apple,miyake";
+	};
 };
 
 &port01 {

---
base-commit: ec881cf8b4bbf8b82d08cd8417e5657ed5bf8ee7
change-id: 20261208-m2-mac-mini-wifi-11294bc90c2f

Best regards,
--  
Myria Sarvay <myrialsarvay@gmail.com>



