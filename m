Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDDB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z7rb6YHW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLfjrDLB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6Wjnxh8BT5o2EaVHQKU2z3uuuVkI4LEQKEHI7BxO3tM=; b=Z7rb6YHWjuQgVEfo8MKU4TYnPv
	Lt6MBUTYuw3/t56KL4LQ/1OocTpY3+EwDPNEjQkClDNL49MlWpc/KokVFzZve/Iey2ZbNGjhWi4de
	8td4SXeX0U8QCDBNV3PsVFKg+Z1CVf1Q5Pd3KD86u4nu5EDyUpXleZG5LoZQc8jW3W0ObqYnlSpFP
	TYOTCQ+0ZTEbsAi3AL7+uaiT3su+N7ZuJQaGzXsloGxBvCplUCW4ZGCNCFVEWRb51aM9vZ+q/PVh6
	rxo6FnuGJQl/THWYv/CvEl0Za5x9gUyBeLauosqaUPXu/zh3RgDJa7n20vO+PRieJlmcOVe3j+DtZ
	nuYsVenw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4d2-00000007Qod-3vkv;
	Mon, 14 Dec 2026 11:54:04 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4d0-00000007QoH-2cTP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:54:04 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso29618255e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797249240; x=1797854040; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Wjnxh8BT5o2EaVHQKU2z3uuuVkI4LEQKEHI7BxO3tM=;
        b=gLfjrDLBRJCWgVEMBbdi71HeTl2ZUJTLjNw3ktgB8uwFqouJ5MnDQF8A7KWq7/1I9R
         wfEAgM/JTWQzP43QdjurwtY1VycVwLB994DkMRm7tINXjP1fkmhzma7UxYQUeUHbaaih
         SyRu7DXX2vDfuVMzHNV3J9AJF1oJ9N4wK1Afjh/NOmSeM2i8zlebW8AsX60FIOQw4J30
         PVjIV7AS7Wa6RzT+juE4UrvliAXm86eUkoHwSTgaVisr9E0VHGPv4qO9Mn/1C65ZN4x1
         oBUxoLPhPaf/MqbeErkuFiSt2FsaOsEDj13/nRQu5+pMmxSEsA3UKmNWEE5zrvqC+DPl
         mLJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249240; x=1797854040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Wjnxh8BT5o2EaVHQKU2z3uuuVkI4LEQKEHI7BxO3tM=;
        b=L9p2p13XMZEsMHnamZS3F4YmNWnFdWCoAZfL1AlwsEvC8QFceH6Rwh8e46LDrlfHl5
         M5SQPY4qLraXKAWZgnsnPyEFWAYjq/etLQ1itrMDyOwQU2Q1V29wDTTQCphO7CSbY2Ry
         o+0FL+w5j+SnnuxzmOpehgfx6g4dITzMouSGT7fYt29HHT0h3NQQIc38mjbQ21/6snhk
         HpUHpOxuwSeoT/skGVgSwwXAMnfVfmrH8DJGIKwiG+fiG0kJvI46DscR+ou7u8EN461+
         bsgN14gG2ed/yDZMxlp9mNO1a6cWJP5AntEP7N1TJyJcmVFCuU3giBVX/n0Y8E5e5NIq
         trEg==
X-Forwarded-Encrypted: i=1; AL+hErEOTERA1hjBFMSJEREEW3uvrllVQJkukbDg+rSbscQZHxcDVY8T4cJyfkJk+sUPh6GauBFXaXTgBctqaDCDIHKx@lists.infradead.org
X-Gm-Message-State: APuU4Z8Pe+9iquHKwRlG31vlNV81e0RLm9MN3AX+sjxS9CDQ5lidGemS
	7AFz4BbfNqMiMn9i6sjCfL3nrynXdALAOQWvtKe1vj3IJv2K7Me6+JlF
X-Gm-Gg: AZFdTZd5SzQRQdcAAy/FNN69+kHzVf2Wbp/6aUcImK9q94ttOBBb1uhBK/Qybvo2S4b
	NkLuwpCayV9c5ZLMcUvpXVmYtH+diIhehiGReceupBcRPMtw8zTxilVrqxB0iX5lZN8EtYCVuSH
	lJMzgA7dL60n0rRNijEtR3LElpU4vZobwRY9xG7FV9/h+ca64APWnxdHRFdHz4Rzl4YJ9QwlCJg
	DlEHnHcb1cqE4EY+P0NE3UE58ccly6CXsDLhHhfIBdRucirDhg+h1sjxX5gmyubRKQ32L5lcDjW
	ljIqySl1bz5UdpfYwVnqh+DexztifvBMZexdlAPhSyLRV3cSeFuysCdwKg4PGr2H7oTNBYAgpy1
	UX7PMspct4Fwo6hjWylAsxOB+nILHDO+evEhLKFea92zGXNbP3QaVwd0b/TCWDQc2/ntSwAvnbm
	EtAgjKyb9PPz0ERDtlga2r8933LIx22Z1nks2t6fWluQAuUlU1VETq4L0TPspHbNKWjbptFK6t4
	tKrh1GJajDh8VIpnSpagZpbnBuzr2HP6+/diB8vtYi7oDZsQ5qthVdNe81/kCcOTqNx/B3wGC5T
	xm52jqDmEeZFmzieHUo3U5GVE8cPZ588/BiTYK7u+N0UVU+Ts6ZUYf4o
X-Received: by 2002:a05:600c:8589:b0:4bd:812a:57c with SMTP id 5b1f17b1804b1-4bd812a07c4mr50639075e9.12.1797249240440;
        Mon, 14 Dec 2026 03:54:00 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.255.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm273124025e9.1.2026.12.14.03.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:54:00 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Elena Popa <elena.popa@nxp.com>,
	Fabio Estevam <festevam@gmail.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: dts: imx95-navq: use "dma-channel-mask" to reserve channels
Date: Mon, 14 Dec 2026 13:52:31 +0200
Message-ID: <20261214115231.1039-1-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_035402_777390_4BF0D81F 
X-CRM114-Status: GOOD (  10.84  )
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Use "dma-channel-mask" instead of "dma-channels" to reserve channels.
The index of the error interrupt is equal to the value of "dma-channels".

In particular, for MR-NAVQ95, what would happen is SPI 143 (index 30)
would be used as the error interrupt even though no error interrupt is
specified!

Fixes: 3893cb7b4674 ("arm64: dts: freescale: add MR-NAVQ95 basic board support")
Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx95-navq.dts | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-navq.dts b/arch/arm64/boot/dts/freescale/imx95-navq.dts
index b668c752905b..bab62e5dfcfd 100644
--- a/arch/arm64/boot/dts/freescale/imx95-navq.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-navq.dts
@@ -50,8 +50,11 @@ &edma1 {
 };
 
 &edma2 {
-	/* channels 30-63 owned by M7 */
-	dma-channels = <30>;
+	/*
+	 * channels 0-1 reserved for V2X fast hash
+	 * channels 30-63 reserved for M7
+	 */
+	dma-channel-mask = <0xc0000003>, <0xffffffff>;
 };
 
 &enetc_port0 {
-- 
2.43.0


