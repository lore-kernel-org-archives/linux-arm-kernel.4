Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0E2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MkJZF88B;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kZrqzmsK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UgE6zwf0ftUwSY23NTLY6nnhJ7gCQSEcQZWIuVjKfgM=; b=MkJZF88BF4kSTw
	kpXlRKP7CyMfGNVCCmjcQzyCZZW4Yspkg3cdsS+gaR3ToWSocEHg2nHNJyKybgnwnVfxeqLLNSjA4
	U0y7H/eha1TrE6ytkT5Yq1wtGvI7k+01AqytNj0JvkhC0lCQ6nsz2EVp1P5SCGbVA13E1anOiyPC5
	IgqjGaE38nAZApbzzzlNsSGwOyBipr5Exy42f2A9Z+KM08dXN3MqCqbszuR9z3pZRwntWz1TAOZ8q
	NszEoZyqBLMLqiNkcFovB89ZLm8O6TJLCT1g+b8dMgZIMrSCz8Rfho+VgOjyunB3+dA6gPAM6KqU3
	ALI36CfrOaeb4lfNAOPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUZG-000000051Wd-1Rco;
	Mon, 07 Dec 2026 08:59:30 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUZE-000000051Tg-0AgG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:59:29 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1849430f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 00:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633966; x=1797238766; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgE6zwf0ftUwSY23NTLY6nnhJ7gCQSEcQZWIuVjKfgM=;
        b=kZrqzmsKLI71LWV65wM9u6CMSxEg8Uk4Jtp4Ccq6i2Xqw0RNUol45ne81KhrYVHV59
         2R0/08mq+6Ui795LdrV3LqJVCL+3aJuh6RapN1HKNm07+VIHuxbMgUNjMqxuty60Ha75
         hfdCsasIa4ivWE+fE29e5AUdLV0K8zMJ22Bz0dl/1oQuZbYM2FgMe6G7BfXSybxY2KNP
         pN0F69Vaz3ORhrCY8rCJxiPxUSGo7QWbRrGOYIsH7lCxt59BqsuEctO3QuGud18q6tv1
         l2+gpbfqeP9aUBLOqg2dnlMzNRsfltSQ1UAza/9A604mTjHITsf3wBVvynI1L0IoqlF8
         AaQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633966; x=1797238766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgE6zwf0ftUwSY23NTLY6nnhJ7gCQSEcQZWIuVjKfgM=;
        b=xucdoF43vYolJXwY3rPs3gjOC9F6Fcd2HE4h0/QbQMmuu9IY4KSPfnxPB5zoh3xbSY
         IZMpFbaitXvGPKS+I03IN4Yn+7NMX259Oi9wqNte3Rt0L2j/JNO4l6ARrZsZ4UuZIKoJ
         K9Tw8ZZLR1Xuo+eXf+BSY9zq8258zkgWlkOosjoFAi7dAf0ZGFJY/2yXEKfx0I+4rLD2
         FyaMfAfhS7imkszRoEhlTWprgLFO5y+BCEEPFvq/yrniVW22dkrKMMpYO2c5aMYvH9U9
         M+T811h1T1NnCAKiAN88ymtC/rurZETZDNQOARXatiNBBNgXr35tIoA8jpFlxzbyeJRI
         HAFw==
X-Forwarded-Encrypted: i=1; AL+hErHJDjxxj/iNZbU+F1W6x/37z0EQ61rY5du5n6qKXcaIzjSZC6W5QMpnja2oAezTOJ4Ed1YWKzQknIMGM4tCYTuz@lists.infradead.org
X-Gm-Message-State: APuU4Z+CNcff72LPFmmFnAE1Q31uc7CEPr6EaIIs5xheOe3ZRF7DcqWL
	To1f7ek96ATENR4B4MzYWVkB/Kn6Auwa2yChalCbYFgjviRu/4vYGBnTZNgPtMqOArQ=
X-Gm-Gg: AZFdTZfw0Xax6XAbz7apWauqR926pHQR+ANLpV6SQ/ShF8EqZUD2XvZpGTV5caDmcwH
	ssoEFHBFx+y0/U/8HPtmGIJFZYBj+SG7iuz6G6y/54z1DWVFracQeNwJ2dBrdit6etn98bvy2Mt
	FNMAYrEgj50d6+oIwnn4aImp3QYHSFm23gVpe4z4qS/boxkXEj8UDpFm/ttvZO6G/MEQYJLvxaG
	tN32ZxGyLp5tLx/8afbHPpUmLn0TzndicWAmYQuWvOGJYSqruWMKabkZk9uNsTzG4qKiqdhu7Dv
	Qy5q8LwSWDjiqQ9Z8geqkngeKhMZlWkmBPohnhUytuktn/YjsMr4kHxuNwkQPHbS+4Gw5+K8nqR
	P6H0fIjmKWMhS4SwEJjuOzKuei9zIRGwBNUXVkLN9RkxhqjXZOKPfeB6WzVr6e57tDS1PItV48Z
	2EOxiKQxhLtwN/gLcLijaPxp2NMg0GR63DLiDM9dNlVeCp4d4yToicOQv46MvUf0DMtsHFPhuGB
	4S9Ln3eyHGKecsk6SA321HTy1s2c6bgBJNzD7AHwQYa3L5frNgoep9NDxyZ2vZaueSKtVQlbANd
	VSU1gq71mMQL1QNRev8Oj58P0vtkJrRjSieuXzbmxy0HhGksPb/2rSp9GMJZ
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr182651845e9.7.1796633966166;
        Mon, 07 Dec 2026 00:59:26 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:25 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v6 6/6] ARM: configs: sp7021: fix defaults and enable existing device drivers
