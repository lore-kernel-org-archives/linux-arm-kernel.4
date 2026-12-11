Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88201606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fI/5Br/q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFeeQ3Y9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ovt/ccxNM8rO15l7kgZjwDjO6Utz4D0QhOTiIrOgpkM=; b=fI/5Br/qzicVVm
	94vNpJ7YmZbEO0uAWO4q8fq9Pr5ENtSjjkw2M2rwxg0CNzK0RO+sLWJwwRfmMy0UF2DGLdWgXxJUF
	9H0fouNyTJdbgYtgYWfDEESreU02XOKh8iyMeWRdr+D6c3OjS+VXn9ThPXgrspnvwdZPK3VW4wxPs
	7GMPD0FJUkDpXcV1BcftA1ex76+HEX7eLduosSRPilHOjGQCPD1UvRwXmlSVbu2XhrIr7YxixcWXG
	tfx4wWqKRWC6tKeObKE8iAFVblaNpWiGiEr6OMHoHHhb3mHAU6GVCqbkrTJCYqEnYq2N2eDVazhhM
	jnZ0+vJX1DndycHoaJXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2yS-00000001ETv-2479;
	Fri, 11 Dec 2026 15:55:56 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2yL-00000001EQY-1gtO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:55:50 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-387609bc451so701867eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004548; x=1797609348; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ovt/ccxNM8rO15l7kgZjwDjO6Utz4D0QhOTiIrOgpkM=;
        b=tFeeQ3Y966i/JtnCuVVAuJ2GRp4S9ykIbbnNJk3qAnOJ9GOrpynEQdp7EMGh4fcVi7
         Dsenukn3Wl5X61NDx/VHDv9I+rlXjWLYgOsP4khbZAZYhVzlDcuIHr4BE7ID2rIKJO0C
         4I7eFeazJau+fdGtHNlrVgQFQc55BmNiAaWdR/ylSCqAH8bx/cPCxbR3xkVhjjNuW9Lw
         v5J8x9JmyRtbbiP59p7Qyp7/DK7tYx6jTB2JTuALes3RrCdGyzeuxyoMgkFuuShih1SB
         pas43GiirPBP+A+M1i7EIGHTiXBbyxQKK96Zdsoi3fyQ1gnAyiwPTmBFwlxi1S3BkggY
         Lh5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004548; x=1797609348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ovt/ccxNM8rO15l7kgZjwDjO6Utz4D0QhOTiIrOgpkM=;
        b=WShuLB2B2gn7n15aY6G46N0el5AZHO5IaAxEP5RUJ3Eh/u0yOI6RaB4l8YNZPQWVt6
         QGo5wZma3NaldOHXxdTfVEqNKJJ0YuEfSgArmEVJcNtM3Hn/yZSlP9EWlS909hg+7PBx
         bKKPCepRrmmLrBn9LKvfrmSF3WGjnAMA7O1zGP90vov0FGPx07HwdlMh9ZBTNgnLM/Vy
         3VgzpEw6N1qj2MjgcGkzD58RmdqbZeQE/cvMTiQ6PEqptv9v36S2/Vq6D+DXJoUI9JTv
         K1Evcbzlo/52eRkzBKlq3c918ND+VV9IEX4nDHuC7t/6JTe3apVO28dB3TNKcxeWUcDM
         llHg==
X-Forwarded-Encrypted: i=1; AL+hErECv2DFCK4d5YGE/F2EC3MdwEGpTidvvrPYuVU1Nhaab8bQaOZFCclhkzxFyCkCa4jTGaJ9LM4fwbUy1fNt/t90@lists.infradead.org
X-Gm-Message-State: APuU4Z+L28mYIuFJaUg+WSKTjX8L64ad3wCcoowF2Y/2exZki6PTc9II
	ok1lw+s/w49VyvIdK55QgRQ96XlXSqWBDNAsNGHxZi5JIkpZoNFua6A6aDViog==
X-Gm-Gg: AZFdTZdZKkjPgyQO+X5BBydGNAdxlb9RafvpWLRZqV7B400VinI2cEhMoTOK10KlcSR
	RlxibMi3mteAqpQacNOpOTRuhn2bCenO+eMy074NS+IDev+30SOD2J8nHvSmxOZ4otJYvQB3nBw
	0iwKsK7En8QJ/EKISdLlxnA4+FgNvxIqG8Jrv/f45ao4JFGTch8JGn3qb7s+fCATIveTT1o00b+
	0ezOzJ1No6veETHoZLY8biePNJ8um2+KZQ1P82j81xnQ9j3PUcAcECu5ntp2wi1jh3pW1VQFhz8
	Q+PjLYaXk0wVtLJYXn78QNKpCHzhv+g4J3a/V+d7Ol7D3HIRxq/TE0SOEp/a1hSQTwFSLU9ereC
	iEcv6O4CRNCjo+Ky4MKKLla7o+zHgMz5+B1Uatw4oxNgO6xbMJIUQ2H0vMJ+fL1TNYvFmQI5Q+/
	9VbSfpXL5A5muJtJCY2aIFtUuInMYF03KI5u5dxWZA/GXZZDQv5ko9M3cxu0SVo2sDbg5hrKWZv
	eqDv5REqBDWz67nEL0RLEoLuwMc3OnAXcMVlJHf9LMW7fNidn/Dcj0fC+Sup9+GSSFSJCo0QCAd
	ua1mdE0oAilDRLnIrzA0+dB2C+LeXNXSE+O5LeHKuJca1Ii77sJRTlG0gdwTlpeL+UAJKGCjGhc
	oYZpQTc3ztHbaGLbcQyU+T+7HHaEA5/RSBEEBHIVdYqtd
X-Received: by 2002:a05:7300:bb8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-389e7e1bf61mr2354311eec.10.1797004548378;
        Fri, 11 Dec 2026 07:55:48 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d7c5sm8985608eec.8.2026.12.11.07.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:55:47 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: gary.bisson@boundarydevices.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 2/2] ARM: dts: imx6q-novena: Describe the Ethernet PHY address
Date: Fri, 11 Dec 2026 12:55:36 -0300
Message-ID: <20261211155536.916824-2-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211155536.916824-1-festevam@gmail.com>
References: <20261211155536.916824-1-festevam@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_075549_475485_E5B473A0 
X-CRM114-Status: GOOD (  10.12  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Novena Ethernet PHY node has no unit address or reg property, causing
dt-schema warnings:

mdio: Unevaluated properties are not allowed ('ethernet-phy' was unexpected)
ethernet-phy (ethernet-phy-ieee802.3-c22): 'reg' is a required property

Use MDIO address 7, which the original mainline U-Boot Novena board
configuration specified as CONFIG_FEC_MXC_PHYADDR:

https://github.com/u-boot/u-boot/blob/f91c09acf5c58cde552e4036fe48b8e47e92d69c/include/configs/novena.h#L130-L140

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6q-novena.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts b/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts
index fce04448d932..12aa5d144f07 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts
@@ -231,8 +231,9 @@ mdio {
 		#address-cells = <1>;
 		#size-cells = <0>;
 
-		ethphy: ethernet-phy {
+		ethphy: ethernet-phy@7 {
 			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <7>;
 			rxc-skew-ps = <3000>;
 			rxdv-skew-ps = <0>;
 			txc-skew-ps = <3000>;
-- 
2.43.0


