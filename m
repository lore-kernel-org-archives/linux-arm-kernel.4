Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77472606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IkpHvA1k;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HT/CE582
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JvnerdQWZ4CE/GG4L4qJapyBUXN4//paRsVyWj3ezWU=; b=IkpHvA1kpHOeX7
	9lc1SPdc2d5lNMguXaZLqNmFKBczVooDZCrpGLCBmg9wRrXf035okDa1ZPU1Uxxw67ORS1O8daAIJ
	9f0uBUhDz1R9TM6H62eB4ENhvkEyzmVTQUoaSKcLtp1qTEaPG9PQc1zVdQCV3tWyJJkx8i8/Tc+XF
	BaN81vtxSYwOZd2y6gakZG7q5WtRleoU618SjPxJP+Upm5hbxRiDagRgFiEqNhW0qpPERu/iIhko1
	F8WMSx8KmeJ7rXWnVKNLjN27qCEoLxTZ/nKSObg+kjEn8KNNpcrNFz1oYEc8JKopsFrRDzRSCGWtq
	N0Vyn2eCXWH0bNiwR9AQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82Q-000000084ME-1e7u;
	Mon, 14 Dec 2026 15:32:30 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82D-000000084Cn-2IaO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:32:19 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b51389f58cso34720937b3.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 07:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797262336; x=1797867136; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvnerdQWZ4CE/GG4L4qJapyBUXN4//paRsVyWj3ezWU=;
        b=HT/CE582iQdiD+zjXFLXadifpUi4k5Dt5PzGOAPRVAsQl5ASrJ9j0/wAvzwKZv6mxe
         c3NjDrymRhWg2hi+bP0XLC+0l+TQuG5l9P9nWgjAJBlKhiC02VffHlzxU4XTixdh7r5o
         JqVsnDFuNUQV12bQzZ5hOJcxCCB6nVQCWCGTohnq4wswuXFNNc7zIk3TzpFmF2EMgOPG
         lk3faXs4aCOCt5zSL1x7uMlcfRQ6nhqkY33RNAi95m5ATwNsI5OpIapBzcGF0xWtIG91
         lqC9qlBQxOmSu5256cV5Rjjl47795YGB8SRAFfGx5g+K1g92RQIxmWnnAfW4EEDc2lOX
         Fc7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262336; x=1797867136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JvnerdQWZ4CE/GG4L4qJapyBUXN4//paRsVyWj3ezWU=;
        b=RkjUBD6/FZcrfNFdPfLPC+xvlO4X1GpeQQ1fgvFCDRB1m8G/bFYjQ9+TI29Bv/vU1R
         tedfZswoUOw7PX+RHUrIkHzeNWMcQHQa2x31bs7uiKZ0wKo3WsniECuuM0GkbTfvVoB2
         ySje/EGZWKjxEEbtsZONa83kfuw3A83J5Lerl1Ii8+bV+g6Rw2w/Zx/CB2VRn75TK32+
         zJ8IeIecB9pbnCD22uu5KTtqIuK+wAju650Phg/6N7sWmvFeBTf4enEJTo4RegtdaVYK
         eQ74JKSR1p5L9K9g4T+pPhebpBAN/zrXbndCK+oC0gRtTqi5jsAYSQvsv9XwY1C6GKIZ
         peYg==
X-Forwarded-Encrypted: i=1; AL+hErFyu/OheqLJurQqcR5DB+wqOs7XW+eQ09BjEqcJhV09wm0KkqifNy5H+lay8s8clxbeVaFvbmiURPyz8CIjbFQs@lists.infradead.org
X-Gm-Message-State: AB4q+uG/cbhWQ/qHZAkKm68YOQedP7gNtwu8jSgSGKTmzghevG47Lzty
	CWUXN3aMzcvTzTQuaNVR3C7/aV9JC3BE7RnUy6bBndkiQ3/zmYWfyoXHCo2z3dbIv3s=
X-Gm-Gg: AZFdTZcEAWQ2cBwrFIe3JPHRfOkPMH9Yv5O1Z9IR60PL79k51SDhomkBHbyTd6XMTNB
	6Fro1FrYYi1Ocj5Lg8SxkQOxLbOp7OUHHloEm9ehjky1Pykn0f9rVqJWLPabUlmXurDNKtPQeDD
	OdL4yVXpxc9UfidnCKLlEcczg/biI8bXoInsK47TMlvht9oY0o4UjHlbGs6f6I7uypJ1QhNXKYw
	3DuKcsbUt2MuE9WkeIG5rNrSDsFg9mzNZ/0NhQguq1xThOA47IDAGTjsJUhunaiFe581uCupLml
	BqnZRkmq/R+eO7p1cuzbxDp/ftmmwmssZOQySqHDKozSaY+pu6a9yVGYqXGhYo2QOuN93BVc8lW
	u7kvQQFLgDCJAnOBpZ+WGw01BCd+SIQ+8aI8+XheSlDmUVUWPCpSANOYji4nJ2fAdUVU7mS2jsU
	IEZb6xIGkJUWsK2mk2mVW8P2dpOpnWtEm5FGfDMbEWTp6QNWwZ+0GrGKcTR/Of0U39hrNMqmJVv
	BPgV9V9ur9p+agW4v5rWJQRkvggfU5NfbuGuQljp0hl5PG933IulYwmH+VF2dVgJruX44iJlJhx
	jd0X37ezgC2uhfBVzqWMNnPkhwECJpl9
X-Received: by 2002:a05:690c:e142:10b0:8b0:ee4a:326c with SMTP id 00721157ae682-8b7776f08b5mr19795407b3.111.1797262336277;
        Mon, 14 Dec 2026 07:32:16 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2636:dc00:b270:c094:9396:69b2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b848b3dsm26515837b3.35.2026.12.14.07.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:16 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 14 Dec 2026 11:32:11 -0400
Subject: [PATCH v2 2/2] arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable
 NPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-vim3l-npu-dts-v2-2-5d6f92845a08@baylibre.com>
References: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
In-Reply-To: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_073217_617650_94DFC272 
X-CRM114-Status: UNSURE (   9.07  )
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

Enable the VIPPico v3 NPU of the S905D3 on the Khadas VIM3L.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
index 4e1e9a502666..fbf5136c5631 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
@@ -97,3 +97,7 @@ &usb {
 &sd_emmc_a {
 	sd-uhs-sdr50;
 };
+
+&npu {
+	status = "okay";
+};

-- 
2.56.1