Date: Mon,  7 Dec 2026 10:58:48 +0200
Message-ID: <20261207085848.397481-7-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005928_605563_7A690B80 
X-CRM114-Status: GOOD (  11.05  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LTPP3G2 is based on a SP7021 and has a Cortex-A7 CPU, Ethernet,
eMMC, SPI, EEPROM via I2C via GPIO, watchdog, RTC, NVMEM, and LEDs.

Apply these settings:
- ARM_ERRATA_814220=y   # needed for Cortex-A7
- CGROUPS=y
  CGROUP_SCHED=y
  MEMCG=y
  NET=y
  UNIX=y
  INET=y
  NETDEVICES=y
  SECURITY=y
  SECURITY_NETWORK=y    # needed to boot the shipped rootfs

Enable these drivers:
- SP7021_EMAC
- SPI_SUNPLUS_SP7021
- I2C_GPIO
- EEPROM_AT24
- MMC_SUNPLUS
- SUNPLUS_WATCHDOG
- RTC_DRV_SUNPLUS
- NVMEM_SUNPLUS_OCOTP
- LEDS_GPIO

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/configs/sp7021_defconfig | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm/configs/sp7021_defconfig b/arch/arm/configs/sp7021_defconfig
index ec723401b440..bd4ddf5f607f 100644
--- a/arch/arm/configs/sp7021_defconfig
+++ b/arch/arm/configs/sp7021_defconfig
@@ -5,6 +5,9 @@ CONFIG_PREEMPT=y
 CONFIG_IKCONFIG=y
 CONFIG_IKCONFIG_PROC=y
 CONFIG_LOG_BUF_SHIFT=14
+CONFIG_CGROUPS=y
+CONFIG_MEMCG=y
+CONFIG_CGROUP_SCHED=y
 # CONFIG_RD_GZIP is not set
 # CONFIG_RD_BZIP2 is not set
 # CONFIG_RD_LZMA is not set
@@ -15,6 +18,7 @@ CONFIG_CC_OPTIMIZE_FOR_SIZE=y
 CONFIG_PERF_EVENTS=y
 CONFIG_ARCH_SUNPLUS=y
 # CONFIG_VDSO is not set
+CONFIG_ARM_ERRATA_814220=y
 CONFIG_SMP=y
 CONFIG_THUMB2_KERNEL=y
 CONFIG_ARCH_FORCE_MAX_ORDER=11
@@ -24,20 +28,44 @@ CONFIG_MODULES=y
 CONFIG_MODULE_UNLOAD=y
 CONFIG_MODVERSIONS=y
 # CONFIG_CORE_DUMP_DEFAULT_ELF_HEADERS is not set
+CONFIG_NET=y
+CONFIG_UNIX=y
+CONFIG_INET=y
 CONFIG_UEVENT_HELPER=y
 CONFIG_UEVENT_HELPER_PATH="/sbin/hotplug"
 CONFIG_DEVTMPFS=y
 CONFIG_DEVTMPFS_MOUNT=y
 CONFIG_BLK_DEV_LOOP=y
+CONFIG_NETDEVICES=y
+CONFIG_SP7021_EMAC=y
 CONFIG_INPUT_SPARSEKMAP=y
 CONFIG_INPUT_EVDEV=y
 # CONFIG_INPUT_KEYBOARD is not set
 # CONFIG_INPUT_MOUSE is not set
 # CONFIG_LEGACY_PTYS is not set
 # CONFIG_HW_RANDOM is not set
+CONFIG_I2C=y
+CONFIG_I2C_CHARDEV=y
+CONFIG_I2C_GPIO=y
+CONFIG_SPI=y
+CONFIG_SPI_SUNPLUS_SP7021=y
 # CONFIG_HWMON is not set
+CONFIG_WATCHDOG=y
+CONFIG_WATCHDOG_SYSFS=y
+CONFIG_SUNPLUS_WATCHDOG=y
+CONFIG_MMC=y
+CONFIG_MMC_SUNPLUS=y
+CONFIG_NEW_LEDS=y
+CONFIG_LEDS_CLASS=y
+CONFIG_LEDS_GPIO=y
+CONFIG_LEDS_TRIGGERS=y
+CONFIG_LEDS_TRIGGER_HEARTBEAT=y
+CONFIG_RTC_CLASS=y
+CONFIG_RTC_DRV_SUNPLUS=y
 # CONFIG_IOMMU_SUPPORT is not set
 CONFIG_RESET_CONTROLLER=y
+CONFIG_EEPROM_AT24=y
+CONFIG_NVMEM_SUNPLUS_OCOTP=y
 CONFIG_EXT4_FS=y
 # CONFIG_DNOTIFY is not set
 CONFIG_FANOTIFY=y
@@ -51,6 +79,8 @@ CONFIG_NLS_CODEPAGE_437=y
 CONFIG_NLS_ASCII=y
 CONFIG_NLS_ISO8859_1=y
 CONFIG_NLS_UTF8=y
+CONFIG_SECURITY=y
+CONFIG_SECURITY_NETWORK=y
 CONFIG_PRINTK_TIME=y
 CONFIG_DYNAMIC_DEBUG=y
 CONFIG_MAGIC_SYSRQ=y
-- 
2.53.0


