Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AFF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vP9DlgnA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cph39wQS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aBwMlW/F7TmnTFlVXG9FEW4xHPV77zIhCBh6J6wW/qU=; b=vP9DlgnAAOVmBI+yBP4k9UNJBQ
	gzXiI0idn0XFDHcIuHDxhe3/xM8nRm+kJ4pH5rtjHLIYoZNuhfMeEBHsW9Hw5Ge5wqdCW+da/7jmA
	w8E9XRRqFElCrn4tSa4lZnp1953GOYG4b+DFsgyXRMd89UgNX7kfBAD+mGQVHacAjUUQXBSX4A244
	Yuur0BuCiYq7BEdxQOTQmTrDmBlhljdDHLyRwuvjB6sBUjOHMzVUhybU1HNw5wW+Q8Cl9nDHThbli
	gXnTOiNjOXgG66nrBsOpRuo6UU2ucQ+xwmBzKV/s/SrBsPpoMfrBj3A3MNeGjGtDMTNzGVmt0fqLc
	S0/JeJFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2OW-000000018By-3I0F;
	Fri, 11 Dec 2026 15:18:48 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2OU-000000018BX-1AlF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:18:47 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-385d8a00598so1450600eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002325; x=1797607125; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aBwMlW/F7TmnTFlVXG9FEW4xHPV77zIhCBh6J6wW/qU=;
        b=Cph39wQSpkqiEutpBiZwILvHv1slibENTJbAAnqgwZ7hPX3LXzR2IULmrPZSGrqgMa
         Ln2Otli/zJCKNmUpeQxbHjmaHl4fnAp0dM+pPF3fD3WzlOUCl9x7wd8RmvJynt7uLWDX
         OAf4mhdQ9nlP+r+iu3xzGctTksFdSytMKyiLFWKr4jwsbcoPcO/Vr8gNMG853TlS+EPW
         3kn8xSZ/F/vmuxiLD7Ga6dmQ2eNGmCliqzkzrVGJsUk4cbQrFVnqIXSxJwPqTKD+H+MP
         R7HDYvksRXhqV1A62v36aGGvzSSAlaJrISOQOFvIXvuaxj3YUni+fS/yLvLDkRvTHNOO
         BpkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002325; x=1797607125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBwMlW/F7TmnTFlVXG9FEW4xHPV77zIhCBh6J6wW/qU=;
        b=K1Cp+c9nc88/5tTuHkDtVUQ0FmG3MWbvjGWrK7YKmDYfWGRYFMhAMaqjX/Z2bQARG9
         U4WZbWvPA/vGqsdIkZPnw/rDxuTsryk+dk336oPyjUbyU9DKXbMeq2XKVYxtqktpjSQQ
         FeWXuoDRXS9bVu+5Y0nMcQ1oor9061AHcL4xcXIFLt46UifLPTLC+m4wqjWF67GXkWrx
         56okP7+8i6Ulq5zYqpz7NTW9Pkb+yJd346S/UfapFzaUXwFfH+v2VeJwXLurik6lodQ9
         YQb3dBB6+h+OnTkGx14QSCPJqJNNWEyvaJb9fO419rnjeYT3FklTBRN7Iob2hM06v9pH
         Gt4Q==
X-Forwarded-Encrypted: i=1; AL+hErG6rEXkRt+7GdT4reKChsz8wp+UGuwvdcu98rdvatlmMgbwP1EzuT6CLYz3YHERg9Jg72Euc+wKd7VaYM8BgqO0@lists.infradead.org
X-Gm-Message-State: AB4q+uFjsyTkQ4GiSEP3hFw7Sw1k6Fl4BDkZqsXDfr8IGPBto4Ar71MU
	d5XmjOWHMFh0NGi4g5ZZ50JP128uX0vsKSV5ID8k2IGFSYEpJyye3+bdEV9LLw==
X-Gm-Gg: AZFdTZcDJhrtBH/fl37YYCwr4Q/Jo+0+mqD2Ujm7LIXFxsu0LkLgg8V+w5PDol4svJs
	acXvLI7VXsabE6YKMbtmkopT3bE3Tu6fvgqTEqXAnUC7Y/DhxCyRv3kHIx6O5l95A6DVHKRXqXX
	ldeh3BWgPZI2/XGwJfBVTCajp676szH8ye14mLRXvbQk8emYGPDuSW1QdG6k9Gnan3Imo0S6DGf
	vdH+S0LB8bvxVwPBVEV1wNDka1zJRSQOpsvJPyCruDr5VnoZkDEk94PiQjddcIJYQRj+xY1DzQq
	6kOF46hlAYjx91AUn9C5FpgjRlqxSlWO8eH2ydH6EwBlTgC8smY4sqTL1m+XbH1oFWdpUBw/61y
	zbZrYGee2KL3aE2mVIykC1DAuc/rSjruhr1FzyfE5Ovt5kX7dEGxzZpbmegKzE6gdfz3owXg7QR
	W+nuyCSmOG+zYEkJNdz+WWrsehvSjsXyfW1CTYTT4sMZaBwd7UDOpTlq0ODBg6Oh1Q6t8H52a/z
	zsVyY1ZJ8ATGIstzFFms6+fRYXOQeeqIkmt4fvithn/XghL9AuwKJakOI5otyiRSi8JbEJiCWMe
	C9Hxs8vELPCh7MFh/hJte0g+aje7sFmyXXMyisX5LZosP8+NnRfyNF+c7/ZWgAdNbXJi/Pfh2Yu
	iJ7Idt6jboTLXXCYO2AjkTJw=
X-Received: by 2002:a05:7300:6c84:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389e361240amr2882195eec.15.1797002324912;
        Fri, 11 Dec 2026 07:18:44 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1dd7sm6483332eec.28.2026.12.11.07.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:18:44 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	stefano.r@variscite.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select as <1>
Date: Fri, 11 Dec 2026 12:18:31 -0300
Message-ID: <20261211151831.898287-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_071846_317389_4C242A20 
X-CRM114-Status: GOOD (  12.24  )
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

The Micrel binding now requires a value of 1 for
micrel,rmii-reference-clock-select-25-mhz. The shared Variscite ENET1
and ENET2 descriptions still use a bare flag, which triggers the
following dt-schema warning:

micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'

Encode the property as <1> in both includes to fix the warning.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi | 2 +-
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 6b1e34347bec..083a13a19180 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -39,6 +39,6 @@ ethphy0: ethernet-phy@1 {
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 		reset-assert-us = <100000>;
 		micrel,led-mode = <1>;
-		micrel,rmii-reference-clock-select-25-mhz;
+		micrel,rmii-reference-clock-select-25-mhz = <1>;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index b29fcdc079e3..d410dcca4866 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -34,7 +34,7 @@ ethphy0: ethernet-phy@1 {
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <1>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 
 		ethphy1: ethernet-phy@3 {
@@ -45,7 +45,7 @@ ethphy1: ethernet-phy@3 {
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <0>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 	};
 };
-- 
2.43.0


