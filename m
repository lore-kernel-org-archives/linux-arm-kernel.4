Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90365606A686
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 08:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dgaZQ7rA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWcyDBTv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CXMZlaEr95bam8ZqOIxKP6dyH/gKkCNxTZt8sb+cQY4=; b=dgaZQ7rARydALviytjeX8ijmnK
	5Hj3mXBja9zLuYw8U57+gSjvetDMyOMWfVnR2nT/bpxVH+5mlJXXbbS4Y26tZ6mVvnx96yTUeUPAP
	J8Svg8q3MlEz5THN18NFY2KEb5T3yaqBdqZO9GsTcm/JNRryeiY5o65P0ny6Ws6czB/wbvYnL5qRc
	iG4cYhEHrB026hE99m0klz4PEphz1KreXq3wa1PP0AOJzENQjH/Y5xOiyy5DqTq/hCFiCboU9X8xI
	BQ1r65UTYq8yYHRY4ytxxt6/srpw191M3iHqqOP85nCkxiF7KUQ4wDRCEw4zupjb0Ky3aS6l4QbUW
	/uzbCdUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBpy-000000074Na-0ZxN;
	Thu, 31 Dec 2026 08:48:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBpw-000000074N9-1dzZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 08:48:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8E0C6605F2;
	Thu, 31 Dec 2026 08:48:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798706919;
	b=zsZweh4kr3EEyvNUFV05X7eBum56vhrDQKTj8X/1bXkPpcYaiczlASvEfyPADNcBE9yo
	 cXGtpk8qVQly15Aj2XYza+unK597vZRgMf4ZimEi7oXbhhkYY0EzLFRHjFRSU36an0h2D
	 Eo9qw5leKnJ9D9pN/iroaHCcetJNrI5hdcls9iVIg+Ui2pDlrMEY8MOwlT2+chD/hjTfl
	 UOGhMIOZfHVrB/lmA22RNLFKzaS6LtxQdZJlMbvHe9obz61PfZ4qgm6UxYisOnq43jpY4
	 Y6IwWwKRjrXugDFohogLmvhhOGVU8Bf6j1S+DZ17Po/fBNqrac9by+hSRtrgxvLmifQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798706919;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CXMZlaEr95bam8ZqOIxKP6dyH/gKkCNxTZt8sb+cQY4=;
	b=P4qvzf8bMQDs6iC8YmHenT9had9uDFGU4lwsDdckseBXl6FQlqkmyk1B04zqZAAbISvy
	 mcZ97kWHVp2ike6spm0VWGYpWZeYuYm/5lowCaOrKNEPLt62YCTwblcKOlnl2HiPqymj0
	 V1LrrJjvy0WvrD2Jtj48XAKJUF4K9IXghh9fEyo32y31n/NjQQCOsjLisWY+G56yfmSlI
	 xMueR++PCzWwnefxLmNn4lDyV17JnbskjIJcuYWKmeR9C3mezZdla8xzzGA+oyuCwcMmS
	 Q8lueT8HojPFCLMcRz0sfIdOmf89tNYPcoxDKqN6pwIAovorAEVC7z6YXV69t0SCopQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF0541F000DA;
	Thu, 31 Dec 2026 08:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706919;
	bh=CXMZlaEr95bam8ZqOIxKP6dyH/gKkCNxTZt8sb+cQY4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EWcyDBTvkfeActuUTP4GIHMI489oorSbG8t7lnd/9QCgz2GtciqNWoOhfjrauLNjE
	 C6BUUCr2hCusfbvCA+/FnifWRtktcTeSUwwq36cmje4/jSjEoH/00yGdQiEBcfx6nU
	 idsT3wO45EPYSAdQHTbnGfZZZZN9t1qZgVKd+HeHg0Tp9z/Zf/K1ncaZzg8wi77H1Z
	 tjx/l26XynoqeF55LgrN1XaWmAFzW7b58j1vcibicNykS61iu47lyENBrg1fjbochR
	 0dcAPFLhcjPeD/v7WyzGA8CJUGNFNa/YyBOgNFdDU/HAIANmnr9QkJsTgW+mtJ1SvO
	 Diq5mc9O8hS/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A82E58DF4;
	Thu, 31 Dec 2026 08:48:38 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Subject: [PATCH 0/3] pinctrl: ambarella: CV75 SDIO IOMUX support
Date: Thu, 31 Dec 2026 16:48:27 +0800
Message-Id: <20261231-b4-cv75-mmc-pinctrl-v1-0-0584847679f4@ambarella.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANwWNmsC/yXMQQqDMBBA0avIrDtgok1Jr1JcxHHUKZpKoiKId
 zfa5Vv8v0PkIBzhne0QeJUoP5+gHhlQ73zHKE0y6FwbpQuFdYm0vp44joSTeJrDgM6SNcZY2zq
 GVE6BW9nu66f6Oy71l2m+VnAcJ7HCfhF3AAAA
X-Change-ID: 20261231-b4-cv75-mmc-pinctrl-a9c966699fae
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 Long Zhao <longzhao@ambarella.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798706916; l=1548;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=s/Eoc4rJ9cFtLoJdaiZKmf0LpUy++3McYIe+Jco22Cw=;
 b=VIywYA2P7UuZULWMeeAhnZaD5M+yqdx/u9HK6W1gm+wz/fuQKhiB+XYrVf3QkwKYw0/9ceM5W
 wP5rZqy/yIIB0Av2J+Pbc94+Mf/7RXH6+seXi67krxeUh5brrzpwS1X
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: longzhao@ambarella.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CV75 pin controller has a second IOMUX block at 0xe4011000 for the
SD/MMC pins. The block is write-only and only the SD pins are behind
it, so it is a second register window of the same pin controller
rather than a separate device.

Patch 1 extends the binding with the optional second window and names
both windows. Patch 2 teaches the driver to keep a shadow of the
write-only block and to route the SD pins there. Patch 3 describes the
window in cv75.dtsi.

The main IOMUX window stays the first entry, so a controller without
an SDIO IOMUX block keeps validating and working with a single
"iomux" window.

Verified with checkpatch, dt_binding_check, and a COMPILE_TEST arm64
build of drivers/pinctrl/.

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
Long Zhao (3):
      dt-bindings: pinctrl: ambarella: add CV75 SDIO IOMUX registers
      pinctrl: ambarella: add SDIO IOMUX support for CV75
      arm64: dts: ambarella: cv75: add the SDIO IOMUX window

 .../bindings/pinctrl/ambarella,cv75-pinctrl.yaml   | 17 ++++-
 arch/arm64/boot/dts/ambarella/cv75.dtsi            |  3 +-
 drivers/pinctrl/pinctrl-ambarella-cv75.c           |  6 ++
 drivers/pinctrl/pinctrl-ambarella.c                | 88 ++++++++++++++++++----
 drivers/pinctrl/pinctrl-ambarella.h                |  7 ++
 5 files changed, 103 insertions(+), 18 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261231-b4-cv75-mmc-pinctrl-a9c966699fae

Best regards,
--  
Long Zhao <longzhao@ambarella.com>



