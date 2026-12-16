Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E179606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lxoDJz3Y;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BdMGfpzh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4osYlIqIJuQMQLApITAweZMcyCf7Iy3acxeMmai6kvc=; b=lxoDJz3YkMLLpDtwulHHbCFbY/
	YUuNjme2icEsoDlUMjXte2OMZh5tntBkjq+/kKcPOT4bJ6HhN+BSYoIOdf8lutRDtdFsv0g2uroa2
	IRWalqcEC3PWBW9/4JQT0SyL2g+azylFngzNBxgsFTCQk+/r4o2JcmI+iXk4sFo/QiP8mUt7GkzWA
	SAeylnjtHeZeO1UD/H45K7nGU2A1A85Na4d+WAXRdWYHf70Nyzc4QhH4KkdtWm7l9xdLWDAjdKrN0
	93asHjQ3E1TGZCkhpTw9gZxKUq4VicDhxHyja6YaqNbNOo4H6DCWYPIFRMGHpQuGICOL+XPLv3eXt
	UGKQ8jOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrRU-0000000EGT5-0qnU;
	Wed, 16 Dec 2026 16:01:24 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrRQ-0000000EGSV-1uPu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:01:23 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b7c5cd6c67so6948757b3.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436878; x=1798041678; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4osYlIqIJuQMQLApITAweZMcyCf7Iy3acxeMmai6kvc=;
        b=BdMGfpzhq4XakFxepwvpZONqwFhtcvKXT2ip0Zs3/84FqPk7owQkIN5g0Z0+9t/D3H
         ve2PwRMS2LalP93oDM1Ze/aZPvShHoDybCYQFUGrAOk3mJxdpdKKc1aAmcxIuS/VRv7I
         8rXOka3S9Q6ZLqxnyWnTV0EV/zJnefjQUW0KuFEpcAKTmhCuwjK2PcuQ5c9WKuBBf3Hf
         cLoPKbgQhNnql3RhxgU/VA14+/oPb1sVHvFWt8xe/N9rt8N8EBT5vM6zmqp2wqbs3gxJ
         WH3tJ2k0ktCDu2J+xhHKB/Wn36i/4NRu8QyLJXfZO/hi0ivddRQUPC/kfXeq81ZIpSZn
         XYuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436878; x=1798041678;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4osYlIqIJuQMQLApITAweZMcyCf7Iy3acxeMmai6kvc=;
        b=e9LJUZIBEU+U1VOAbIN3AVRSwLdvurzLT3ZYl6QD9mllGhpouCESyyMyWgiwnW1Rbs
         f0bcYmTtZUYvF79gEKL6FeU54lJ5menYEVu5DDnZkg94FtBOvI3UNdgL0R+efsrTxkgR
         b4iTG3pc2/0wH12aTUh52wqI8OyXfCuAP96P8rrjflRG/KEsbf+oO0f9pnKQ3Su1pNSr
         y+wSV8roixCaLj90g2ImKH5m9xtVRorsGcopEngTz5iN5ZcsjXq8qGIWWAFJZeQipeJZ
         qH9GFqm8YOR4QK3fJvhiblg/WZbVWia1KC0m6UrEId9XcvvzWwTNuHElSkm097pitjrx
         vQiA==
X-Forwarded-Encrypted: i=1; AL+hErGMdsUh08Xj7q77e2VQnHf5zLUWDVN8I+4v1K9gcwOMOFxs08/QsBEJBQU09KhFDUTqgEg42DDnj0d5JZvVYhWm@lists.infradead.org
X-Gm-Message-State: AB4q+uEg7JaH5GmsSP1cDryEBVknCMCvLFvuo0SO+g4f6Fz+mXW1F5xl
	TdFJFvkI2wuRYoqZPLGVe4KBle5yMGhKxkx1IKzpRRrg+9qjsiyc0Em3LDuAj0KVM5k=
