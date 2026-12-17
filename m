Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6221E606A696
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 08:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UNpn9VuK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GleuXoiX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=; b=UNpn9VuKlmwZ0f
	Nzu0qri4dmyuVg0Xc3OCHkQ9EBToWO+1WIU212tkU2ZjPSweODuaRqzB6uuUywDYe7iuOseco9Hg3
	yZHCZyQ5Y1ffks2Bv4Sh7dVFmdZbzzW+m3YYXryf7xlV0FXVIvCCpK0Jg7PxOSlzNwXIlMWb1Y0Z1
	oYc5q4/JpkpgtrwIpGMnSWZrgpeqGfmckVFp0/oGKFrFIYWAOfgruoiMJ+hW5mPnye1dzc20d3ynO
	sWahAPeoFGiPBmfiODCTxQ5y3V65xD51akbH5nYAz09USBOl+3Sh4+41gjLf85xhh8ztNIgy3OTQo
	HVuaEjhkkd+OTRoWINjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72c-0000000G67Q-1IxV;
	Thu, 17 Dec 2026 08:40:46 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72P-0000000G5xn-3vKR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 08:40:35 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd84544573so3579365e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 00:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496832; x=1798101632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
        b=GleuXoiXjun0r8vtdbLK+u92tZv5bQ00KNJ4gSxHdSDp45GVgdij72jjcGnni0/c+2
         u1ina4m+a0NXqjgAIU5EgHXdwzDVHstFJSeC6eG8RuYQcvp0eBgRpfkud7g0KBCILZWh
         o/pgiXcqV7WaR9ebZ7Ug0YhYQMAh1vOpWvvFw0ZewIoKvprU2XToI8iWsjIcFWNSTBUZ
         x5aCU0inEF3Ev/fhqjjrXYW5H7p/EU2PscTqSVbKoohWvq2qxBusiUSOOXIylq+psz1/
         xpHwEQK4LjdtpwAjnQLxr1qnzGlUYbWXJgWR99l+Jc0KzCokhDbJLS6qMfTFv2rX68b1
         unvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496832; x=1798101632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
        b=AH9D9Qi9ZU+NKtbaQ0BP3CKCqiKTmgvAkw+dfDl8zlHfaSBlSJKAPKs+LszEXUmCPF
         I8vNsDactf7M7nyWy6jkxHZQE8L3o1wSYRbTF9E+wG9TcgE/0xqgmvLNx+E4m1+dsgF+
         /Am1YIVils6rto2lBsNUhoz2UUBjDbxqbwhabKCQAKko96WNZgyOhPJl5VbTUwSsN+9E
         WWNEoI2tFwnFrIx35JYHHXS6m3pW0P2SeGx8QlUE+baj8l1pL14uydBBARWZr5EibHj2
         8bYHyTf4xYmG+ImByesmKOXH5VNAxBtFWmhmgJpc+VPGt79K10J77fBeFX06lUL8NmKp
         k2SQ==
X-Forwarded-Encrypted: i=1; AL+hErE54DNCuA9nclc3BegxHttVB/7sTqI/7EXsEuDi2O41hSekrvsYJlvYgkiPoP28qdja20zxLA40ZAhrDbhAsNwF@lists.infradead.org
X-Gm-Message-State: AB4q+uGTMYJko4Pe2ECZAXfvUYRasQfwfa5zr1d2BJu+nYvjNl/io6re
	t0c0uysbkGZfqsVCl54Q8naweWQ1qzTIRLhmkM/38+VTtZNAwWMKPvYG
X-Gm-Gg: AZFdTZeUYYbmUwjAnkDbtcBERBra3XLQLhykNw8clLy2m+NmevYW/x0hJgpDeLcOX6E
	eImAu/8KqXEOQRZITHWXqB5CJgWb3lL0MP2Ay1h6yg8wFdnVCydGjXscKPDxJ3Pf53Ppd2uA7F/
	/HL93maPn0M+Wh5RgqxKONafO9TJ6iROvI51ayWZt384loxuhXLwtZ3UZPffF1dHCamnHMk2pdi
	Z0/KBR7rWVf2AlpsxfA+fXgwcaBsHUUxn97dSI+/ivRHUhciur3LVECJVk8aBoUGwBsnAnFJ9e1
	fK0YsPn/aAFushxTEOKMKOauOIr540+NYEobp4pcuK0Tn9S6U0x+EDCjL3l2UnKRlI0m+xKLoqu
	I3PA5scJYVFbUy+BYge1fnM/RqUGLVv4b9SLxtF8slIgCU2UJkn77SL+znoEcviLjSHHryQfoN2
	Rt8bM4LxFDkEXPbW4o0RobqF+qUUAfyuF1bMIr+lxgCGh81zgZ6efagL674aQ+u1FGSuY3D5b2T
	/IkLvYjc7zsCNcmBdQE3kE+FPVeAt7SNha44aA6oBlKrZqNfSvLz1kyBWNXtY0S1yc9/M4P0T/0
	jvm6e/mQutvRSAr+9KUnWUtdM02cYZjGS0inqo5gTkDHP4+sCYZpnaDn43RHBTcIdgaTD5V+
X-Received: by 2002:a05:600d:e:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bd9e0bae79mr16090005e9.16.1797496832213;
        Thu, 17 Dec 2026 00:40:32 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:31 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 09:40:23 +0100
Message-ID: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_004033_987397_C1D243B5 
X-CRM114-Status: GOOD (  12.23  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The UARTs of the D1, D1s, T113 and R528 do not implement the CPR
register, so the FIFO size and the features can't be read from the
hardware. Add the "allwinner,sun20i-d1-uart" compatible to the six
UARTs, so 8250_dw can use fixed values. Keep "snps,dw-apb-uart" as the
fallback.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

With 8250_dw, these UARTs become 16550A ports with a 64 byte FIFO,
auto flow control and DMA.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
index 13b1e57166040..ab023fd1b26f8 100644
--- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
+++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
@@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
 		};
 
 		uart0: serial@2500000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -334,7 +334,7 @@ uart0: serial@2500000 {
 		};
 
 		uart1: serial@2500400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -347,7 +347,7 @@ uart1: serial@2500400 {
 		};
 
 		uart2: serial@2500800 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500800 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -360,7 +360,7 @@ uart2: serial@2500800 {
 		};
 
 		uart3: serial@2500c00 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500c00 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -373,7 +373,7 @@ uart3: serial@2500c00 {
 		};
 
 		uart4: serial@2501000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -386,7 +386,7 @@ uart4: serial@2501000 {
 		};
 
 		uart5: serial@2501400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
-- 
2.53.0


