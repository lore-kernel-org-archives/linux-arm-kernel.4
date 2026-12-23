Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF0E606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1EgBvoEW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvXkb6FM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=coR8929OMK0vs12ZQRD37M0zfH25T29Oje9Iejs3YYM=; b=1EgBvoEWjd6J5J1MMYeHTTkR+o
	i7kQ2Z21Rv4O4niAKTJThsl3NEqKsQaDZaGCCTQkZFiiJQH2XFm6+/wfoINkkyYAGxZRNIIDB7w7U
	s9UrcTI83jnui4A+ZImCfcyLybLm/oM0EQN+UGlt0PubLthPYa0J4tMC+ktzwqiiquI114lRgrgpU
	nOZ7Jcps8NT5BK5JS/gbb6cq5Mx78X9MX5Dgsevqe/3WUsKL2q+VuI8aa+wu3n5CCOPNc9GHH40Cu
	ToTkrIyQZxVat3MygwZmehHtvJai/E5B8hVPMX/s2KIfWX0E2W+ZyUFw24fQEJ5i8QFRBxinidx/L
	PpoVvLhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL2G-0000000D64G-3sPj;
	Wed, 23 Dec 2026 12:01:36 +0000
Received: from mail-pj2-x0b.google.com ([2607:f8b0:4864:39::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL2E-0000000D63L-3aja
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:01:36 +0000
Received: by mail-pj2-x0b.google.com with SMTP id d9443c01a7336-2f752328eb4so6139495ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027294; x=1798632094; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=coR8929OMK0vs12ZQRD37M0zfH25T29Oje9Iejs3YYM=;
        b=IvXkb6FMRqVt+F8ENi7MIdfExsWoMtJx/TWma+KjpAAaoCYTmlRLjo5lCxAh3T588H
         APDvgaIY6O6kPW2246KYIeHS3RIeQjHfvg96ixmKZjTxfEL33IXK7Q2zAF8AwWkVSwj9
         XSc41NSOyfrbevE0865KsxY3GzhPBsoYgK090wB8EvaRSiSryaEeRp3nUttxYvwsOO/x
         lK2N843hocTYOnJESPgCsarasAKcmhjSyFJPXrqWuR+zuBhNZfbdL/joXdoyEVvXN97o
         tXPux26gUdKWZh+VDBBARhXc1ltUbZke0dNLSzNnD52hNa1FXfchNxPKuPtJ85vH8gqV
         eaEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027294; x=1798632094;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=coR8929OMK0vs12ZQRD37M0zfH25T29Oje9Iejs3YYM=;
        b=WaEDAkgpUgJ2zNb0SEOZW+H4EwmkRhnhLRqQe+9LFDA4tH4mAzPlP/Jm9MU0q5GT3q
         V7agQBZkN97J4hS316ulSDO/lVRE5NQOVwVNFww0S6V1kLMgeKGj1XL8kFlklMnn+ClY
         77O+4zRpXtH7hu+7LaMyD7eqDQ4nK1uq9Kd/lXTK6hhMdNSiqdKnBG4zSfg80YgXTVHd
         gdR9zW8LcpFLpiDI8fVzIti+t8zzuBas/Jaf+iIJrDly09zxFDv45AXK0OmaCg0mig5p
         isW+IXwhkUC0LopNaQl03x0X4Td4mSe48tyIySanktTsIITB4G6xXePcjfuMGQsDikLl
         4Dpg==
X-Forwarded-Encrypted: i=1; AL+hErHTE7Z3vuPhqG8bnOBSgwt25F/9I2c6sgXe6jL3BU3TEGeQNcCeNRR8iRaqn/xPYRVx4zmIcUW04+Kj/x5TgYYV@lists.infradead.org
X-Gm-Message-State: AB4q+uGjA51mpK+qj9UaPBfsrzARR1OD+/HHmz4lEhXJrbk4Kmtdn5qv
	k81gkNPfzbgvxXJMjmBacI8GXjwHGjCf3q8RcM5raJwIVgaCdNOijQ2w
X-Gm-Gg: AZFdTZelera43MOTufrdUFVOhJSRB2Gw5tN42JHA3h9cUJmA4Ht8cQheKVn8MN2N/s1
	i//gJBMy1uCYHUhKAFcUSsabYG3lmSvTB8r50tEUpRys963OF8X8M+j3MOt6WCYJ3GMiyWqZbJv
	9WwmU4goLaYYpBIGCfCFekqjhqcKCg9+rV0s3iIzrlCU/PVuRmcL518JWG7U2qqKNnE9nWe6BlU
	/UPKO4PDyyj/UtcyXCKIXPGzDyu64k5Y/ou2Gby83cZeiemwZ1PJYlKSRYOceNM6u0iAlmz4mBi
	3iGPAC+SxHj5NWw5ww8xS6msUHINT5Eb0Ux3Ma6FprXJxgc6WHopQN/c0wSyArK27vgQGjre296
	2+FV4L0jdKG4drZ5TJiuJDJMERcEPUWvEvSmD4SATQTIS7S9FHZqg6m3R4l2S1EMojTilJj30sR
	EmkYdGQv9tYrczwTKfS3mfAT3KWbLgp6u6S13TTNxGjVNojHN4E0BlPBhdCe0K6lgzY4Ym1DGAG
	WOY0BFrzPR03CWthAZsf6QtG0U2w6npFXCTZ4ExFrzPxYpETTTn4RCkhtEGuKKH0kqJsKpa9nWV
	k/azi+dPr+lDYz2z8J01h78Ra2bn7XKDPdNeseyyvs+crMdidD83ZcIqwiNHDshX9ZhUW9qiTb1
	ze+FIafm4m8dp
X-Received: by 2002:a17:902:f651:b0:2f5:a149:efed with SMTP id d9443c01a7336-2f772300d4bmr43631945ad.55.1798027293609;
        Wed, 23 Dec 2026 04:01:33 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm92737215ad.22.2026.12.23.04.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:01:33 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wendi Mao <maowendi230@gmail.com>
Subject: [PATCH 0/2] spi: rockchip: Preset mode polarity before asserting chip select
Date: Wed, 23 Dec 2026 20:01:14 +0800
Message-ID: <20261223120116.607-1-maowendi230@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_040134_900233_3FE52184 
X-CRM114-Status: UNSURE (   9.91  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series ensures CPOL/CPHA and native SPI_CS_HIGH
(CR0_SOI) are programmed into ROCKCHIP_SPI_CTRLR0 before chip select
is asserted in both the normal and atomic host transfer paths of
drivers/spi/spi-rockchip.c:

1. Implement ->prepare_message() in host mode only to preset CPOL/CPHA
   and native SPI_CS_HIGH before the SPI core asserts chip select
   (after auto_runtime_pm resumes the controller), closing the gap left
   by commit 3a4bf922d42e when switching between devices with different
   clock polarity on a shared bus or after system suspend/resume.
   Skip the register write when CTRLR0 is unchanged and read back
   CTRLR0 after writel_relaxed() so the update lands before asserting
   a GPIO CS. rockchip_spi_setup() is left intact to minimize risk.

2. Call the same helper before spi_set_cs(spi, true, false) in
   rockchip_spi_transfer_atomic(), which bypasses ->prepare_message().

Both patches were compile-tested on arm and arm64 with W=1 and no
warnings.

I tested an equivalent backport of patch 1 on an RK3562 running a
5.10.160 vendor kernel. A temporary module sampled CTRLR0 and SER
around the SPI controller callbacks while alternating between a
mode 3 touchscreen on CS0 and a dummy mode 0 device on CS1. CS1 was
not muxed to a pin.

With ->prepare_message() enabled, CTRLR0[7:6] matched the target mode
before SER selected the device on all 10 transitions (five in each
direction). When the module bypassed ->prepare_message() for the
dummy device only, CTRLR0 still indicated mode 3 at transfer_one()
entry on all five switches to mode 0, with SER already selecting CS1.

The test covered register ordering. I did not measure pin waveforms
or test GPIO CS, active-high CS, suspend/resume or atomic transfers
on hardware.

Wendi Mao (2):
  spi: rockchip: Preset mode polarity in prepare_message before CS
  spi: rockchip: Preset mode polarity before CS in atomic transfers

 drivers/spi/spi-rockchip.c | 42 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

-- 
2.17.1


