Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B959606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 00:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nSb3GbtS;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=loOP4J4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=; b=nSb3GbtSg/QRb9qjeesblBRk4L
	FAMYP6+AexWjggzTZV+TfIUcfV9qpqXzKlWi8UKYXGyVPC8Nb1yEC2rZkKIxQ0oYZRCe0eF8CNN8R
	DFqcOZ4gVqieLLuB6FEAVtaw024n729OG2tNmcjst2QqiKFMQ0M++TGzYzk9bbBESGt4nYgdhVSiv
	ce2SUHtKuU4qHo1adhWs9Q4jhfg1lWCShYe2tTPbUn1lJrScuoOm/b/8dVL6AeAbChzbdNdiYfLtT
	VXDcFXovVlPhi/6nPVTiiOePUFjFSe/sywKoMHApzLe5YoxVOq1EwON2DgPv7FyrknL6onDzLyvQK
	RlE3SL8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXpM-00000003o9L-12p4;
	Sun, 13 Dec 2026 00:52:36 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXpJ-00000003o8x-1f24
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 00:52:35 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f49818eafcso6944705ad.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 16:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123152; x=1797727952; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
        b=loOP4J4U7DwNZYWr+JWnMKvtDKWbahS75ecmAWi4CH8t5cxZuMFPlO2WhqqT79XuDB
         LlPzj4qmZYMPS6O0N3G6Z5BRGeelaAivc1rf1npEqblqd/tQCo01g5FnTh7HRbpTQb0T
         RQpL8M8w3iW2pF9mKpwOtMgvCOw5sLF0BJbAUJXC/8ImCPsj4ws3x0Cz8AmCRPVBDG0o
         vI0IC5DNGqsvP+NLaQrgRkDvNm2hVekDHBaA3TDEBzw4UeWy/3YmJndIpSXzrNLfvxn8
         24z16d9SvkOUy1WwLYxfwTJVK8wRgIL1kI6vVt6AC+s3cUeGdj+qYTzUgkWyKjD9JOGy
         Zw4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123152; x=1797727952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
        b=aVq3vGx7Ymgq0CEmyNMZtxAwaCsXIL2cZ5XfJeERzK3Q6KjCyrmMapqmgLjJ8NGpbX
         V2PSvZBweHfAlaWCmwOb9Oxp4tbSfzLDwfnWumwpkuxHwy8uXKf9KcWQ2sdwZ523XdGK
         fZv+4stOYqGH33zJR9wMoDL5Bjt86qzekaxmQnUsiKK5/ZPe/BP6HEC9Ti2e/BguJCS1
         rk8QqlDE1LVZ+RwTcP6PDiheX4yMbbBKHeZxewqg1BDV0+JPpTOnrlgAtRKOyPDPNUv4
         fAMyFlMEWYp+f5L66fUdaPYZ93LlVvDd9RLzD3yT657VC7sdRBKUZCspEzc2XWYN2N3U
         uYHg==
X-Forwarded-Encrypted: i=1; AL+hErE0nvFpTG2SDfWWcZ6tXfSxn0gQ9QN+zDP95pfncxofMxTacDxkvsGsR5ixeVzx2yApu41h7v/J26SFMNCZ3clF@lists.infradead.org
X-Gm-Message-State: AB4q+uETHwyJkXpAE3duhWn3H0GRASXEVZ73oOOJPRVvDnc46G1MhkNR
	5YkeLJWw98+YrR+Z1YdvjIh6o/WF++97QqsltXjfgJ3BlGFc5I4ryhtcr3q7e9/KI5A=
X-Gm-Gg: AZFdTZcLSigwb+0odsAbvh63bDCgiLzsZB4NIs7S1dnDqaVcrBFIma77eV+ehM9zA55
	qAEJ7GjULK6U8VsvVBvNeRO/glmCNq0wbMdfB2XRMqNu+dp3+cRkNCoiM9+6LqMVPejqe/nNfma
	2t41CEc9SUBtDSolJiFm6PUiK3BmJ5TJIZZgawYoupCPbjHX2fJVaETFU4+GcABOUqr786uSCgq
	/9lB1ef9TP1uR6140rSVw9q8FSuUA3lhKYtTH6mZ0BE/21uLabcKQpB8j1Ji1WR3LYbpYJHyP5P
	mN5r00eT5B9mNoFXHZabMPPDBm486hHKx6HVMZj90MsyEIG4ONRnU3CeEzFC4Z84phI2m9EfTz9
	kce4MD4QAZAjeTZ+6NhHlAF9X9hPi/zTxeVRayjuJK5lgCXFVjLCMbW+OLylRoLRelYSSDLeUIJ
	qHm6T9YwE/ecczaSx9hwfeDzOu34VJFh4wLkzlCmWNviYXdZgZhaiLVlZl3eJTPyICMJQRXBAO4
	ipKDptm9ePCCaJklSpRT6J3kLdYTm8yYAEsQhb7acRKNQ4JEemqFVOI5w/nOGzkpVCbBmaip4gU
	8zTrwqhipo9EDERRb/VHdzB+ZYz5I2SdsBgD26pqB6npoEp9BS/5RFdLCU9uc4lEkSigr8iGPRW
	wY1r/GG2y6NP7NeASlxKHzJZ6l1vmJCfIhbE=
X-Received: by 2002:a17:90b:5186:b0:3ac:bc3d:6fe8 with SMTP id 98e67ed59e1d1-3b8e9fef551mr1610473a91.34.1797123151987;
        Sat, 12 Dec 2026 16:52:31 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm6396373a91.2.2026.12.12.16.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:52:31 -0800 (PST)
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
Subject: [PATCH RESEND] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Sun, 13 Dec 2026 00:52:30 +0000
Message-ID: <20261213005230.3679794-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_165233_491164_BFEE2AAB 
X-CRM114-Status: GOOD (  10.42  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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
Resending unchanged: the original mail bounced from Gmail recipients
before SPF/DKIM/DMARC records were published for wkennington.com.
Link: https://lore.kernel.org/r/20261208184213.4102611-1-william@wkennington.com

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