X-Gm-Gg: AZFdTZe29bPGTTAe7P0qUPq32vTELlvF8jHHyTSLdjLg/v8oMJibxm/c1Q8TOOHuxVk
	HJHxVO6mFdjCA6MP/dCcgU6EVCKEArgOUvG2o+gPYeeYB0PZv3AXL4bI3QoN2OKt23Qv6mLmL4s
	Q4mA+cdjh0F4s6vSd9mz4+khxw6ZKQFUes/IhrMdGOtYoiRw/V/dPbdiWsp4xYWT4PACI4hJ0+Q
	KbiagzwJtIepKNwCMt0W6srw58YRx94nUZV6lMKFRlYs2ArenVwr4EWDTyRrDHalgPJmMbp/xub
	oBJq30S+wGewIBIZF6/w78mgzfoTsB6SLCXeMXR9mL/5Xvyw9SxK/yeaPWVkxqKCzeZdnXrCmkG
	H1t+RD+8+sjfDUwsilmM0iUntPlCzfy6eSQed3DpuTGaamm0E3iV9Bk8Huz3mSGqMFkwHF+gjQo
	EvTVC6dJ1SJ6HcVfmThyT5owixRGIiDAODe0iW3b7Ey30nq+fz8HS8IQRG+g8Y+apDR/cTNOL7n
	NVVB4mKCg6nmspkq8WVLlje728jUhQrK7rzL9iypw==
X-Received: by 2002:a53:c60b:0:b0:680:dcd:44b5 with SMTP id 956f58d0204a3-680a3df40f9mr995406d50.21.1797436878408;
        Wed, 16 Dec 2026 08:01:18 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2722:d00:60dc:54f3:7967:2ee2])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6809503af35sm2151621d50.0.2026.12.16.08.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:01:18 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Wed, 16 Dec 2026 12:01:09 -0400
Subject: [PATCH] arm64: dts: imx8mp: Restore arm,primecell-periphid for ETM
 nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-imx8mp-etm-periphid-v1-1-2be1d0f8b93e@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AkxZbcpXShXW+dRaxISkii
 Hcv+A7wdjRWZ0OSHZWrN/8uSBI6wTgPy4fqhiSIl9iHGHr1vD1yUf6yFlYvs5valdM73u5GG9A
 JSuXk27k+X8fxB0WkHaxlAAAA
X-Change-ID: 20261216-imx8mp-etm-periphid-d3efb247deda
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_080120_510145_FDB3E5BD 
X-CRM114-Status: GOOD (  12.06  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid
at etm nodes") dropped the peripheral ID property from the device tree,
causing it to be read from ETM registers during boot.

This causes early boot hangs on the FRDM-i.MX8MP around 5% of the time.
The conditions for the hang are:
 - The ETM register read is performed by CPU1, CPU2 or CPU3
 - CPU0 is powered down (cpu-pd-wait)
 - CPU0 is not woken up by ongoing timer events, IPIs or GIC interrupts
   (which are scarce during early boot)

In testing, ETM reads only complete when CPU0 is alive, and if nothing
wakes it up, the system will hang indefinitely.

Readd arm,primecell-periphid to the device tree to avoid the problematic
register read during early boot.

Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm nodes")
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/freescale/imx8mp.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
index bec64cbb3634..96d49defdd9b 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
@@ -415,6 +415,7 @@ soc: soc@0 {
 		etm0: etm@28440000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28440000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_0>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -431,6 +432,7 @@ etm0_out_port: endpoint {
 		etm1: etm@28540000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28540000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_1>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -447,6 +449,7 @@ etm1_out_port: endpoint {
 		etm2: etm@28640000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28640000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_2>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -463,6 +466,7 @@ etm2_out_port: endpoint {
 		etm3: etm@28740000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28740000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_3>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";

---
base-commit: 0f2b538a0e6998c94dc02dcd241df4fd668255a5
change-id: 20261216-imx8mp-etm-periphid-d3efb247deda

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>


