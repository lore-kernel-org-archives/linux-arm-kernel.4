Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44638606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QOVkgJKY;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g/6gNPy0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z2yrW99IQ+lODTit7YRArHC5EtvMxMm/59yZZ/MaUU4=; b=QOVkgJKYzMNwptLzxDKMTZOrFK
	tVS32pH72YZ6ByShhwFRhU5buGA2tRJ96OxdBCbbyNfrKzROfGI+Qx9/RVawmGzYhcEN1X27gD+Y0
	QUbF53Zf23NwHPaM8rYWn+GNJt8a+3h5kn/xe3juDKQYcH/yQ2X5HUhe18i3/I/FuA0yP3ZXjtvO7
	jbWZqV/GQAc9lNIKhSGq4va1npFxQXm4HkZ/Qhrb3nALIIxhxQl3oYqPo6TOX8ncAWlpREumZUPub
	eHfaC806imqroeEsKysJNVCJ4nhKPe21rOe0z21kN1OWvSUgAoAEpSewEWKcCTpRxtolHj4ht+2Uw
	XDZY1HOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82F-000000084EZ-0P1O;
	Mon, 14 Dec 2026 15:32:19 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82C-000000084By-1q0h
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:32:18 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b5981c4834so31578947b3.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 07:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797262335; x=1797867135; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z2yrW99IQ+lODTit7YRArHC5EtvMxMm/59yZZ/MaUU4=;
        b=g/6gNPy0UFqjP5aPUUuJTpY70qsafd057wyp/6Dm0zH5UmHAy2b4IE9DwpfvMpI4fw
         yYA7gmJ6msutOXpLdxHIM9lmFLivb4nbMCOADEJxF5oZTv634Y2Zis4sZI/15FElsSuL
         i15uXMBnFh0/3kvN2lV3LpHeCOTdsE7gL1sm6VVUpJQQTcFoPYGid8VRSunzszJGhsFf
         xJY8RnGb3aziSS1YJRySa+yoo31xxXynObzFNYFsTyjhmbEwy1lhKvmvNNdMhR1XDzJL
         dNkmmEskVvxdlBQQVJiqmkoTdRVFKQrItQJMKw/mcmwKiz5FVbmJ1zT3WmycdJiD2F8Q
         KIUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262335; x=1797867135;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z2yrW99IQ+lODTit7YRArHC5EtvMxMm/59yZZ/MaUU4=;
        b=rGIyxbx6TlylS3gpedOdxnv1YaZsfeKRRPQdtzY93Dklzx9ksvgQiLbGG7RUn43yGu
         zGbOQIuBF7aEN8KdC8ZVxCCR3R2frSBd29/GsHGW6j7vzbQ7FdGU/FU5p7RZQI6t1Pkz
         6h2aQgOgxjy7l3ZTbRKGmz0aG2w5O8Y72GadaliYmEruhg9VyUiOWOBxVvi2pm62rzY6
         0hVXORJrf6gfvVfdlN179Xb3GeMk55JfV+zv/QRXQ/2V4qHtuJ6VJd06rWB8jWXnTU20
         qJGQ8u/RcIyWlttqI3mO8UHWx5y1eekCTg1vUXRR/xq1Takp+wde2P9HEXg4QV4+0LWj
         gD4Q==
X-Forwarded-Encrypted: i=1; AL+hErEwwKDR1nRqSsibQs5LyMt0+aV66ol6Db7YQl//2Qnm2/on7ceXn3EG7I9E8cBgdTx+O0lOv/9b49N+2PBvRZd6@lists.infradead.org
X-Gm-Message-State: AB4q+uFQPMk5VMQAJvU++T95NQHrG43pqh0papVdfkTR5E43w+dUKPIl
	qzrhZv3hpb1Mm/36kuJbqM1RVU8XNYT/xfaZeh6IBbQSoC5C5fIaT6LBfS/4Y8gEF3k=
X-Gm-Gg: AZFdTZc1bwqLYfyVqrQplCAKFWjEJvvqzpNYZH8SsvODCqtJ4VH+VihpyVxI1uNJOM5
	ohWOfvzG393kgpGV6dv3V30+y5H1EPForF21y+hStWeD5LQfYhtMycNTlKOAhOHZC9tCfl3sfvq
	f8D727hefJNQ7DFk+CQ1incWSDGfolCyQss4zN82AojFUZ7CJfcxJInIM6ads5nICjZnBZGX4cP
	JVy25mcKUuirQ9Qsls+m9QdK6eS0Hv4dr+T/C5d/rQqSYDGTkzOVwQYGwuxYKstkAlxm5r5x/04
	Y4kyxobEaAsIYc+AcwLUnxQeNORXCWQ+PNLdk1B5ppLg93TaxH5hjAHAkvvDYIrIq95OSeuv3vp
	uz1n2RoV/cMWpvcZNAsghn29Q6bmmTjWC9iwmLjPyHMBvVoSKe42g1x/odQOkJ5Edb8dw5ar028
	c0SF2yu0Jqm3Fse3DGFAe32Vb4j8TiMG8RRklj/t9iZs29zDqDz9QXa9PXGu/OUAod8b1uF6Llc
	wvIkDp2X5ufl87nIWARaZuI3Kt19zbVgpz/srf/HsQ1uo5JPAPInQWKGhvar2IeDSnTiL2va6Ni
	VMvPInGBZVXpNTDz20M08P7JOLC0C5A=
X-Received: by 2002:a05:690c:348a:b0:8b4:dc5f:a85a with SMTP id 00721157ae682-8b77766657fmr28967687b3.63.1797262334686;
        Mon, 14 Dec 2026 07:32:14 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2636:dc00:b270:c094:9396:69b2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b848b3dsm26515837b3.35.2026.12.14.07.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:14 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Subject: [PATCH v2 0/2] Enable NPU on Amlogic S905D3
Date: Mon, 14 Dec 2026 11:32:09 -0400
Message-Id: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMsQ6DIBAA0F8hN3sNYoqVyf9oHFSOeomKAUtqD
 P/e1L3rG94JkQJTBCNOCJQ4sl/BCFUIGKd+fRGyBSNASaVLJStMvFQzrtsb7R6xVnfdWNXowUk
 oBGyBHH+u79kVAiaOuw/H1afyp/+mVKJErWUtbe3co6J26I+Zh0C30S/Q5Zy/J06AS60AAAA=
X-Change-ID: 20261203-vim3l-npu-dts-72569d296bf0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_073216_494873_DEE59E98 
X-CRM114-Status: UNSURE (   8.54  )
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

Assign the correct interrupt and enable the NPU on Amlogic S905D3 found
in Khadas VIM3L. This NPU will be supported by mesa's existing
etnaviv ml driver with some minor changes:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47056

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
Changes in v2:
- Add Fixes: tag to patch 1 (Neil)
- Collect Reviewed-by tags
- Link to v1: https://lore.kernel.org/r/20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com

---
Daniel Drake (2):
      arm64: dts: amlogic: meson-sm1: Fix the NPU interrupt
      arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable NPU

 arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
 arch/arm64/boot/dts/amlogic/meson-sm1.dtsi             | 1 +
 2 files changed, 5 insertions(+)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261203-vim3l-npu-dts-72569d296bf0

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>


