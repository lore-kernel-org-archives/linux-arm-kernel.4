Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E798606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LoJd8NXM;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=deptlU6c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=; b=LoJd8NXM3NJgEA
	FdVtD8IOkpZwv391oAnIZWCT50P7Qev3cXiEWm+14CV55RWchTKOae6IMlqqq0uiDFPpR5+ZiUPlK
	oWWIDwf2j5JZjRDlDdt0QhqTCs02zUMudBKBjMGwNb2Gps5mvn7RSFB6jgEe0xUaNkLPH9eGv0aDT
	As4mZhRlPrKo4qdMHCXXYMxKg1RTwwQUZ8QIyEJNTIXnCXzyup6SPhYm+IGtBR3yzkCHffJ/iXBDf
	fOZgzDilknFhJ1UZUJ96c8Yay/TehV97LdlhoutcRM/SuF913whjYVBb5g1v0FsIKdVZPCvALEE2i
	0yVJduDOJ5eWlxz297wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXcZ-000000042QQ-030w;
	Tue, 29 Dec 2026 13:52:11 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXcU-000000042Ng-0jUv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:52:07 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38431138772so7483465eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552325; x=1799157125; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=deptlU6cXbaFGe0Db8/JYBRGbIxGvz9ZgkHhgdMpsa5htrUpMn/1nqek7ZLKbJQJm2
         nK3TI1Fkfc2Y6eTota12w9TiTpsnUXGHGAp9v4+EUqnvB0hDjoUlv9ntTXkOVAfngn6A
         8aA8vOIIYtrgN+8+RMhdrYLLpLnnEelnJg14AMPivB4isDWfy+Ibew3eIzGHTQawbJtd
         ca0ANhU+AQfWRtSWgjRe3bmtrJblGqkcacxpaRIyuWujgTalqXTGuh8Lx71AvvHcUCvz
         X02Vnw1rXFDVxMSlEb34up16eDRbYOx/UqIaBNzC9oHjWK9J2xzSos5phkZ4CAE7D+/j
         z0LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552325; x=1799157125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=OJddxmBhjsDxSF/Ql937Twk5rcTXN/PU+2L1aOk6YEWZ7fF2/nWEbRg879dFOeC1zr
         bCcn0yiR2Pi7pAoS7Nws5P7cH/agjuInGiN0V0g7tmnO7l8A+1Tpn0cD94vFouqYbcMy
         LePerxvCcDsQatGaUCINMg3qYIp/bY7DHj0kB2yoX08WRnW3iOVz4qKkcU0Wo7EJW6Xa
         UusQDOtNaHm4yIM8DcMNak3LiRZMJmlhe5lLcWGYBZbM5i9s2KFEzEyka/kw/F+ApPpg
         mJb/3SZ/w9R4bGmREaGqMgBKH1Z3YpqTPwy3CelqdrxNMtE3XnoPHWg023J/e/RKBI0W
         +EWg==
X-Forwarded-Encrypted: i=1; AL+hErEt1VyVg/b9xyDQrFgGjbP4UAgTdDl+rmjwB2Gc6tcgzxknw/vg+/OzQU4a8lbBmEv4i1zNfMOKVRSYw8tcpcvI@lists.infradead.org
X-Gm-Message-State: AB4q+uFb2jxxemPHvHRtxY44VlPAAdvvFTEKR+rwcyq0Ze84VPoU9dxA
	gQw0g4nQEKQ2GQ/CnQzZqzL2zQft/0eZ4Dk+vCkVohHnvdmbF9nIdi2VQLZVe7NqLUQ=
X-Gm-Gg: AZFdTZdx6aqMp59Tcx6w/57pQVQDLbWB2jCRntk4jhZxf28jzwM+72jTn9iSVAkGWzA
	TcXlNOilO4ABCE63pvqkKkS0QrInQNxiaob7/aTz8pKhT3pG8ugbNeTqJvs6eBuUdfDsROJzy3u
	smCTBgBHlrAIq6ssI1XRt5OVcqkFX0QQfCRFR8JSA5F+C/ysRh5KYHCy6mXuzHOL0yK7XcjRiUn
	rryvS79n7NKu0d574gCI1iqYagPNEn3YkZ90L78/Gf6QhweCx8oyYAtfGs+v7rGUbxEqqmWQ5Iw
	ghenM6QV3WHfS/8EdxE2xQvi1qswD2sYZX3EWJ/QsVxgmy9CejD1ruTKfNx0mR3AOVxBpE8v3+A
	RItfZN7byD3LiwwDEHX/IHu+dfk45sWnhsAg3LBEwpD0hFS+agqHFG2b7Kdqqv9f94tMcZhxWSu
	pCFhTbbJPqhBnIfD8g2VF9coKDW27+brfRRuCVs+2R4fTPqvoynEzdspyHfUNII1rUCENvUYW9T
	tGmS687bf95zW5VhjbE2sRC8FjEy6fIhcYC1H16D8QSQaHzrN6kICuyY/UzImlQP4P1nRfcRGkp
	j4u32thF9CHlrLxbY7aT4wUe/WNtE3Q1zU62oxsUQmUDy2yQPjQI5jN/vSDrcbfyR706hPkdMtx
	QGOhShX050Gc2QmaR6XpkCgoYLA==
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr33445647eec.28.1798552325320;
        Tue, 29 Dec 2026 05:52:05 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:52:05 -0800 (PST)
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
Subject: [PATCH v8 6/6] ARM: configs: sp7021: fix defaults and enable existing device drivers
Date: Tue, 29 Dec 2026 15:51:07 +0200
Message-ID: <20261229135107.209293-7-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_055206_211303_AE73E83B 
X-CRM114-Status: GOOD (  11.54  )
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


