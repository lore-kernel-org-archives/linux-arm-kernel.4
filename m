Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0E3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lKraMoIx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2s0DPaj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=; b=lKraMoIxERcTKR1WGojGflT6jJ
	+TKWxgAt9SG/mGAHfVJMheEKbwPap4ocnfA65QPIw+4jureAUovFQXKfFufPiOzp87UmJwkkLRapZ
	AqrdpzSyivaCV4SGMp6nBRpxt+FCQ1AV+xDSjV6tbqCuenpCiuRiMfweYReGCvOhHJFN0ihcG8kUA
	r20YHPgozH5ZdrH+uoIcKsqD1hJnWQnzT+N8zkF/4HANKCgUR4ds8XbjmG5iJzdAtxcswdDr2wuyc
	smLmuA/hyYF5imNCfjNKFn+n8Iw4HaIO7GCqkg1ayjRzJloNToyDPSfWGLUZqkMiqzjkGbKv39G1c
	nJNBNPMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi891-00000001wDZ-3wpL;
	Mon, 28 Dec 2026 10:39:59 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi88z-00000001wCz-3WAG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:39:59 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so27020645e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 02:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454395; x=1799059195; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
        b=V2s0DPajXQV18cWm5WFDSpSO3mMWbGF5MPN6FRdg1UnqXg9riJ1eMc6ejBSpq8JxWe
         ATd5ymkrDQFreJFDygPUwP4BZHO40Zt7iTqd9dsrKavYiGPcpQocWQKYL/CzkxOrye3/
         a7EFzLrP5AYdaxGTug9kjqC5xMYXi5CjXuP7OSPuOSG+WrN5mVGDRN32xLLe2zJ9dkQx
         LOscXb7+H2OzmnpBiR2KsaVpM3uW3oQfsbXj+SW//WTJ8t31k8YZsObW2CqeAOMF7M8z
         TPlj9J8FF3W/fYNMWcwgGz/PVhXRwpUHpqw4zBR2Ia8xjpTpgENcDd3xCVnSqutsgLLV
         rW7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454395; x=1799059195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
        b=uMkdnN2R+HWyQFdlaPTc9i/37f9zohSZk0KQa21DWx91sGHk8QI5KQy1xrGXdO6I4L
         G6Vk8+5/ndD5jMQbS6F5hX1wfMJcHoaaBwImvcXnvNwmhW3RY4SsdlWqWCiPLkbncgVU
         0Tv7ZuULrFLvuwveEbI1LiRjYobKyByyTsXYfg9wwNhcLY0cIjopojxrd1iVjbf6LgR6
         GyQZtDlewKK+GD71n0I4+cTQe4Qwf56MQSd5bRYCYS8kk3jNkXwCt5uiqGRIHJRwEWnQ
         2y0kZLY0Dm7IeQSIYQuiMobUT6wL9xQvhaiq0VDd1cz9aovVdpLdAt8hQ8elq5uVGn9z
         jV1w==
X-Forwarded-Encrypted: i=1; AL+hErEdOWWqOzdUP8rJHvIZwfU9r1oEj0XlJraQ9MOS1ffjo018Pz6XpdEHjBdBquZMcuHSn5kj7B8QOa94QCRuTyO6@lists.infradead.org
X-Gm-Message-State: AB4q+uG/Zubc1qni6TrDopyku3MluFKKXynxV62dbp6ncpAgCT1dD7ni
	WiE4BjcqMd83e1ynPMoQqkrnjcxsQss+kdke9qCEPTqmHtp9IVBesDTXVYXPaWjA
