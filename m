Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426ED606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nbpyBXNB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=A3BHFQvg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM3luuqA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=; b=nbpyBXNBoqqVne
	FtiF1JTICm7IzHuObXKWpmAOHYRiDj8PNXpFzrix8tr1FY2+f9hLv8lJhihAnI1Wm2V7mirRh2um4
	qJ39c+v7vMQUP7ww8WphR2Smv/nDSX+kvzM9xle7YULi1TG2pS6mjhLHjcmsYTSwCxTiAI+MkM/J+
	nK96nBEe5c/Dqbwr2bYiNmdsincu+5x/7uo+ubFQNzTDCJo2FOONmEOrp8+BhPd0PF1Xv8un2Xn+D
	6GMESfsqDp63CUSZjAa9hHsSISFL2DlchOqy+e4f0j6Kpwux8XgoqIrGLjmHpAt0ONyMRBgbpjXN7
	P4VyWnvdcTmNtAS1T9bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIu-0000000B54u-3idF;
	Wed, 02 Dec 2026 10:11:12 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIo-0000000B4qn-0k70
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:11:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=; b=A3BHFQvgkjtVAx1HSpn+JReH5s
	+tEQ/Kr7z93LpOPni10FSFy4ioAydz/l+ECtbMvUvEDGr1ANz2mMiFCmRV2ot3Cl2K5iGp8B5ZNQc
	16jPeU+98eNpB0VnOyjIuTajttZW1afQeY8SOl30hH9aI8KlAn+2gcO8cnaOfrmbv2e5qGqul4k0o
	cTqHrVqEChq+tGdKW5FE7Qs8cioL9hlc4hBqfMmHCfHphev7JUbaKCe/rzMAT9uOB40c85M+vZWab
	p3FS86p06HfTdFiFqRiNmhle/wMg7LoM+dE0M/Yk86LBi6a0UdFYHS0Hv8IzNnDOIlouQe5WKRqt2
	sNzNdH1w==;
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIj-0000000C8eZ-3Q5f
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:04 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so20133131a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206259; x=1796811059; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
        b=EM3luuqA/mKB0F48mQKeznVF2bPiKiGvVmqi6laOe1cXtlrQrcQIs0RHFARqfT8uil
         cosDOvifi11dMQZzB1C181QaNCOsgicu2TlpnFbQwgL3qm9uT8vqO7aWzpYoRtCwo5AE
         OLz8HgqHfSUcizRiquOc8CSbanvgiOkTdKaFLXC59DclQ+oSrLjWcm1XP0d3G1g+vRVL
         M4T3WcWKmzDxnsvhI0fc4iO2LhHS5YKxXBVb7cJDnrXPTLmFMyhNkRidDRICtPr0cVIy
         SMDolSYrzAUGeP/bEKjJ/CSEmbagj1+Z/f7oEHcnIY9serqZZHoRw2gfp85g/1iE+kla
         vxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206259; x=1796811059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
        b=MoMMRSavDFW0BdBGjAhKvpvOdTx50rsDeGLU5yhxN7TLezCp6mQ8lbtoHIUaD25oL3
         tS0NXh0Z7uH4z3pPAantJdqvStOfap02z82o6nEegPKC+7g+xrKp+Ok13RSlatTra6SJ
         b8yQYgVc8Ht1KcAkSQmCSpmy+MoztCX7MaQaFSegWgYV4h5mIE0MCZsTA+c9UnEuPOFC
         yZ4ioJcBniCy2H7/Ll2eLw2aHpcuoHv2rd3dsfCxH0W31spBqrYAnHJYcCDrqqH8vypi
         WaZJjuRmEQ00IYpyJd/MefZWGBM0VxjgRIiQO1t0CE9iHuk4QcfhvLdemhi1gRWOU24V
         EGXg==
X-Forwarded-Encrypted: i=1; AL+hErHoZGWF6RYjB9vbbvBFj1RSfHYiwbomh1iKI/IE6F8kePwZBQpwmXzyr/xABL/LhZ4iUIJG1u8a937x+w0zVB/y@lists.infradead.org
X-Gm-Message-State: APuU4Z/E/M/lvAe3E+UX0td0Cul6+fzOh1FA9ShB+m5RigJcuUkKNVY0
	pUOQY2cvoax17S5WnVLyZWpOnwmeIJn0KYqbzWMsQA+5aKHc4uCNbSL80lWF5JEI5Y0=
X-Gm-Gg: AZFdTZey9Kz0tuiMubg7fR23Hke4t1tc+gAZ8DBGRm2bbUdQDGe78387UAEsV4gh6Sx
	uJ8nwjjFo+b0JZElJOxATK+go4gwzoh+xth5INoBjPxpDXebMDBm9qvA3eo4I4K2+NVKnUbbsdE
	Rc7/W2UntvH1lIL6YL9/YJr5NH/XZQr9HIqCNa8Cl3iJrzqynevuPCkyzS4bdgdj0Yl2iawitov
	p+GWk2Hnki5uhtb3IOODS9nO+xwG427jeBV6eoveGTlj32LSHc7exT4oXEqy0g7Mmw+2q4wz17h
	UXCF0zId84kNKZaAClYLCQQR7iyWuMme+j9OUV74WJRFU98pullVXOr0taXQjidULGNqdOAF2/+
	Blum0ZtsB//SdKnITygGokjwmnJAXj290nr3tLlRzGKN5FXaLxMO95CHv8q1++SpxezPmoeUjv8
	bhE/wTB+Z3aIKjY0TRtw3zPDKlEpmCAUYihVsqRbtjEn3Dtmwr7JYxmLJONcrC66JR0EkSHndxZ
	fsHt4kw/NAlqGzVs4HVlyNO4b5mh697fwVDITGXPurDrKJIcks7y1rbxr50aJHjpeI/nugmkMff
	fzhT/acE0BAKN+hF1mMNFottPoL0yIYEwPKasKNuBzBa6Q==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr822567665e9.24.1796206247843;
        Wed, 02 Dec 2026 02:10:47 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:45 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 23/35] arm64: dts: amlogic: s4: add crypto node
Date: Wed,  2 Dec 2026 11:10:24 +0100
Message-ID: <20261202101036.116145-3-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101102_725379_5E65007B 
X-CRM114-Status: GOOD (  12.68  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This patch adds a crypto node declaration for Amlogic S4-series.
With the Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
index 2a6fbd530836..de173f40e15e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
@@ -71,6 +71,12 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
+	clk81: clk81 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <166000000>;
+	};
+
 	firmware {
 		sm: secure-monitor {
 			compatible = "amlogic,meson-gxbb-sm";
@@ -621,6 +627,13 @@ mux {
 
 			};
 
+			crypto: crypto@440400 {
+				compatible = "amlogic,s4-crypto", "amlogic,a1-crypto";
+				reg = <0x0 0x440400 0x0 0x48>;
+				interrupts = <GIC_SPI 24 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clk81>;
+			};
+
 			gpio_intc: interrupt-controller@4080 {
 				compatible = "amlogic,meson-s4-gpio-intc",
 					     "amlogic,meson-gpio-intc";
-- 
2.47.3


