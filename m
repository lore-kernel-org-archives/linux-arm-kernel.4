Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C23606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 05:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nZhhXhmt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhnPJPrB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CrfWwb9grUh15TpGB15LXkBvozrETQA1WiDKFnVhizw=; b=nZhhXhmtceJ8EA
	BxRcXErHH5A4Aia3huq6968U68XQOFmmsivViZJbB02BLMVoKEuSaH4uioUEkBG3qkNRgUo+aJ9S5
	FKIXIugsitQaG3wibKX3Ph9q1uybkOPKznUya56F6G6HmR2+tWSwLN286GGpHJS/AtaLbFrM6D102
	qMOxm8HBT5dChcZK0uc+/pswaH6ByVnipSDReCopOEUQ76YAckylQxNj60x/+087uRAyL3j2pa5oN
	BlMoQ/OHgX8spZSsQaPdLr/qHlrbrV16FgECYjcH1Gwm+vqtP+L3BLsDN0WKHxwGr6ZX+Zlel3L2L
	J+So28u21NsDzr433F1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZhwn-000000021A0-2lbi;
	Sat, 05 Dec 2026 05:04:33 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZhwk-0000000219B-25QB
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 05:04:31 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8a9f9473029so1015791b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 21:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447070; x=1797051870; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CrfWwb9grUh15TpGB15LXkBvozrETQA1WiDKFnVhizw=;
        b=bhnPJPrBGwafDY7GGOh2Djx0X7qEHuYy5VqpznW+Kc7e471xvzkV+r2I9u9dK2gBto
         mGmNFc/iHzWVyVbjDYXjubPvzgt4RH8q/dgOBKWPEDLn6SOk1S0D++UcM53d66POA9S7
         lWU6UbczKdw7mHhyt9Kl0HpAcdhYUBpuRjA51nFdNGqTYtRmHb+gAkMKyetMe0Gx1DuL
         FXjsTMTciCObvSsc2LDmNnAZ1WfvHEPpG74KR/mBc2shXFn+D1TYkCksX52zWpZ8eI6Q
         cyD2nKa7kcOITKhI7QmKU0YVCTpNhCfJf1NI/TJA4aJsBNHNz9ls4xu1cI33TPmCGCWA
         DFMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447070; x=1797051870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CrfWwb9grUh15TpGB15LXkBvozrETQA1WiDKFnVhizw=;
        b=jSr+P7Y6Y8KEZsnNqm7BXY8L8RnxKKmMeeRtnD+C1osNTaeKzcKmany+Px8uOwfup7
         QAXUIMfaf0oF+S+5RgaHBLE4BxXVs0LZaZKN0Ds+PZjJUDnBGJvZ+2UyzBS7c4IBgJ/W
         VIaz6jcbyKpcEPTa0lIBKqOEIKe/EjO0sJoRD1ZtDADZuSCtYGFqCjHgo7IRrg2+6C0a
         eXeAz3sdVMOYhC4CsRHpNW38+FWGDPa9lZVIu7oBQPhi7UCcAucbB+rmgUSgKOMGhwMD
         0l4tXTB9aUkcmetGES4764CUPcRpfdFIK1mtInx4uf7GM5YY7d1dGcO3FKyZZhhbCd8M
         FbAA==
X-Gm-Message-State: APuU4Z9sV9lmomcZr2EFMX+G6PXio9+v+ZkpQkDMh7GFE+GRf5Ohzuth
	xzXoikbN466lgBFAz/90IVVOsKQJMpNMwnqN40RHAfjcI70HYHvIs8Eo
X-Gm-Gg: AZFdTZdonoESCEWzAo3IUJEI+VR9B9S/Myvmc1eD9f7eIxo9P0A1Wm+M+KLr5BhGKA8
	b7PK8/dQ4+EeSRzUCMrtkF2FELYaZlkrhRp470p1oSZ+NQSZTanZ6i7q920vxYUc77WtndB93A0
	dPI4PuhagLZxPCTrephuNcqg3/d5Ltrh+C3I3lBYAHVxf5a41XZxKZK0YosZGE8nxS2+/fVyMT6
	RwPZw8aSHsb1XQzh3mcTrVxAiH6nH9okmysGU8pn1g6WwkQ/CdsqrJFwSQo+oT7wP/4uz1UapPA
	pFe2DcZSnGfiqBxC8neTKRZBguC6+59Z0CHBLQWNE/fouqswvpK6bAqjxN+/udJmKd4exKFgeyt
	cRG1+CMscWQ2j03MqYRrGYAmYygdC9fkleiWFMlVYoFMU/5kEbTbzWgOaEEeMaWDCTEJc/DiIZT
	UmrqbkrhHD0BUwqxZ9Q59ipIQ2ZVJ/FM+z4eeM4Jc8vgJo8Z1v2R9o2QNvbiSIZ19X2mmeR0UEy
	nNOoGxKaIr4aoxq4ej+9I3oIhLJ+xToQqu31b4DwPXKAe8Qg1Rn8mXcs2E1rx6VtvhCSdbz/W9U
	qeKH4c0jpQQw9ASpAPqndsIOt29L2vNwEfu1A8Khktzw54cPNpz5+7YsgWpgDjQosU9Q4Aglshv
	+guM+AN+fMkUFVFP8IErbYt3AmicMJffPbE5RzuuvtK3ZD+jvVxu2Eo8pRBmeIVdPKXRh0mAHPE
	754Q==
X-Received: by 2002:a05:6a00:909b:b0:876:194e:b8fe with SMTP id d2e1a72fcca58-8de2d32fdc0mr3866101b3a.26.1796447069590;
        Fri, 04 Dec 2026 21:04:29 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm2829470b3a.4.2026.12.04.21.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:04:29 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] ARM: dts: marvell: armada-385-linksys: add switch port 6 node
Date: Fri,  4 Dec 2026 21:04:16 -0800
Message-ID: <20261205050417.61345-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205050417.61345-1-rosenp@gmail.com>
References: <20261205050417.61345-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_210430_566090_AC24D5E6 
X-CRM114-Status: GOOD (  10.71  )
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

Switch port 6 is connected to eth0 over RGMII, but only port 5 (SGMII to
eth2) is described. Add port 6 as a second CPU port, as was done for the
Turris Omnia.

The port is strapped to RGMII with both RX and TX clock delays enabled
on the switch side (port status 0x0e07, physical control 0xc03e), so
describe it as rgmii-id.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/arm/boot/dts/marvell/armada-385-linksys.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi b/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
index 4116ed60f709..58ee283735e0 100644
--- a/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
+++ b/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
@@ -201,6 +201,18 @@ fixed-link {
 					full-duplex;
 				};
 			};
+
+			/* RGMII, delays strapped on the switch */
+			ethernet-port@6 {
+				reg = <6>;
+				phy-mode = "rgmii-id";
+				ethernet = <&eth0>;
+
+				fixed-link {
+					speed = <1000>;
+					full-duplex;
+				};
+			};
 		};
 	};
 };
-- 
2.56.1


