Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE3C606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oSOV6hMI;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sbf2P09t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=; b=oSOV6hMIa9leLJPrbBZd6ccydr
	DfJMWA2iolevPDXlXFEzsU4TBffeIl+moM62uPv3bWc/yHddyATOFe8+mEb6qEoJgu0dpHB9rNfz1
	jpb6j11XuuzW7AQN/ynXFRFqrSF9RESUG8YbVwVmDx3J1iUSwhEZmGi4/zb01G3pofcwwD7RauYpV
	yiSJvYIPmWgZxtSgtNcHPexozRjZM3K3A8lIqkPGc/KfQ4Dz46BH5OhWwB3yqeXv6qCbuGg0jfioH
	CZU53Mv5EIQ/PhZlHT2Noev+4WeUNvLEvRdmn8XXDt/FjZOTfUoig1OrUVnRPUeuihyDFghm9MdJF
	IQCD6ITw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb08q-0000000A0pH-14wb;
	Tue, 08 Dec 2026 18:42:20 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb08m-0000000A0oW-1nqi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:42:18 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b402824d07so79221a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796755335; x=1797360135; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
        b=sbf2P09tyT2Wq5LTLV/HbjfdUS+rJD3wSQmqUagDPm6Y+/d/NQwps1rXBO07565sfG
         S5IcTtQmEOR0i4vOjGaqdZu6kWSNaWQloeH2qkUzlwt2q3JoDbmrCFWT/VO2sSxzIIIE
         8G0Vqx9nhlByjoJlKmfj0sXdNNzKGfe1M4JxgZO4KwndQpzrXoUWYdv8GV9vwCSuAzCr
         X3YFHcjfvpAvpViYouiEfDM9YZx2AtWVCWoEl5noFiDl/GfoOnQKFmPPk3fW4kgamiYQ
         8PjmMcQZTC3lYSsom/mR5sHaWIktuZUGWD2xiRFjl0/mJ1rRkDb6n5NTQynY+Yaam05a
         m6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755335; x=1797360135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
        b=bQfnwZZErtDovBaMRvMrZKhL6/9N0dIJsFVLkLnTPvvnGAm5eMwe9sO198y1FhUFKM
         kh1WA0xoDKQh0PoJ3YoB6pShfCI2PwZmXmxYcUz1zXO4Rc3SPeU3oRGrUt0xI+hvU5hz
         mvlcG9wBZWHVG47GbNs5nrDDxzoZh3ZTKyCOYn5gxTfg3ZoXUccJsV1KJBqQ3KPTpwb+
         0C6norkCfglo7+gwN2rv53f4n+aPB2XoXdgnX8+/C/80eHCZ6RAkYLkIpE2/reUJd9Ii
         BcGGlCO9LKIyJKlvUMUL6B01P9ht1TRfsxKCCOubivlJDha2s76kx9nX5zlCS5Y3e176
         +faA==
X-Forwarded-Encrypted: i=1; AL+hErFeOXHaIu2VW+lDXBP0r7kP/1oArWO5JFflY1muYPnCd2tY/tdG90grNtPfoNmfnx1LS7+pXBHIqkv1gDEoYgub@lists.infradead.org
X-Gm-Message-State: AB4q+uEnBsPHIYLFP1RapyyuW1Wbx7ws8S5kMLZd5ajeVI3cIUf2hrjs
	HjRb3GAkCcqe938s48aQ1/XI+8Fv4M15vrwtNIX8KZhR2e3iCBtbwA+KLgyiGtTx308=
X-Gm-Gg: AZFdTZc6vsG257851Ivb4DhEvOXq4jV+UvF53N8QxxJkUsYTb4fax8slFxZNVLW7Ijt
	4HLbtmNRFv3PYagzFDzbkDYKz75yJRm8+gBEUIzevvQpO6dYyuI8ufKXmsoZnjP1Kxcso3aQ+kb
	1sXyUZ4e9rGove0P/ybF8M7SPBS4kW33b/LwvWbsU8HWOtZ9ZtjhjaN09+6AGAlGb1/V0muojPE
	juHzBpr+J7DwN32GQqJ0r9LXxb1VRYHpzM77EmD+IbTjn9Qc8Dslb4KVf8/loow7/DVh7B6I+51
	YxaIoDAxCQja9/7tjlO4R+tRklevYMfSkoFu/mkOCX9GLC5qkEPiwISWxd/RS/7qo6RduX17t/7
	2C2ihwVw2FpmHzUN05oRsuVUdSeL9YueW43pvqaKoDJxMrx5EaQQLrHyZaAI+xO/V7SWIPDxZwS
	RrX53u+jwdbYJ9tkN8LGV2dzav2/5eytoYoA8nu1Z/bgbn0AfMvH8xKriYsDn0aRygMs1G7ilZ2
	hVYntNJM0RYtgG5Pk3VSF8saFAAVCTya2NIR0JhD7Uhpg1IpOx5Er3aVENsDDTbdTDPdVXB4jD6
	p+oWrcHNF8HgRz22QJ7kKgElNHtqc8KvKGP3MFfB0+bIWMVtX/OHU05zfsMSxSPGIp0XcK/iRQa
	fl/pXFmh7edKeOA==
X-Received: by 2002:a17:90b:2d06:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3b86f58159cmr430522a91.63.1796755335453;
        Tue, 08 Dec 2026 10:42:15 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm5534624a91.12.2026.12.08.10.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:42:15 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Corey Minyard <corey@minyard.net>,
	Joel Stanley <joel@jms.id.au>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Tue,  8 Dec 2026 18:42:13 +0000
Message-ID: <20261208184213.4102611-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_104216_743830_11CFA3B9 
X-CRM114-Status: GOOD (  11.04  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On NPCM7xx, the three KCS channels occupy even 8-bit register offsets
from 0x0c (KCS1ST) through 0x40 (KCS3IE), with each channel spanning
0x12 bytes (0x0c..0x1d, 0x1e..0x2f, 0x30..0x41) right before the BIOS
POST code registers starting at 0x42.

Because lpc_kcs@7000 sets reg-io-width = <1> with a 0x40-byte reg
region, of_syscon_register() computes max_register = 0x3f. Every
regmap access to KCS3IE (0x40) in kcs_bmc_npcm7xx then fails with
-EIO, breaking channel 3 enable and quiesce.

Extend the lpc_kcs reg, ranges, and child kcs1..kcs3 reg sizes from
0x40 to 0x42 so KCS3IE falls within the syscon regmap range without
overlapping the BIOS POST code registers at 0x42.

Fixes: 77c72b33f0b3 ("ARM: dts: nuvoton: Add new device nodes")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
index 83cd10b47..edd212272 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
@@ -293,16 +293,16 @@ apb {
 
 			lpc_kcs: lpc_kcs@7000 {
 				compatible = "nuvoton,npcm750-lpc-kcs", "simple-mfd", "syscon";
-				reg = <0x7000 0x40>;
+				reg = <0x7000 0x42>;
 				reg-io-width = <1>;
 
 				#address-cells = <1>;
 				#size-cells = <1>;
-				ranges = <0x0 0x7000 0x40>;
+				ranges = <0x0 0x7000 0x42>;
 
 				kcs1: kcs1@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <1>;
 					status = "disabled";
@@ -310,7 +310,7 @@ kcs1: kcs1@0 {
 
 				kcs2: kcs2@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <2>;
 					status = "disabled";
@@ -318,7 +318,7 @@ kcs2: kcs2@0 {
 
 				kcs3: kcs3@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <3>;
 					status = "disabled";

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


