Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F00606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ovlVKUUB;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AWTX1Ftw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=; b=ovlVKUUBaF1xSj
	4M8g1qXC5OdbkS80lcj46JA6yFNpU3StgFgaFSyjI+Yvo6VKvc29TjcMxIoZrbewgC+KRMGe5b5Xr
	vsO25YnH7jyT1GtpD7vxTzBCT796t5qi1WU681xcvp051RQzplBFtUX5EEHYiiovhqJCuroW+igVF
	nmDZzFx4EKmUUaJDPpbZqrEketTePjVzaV4VtqEWZ2vjk6VYyMq390u+TCo7ZegSLAl6FHcmopCAt
	+TnAkxWjCHSvDZA/JP90CQw7OvQ3BDdZo0HTKu46QBY9sVSej+fV7yOK/p5HmTxzkMgGM+VMvqJ1N
	OKzypruFleDIOncwYV9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWs9-00000003zIH-0owP;
	Tue, 29 Dec 2026 13:04:13 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWs6-00000003zG8-27GG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:04:12 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2215536a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549450; x=1799154250; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=AWTX1FtwO0kSUz7Mwey+66PRsv4/DwF9OHMWlmX3uXsWIGRngwCUlVPe/a2dVlw2hp
         jzWUBSjxam+SyP1OwiGpqOYjJHVrDH9DbOrnclwA17QVsaSep6l8wF6+QOM4uTVnR/XS
         Ub16TUgdRFxm6wCKwDR2WTpZ2VBIpLm5G/0V8+p2PuT8shQj55QZXAm5UEtbiAseOQGJ
         dN3uR11PFx1QmwbmtWNfiF4H9lEIp5fAS71ejm9snTounmtuEb8/icaC3PjhPptoi/F2
         FFCtAqwFyCQsrXWVjrx95zTLfDk089dWaMwdAjfc+F2ikSjCOZdusgPwmSDCZwnHtMk9
         6Y8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549450; x=1799154250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=CsD17ZV3bfhLShB0bR/Z5gDt/BdwGJ/8YCDTTxl+T2VAvaQ+UUzdKFpgE+4H5e3AVR
         ROb9dhtksGk/Y6UOMq8o+/DJyNBSuGJWenxnwBqZRnTdQQhYzSdmPBK4uXdSSsQ76Oz6
         20ev5BwaG28AG0k2y28X9FOGjBYW+BO82i6VGBCaAxfbdEhBScPXhOgox8M5qvjP2Efl
         hNIP+9wnpAzzXlZoU06ymUnX2n6RFicKSsHJKly++u8FukZxbV6zAM/DKChHIhA0yFjn
         ptkVz+Z9xhw12hT2NCBHk7cc6fJWo40Zowq9stQK/6m252qLrHjlwifmR/HAo9DxUy6K
         QNBA==
X-Forwarded-Encrypted: i=1; AL+hErGhjGHvsKNv/vhFfcoRDXbDwJXt3UPJPwBIqTH6bDwVenHVN1VyUCpkhPDSI6RbzD4qwuvocyaQUpT6TxvVmdCi@lists.infradead.org
X-Gm-Message-State: AB4q+uGJoR/rrO0CpJWkaQT42jzbC5JnWMhgIB6bV2peaToKcVhU4Zrf
	D2f7iAZLMzunfHBZ3uGIT4gYZylci9V8u49beWtHOa7hDz4gwWWNXvdU24X9uir68wM=
X-Gm-Gg: AZFdTZfUa+Oto0m3UIiD7dvgU4bHujwiVe6LdqgvYNYIrUIPrDiAm7KcAGpX7EFpQgM
	uBQjYxpnULGVUw1xmQMFyUrFr5etR2Ukcc8kgd/UdZKn7pA0uuB0EPOhPOggdytq2TZlM/h+LFZ
	8NuZm2/sqTQIVgaVzVCXsRhYnff//l6sLP527HnQyvkTN0uN9HCTeE7+mWzkkeVgO2OQYaWtgIo
	3SfmqaRf1UhwrcJMk10gJAkr5RaZhyRo4yArqf0Yxay/B6W/CXLy3EFETOj14iPHLSaNMdUKAN3
	0dv1RP+2MUdsSRiWu7LudCzuwZjEV02S6sVr/gnoLjp8u9chU/7j5jNRBkiv8CeFL48iqBcnmN0
	V7wb8j1zqu418preS+SRJqTXZR+iXMRQf0i8uM+jf9hYZ9BgIKuQSFDc/jc6zbnsWYKZDF4/+C7
	We6KdwxpETmOuL7dmVAFbFdd5dnhtMGOOKBlKkACvg+d5ARmtONjgvvmFNAHEw4RiYSw2GzbYYD
	keChPsUWEv+CC36qUL6MVKdXQ4kuMEsjdqCvLqkju21+aHRozY+3S5GoVPS6L4hoIwKSoQ106P4
	KiGg0aZlRv/fFpF5kNwvpSUjdZwAefLR6mdxVPK1eeleKpI3BPnvEIRW8VAL9c2YXZPf1jSHk1Q
	oFqsS
X-Received: by 2002:a17:90a:dfc6:b0:3bc:5374:8085 with SMTP id 98e67ed59e1d1-3bc53748175mr6510013a91.7.1798549449577;
        Tue, 29 Dec 2026 05:04:09 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:04:09 -0800 (PST)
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
Subject: [PATCH v7 6/6] ARM: configs: sp7021: fix defaults and enable existing device drivers
Date: Tue, 29 Dec 2026 15:03:11 +0200
Message-ID: <20261229130311.189856-7-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_050410_542295_B14739C0 
X-CRM114-Status: GOOD (  11.44  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LTPP3G2 is based on a SP7021 and has a Cortex-A7 CPU, Ethernet,
eMMC, SPI, EEPROM via I2C via GPIO, watchdog, RTC, NVMEM, LEDs, and a
buzzer driven by PWM.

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
- PWM_SUNPLUS
- INPUT_PWM_BEEPER

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/configs/sp7021_defconfig | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm/configs/sp7021_defconfig b/arch/arm/configs/sp7021_defconfig
index ec723401b440..18e258eec525 100644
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
@@ -24,20 +28,48 @@ CONFIG_MODULES=y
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
+CONFIG_INPUT_MISC=y
+CONFIG_INPUT_PWM_BEEPER=y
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
+CONFIG_PWM=y
+CONFIG_PWM_SUNPLUS=y
 CONFIG_RESET_CONTROLLER=y
+CONFIG_EEPROM_AT24=y
+CONFIG_NVMEM_SUNPLUS_OCOTP=y
 CONFIG_EXT4_FS=y
 # CONFIG_DNOTIFY is not set
 CONFIG_FANOTIFY=y
@@ -51,6 +83,8 @@ CONFIG_NLS_CODEPAGE_437=y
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


