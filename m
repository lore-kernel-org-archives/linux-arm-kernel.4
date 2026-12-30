Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E512B606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWfoqRCf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwORZ3RO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=; b=FWfoqRCf9GmtIR
	79NE9mWVVFJ4TOANzU0nb5b9hgP8rm7n9r27MSQtzKsU1+p8+kOQ3cHtAyiSkjIrH+3Cjsn8MnsAb
	FdCXhYMcuneTJf6aU4I+6k1gfUlPfu1T5tIf/O35z9ds8pQKLf0Y257UN16AWl5Gd0r8vNckvG6uX
	C96dkx3vcbwih/p5bVSFy3LmozhfgvfesBC1dlBb5bwJygzfMDJfuHxg6fpEJZN3H9UPUeuMj9kEn
	GxgrJvnTGGQrDgLc0rbgBmyZMWwM9kYBDIW85dmzsHTVk5lGE5Bm8aIj+MUiDYt02JekhGfrXRKgz
	NETCG7yZjcunS2WSK5Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirOC-00000005UTZ-3Kzn;
	Wed, 30 Dec 2026 10:58:40 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirO8-00000005UPq-2l1C
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:58:39 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so43959315e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628315; x=1799233115; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=;
        b=LwORZ3RO2i1fbERdlZbiqawYYhIPYAE4Loa+tE2X557ESXPtLQdzwIkf5IUIeQS2az
         YGwSacazGOaPZcc4rjGb5YtAtlzy0ZuUQT7FnYWJKxpU1f6Yg3lifnvcjn7ZfB7Gw2OM
         96cOCjwF/ej44DNb/sbxzrSsqhZzeKg9GLzJH7NOTa6uDa7eFd+U7k6Q/s/cbIYfLyo2
         O2QUQnXEBdVVoN4k3yQE02OgoN3D0mk3xFEWkuPp9KdgZbJ1zErkiusUEWqoH2/P8Hio
         si2MQmQ3JxgAKfUvhB2PYuQhnEb/4Qh4Bu92GxipqNf94gi6mCIp7n0m8i5d7iB9ng2q
         vkQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628315; x=1799233115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=;
        b=UWpdx7JL0vLMVCOsq7rLRSNNLUnTCmQVdj1+Z8ha7YPo+AIFCxlEcar3ERIiE13CVj
         tr/maBt49f/2XorSQDrMGAvCEkFXEl5amD1oGBZN4bKB7VXQ9FALh79YyPiYT8enHCzW
         ZJqmpUoNYJq1GoJg8XTJaDichv/CjW+6zEq5GYSUqgcVpmtKFEJYX+wWeGaW3K0pR2hf
         hj36ajsRdozZleloxlMmQtgtZFGAvFqG0A/8lv3nUq35bA/gziYpQkCmGpGURzdA2hyn
         vdnE13QAv6O/iIGAOzcVxm6teLXLyDMMl4SomQ5ZKNS2WpGKCWoktvSMN6T1TmpZN09a
         wtaQ==
X-Forwarded-Encrypted: i=1; AL+hErFJtUlcLVXsNk2Z8GrTaE3HmNntla88/Ik8Pd/YQpDvZ8Ai/RKks3B0NRhUyCTL5PPtp5O0eeLRfF4hTvcC2/pA@lists.infradead.org
X-Gm-Message-State: AB4q+uGE4NJTPNjs4HUQygwK2R1tHHsH6L8jSd43PaXO7+UfCQImdBDH
	+mV1Lmzti673cGoAtXQ/I6OIUt9mfTt/QjRtIDTGth1LFr8jF45d6BeY
X-Gm-Gg: AZFdTZcVBYu3/q5gzQRPCuAa3Nvvf8ryt/ergP/ep3KMSN9d3S1tBtXauqI5p8BtpMt
	zYOIpSzqZqN6kMOTd8jYK6L/hNLOSbUE6yejJ8gWdNCKB1je6s5HdKKiCqUoXqHW5yuLoEnCF6H
	xcX4l1GErQazbQ4EZXNiFKv3uLi4oZrkCrm9w/lJNyydH732CROEWcbTDNbc8cFDN8Kc19l1Pyy
	NxqjYb8lXP7LWUqdMjljwhofariVu9A70cE5DJ9GfN4MhnfX3yvAeYkJGY9Ijp4s6tcpoTg+hRH
	8y/9YN2YJQYqbDRu977HpkCldzA7WC3dMQ6W7+HyMzdwOfaAXey9xN+fIIYEqunG1xM1DzhsVH8
	lkDBHi/nWvkdS2diEMjexkLX4NrCHRmXx87oKPvKlz5EAaB22m4783JTUhiHalhfxC2wpk0AQiP
	M6ZVqKSjHaUbiz0X5FZSM3IPhOkwBlL3B5WdJfSLiyPbHD9wxhPsg2apL+cV8B9R411TuGYQylu
	q0AhorE+cqEsXm2voHa1mdxBRTqvBWe9hA+jaNVINES70BKCePTBC9NFotqu1Ch/xb3sb7bGhja
	RMegksljPV01/c3oQS1xbT1yszjGw6Uv1OUCCfkcvSeOXWC0qYNA7n8EWCtkPkO3iWk=
X-Received: by 2002:a05:600c:3e8c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdcf8ccb48mr388917185e9.21.1798628314533;
        Wed, 30 Dec 2026 02:58:34 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm853258175e9.12.2026.12.30.02.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:58:33 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v2] arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY as a wakeup source
Date: Wed, 30 Dec 2026 11:58:29 +0100
Message-ID: <20261230105829.318644-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229194249.270488-1-jnieto.alaber@gmail.com>
References: <20261229194249.270488-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_025836_728483_A621C9CE 
X-CRM114-Status: GOOD (  12.28  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Khadas VIM3 wires the Realtek RTL8211F Ethernet PHY interrupt to
GPIOZ_14.  Mark the PHY as a wakeup source so the PHY driver registers
that interrupt as a wake IRQ and the board can wake from suspend-to-idle
on a Wake-on-LAN magic packet.

Deep suspend (mem) still hangs on resume on this board.  That is a
separate VIM3 issue, also present with the vendor 6.18.44 kernel, so WoL
was validated with s2idle (freeze).

Tested on a Khadas VIM3 (G12B): with the PHY interrupt registered as a
wakeup source the board resumes from s2idle on a magic packet (uptime
continues and SSH comes back); without it the packet does not wake the
board.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
Changes in v2:
- Drop the inaccurate comparison with other Amlogic boards: they set
  wakeup-source on their RTC, not on the Ethernet PHY.

 arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
index 73aa6b5a5de7..86c2a2e88ced 100644
--- a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
@@ -298,6 +298,7 @@ external_phy: ethernet-phy@0 {
 		interrupt-parent = <&gpio_intc>;
 		/* MAC_INTR on GPIOZ_14 */
 		interrupts = <26 IRQ_TYPE_LEVEL_LOW>;
+		wakeup-source;
 	};
 };
 
-- 
2.47.3


