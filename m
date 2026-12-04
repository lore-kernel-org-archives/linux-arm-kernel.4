Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC0B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QhNwRvdW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=luuwNEs8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=; b=QhNwRvdWq8CjSr
	5KZnn9d2WhnJkuWF89lfcbiEVVhZtrBy3Yiz5z114ITZ+qM0Z3cZTSCRsx40Rumv07u1vlO8gi86H
	8O5gs4gUoA4qKrUCOg7j700lp+hY7a4uZVZaA90T59r+EHeGtT44cg7qLpa5u9iA+OgCXrBZXV2d7
	XYhz6R3UOg4ZXUc2JJpWx5gveT7FFCEljU6wmaa+OA/tlOXiHGTmHxkceInEi6w41DJ8N3AQXOdT4
	okJesWnDyaNyt/Njzef1t02liCj6zDAb9BdleuVSqKf6eVPD8EoIJsTGbo7A4VBspV88n+ByD70Nb
	9PwMWdps2TZggFa2k6lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwW-00000000i6I-48xl;
	Fri, 04 Dec 2026 15:11:24 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwC-00000000hzM-3JHj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:11:21 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so3365129a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397063; x=1797001863; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
        b=luuwNEs89XBACI+jX0opPWGp7TBd7+GhP4+gTedT07PRNpwOWYjHKPbQWbc8Y3I/x9
         vEGEIZlQ89YN9OjNhRX7YXTlbituoN7BAohw9sdRYZmrfla9ly2bFAfQaIzsUwLD5edu
         WQzGkleD+IzEMMHDAQeHC9/7qG8/MVRR1gjBOuX1oq+Hz7/Gn5cmXTpWmI1hdN/KpNXR
         0SkS3mbQ2VzNl6pIkXxgRGTA8ZQkWFSWzXo/U+zdM+VeRSeJaHaCRKleZv36hmnLxuYF
         WgUHevpQmwtYmMrxoEsT+XknSzafWDVyNtvuhAjNTutEq70ZlxKGdqu1GHNAlNKfLWBv
         CdFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397063; x=1797001863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
        b=H6DLDw4A1p09dfZgpGTtSPPhfGGfNcmxEfT+DKAshVkcXnJSFwllyTvZ5JaA0ez+Mu
         r1R/7OGvOB2hetfaEmNBkUNn9pC35liA+jqVVdYSjTNsrv+8LBmvVi4bPWpFOChwvu9/
         O5IO76BdiR8LvPCXmbx/TAxkAaxJOnKefgarAI74cVbOQ2Ab/wipGqsqxlV00oYKVtj1
         wjOBRPnssYVQf3dacctDWxfLUGoF1k4h/heivjUeFY00/swRQcoC65zSIrJ1gdp0NL6Z
         aH+IQX9Zt16vSmcPCjZGogRi68SgZNrQ2Z5eh01CfL2DN+eWMEbISB+/RlKJc7L/3o3L
         QJtw==
X-Gm-Message-State: APuU4Z+mDSbCLdmbFd56IiFTTuz4hemxoHwczgradjBBdFtk5olx/9e2
	+bGiw5y7jcx+38SthxEGh2RUntrr916E0dDH1J/Pk34Ehv4M4FW1HradQrVDEWAP
X-Gm-Gg: AZFdTZccGbpUt7iMNdJj1cTfXOTBL0LbJAF96Y93kkxvjPHC8sonqdWyYmjgOfIkDVh
	XO4hF6fYs681F1ph8tSdBWsfKvVsTgmpEQIxokvQ8NKMJKHM42t6niWu585Rg4gp2vEWysnDooA
	7VXsERYAsHp35EZVJC9iBGB3F0L/kOrxZlhIn5jweyq3Z/BAxoqpj+mlzNsrve+V611poiluhEO
	eYS0mkSjC9x7J/0Uv9l4OjUhjYbWlX2JmZ2bHgevgBvBu7M2nl/58ml0x5buSxgUOHtj2yBwFbh
	6RRk4SMM+tusqF1tocvCB/sE7DHfCkimMNP77KYbk+K6p5L6PAq8RQQYQUaQ0N2JNtwIdXF6Ffd
	YDNRXVe2IYwi9OjFbMITssawK1tLLTdXmN3r2Q8e9DGEQyC/J8BDxe6jIw4cEKUGW3QbJXCqA0p
	p2U2ezfaAa8UruLiyoFWnM9bWg8zQlS4mcYX+zaefnIaWNycFjuKldW94nrDpjGhSld8YJyhRSD
	ZlQsYFGQV5sRLnb70RN65azG3DAmsu0nlYPiWcFNjDEw5F1DvO5b0JpXWiq/XedCtFmEn8vx7bS
	Fz7GrfEQAVOoG06mrR31Dwhqd2D9J6XB4TrpxaRsUHN10BPV
X-Received: by 2002:a17:907:1b21:b0:c51:b2d:acf4 with SMTP id a640c23a62f3a-c5262242d7cmr179529266b.14.1796397062627;
        Fri, 04 Dec 2026 07:11:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7568sm129047866b.2.2026.12.04.07.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
Date: Fri,  4 Dec 2026 16:10:50 +0100
Message-ID: <20261204151052.393800-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_071118_318225_B17B1141 
X-CRM114-Status: GOOD (  10.97  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add timer/watchdog block, reboot via its soft reset bit, the MDIO
controller and the first SYSTEMPORT (WAN).

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c..e1d20799b 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -152,6 +152,19 @@ nandcs: nand@0 {
 			};
 		};
 
+		twd: timer-mfd@400 {
+			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
+			reg = <0x400 0x100>;
+			ranges = <0x0 0x400 0x100>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			watchdog@80 {
+				compatible = "brcm,bcm6345-wdt";
+				reg = <0x80 0xc>;
+			};
+		};
+
 		uart0: serial@12000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x12000 0x1000>;
@@ -161,4 +174,28 @@ uart0: serial@12000 {
 			status = "disabled";
 		};
 	};
+
+	reboot {
+		compatible = "syscon-reboot";
+		regmap = <&twd>;
+		offset = <0x8c>;
+		mask = <0x1>;
+	};
+
+	sysport0: ethernet@80400000 {
+		compatible = "brcm,bcm47622-systemport";
+		reg = <0x80400000 0x10000>;
+		interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "rx", "tx";
+		status = "disabled";
+	};
+
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
 };
-- 
2.56.1


