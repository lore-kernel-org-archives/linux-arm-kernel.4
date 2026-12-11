Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83C5606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GKp9J3zs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kR0+nKXE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=; b=GKp9J3zsMAY+IG
	qFaPsiPyDOzpFca2Sct6cWukfAGNpQzbvkMu8glNurrYDbAOGa5pltLeDOT672hAhvc+SUs9ICrpQ
	A2DkcAgbPBEd2kev2q19H1haOnUMSFsSzqIo+t6RjQDg9zuySkZPfVtROmaefskAZ1+2SZTLJ6C2n
	NYkhEWZzAQEyD263Tp+W3JTJmcQXGZiH886kdVeBy4enGIUTr5f18DrL/gcCNtwuRulbx+a188UsM
	G/yZqJ2FfgZ4NsNIEh2Zk5NLw0PhdbemiwfLFTCTajlihwnVybmlNL+Qir3fs5dKyNaQM89RslaXn
	z/yDchgcVoWlugBU2/Eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19V-00000000tq3-2ZCa;
	Fri, 11 Dec 2026 13:59:13 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19H-00000000tfN-0vC6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:59:01 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so5196035e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997537; x=1797602337; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
        b=kR0+nKXEMKvGEy6GX/IMC/E+60Q6YQIuuZ9SzP6ImL2UViW/LwdOZffytSHq6IBEnw
         WeSQlFeJian7xrgr3/xlmjQTpzd2XEqC3fNbh9S7Rbxi7MaBmckaooUQnVZ+QLvy37fQ
         cCdMjd7hVQMZYr56J9e7j70iji05dZmI3WVxxD2YG5IaFs9N+JPpWZn4384eqK/OwuHK
         XqwgGWWdXcNLCW72n+p/yTR0JpbuKgV/3EUOlHTe8eAgt95KL0fPNGHP7UfrKQC7ac7e
         yYU5jw6o5IfVMcx5eTQc2dw04ssMJ8Kbrr81nO3hgsU6KUac2JUUADFREbyeqrFQzFkG
         0lfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997537; x=1797602337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
        b=w+UX14lfdfYJTEGXEUSISb4HGxes8l7ofCCo6WdkKF8lGvHNor1mB+IX49SwPwwR+O
         9qkvKM+waqYbqeZa9klqj7GLiOG03A75AJQYXLzVJgy71ryJIOvDWmh3lD/X0A8GjA8g
         d6coy4NTReH3eByiDac2jsUGZSJTMuAIO35D3rfqxuOmwoJeAPGseguHup50NermPBny
         xbI4VfFzwXX/7IWW+AahaMWtrLp497K7n99HJGHjqPf5uhazU5rnz49y7W/F2ecRnhpW
         8vku5L9hgTsp7n0HrvrbgO8cNV6bbQP0eO4HF374AH+8mUCci2EMusmRUVDS+tgbPTqS
         hHRg==
X-Forwarded-Encrypted: i=1; AL+hErGks0yA+M+v3dVQHxGbJ+2RdZvRXRRmE16yo5IbPsfT0vZznGz6O787YCaS5d9J3MbxdDBg3nn9rQaX50pfWDtj@lists.infradead.org
X-Gm-Message-State: APuU4Z/iJ0sICxI296J1nfPA/ROPXM6M8ei2FAPoKfo/ZHHvQh0azRjN
	FdwOq3lUZ8VXQJH/Sg/DLVfFPt/OZ3iYZyiQe9QxG7sO6neZVAchfRuq
X-Gm-Gg: AZFdTZe9u/tbHPSOTZhW8bzEgVGeyzZXOyapHtaLf2PeOFZHXXZxa5Vo2QHB8BmQH/n
	kFzsvX4DcnU+tAbLMWRSOCFgr3dYzN1+7Z2LprK41Z7lemUItL9DMLXbgzfy/03SpXPeHOvpbSX
	nq4cuqs0c1QmMrs/URGyblKYzIIzupKDulVk2oVOHalY9GIX4vdqjOIzQ9YAK5YJh6QvdQLwFwZ
	UMv5JOPccn2nl6gKmdti011WcXirKLBb/Z8CFnl0xiRC1stX0Hk/oGKhXjCt4hTnHA5MeryzFmP
	QDOpS0mNKbNfaExuSGmwuHOWyjTiHGawsLT65qmhpc3Yiq7wwpPTZvG79isdkE+QEzO7JIt3WzQ
	qBDKAVB+TQdcpTTLX5V0R3TOYJMQiN9aS3FHX0e6HquRm04xBBWWeDfjwO8jQm8kQFd7msp/+JF
	cKr7ZKNzuEG2sRs/gxcLev8qIvd0d/R8F9bKtp0Is7HRtXHufMIiM/KWizTHOGgm4L1zK6JNOH5
	Fp6VpY2LoSpbXXUAH8KWSbFizKhpwZ+ydNGJdIG3HayHTCm3yCrSKQ5osHgHwemqk0yYV8fi7Zy
	NAosxrwV4syrfWJlVfNJXJVdWHC/KjBoy63trEHM/MtqIgH85aw=
X-Received: by 2002:a05:600c:a110:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc27a0df03mr45785315e9.14.1796997537118;
        Fri, 11 Dec 2026 05:58:57 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:56 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 9/9] ARM: multi_v7_defconfig: Enable MStar/SigmaStar Armv7 SoCs
Date: Fri, 11 Dec 2026 14:58:37 +0100
Message-ID: <20261211135837.1216279-10-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055859_789335_01573E85 
X-CRM114-Status: GOOD (  10.90  )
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

Enable the MStar/SigmaStar Armv7 SoCs, like the SSD202D. Mainline
supports several boards with them, like the BreadBee, the M5Stack
UnitV2, the Miyoo Mini and the Wireless Tag IDO-SBC2D06-V1B.

ARCH_MSTARV7 selects the interrupt controller and the MPLL clock
drivers, and the CPU PLL, GPIO and RTC drivers default to it. Also
enable the watchdog driver, which has no default.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01cb..9f7c442a082d9 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -72,6 +72,7 @@ CONFIG_ARCH_MILBEAUT_M10V=y
 CONFIG_ARCH_MMP=y
 CONFIG_MACH_MMP2_DT=y
 CONFIG_MACH_MMP3_DT=y
+CONFIG_ARCH_MSTARV7=y
 CONFIG_ARCH_MVEBU=y
 CONFIG_MACH_ARMADA_370=y
 CONFIG_MACH_ARMADA_375=y
@@ -586,6 +587,7 @@ CONFIG_RENESAS_RZAWDT=m
 CONFIG_RENESAS_RZN1WDT=m
 CONFIG_STPMIC1_WATCHDOG=y
 CONFIG_PM8916_WATCHDOG=m
+CONFIG_MSC313E_WATCHDOG=y
 CONFIG_BCM47XX_WDT=y
 CONFIG_BCM2835_WDT=y
 CONFIG_BCM_KONA_WDT=y
-- 
2.53.0


