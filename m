Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC53606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C7+7U24x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kQ24NbQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=; b=C7+7U24xcT9D0I
	5NekgjFYI+8Mkl4gSUAteCOZQp9tianzoRtbXACeNHEvcLJLs0Vc+Gp9IBgQg1vvPF/mRkBoqvrhY
	on+JXNNX2yGIbRVyAyNkpkLuvst36REg38T3Tgxm59no/UNySU67+TaisNMLgwYcRXFw6Bej8CQ3E
	oOZmOfFiJZfD33/mFNZjGm5uQFmbfUUjCCGgccD+D9CIZPAwU6LoO0B4L1oeetUJ00n2qTHk4k9Y2
	eSkFasamPPtyD1iAl1zQiKcD57d+V9To1uemV5SzifoE+KNmaRybyCRY4mRHRR9+KY+K+xznelH9l
	GeO+C+Oa26U9kLeeGEwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Hd-000000026xR-031J;
	Fri, 11 Dec 2026 22:40:09 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Gy-000000026rN-0rXo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:40:08 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so1082128b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028767; x=1797633567; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
        b=0kQ24NbQX78K5v7sOx2EOJZrW0HFlUM2m25Men7itk2PapJDhfXcHVmbfnNccRJ2mL
         pIpaYJT4Z4aSKHyFseBik/HJSkSuYG4YuSg5b0nGbhWMTjGFkC6egG/O0XGA+m9JcvG1
         dqM3VUus5wHSXaxqWU83jQfFiQhZD2EVBj2JuGamJKYtYdNil23brnLBZ8S5EpvpGA7g
         lAwOPxGHmj37NbHPVtXhBYRRL6O1+yY7J8muOpuplzVHg4sDMweRP2z7P9/F44688R2R
         oh5gPAlB2HBDKsOQpPKcij3iIpHE0vhJziyWSOeKRhoXPbnISJsMby9h043240AFpwvd
         tlTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028767; x=1797633567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
        b=avmwt5L2qOYWkakdKX3xzz46hJ+NYL6jWr3P2xYaUapAm2WelZ6wECysC+hmScgzuD
         1vuO9fPa21pvEEnLzNtDFrS11VxbgQZ6APZEjQX/svmn4dFdh7v981n5IGctHgbvDlTN
         7mRzupc5RS4tFT/pTUsi+kZZqS8mywO79HoA3vo6qREU3d3tjTaHTS9soeSp+wce2Smb
         Ku2l8GYlgBCSApvjXygXCybVraNeIEtq6lo+gt+IIWHE1wBxbTLEB4efrUbRUi3WQ07p
         mYGVcOaWuCWh7XNNu8+dE5wdFaJjInnNCwOXZIFhCaSkUwe9Ns3BfeXfuN3nz8htuvhJ
         s++w==
X-Forwarded-Encrypted: i=1; AL+hErHLFQAx+uwZ46SxRKIqlBYFgo9HmIqp2icKzm0uA3JjHivA3zpGZoQic3bx8u6DiSBP/fU0vHp/xR2aoycwfI4O@lists.infradead.org
X-Gm-Message-State: AB4q+uETplMuVyhazQHSNHRYpQvC6Bs48Twd751fGIBsE8RrQ3VZFYDb
	zRP2Pu3a+cPdsLhR3D97aFSyr+uL80KYiS6C8C1jHlA0Kk0b04JB+70V
X-Gm-Gg: AZFdTZf09pqcqtKGzSU4HWhlHP8jddWda51Y9LqbTbTYDUax+2dbJz3kRxk+y+AV5Wy
	fmRBXlIgesWrStguQzOuLACKfKm9c3CE3yEvk52bmiXspKkuegQVRNvDKB9qLS7COW9/MmxFvME
	ewXxxKBdB+7mCejp/RvJvO5bk9YS8CCunoIxSsI4WaVuYYO2/yBb6jUShPrJeog1uvonsyetery
	d84VCuboWQXXPUykLMjAytpRzKCKbijlf3V35WW5OJiSNB0rBDjqLM3Nfz742JywBkWnB9qahYH
	wr542me2nDYEKGdZ2v+0hW5i2aBtNvzUwqQI7xGisA3Iy997vOInAz6y5BhIv2Kp+MQnzpomxEj
	8hFa3lr5+MC1KgH/LtoN42DZeV23ZgjgXBunCp40tdC+uboFIFIZHhPIot3qXSH5tnxiHt0CSCe
	OrvjcIvwTINvW4c3+2t+MNg+sN9tbQ2OZmrReEdVqJL5QUoF4fo9pfN83+yiZ+rPqzFgaXTE4jE
	QmdWU1c6CelRKHqvtMWLQyYp04td992BdCGje/FMeKaOz86JIq6c08E4VVVENig0ppnATTE39sF
	fjg8MCAGGA2noO0QsWeWzoPfqWte7dpNtOUwXDQyRAkTuABtTitabp1M
X-Received: by 2002:a17:90b:5644:b0:3b4:f92:adec with SMTP id 98e67ed59e1d1-3b8ba862fe4mr3620248a91.56.1797028767303;
        Fri, 11 Dec 2026 14:39:27 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:27 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 3/4] arm64: dts: hisilicon: hi3798cv200: Add watchdog node
Date: Sat, 12 Dec 2026 06:38:46 +0800
Message-ID: <20261211223853.1543818-4-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_143928_241310_6FB41EC0 
X-CRM114-Status: GOOD (  10.11  )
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

Add the on-chip watchdog controller node to hi3798cv200.dtsi,
backed by the new HiSilicon STB watchdog platform driver.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi b/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
index e5010c9d4c39..c0fd60665b8e 100644
--- a/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
+++ b/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
@@ -254,6 +254,14 @@ range: gpio-range {
 			};
 		};
 
+		watchdog0: watchdog@8a2c000 {
+			compatible = "hisilicon,hi3798cv200-wdt";
+			reg = <0x8a2c000 0x1000>;
+			interrupts = <GIC_SPI 29 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&crg HISTB_OSC_CLK>;
+			status = "disabled";
+		};
+
 		uart0: serial@8b00000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x8b00000 0x1000>;
-- 
2.53.0


