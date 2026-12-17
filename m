Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C093606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 20:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tMZr0nOW;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ec+gVOft
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=; b=tMZr0nOWYLEvVA
	q82sXbMH48anpCDTOJHq+QMRFuIA6OE0wLZ5OlAMjft/uRIg+PnnlVFpOMYf8toukYrO3Qi7rwVUu
	RksHCDGlfc1imsCqEi3vexR5JCVZmi9rbQ3840ePT7x33Mrkxwr02QZ1nw20jiNBCJeQPV5fT8kc4
	U+cZGvzAuDPWpF4oLRjm2nZypgOyZ3hBLqIM2jR4xvNTXLVLxZn8Mts+EfYHlFiinjCvB8FNLcY43
	S0WfINRuSmBIZ9zB/YkqukeESnej8V/ecGzzpEXhGta72yDVx4wcPgWdRhy0Sj+gEpVm/ZPhOi0d/
	HbWlRnUWN8SjzIsr821A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHqd-00000000L72-48tx;
	Thu, 17 Dec 2026 20:13:07 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHqR-00000000L3M-2GQd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 20:12:57 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso10725815e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538374; x=1798143174; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
        b=Ec+gVOftjz+cAlS0iAl9Sy/P8DS59G80vnlxretoDa+Xc3zytKKyd9nvmCiyhXgqfW
         9HMVAsKI2CKaFLqt+RB6l1OdgltNqKgomT2o/CHOkPvd3Q6BgEZtUQbscYwXyVMLpwr+
         fil7OSFzXoBDoRxChjlAoocFVjrZ25xaY0mC3z+AFO7hx+OeeIhCkVs+YeYqPHpuoEnt
         wrDDIhFc1TFhVd8DmC/FTpk5s9x4R+U4UX+piO/nskqvQh6Up7NOOA1GjMqQDxJbKDVR
         ipMpDw+BJXidIUAigOgs+SzMaEMVo28pYNsMDiDiJHuTAX2Vbr+RRS+gBf8Mj5IBfq6r
         IXbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538374; x=1798143174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
        b=0sgx3qq+2xYWea3eDwm5ApPJWt4QDjgUqI7lwwLfndrAiFOZqu39nc5aRh0JzDs7/e
         kntsAf3rJ5DvC0hIW48au/zbFv6/BuzO/f7Dg9tyJJa9vyruWEp0rznhY6ecYgvksAOp
         2SZBPgLdEBeIiwW6JfMlps6vPA6E0Igs1Xco/+68kIoXGUdVi+fgJyLXWK3TdCnemG28
         vUNS9PJMyT8wQu6nBooBpGuWOHL7NMCfKq9n6dFWXaOUgEAVjFYuVGFSOOusDiYLC+1Z
         99fKYlyYPiTI+WYPR6PlyjD0xpGdk3l8wxkgl04/EwZ2oXtJVwiUb+Zr8RTQ87clcx4w
         MyiA==
X-Forwarded-Encrypted: i=1; AL+hErFCrPy/LpnoTi0MxYmQQqZZpvFNbQnchCWWMEpF/H0tbuj2CA2cPIfTSEpYu+9LOxjkWNpfVnadtemDBQErCoUR@lists.infradead.org
X-Gm-Message-State: AB4q+uFfLrQhFq7EIpcg4MmwTfTtiOnmrtHhsW7wdZ0qie9rusjTrOBd
	K5IjRD2xQ5kykvl4FwZ5GAYLF99W0xbSOF09f9Wb/pYWbJAeIWwxre/atFToiWasE38=
X-Gm-Gg: AZFdTZdMtSzXl5/zaXvrJT6xcfTuFeRq1qDXSGLzc4K2aRIwBes9UqfCao4TAoqK+/j
	wdKaTCW30CtplaVtkWThFL1MHWivF2bJX8gmGpa7M6uxOU0WaNbfPvvBWbh5pRZ7j7OgLiPyB7X
	v9SmCzbslAcV10jDBEm0HgJu1Pb2PDSoYA2lzzNbJg2GLBKjAykx0sgE1E8VHy6tSFSyjjZB68S
	bRMUZzgtxPSVxI6I9kEFURB58bBbeiDh1Pwv1+aH4KlRoMoGDijGNGEh6hsOtEH5gIGNt6PImbp
	SQRullg5aKYxmzzPFJ0Qfs0lLKdE6QvS/Q3/5poFiyX6Rg638Tk8fPJcg1MuVA9vMiPZahzc3uQ
	yKRN1d17xvDP0LWuAKDCZRdq3gxWC1vSoKx8U394KOkRfBxdg0rQyjC/tpgny807SX3FcIcDmb6
	46gRbDiYV/Ia5+Ksx308xgwkQkEfSRdTMJ+xtYpaSighzZTTf7rpTnGdP4kkaWJIfZLtrFPQCPv
	47UfG6bgWDNkOiljrEweItpb8hNG0kxeMxDwKR6AFRHy7nwSnqMwelgNT7ivXUWBsWeDXku1375
	WYp3CjNp6LlBhWEx6lj7sNHnSPY8HPtCiwyf9S8Rb67f9bR89kPjpHPvEeIg944YNIHAUA==
X-Received: by 2002:a05:600c:37c8:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bd9e0cee8dmr61810835e9.24.1797538373761;
        Thu, 17 Dec 2026 12:12:53 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm10575225e9.2.2026.12.17.12.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:52 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 21:12:44 +0100
Subject: [PATCH 3/3] arm64: dts: allwinner: cubie a7a: add SPI-NOR support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-a733-dma-spi-v1-3-6c4db198b44e@baylibre.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=NODlL5H3bBuwkwyBn7qDOE7U4irrVbIPdwgUFQCAt+E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTva3fl5ieegoLOkR+KH5O+edmdPncj3RjEs7LX1zT
 qDkZ8bWjlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEzE4hDDP8U3DPlagQX1x5sY
 Vt/wym2eNnEx944UplbHe1ev7D7zdSbD/8IQ5eW9M3fYLZVr+P6oX+aFgMBnD62qVE3leX9F6g9
 f5QUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_121255_846398_5D7E8149 
X-CRM114-Status: UNSURE (   9.37  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

spi0 is wired to a nor flash on the PC pins.

Enable the bus and describe the flash.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index d3f2709d6de2..4584146f313e 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -372,6 +372,21 @@ &rtc {
 	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
 };
 
+&spi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&spi0_pins>, <&spi0_cs0_pins>;
+	status = "okay";
+
+	flash@0 {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <40000000>;
+		vcc-supply = <&reg_cldo5>;
+	};
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;

-- 
2.53.0


