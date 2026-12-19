Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEA7606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nfQtrrDe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5Ml49I2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k6ThgjV/rMMpFC8m/pH3d6sHXdyUJHwZ2+QEuTeAO4c=; b=nfQtrrDeNzAZFjayhH+TIOpvIU
	sz8A3mLlsP7vGMiRzSb8OqV7xmMsUq0MlU1bkoODQHOJdf/MBnni1ElkwrN9a7skbY4k/ME3aAI1V
	X/YDSZAPtmqlkGAUXM1dEOIDkpXaDqk4Io+8XUEuXogYlYrqrD5Umv3sjhuRsKPBHpSXkJylUOuZj
	Nslu93J7pBPw12Dha1xdwDqJGmibxX7sHVNo8zqKO34nD6XkWj2Z3hA3ikLr4gW4j5gkIFKCjN5yM
	YW1hjYkKU/OvXMAJo5HLtIOWTTFPB7mx7/+dJ7OavQ3393UOqUhkkUvCDaxPGI/5QCwJjYHSXbCaz
	ag0S5GCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesFv-00000004e5D-2nLo;
	Sat, 19 Dec 2026 11:05:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesFt-00000004e4S-0OCb;
	Sat, 19 Dec 2026 11:05:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68E2C4524F;
	Sat, 19 Dec 2026 11:05:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797678336;
	b=njVZhlYCFa+AXnXiSMaorSWunR1kYykB7fRvQwsZI/alyEZmTn5vy6V16H6cZ5DGE5tw
	 jDUdxf4yH9MP3ScT14epJhEMzeThmyJPGpfBUo+ZhIOG+yNYbzK0Xg+fvKt0Fp8IkL7Ab
	 LEwZ4XoMBjkdaIpt8VAhwarMmAD+EnkpGXxC4zzJJwi3X/eg6KbdKs8+p/wiCPFgS2L6w
	 bRFRHjNbjeVUAV6p+k64pYylXI8QVyswOR4ftzzc2KKpUAOvb9cFqx75CcHea3WWSKocL
	 ELQNip5xhFvtAFE1UWFQlTS1hRsQIKwlIIghCpBzXtlCmoShd0XY46adqpDFDAuOixA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678336;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k6ThgjV/rMMpFC8m/pH3d6sHXdyUJHwZ2+QEuTeAO4c=;
	b=yLyXIp8zRZTmt1Lvwft4UPWPMvgXUx+Wa0Eq6/arh3BAIHkJjPI2bnObpwkfqP2jpQzb
	 /gx3GSwd8KJmz5OQA6Ad67eQUjpz9vrP4KRVF4RHbXDMlxWrJ98BUrgLCJYHEscrMdu/Z
	 OldBbRV48U2Az2VRkXHfM5esHAI1ow2WxQDbpIn/bSZbX8JPYjZOVOoRE4QhNl7YZXmqK
	 GbJkvrtsg70YUVSFJJOcsPtFpc6LgWqbsVhpSwBJNIaat+AB1kdj2pmjReEDrJwbGGK7m
	 R/MgYY4xWqderSIMBBm8vk3XuDRmST3jDOPnx9cdl+CGKEY9Omg0R6vF/9d0QueOJeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 247E51F000DA;
	Sat, 19 Dec 2026 11:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678336;
	bh=k6ThgjV/rMMpFC8m/pH3d6sHXdyUJHwZ2+QEuTeAO4c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X5Ml49I2WrCHdoEtXxKQAn9/dmh8yJHbxMkSOIOSftvnephY/YQOvHXFeYfRzoIri
	 tBZZwZ/VasIvdewjtonZM6XFOkRr129Tq/HcO+LoZ0S6KdcYGBQ+V+gmfiMu1mGgJ5
	 54hgwP9IEFWvDn5HKwuEjB77DvVi83akR+I1nPwkCr5l0tNl5V/cUr4zuhLU6uS2Jt
	 lHTA0uc4RE4+5Ca2ezJ91pvmGD0TbfoWduRF7fWaL8UPB78pYLUJA5wYK6Dcx4hZE2
	 Q1UupQr27hdbyBpOH8V5FlOKDWXqNsEzX+95J6Liz8aIOrnQnw54G8S+KI2qrEktga
	 874DIFrkzIbiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A37155583E;
	Sat, 19 Dec 2026 11:05:34 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 11:05:34 +0000
Subject: [PATCH 1/2] dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-sc2-pmdomain-v1-1-2f7aaddbde47@gmail.com>
References: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
In-Reply-To: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797678335; l=1810;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=aG7cGL7Oc4trVEq+sAxAaxFBi7zOfPNQIAly7e2qOCg=;
 b=wOK/LTefPyMTisPiHejK/zCbdAzCL+Q4eovTLvZH2wSja78mpeCKbto5dkR/HGpFpNhdTwHTg
 rVgkRgjpnWdCeA0Ni0zCigVU5S1AE46Yl8u+4XScxfmelNoEX4NMncC
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

Add the compatible and the power domain indices for the secure power
controller of the Amlogic SC2 (S905X4) SoC. The indices are the domain
numbers used by the SC2 firmware.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml      |  1 +
 include/dt-bindings/power/amlogic,sc2-pwrc.h        | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a289dbf68034 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -20,6 +20,7 @@ properties:
     enum:
       - amlogic,meson-a1-pwrc
       - amlogic,meson-s4-pwrc
+      - amlogic,meson-sc2-pwrc
       - amlogic,a4-pwrc
       - amlogic,a5-pwrc
       - amlogic,a9-pwrc
diff --git a/include/dt-bindings/power/amlogic,sc2-pwrc.h b/include/dt-bindings/power/amlogic,sc2-pwrc.h
new file mode 100644
index 000000000000..b95e0b83f63c
--- /dev/null
+++ b/include/dt-bindings/power/amlogic,sc2-pwrc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0+ OR MIT) */
+/*
+ * Copyright (c) 2019 Amlogic, Inc. All rights reserved.
+ */
+
+#ifndef _DT_BINDINGS_AMLOGIC_SC2_POWER_H
+#define _DT_BINDINGS_AMLOGIC_SC2_POWER_H
+
+#define PWRC_SC2_DSP_ID		0
+#define PWRC_SC2_DOS_HCODEC_ID	1
+#define PWRC_SC2_DOS_HEVC_ID	2
+#define PWRC_SC2_DOS_VDEC_ID	3
+#define PWRC_SC2_DOS_WAVE_ID	4
+#define PWRC_SC2_VPU_HDMI_ID	5
+#define PWRC_SC2_USB_COMB_ID	6
+#define PWRC_SC2_PCIE_ID	7
+#define PWRC_SC2_GE2D_ID	8
+#define PWRC_SC2_ETH_ID		9
+#define PWRC_SC2_AUDIO_ID	10
+
+#endif

-- 
2.43.0