X-Gm-Gg: AZFdTZfCUMxU2+Heom6C02Mqa7Wp8nez7TnjPy2MKed8JWJuplf1nmANTih2F8JRE3M
	7K+UBVeD5rV/JQrLcGrkDeSENne8surEz5U3AwNO1bkWLhDnkyRGkCxskhcNEweX8VjCp4xCsep
	oBN7D3YveXcr5FQLDsPNn98KLMpfSfpEVxB2k44/JxU0ZdkGQZH8oM4YNS4xHME9O2pr8PpNQot
	l40RnC+1hEcPxjHxr28As1awd3LHaLXu6q6CS5gEWTqoLlMd0L5QVfY7h7yzr4inJ017nPxc8xY
	n4rc3a3C3f7DFuURefgKul77XM5YUJxOwtZPrhksYxBjAQRVqQw9JgKD7BStMxjXFlPn+v4fity
	4kkU811Dv7K858V4Y8Gx/7oaXGGQLKbtU34D78xgpQHSEjfcF9ne4vYHPxzg2EsT7O1uMpvUlxj
	0c0A32nB+Ywcne9iXwNhFGh8Ux6n6V7ze5k93KcDpnraZB4t21z9IjoD79PlFEfWLgpPKiT8J42
	biUIKFdNj3FAn5w8MhlLlM0uiulUQNZHeZ2dxtlyMWphJiDH6e8/dBjoJempYno6POdHmuSojuJ
	vh77WvzIRbFM9K+KPXByOrfV2y83NJjlUGO9S3L1B3T92pYpCyIj0nPZEh+kpwCKe2dKiIvkF6d
	Ydk3V7loPpgEAxxI10MSRh4iqRtcInJEY7zjvHikaxHPplJE4xJ5tLnJ0AELW2xl2PQFYTU6KIl
	riwVE=
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr269655335e9.3.1798454395510;
        Mon, 28 Dec 2026 02:39:55 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm27675149f8f.3.2026.12.28.02.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:39:55 -0800 (PST)
From: Igor Klochko <igor.klochko@gmail.com>
To: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	noodles@earth.li,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Igor Klochko <igor.klochko@gmail.com>
Subject: [PATCH] ARM: dts: sun5i: chip: Add the Bluetooth reset GPIO
Date: Mon, 28 Dec 2026 11:39:52 +0100
Message-ID: <20261228103952.951895-1-igor.klochko@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_023957_916043_DBC1311F 
X-CRM114-Status: GOOD (  14.30  )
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

On the C.H.I.P., Bluetooth is missing after a warm reboot and only comes
back after a power cycle. hci_h5 registers, but the RTL8723BS never answers
and no hci device shows up. Nothing is logged.

The driver has no way to reset the chip. It opens the port at 115200 baud,
but the previous boot has switched the controller to another rate, which it
most likely keeps over the reboot.

According to the C.H.I.P. v1.0 schematic, the Bluetooth reset pin is wired
to PB4 (net BT-RST-N). Describe it as enable-gpios, which hci_h5 already
pulses before it talks to the controller.

Tested on a PocketCHIP (C.H.I.P. with a carrier board) running v7.4.
Without this change the controller did not answer after either of 2 warm
reboots. With it, it answered after all 16.

The cause was found, and this change and its description were written, with
the help of an AI coding assistant, using
the schematic, the driver source and boot logs from the device.

Fixes: efb09e4ea81a ("ARM: dts: sun5i: chip: Enable bluetooth")
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---
In 1 of the 16 warm reboots with this change, the controller answered, but
the firmware upload then failed:

  Bluetooth: hci0: Invalid header checksum
  Bluetooth: hci0: command 0xfc20 tx timeout
  Bluetooth: hci0: RTL: download fw command failed (-110)

That looks like a separate problem and is not addressed here.

 arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts b/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
index 8c784a2c0..a03dea273 100644
--- a/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
+++ b/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
@@ -258,6 +258,7 @@ &uart3 {
 
 	bluetooth {
 		compatible = "realtek,rtl8723bs-bt";
+		enable-gpios = <&pio 1 4 GPIO_ACTIVE_HIGH>; /* PB4 */
 		device-wake-gpios = <&axp_gpio 3 GPIO_ACTIVE_HIGH>;
 		host-wake-gpios = <&pio 1 3 GPIO_ACTIVE_HIGH>; /* PB3 */
 	};

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1


