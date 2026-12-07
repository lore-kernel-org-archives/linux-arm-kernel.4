Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B762E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N5EBaL5Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f10XA2Hv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rMA/3KGwku8+9HNxpErkWhtxOAuYqhP2loBlpAIwTRQ=; b=N5EBaL5Q5FxghvrNCcHIx8f38Y
	of5EanF9xuVudXViVbAGuwf95t1Npyc4avG2OgFdeGupuEHNCZ1z3I5hojw1V4Ok795VYTVY7OtPw
	olIyKwLyWcIM+vYTw8ooQsIUf9UuzX2VL+oQRMpQkg42Hpz+R/llyH8NDEZSDvGrU+S5fVdcqFV+E
	xBr+hutPUUyDu5ZYUrhDNP2MG5pAIcT4JfMUbNbVrM7gbL55fFrAmgG4NAgjHL5ePrlDQO5CD40hr
	GvuszpekcdE0bk3/DWcJVbJPYERW0p0BLN+qRv5xBuP2KQ4MsGjmijQuwr2vQ6/EIt+yQiud5n0rk
	3xOx6smQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad57-00000006pL6-2Tgc;
	Mon, 07 Dec 2026 18:04:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad56-00000006pKY-2h8n;
	Mon, 07 Dec 2026 18:04:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C7EBC6237B;
	Mon,  7 Dec 2026 18:04:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796666695;
	b=H5XvMtOtcT+S8K7HUfilfj2i+mDoCNxzavzy9tlWTm+VquX3cCbKKJkV/phJv2rzJlMH
	 w82t1m4DUReSd+gYXFkknG+KB+l5U6CZiv8ApcPnuGHqEgVgoa6vfCldECRe40kTqb4aU
	 Q/jZYxMAjm9tWi77zAopLdSOC8iWz5B/We9yD7a9MQNLzpOpZPbLTVKs9R5TgPvb1dHAr
	 g/hQGumGZDELfEsU9SRIL1R73Efdwz/cxUwfZSBVY6ApJec/zjAv4ws0qpz+j3e9eUDJS
	 TUtyXvQb2PcUidGKLBBIOJ5563jERDlOmj/q5VV3Vzq7lwIbaBZtLZ6FZBJvnhjOWEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796666695;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=rMA/3KGwku8+9HNxpErkWhtxOAuYqhP2loBlpAIwTRQ=;
	b=Z321TwkcgMswvL/gUk+zjZZbFhZTABAdlUdlmFudoRA2/v+gWC+O0l1zjIPZNNHn1T/S
	 vhaq0YZ7tAooDviwndYHymN/E8aZ8znB/3YMYKltatoNLEvv5wwT1+U9Qloml5jX9rBhq
	 OiciTVjCmcPRhOSRe8oXXYKpK/QaMfZHn1w0ferlrpCQsWSMC+t7DKmUGKf8/Gm7fhrkR
	 HtZjbWaCyQROfnHkeJLjyniTNqHAbQaLKQewwL3zUG16W3dDDA4h72kOyLby8z2MmnPDl
	 gLZZ6FsxP8gwKDA2uX67YIDuNui33MeEcR6H3spftXju2u3f9cucTxTYA/IDPHL/i9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D1BD1F00A17;
	Mon,  7 Dec 2026 18:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666695;
	bh=rMA/3KGwku8+9HNxpErkWhtxOAuYqhP2loBlpAIwTRQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f10XA2HvlV1Qc7C0m69eRIZNbSOuFsIJmVYbZjkJ/Z885ixUeFAXw2KX1aoqnp6d/
	 VJfatENlvca9M1KVIzHa6mGfIBQutT9qbHpfMix+QKVqoneLxPFv6mdcmE7uLedCgQ
	 LoU5F/TJ7wDBcMiJnQ/RspJR72pQ849mCzVjQNSq4jowdH5cjHp82hz8fHq4MrpWOd
	 k1abKrr13h4TBb78wUKSg0DrNcNpt1r8LAjQXcvFDsnmm/PKcYFF7FiW5WtY7SyUqz
	 tf0XG4cz8zQIOPZA9Puns1T239NE0hxBy6N79UEPqdg0gBezbKb5Yj8NPo2a8b6t0F
	 Vqdc2wAkFtZvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 90EDB50E52;
	Mon,  7 Dec 2026 18:04:54 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 07 Dec 2026 18:04:52 +0000
Subject: [PATCH] arm64: dts: amlogic: meson-g12b-odroid-n2: use FAST_READ
 for the SPI NOR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-b4-n2-spi-nor-fast-read-v1-1-43ca235e658c@iav.lv>
X-B4-Tracking: v=1; b=H4sIAEP1FmsC/x3MwQqDMAyA4VeRnA20mXS4VxkeoqYulyrJGELx3
 Vc8fof/r+BiKg6vroLJT1330hD7DpYPl01Q12agQClSeOI8YCH0Q7Hshpn9iya84jgknjNFHpc
 HtPowyXre5/d0XX88q58jaQAAAA==
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1433; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=SgvZJYRBt5btlzQS+F8nTAp3uClZhYdts9Q2y7VxPaA=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNliX121CjIqAnd3sggkMG47/u/qsRfXE8+9YpixK67ZW
 TjFZT9/RykLgxgXg6yYIsuEQxq3MpZc/evvYf4AZg4rE8gQBi5OAZiI/StGhj7FbUWCx+W2rrzK
 tfj0jf93Kj6eubbg5RPeDbbSbNqT+qMYGZYv7LJbaD7rtavWTtWw8PJd12/NsJm3u13tm3kh43L
 PjSwA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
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
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

The MX25U6435F is rated for 104 MHz with FAST_READ (0Bh) but 50 MHz
with READ (03h). The node asks for 104 MHz without m25p,fast-read, so
the SPI NOR core reads with 03h above its rating: on ODROID-N2+ at
111 MHz, 36 of 50 4 KiB blocks read back wrong.

Set m25p,fast-read. 0Bh read 200 of 200 blocks correctly at both
111 MHz and 74 MHz, the rate spifc picks once its divider rounds up.

Fixes: a084eaf3096c ("arm64: dts: meson-g12b-odroid-n2: add SPIFC controller node")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
Tested with an overlay enabling spifc (eMMC at 4 bits, SW1 at SPI).
Divider fix: e547ac8cabe6, spi for-7.5. 03h at 74 MHz also passed but
exceeds its 50 MHz rating.
---
 arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
index edb7ed6b0ec0..ada12e5ae0c3 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
@@ -300,6 +300,7 @@ mx25u64: flash@0 {
 		compatible = "mxicy,mx25u6435f", "jedec,spi-nor";
 		reg = <0>;
 		spi-max-frequency = <104000000>;
+		m25p,fast-read;
 	};
 };
 

---
base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
change-id: 20261207-b4-n2-spi-nor-fast-read-946abf21a9c3

Best regards,
-- 
Igor Velkov <iav@iav.lv>



