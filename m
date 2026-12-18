Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A002606A337
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vL2CS5FQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFA0pLGs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=; b=vL2CS5FQCWYfYj4ikXs3WdYD6F
	4l+JcU8j+5q9aLJ5sL5bVY3kAvgQ1OY3d6ln5xZmT1ISx9DyL0hBmTDC9d1v0JtfoW4VJRhsJZkjj
	K9NgtgD5dD7aroTTGtOD4JZOEv4sZBKD09E2vqkl5f9ZsmuL/Wv327+sBgeIR23pUU5gBLSGDcf0w
	1S3om93/j9E4MNB5vDRb0IOLsAVGvTzHpj3fIRqGf8Oj55jkzNQbLwQE71rcLiip+3vxhDUemPqrW
	2FaO2UNvZ5Z1JU5LSFyWeD+IyLWjaAtMPFfRcAXMFo8K4CzKFeUCtblwezjdFusf69Xjxde7Jzt4P
	aW8mw//Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUoy-00000001wuQ-0ld0;
	Fri, 18 Dec 2026 10:04:16 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUov-00000001wte-0iZU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:04:15 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so289092f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588251; x=1798193051; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
        b=lFA0pLGsE3Mjmg+P0EA8w+JQDgKeFMdNzTUS6R9/xqfMLhizEHCSVNGTrOz2t5mcU/
         1j/NSO7eFmrHgXkv9wkpbcFVQjxlXjYcCye/oWPILuZyrm8T0tmny8z9uB/Fea4C3CCg
         qlTLsixFZ7Fm9UYMVsyyhSKD+qfSbyijUvUbPo4WDzdXrxQWrAKpzfGHQQHlDLO/aW81
         mQZ8+6h1a23K0P+9R/5p3frAlF5nJx9V3np7h9jNd7Fjw5PemRMxbkfqyVWhZjoLAhxY
         BM84XTgT1TiBUa39aTbD0n0ozwCi56ohgrgFvu/9DCc7Q0g0MWapzrYkoAg2FV3FZ450
         gFyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588251; x=1798193051;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
        b=IUhUPY04SgE/g66Hv9TTYPhYeVkE4piQLhA/pQUjjHdkn/ZUR1qqfn02roxClE0AkE
         BVYd7FBD8nZ8t8HKUyvMXw+oyMhzDoXziiP5sF77Fu1w6K2P/sT6krv6yeKp8F5Q3h+Q
         mbal0bx4I2/lgUXHu+AdTHg3og2nw1CyTDtTSx4kUWlMduMdaC/aFJmBSdurUQS5TZoT
         +RxOCn7b3GnMBRxpVFSkS9JZH3Y1kDpxwrfd76TQRz96ru1hMKbqSSaemlIrS8SdpxWY
         heJMIZ+/1tbfr3fYDn6WQ2r5fgkd+hFkBQYb0Ag19rx3hZlMaqAG0xvcMK+Um4JiZ3TU
         xxbA==
X-Forwarded-Encrypted: i=1; AL+hErGoYOaobRp9xFJYJdAQXJTiC8NQQuZ09VNnaPJclZWIuDcgIOmZCwQQm2ekuTiJZI29dP2fz0ZeBl8B82vTkq6h@lists.infradead.org
X-Gm-Message-State: AB4q+uHNDFFjpUhhEye9w8UZZEpQM0LfVu3aGFOpysouVsWQaOh823GJ
	bCGQcridaYtj+/a08MaWX4NFE7XUOi/NVUvkjz/wm88NFeo15w5p1uuo
X-Gm-Gg: AZFdTZdLNOo9nrz3c+rqz66j8AWNi6YNZGvUwquRs21Yksd4oIIhoBKleFTL5W6W3qw
	gB0RR5QnBj/afDp1Tp3M8z2C/lh41htPDDSfxlRA3EFuGKr+V9fZNzt7dO9kRwTlNd6CFMyQDE3
	Bdy0QcCy1f/IDloZVVK4fst+i3HTzA7c3n94kUwoEV1gb+AWxe8iAcyEWfU0XJ+mzMaul2cccRc
	yoK9v40E5mz1Vtmp6LC6a+LcqUA6Xo9kTFUP8+dPZdd2xS5MXW6nYSgxGKzc+ec3mJw7iJF8pDw
	78pTCBC2yA8WG2KFQknDPmeYjj5yoXvgiS79J+/TPqBUi5+qm4CY1SNs3fm7kOQ8zVIOi49PYCL
	pV+1IrSilW8XYDc5cEubCWo+ohQVBl4b+H2Ji5C11l/HjkQqMM5gQXNiuVO1dDEvLdk1Bl5EiiD
	7oGJVBUhgL2n5etgW3QrixmKvWuiNDcFfputuvhzNbLYKX190B3acg33MbFWr1/gaZHi1WnwZ6l
	qDjNMzOHc1EqY49FvyJb4nYcCvitaVnSAlzOYRDl/lhVKwlq/QibFcfejenw5V1E95jcWm5AtbJ
	SAn28q4b+5PPUXL3cBhO+8fE8btJQs+ssPdu8jkVAjuUnE0FCWI7kU/yLcty9m2wwC27EL8crpX
	7VaZd8n/SP6CcEv64hzTRpF+dL0uMRUrbMjekm2yT2Vp2hckXyfuzhJsaOiv3Gc9DMX30jeFCqB
	7Bsx4ks2jBk1g=
X-Received: by 2002:a05:6000:3109:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4eb856ac340mr10906194f8f.24.1797588250771;
        Fri, 18 Dec 2026 02:04:10 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm19799427f8f.53.2026.12.18.02.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:04:10 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	natasha.k@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH v1 1/1] arm64: dts: imx95-var-dart-sonata: Fix TPM reset GPIO polarity
Date: Fri, 18 Dec 2026 11:03:50 +0100
Message-ID: <20261218100350.1485761-1-stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020413_854684_27C56291 
X-CRM114-Status: GOOD (  12.38  )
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

From: Stefano Radaelli <stefano.r@variscite.com>

The reset input of the ST33KTPM2XI2C TPM on the Sonata carrier
board is active low, but its reset GPIO is described as active high.

Since commit 95ae1ad34565 ("tpm: tis_i2c: Deassert optional reset line
before probing"), the TPM driver deasserts the reset line before
accessing the device. With the incorrect polarity, this drives the
reset line low, keeping the TPM in reset and causing probe to fail.

Mark the reset GPIO as active low to properly release the TPM
from reset.

Fixes: 7122bf640f67 ("arm64: dts: imx95-var-dart-sonata: add TPM reset GPIO")
Co-developed-by: Natalia Kovalenko <natasha.k@variscite.com>
Signed-off-by: Natalia Kovalenko <natasha.k@variscite.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
 arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts b/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
index ed3e2e1b995c..549f1e9b1c5c 100644
--- a/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
@@ -302,7 +302,7 @@ st33ktpm2xi2c: tpm@2e {
 		compatible = "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
 		reg = <0x2e>;
 		label = "tpm";
-		reset-gpios = <&pca9534 0 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&pca9534 0 GPIO_ACTIVE_LOW>;
 	};
 };
 
-- 
2.47.3


