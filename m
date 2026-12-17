Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984DA606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2EV8smb9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuZLZFGm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=; b=2EV8smb9t3uiBD
	sOE6gMSfqMf0Xyhj3rTDkecfcmhQ3UFTe9C/S0Lq2bJZM8VrZODRKzj2AsZxMTq+T9Yc0fvCxWcMC
	er4bcAn3Hj+fEw2Zbpv7MBH7xVAKEyHE6d2VSiQcYdn9CGBXW/nezVVY72Z+yyVnma9oKp+MTj5Ci
	lz71OQieU11kj6NOUzCti6JOE3QjQFbsmwrDH5WD5+vng6wb7+skvlGFSTZ71kXxZbKLhErYR/j21
	dO90M3whg81tKGbrMhTHsZUxbZHsIW2lj3dj3dAFxheE6ANeP2B2OhcjSTREhCaF6crzUbkgIhsfO
	ZwpZNgxHNrch+gAOyF+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8J3-0000000GLSg-2KBN;
	Thu, 17 Dec 2026 10:01:49 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Iw-0000000GLOL-0Kmy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:01:43 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5037775e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501700; x=1798106500; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=PuZLZFGmNtpJ9QnPN7PUDMC6S2AvNNdk4OQRE5ECNEtv5A2+C4ZLqd/wNBn4oZ3l50
         e8n5mifkR3upvcyTFKTgj18ZYhrGKPnbORzzDRxyXQfUPVCB1atCPNicZlkED40oRBob
         uE+nWhgoxFHiO9TzlL8ktNFKo+/TT5Lk7o8QBy90LvNoAfACYMH27HTUUUCMPvUvVH8T
         KiL/15PxHaEFya3zIVnC1A3B6/3rQm1x1TVvXPMgmnLkan2fVtZVOSetViFudxs8vPqM
         PqJo+whN+VtFL7QQClo7uVwFzSRIkdewUTR8k0ea1CTRLx+wYTkvLI0eTOwwXdDTgDf/
         84ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501700; x=1798106500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=KsH0BiRr++gTx+MkYzJRcQmA4lM88POKxrJgREPsXX7sS+hC+x96P/A3ROt6mFiWi5
         tGq5XzMx3aAL88Dxt/DsC6rsuw0fXFo3c43T6DO+HZYIQ0HVxzwcCvgGZrmLrZN4HsWL
         +ThdgbMsulXuuRDf8uEGE760r1WrJ10Mc8mDWqAyKMn/F9wA0oz6q2hFPEpObPIkjJH0
         SzcUQxe3a2ReTbqqboC86HfZbxQ4d8NyGEsjuYyZ9vfjr7uY/ytGdj1pBadnFMWum1s2
         qE+NKHrUBdg3oyCijcafyXvuqxQL0neiwZ5Db5SZIzHRYkc4V6M7ox95kL3nI3C8BciW
         Ztgw==
X-Forwarded-Encrypted: i=1; AL+hErGnGFJbHEWapC9kYNZDjaDjfx02azSf043570uGdANClEF+arYv2XDAzMesulXrcxRqiY/tcSu6ED9k094REIgI@lists.infradead.org
X-Gm-Message-State: AB4q+uH87sZT3P/Alvcf/1udmvLFdVItJm499mOnvkdkCwTPaDAVNGVX
	RR0TK8NXrraq0sHuhagza51QRdM97lrTTo1tPPx9u9yQdbEP89iiOZSs
X-Gm-Gg: AZFdTZeXfAvzZqTanSUduqd5xILUMaBVTBVTwsl6/hRzNsIzr7nSOqxW4cfiZrGjnn3
	65fv1m29wV/WqWhztjpMaHdcrpbOM17HsI/XENgVRphWbnc0XG/3wfTkgvvZIW0HV5ELt3otLFq
	Rbn9qag1sjuMJFIZ+LS2nnluhTWFSdqJJXWSlnrKlHnROKsQExOecoLlOn1U+0YpZkVDC6hWtRV
	XydMjOaXUzZUpZayO1whgBZPWlcG+Ri0uq5Z/gl9vOlJOvFWbEy+v5FUmnCFYLgBmxwJGpMBcVg
	p3a8HIja2nKSViILEsx4SQzq9VAwQZ56LwqgjACwZ0zv2oDN+C/8AvdOGdIYPG4biBkjen51V+u
	8YUPu4txfLEP/wtu68n+wYu8LRIJR7f1oJZSOKeot8oJUBBy6ZWPj5NYBukTJ5LNF5E3QZVRB9t
	YE9gs/1P00joHHpO6+wWsm3n+eOg4Cp/cmNFFHUOeTp63fbheu3CDpRpF4XLmxzSbstbjDt6qYa
	R2hu/cqbM4e0ZGtV0BGIg7INThD+fEl4KMQbUM0wgbtUTZgj34R3XgAN4WbPHtzOyK4DOcnCVGl
	Oomiqpmdhsd2/QfnOu1Ev1ty3C24Ja7vDo+lTlFGvpp1Ci6IvDLqA7YVHUEKIHNbv2W4spgQ
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr23181715e9.6.1797501700418;
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 11:01:30 +0100
Message-ID: <20261217100130.2445917-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020142_142212_47E2FEC0 
X-CRM114-Status: GOOD (  11.65  )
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

Add the "allwinner,sun20i-d1-uart" compatible to the six UARTs, with
"snps,dw-apb-uart" as the fallback. 8250_dw then reads the FIFO depth
of each UART from its FIFO Clock Control register: 64 bytes on UART0,
256 bytes on the others.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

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


