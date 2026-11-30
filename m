Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D99606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XEw7BPeA;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=d4iEFByx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2IcmynDhcuymEjvez2ex4HrDJIXyoy0SeNEUZYR+jB0=; b=XEw7BPeAbT9R8i
	ur/LWBg+PnrKihjNDc+JEkhD1uGoJ+Z6fizKWgIYwkZdPOtEhEUBzr1nU/QUJtLpZ57yBZ6FQHByW
	5qTm6Zpk76GOtG9kKfBpySPwya1he65x9vXrIrKrdIae1tdUaJRQ8uCv95yDIPIPsiKgx0po4UuYy
	/EVMdw515W01JMB1Elm2crB7c8oeG0cUj1sDTCc7z+l8/UqaVhjQw33UIX5AoaKYMGAoQm3YJxqYt
	x1fz6RFiRR6QGCQH7GgjKwYAhRzK14g+fLKPIYcbVhPnl9vA1L6Sx5GTbU9reBHhVJnYQ6tHr+j+X
	tHsqNah6UOzt+j9hPrAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqjx-00000002stJ-0kj2;
	Mon, 30 Nov 2026 02:03:37 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqjs-00000002srE-3uVM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:03:34 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 6109745A6B;
	Mon, 30 Nov 2026 13:03:25 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2IcmynDhcuymEjvez2ex4HrDJIXyoy0SeNEUZYR+jB0=;
	b=d4iEFByxcbIEqy8vyf2a94mVy7B2HV5Ij5w87CGdKyre7QryJ95o1J8VlVjebH9sK2RzxZ
	236mnBKNjKOx0Xm5Wl/bHSIrTbxh04/7Dr9T4DUa+ypVC6lbL9xbnlWKBwYSXxoODMMVmc
	YYDrrOHCa5iG6UNjqDzPiNfO+Lg9kn4CuUouVdz17CMCRL5N4sLaPwR84IgiQCLRnwk5e4
	96atWi88Ezl9ptoY9CHGnNQy+LDucAGaU8u/oi9Y0gdQ41uy4NDKhN5DicYC0S9SVQWO6M
	b6JMUUnlivYXfWEK+fV3i7uoGyFjQOwzFQuFlNyJBOrmkMcr68kqStxXcc0a0w==
X-GPT-Reason: legitimate_personal_communication: The email is
	a technical patch submission consistent with the personal mailbox
	alastair@d-silva.org, the sender's identity (alastair@d-silva.org)
	perfectly matches the From domain and the mailbox owner, the subject
	line describes a specific technical hardware update (arm64: dts:
	allwinner), and there are no phishing indicators, urgency tactics,
	or suspicious external links.
From: Alastair D'Silva <alastair@d-silva.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Olivia Mackall <olivia@selenic.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 4/4] arm64: dts: allwinner: sun60i-a733: Enable Crypto Engine on boards
Date: Mon, 30 Nov 2026 13:02:52 +1100
Message-ID: <20261130020253.3574516-5-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020253.3574516-1-alastair@d-silva.org>
References: <20261130020253.3574516-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_180333_118350_B8E5C822 
X-CRM114-Status: UNSURE (   9.61  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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

Enable the Crypto Engine TRNG on all supported A733 boards: Radxa Cubie
A7A, Cubie A7S, Cubie A7Z, and Xunlong OrangePi 4 Pro.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts      | 4 ++++
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts      | 4 ++++
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts      | 4 ++++
 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts | 4 ++++
 4 files changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index 9017cadf6c6a..fb12a430933e 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -71,6 +71,10 @@ reg_vcc5v: regulator-5v {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
index 98a878a2d739..a318aa698bd5 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
@@ -68,6 +68,10 @@ reg_vcc5v0_sys: regulator-vcc5v0-sys {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 049e6b67c23a..14e899b85af6 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -70,6 +70,10 @@ reg_vcc5v0: regulator-vcc5v0 {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index 374287d962a8..332b3fcf6941 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -23,6 +23,10 @@ chosen {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
-- 
2.53.0


