Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E188F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 02:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gINj24H3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMAxetDN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ALfu+9nsM/PJIadcSu6OrNl4CytNU/ZEUqDOvjCjGzc=; b=gINj24H3jHh4BB
	4UBSBYP43ZA3hHWDBNeTXXFMxzRSmsH8zghDdfUEEtfpEI60mgd736gztIOGImvbMiwDknu17yzpB
	l7zauYj/ODFMPRiZKxcJ55Myj784DtvSZpUIJkF5mdKT1++6G+fZnqbBmd3f3KLX6/z/0ZYQoRH+m
	BwX/LpQRu9zD/F35UxsgEWcF+tOWt+xaAA2YeUfiWof0ahrOfwbXrB3WwqpPbv0/mB01Y9WidhG0m
	IGCYwb2F6B6oyl7vbLA3OESOegTkcuoQbIBlcC7YBSjxNQGy3iK3qQE4qmEPM5HL+IzYvvm+3htDr
	Dx1RydJjRZgaD8orEtwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqIz-0000000H5oB-2xvA;
	Fri, 11 Dec 2026 02:24:17 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqIx-0000000H5nD-0Ere
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 02:24:16 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1059760c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955854; x=1797560654; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALfu+9nsM/PJIadcSu6OrNl4CytNU/ZEUqDOvjCjGzc=;
        b=tMAxetDN7G4MVrTmD8vWzlNzsLnnyyrvLS2WCoxaWgGLjp9i1jbCRn5qr4cOarQAiO
         cu2uC50nwTKkUo7BOc+svvQxa/w8mKGg9/4abyFeo7oMbQBRcCVKcKEsL804ha4JxW2Z
         nRgvi+Dv54BrdU9zMyTeFwf3VCCMKouHEH/80drbKbxm1MecJ0G4BQtLhdXRMx3sRwSy
         kVgNhKhbT0LM9+SRMJb9trztQ28VAPEec0twIhzee24nftqPbQjfHrmMKCbIzkgV8tTh
         sdV411DwyX1i6TTssQjJH5XWafe9q1WsR2F4KWr0sJhCXfTBaTyJCfom5JcfnXnhYP5F
         ABqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955854; x=1797560654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALfu+9nsM/PJIadcSu6OrNl4CytNU/ZEUqDOvjCjGzc=;
        b=rwHMkUOSJ9Sq40FOaPKVEUjpvBz6/XR+Y3eNni3iR/31wTf58pish8h9HLbVTvG+YY
         y1KwXcnL1WlGMivKke19wMDwNnXaExrqUGgAvnPWG1CT8Mko1snVz/HqjHxr3qOKIf+j
         e0I3kdA5K6vQXNKLVd1xlQVt6Y27KXfADNeYNrX6hJWwCsZ0p/wzcsrtAVwYMwJw07Lq
         8JL5Q40/U6Nq9aVDXvn1Wh1SIgVRxj7r+G8hPlg68TGn8uVNa7+KSwIEHHgwOYD4OmTH
         rs6pi9jWdacx8SobAeRh7wtlv9eGGtB5V9ErFUG9Vd6K7ZBzQPYNueKkBUfJpRc+LySa
         CMLQ==
X-Forwarded-Encrypted: i=1; AL+hErEyPuMRbTexZw4eyeqbSbcIbk606mk1JaDczzkCXkAy24PaOiF/Qhdp5cc8OL3ljiw/hj6zE1W1ToFtcETF1pPc@lists.infradead.org
X-Gm-Message-State: APuU4Z9Z97Q0krR7SLjnUf63w1ClVoMvYkSwJw2J3EVFxe6GYFWGhCLu
	19xP4NMDwNJ9x9b40gtFy2UOdjZIQaoElJnvtJ39Pfokb/R4zUzUIEIDiIbluQ==
X-Gm-Gg: AZFdTZdNBX/dXV5V4KWR6+1odmd+FtEESg3x/MtxebauyUn/oxbfZtQXHmO/fNOQeDN
	p5vmGikq6iArRIGsHmr3Dkyl/i/4nZI+6VYpf6ah5+wnz2VBMRcWZvxZ0xvgWqmxFTb9vT/pwlf
	4A+Xtw7j7eVgsbQHXlA7Vr0G8QY8OZSXJRj500mbI+UPlL9t3zYr8SXtYvPL5Zu6DW3zAQ3ZQAo
	nciKayyvWsNevirwte547zKhRsqaRIYor+T7xElO+a0fUiQ4wdUqxY4DlwGHhIA1tb0x7l4pQF/
	rDK8OWySeMx1TlV8i+sUwaxLflJdhKThZ7isL/BWB7soALh5/QMLWJpgLYPBRKW9e9lMzSbiQTQ
	TmtAySIsNd8VuJXnvLZ7YAqILhvuQS+KOs3XRjWyOqLR+/68bHH8SLQCBeEGDhWbLzHZPZYe3nR
	ktcaarfQh+YtfyvzNvkYZX6NOgDdTzdeabMRqiuz8hmdYVxQXBP2t3vg/s7eT5df/QOezP7mSXx
	w5C0AXIX4Kiill/iayJmyhcP3jm/LMgBsiiYo/rUE5yKYAAkwuw8UzScFYew4OXYSR5t8597mki
	mMwUbYSx5+V2r+RsGGvoRCmHpBcVMMw6EIVfruNuoXmT3qY=
X-Received: by 2002:a05:701b:418a:10b0:1b5:c353:7f00 with SMTP id a92af1059eb24-1b614dc9af9mr1196735c88.20.1796955853976;
        Thu, 10 Dec 2026 18:24:13 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:24:13 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 2/2] nvmem: aspeed: Add read-only AST2600 OTP support
Date: Fri, 11 Dec 2026 07:52:27 +0530
Message-ID: <20261211022228.124778-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_182415_109075_943CAB56 
X-CRM114-Status: GOOD (  26.13  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AST2600's secure boot controller provides an 8-KiB OTP data region through
paired-word commands rather than memory-mapped storage. Expose permitted
words through NVMEM for privileged userspace bring-up diagnostics, which
compare raw OTP offsets with reference reads; no named cells are required
by this consumer.

Earlier firmware may leave the OTP macro in programming mode, so Linux
must establish read mode before using it. Programming protection does not
prevent reads, but the configured secure prefix and SEC54 restrict the
readable region. Snapshot the larger of the CONF0 and SEC54 prefixes at
probe and register it as a zero-filled NVMEM keepout. This includes read
restrictions already established by firmware without checking SEC54 on
every read. The driver never changes SEC54 and assumes its value remains
unchanged while the provider is registered.

SEC00 relocking does not cancel a running command. Since there is no
documented safe retry after a timeout, stop issuing commands rather than
risk overlapping an outstanding operation. Normal reads take less than
1 us; the 100-ms bound is deliberately generous, not a specified maximum.

The read sequence is adapted from ASPEED's downstream driver.

Link: https://github.com/AspeedTech-BMC/linux/blob/769f62b7baa84d6998723b0ea60280e380183553/drivers/soc/aspeed/ast2600-otp.c
Link: https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/

Co-developed-by: Neal Liu <neal_liu@aspeedtech.com>
Signed-off-by: Neal Liu <neal_liu@aspeedtech.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
Changes since v4:
- Use readl_poll_timeout(), delaying the first sample only after commands.
- Reject odd hardware pair addresses and validate spans in read_data().
- Serialize initialization with the mutex, release it before registration,
  annotate the helper locking contracts and enable context analysis.
- Inline the initialization helper and guard against latched failures.
- Use devm_kzalloc_obj() and remove the runtime SEC00 relock readback.
- Snapshot max(CONF0, SEC54) at probe for the NVMEM keepout, replacing
  the per-read SEC54 check. External changes after probe are not tracked.

Host tests execute the driver helpers and the NVMEM keepout splitter with
simulated MMIO: 8192 probe-range cases, filler and boundary splitting,
permitted reads, invalid spans, and timeout latching/cleanup passed under
UBSan. These do not establish the hardware response to protected reads.
The v5 ARM W=1 zImage build and FIT packaging completed. On B650D4U,
the submitter reported exit status 0 for repeated reads, cross-pair and
final-pair comparisons, 40 concurrent reads and a saved vendor-reference
fingerprint comparison of bytes 8172..8183. The running kernel suffix was
-otp-v5-a30f2ecf4825, matching the driver source hash.
Nonzero SEC54 and protected-read hardware cases, induced stalls and
Clang context analysis remain untested.

diff --git a/drivers/nvmem/Kconfig b/drivers/nvmem/Kconfig
index d2f5bb2..65f6a88 100644
--- a/drivers/nvmem/Kconfig
+++ b/drivers/nvmem/Kconfig
@@ -164,6 +164,19 @@ config NVMEM_APPLE_SPMI
 	  This driver can also be built as a module. If so, the module
 	  will be called apple-nvmem-spmi.
 
+config NVMEM_ASPEED_OTP
+	tristate "ASPEED OTP support"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on HAS_IOMEM
+	help
+	  Say Y here to enable read-only access to the OTP data region
+	  on ASPEED AST2600 BMCs through the NVMEM interface.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called nvmem-aspeed-otp.
+
+	  If unsure, say N.
+
 config NVMEM_BCM_OCOTP
 	tristate "Broadcom On-Chip OTP Controller support"
 	depends on ARCH_BCM_IPROC || COMPILE_TEST
diff --git a/drivers/nvmem/Makefile b/drivers/nvmem/Makefile
index 5e70bad..ca62940 100644
--- a/drivers/nvmem/Makefile
+++ b/drivers/nvmem/Makefile
@@ -23,6 +23,8 @@ obj-$(CONFIG_NVMEM_APPLE_EFUSES)	+= nvmem-apple-efuses.o
 nvmem-apple-efuses-y 			:= apple-efuses.o
 obj-$(CONFIG_NVMEM_APPLE_SPMI)		+= apple_nvmem_spmi.o
 apple_nvmem_spmi-y			:= apple-spmi-nvmem.o
+obj-$(CONFIG_NVMEM_ASPEED_OTP)	+= nvmem-aspeed-otp.o
+CONTEXT_ANALYSIS_nvmem-aspeed-otp.o := y
 obj-$(CONFIG_NVMEM_BCM_OCOTP)		+= nvmem-bcm-ocotp.o
 nvmem-bcm-ocotp-y			:= bcm-ocotp.o
 obj-$(CONFIG_NVMEM_BRCM_NVRAM)		+= nvmem_brcm_nvram.o
diff --git a/drivers/nvmem/nvmem-aspeed-otp.c b/drivers/nvmem/nvmem-aspeed-otp.c
new file mode 100644
index 0000000..64acb8af6fc1
--- /dev/null
+++ b/drivers/nvmem/nvmem-aspeed-otp.c
@@ -0,0 +1,310 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) ASPEED Technology Inc.
+ *
+ * ASPEED AST2600 OTP Controller driver
+ */
+
+#include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/nvmem-provider.h>
+#include <linux/platform_device.h>
+#include <linux/unaligned.h>
+
+#define AST2600_OTP_PROTECT_KEY		0x00
+#define  AST2600_OTP_UNLOCK_KEY		0x349fe38a
+#define AST2600_OTP_CMD			0x04
+#define  AST2600_OTP_CMD_READ		0x23b1e361
+#define  AST2600_OTP_CMD_WRITE_MODE	0x23b1e362
+#define AST2600_OTP_ADDR			0x10
+#define AST2600_OTP_STATUS		0x14
+#define  AST2600_OTP_STATUS_DONE		GENMASK(2, 1)
+#define AST2600_OTP_COMPARE_1		0x20
+#define AST2600_OTP_COMPARE_2		0x24
+#define AST2600_OTP_EXTRA_READ_PROTECT	0x54
+#define  AST2600_OTP_EXTRA_READ_RANGE	GENMASK(5, 0)
+
+/* OTP macro addresses selected through AST2600_OTP_ADDR, not MMIO offsets. */
+#define AST2600_OTP_CONF0_ADDR		0x800
+#define  AST2600_OTP_CONF0_SEC_SIZE	GENMASK(21, 16)
+#define AST2600_OTP_MR			0x1000
+#define AST2600_OTP_MRA			0x3000
+#define AST2600_OTP_MRB			0x5000
+
+/* Normal reads take less than 1 us; allow a generous bounded wait. */
+#define AST2600_OTP_TIMEOUT_US		100000
+#define AST2600_OTP_DATA_WORDS		0x800
+#define AST2600_OTP_SIZE			(AST2600_OTP_DATA_WORDS * sizeof(u32))
+#define AST2600_OTP_SEC_SIZE_UNIT		(32 * sizeof(u32))
+
+struct aspeed_otp {
+	struct device *dev;
+	void __iomem *base;
+	/* Serialize the complete unlock, read and relock sequence. */
+	struct mutex lock;
+	struct nvmem_keepout secure_keepout;
+	bool failed __guarded_by(&lock);
+};
+
+static int aspeed_otp_unlock(struct aspeed_otp *priv)
+	__must_hold(&priv->lock)
+{
+	writel(AST2600_OTP_UNLOCK_KEY, priv->base + AST2600_OTP_PROTECT_KEY);
+	if (readl(priv->base + AST2600_OTP_PROTECT_KEY) != 1)
+		return -EIO;
+
+	return 0;
+}
+
+static void aspeed_otp_lock(struct aspeed_otp *priv)
+	__must_hold(&priv->lock)
+{
+	writel(0, priv->base + AST2600_OTP_PROTECT_KEY);
+}
+
+static int aspeed_otp_wait_complete(struct aspeed_otp *priv,
+				    bool command_issued)
+	__must_hold(&priv->lock)
+{
+	u32 status;
+	int ret;
+
+	/* ASPEED requires at least 1 us after issuing a command. */
+	if (command_issued)
+		udelay(1);
+
+	ret = readl_poll_timeout(priv->base + AST2600_OTP_STATUS, status,
+				 (status & AST2600_OTP_STATUS_DONE) ==
+				 AST2600_OTP_STATUS_DONE,
+				 1, AST2600_OTP_TIMEOUT_US);
+	if (ret) {
+		/* Relocking SEC00 does not abort an outstanding command. */
+		priv->failed = true;
+		dev_err(priv->dev,
+			"OTP completion timed out (status=%#x); further reads blocked\n",
+			status);
+	}
+
+	return ret;
+}
+
+static int aspeed_otp_init_read_mode(struct aspeed_otp *priv)
+	__must_hold(&priv->lock)
+{
+	static const u32 mode_addresses[] = {
+		AST2600_OTP_MRA, AST2600_OTP_MRB, AST2600_OTP_MR,
+	};
+	int i, ret;
+
+	if (priv->failed)
+		return -EIO;
+
+	ret = aspeed_otp_wait_complete(priv, false);
+	if (ret)
+		return ret;
+
+	/* Earlier firmware may leave the macro in program mode; restore read mode. */
+	for (i = 0; i < ARRAY_SIZE(mode_addresses); i++) {
+		writel(mode_addresses[i], priv->base + AST2600_OTP_ADDR);
+		writel(0, priv->base + AST2600_OTP_COMPARE_1);
+		writel(AST2600_OTP_CMD_WRITE_MODE, priv->base + AST2600_OTP_CMD);
+		ret = aspeed_otp_wait_complete(priv, true);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int aspeed_otp_read_pair(struct aspeed_otp *priv,
+				unsigned int aligned_word, u32 data[2])
+	__must_hold(&priv->lock)
+{
+	int ret;
+
+	/* The hardware reads two words starting at an even word index. */
+	if (aligned_word & 1)
+		return -EINVAL;
+	if (priv->failed)
+		return -EIO;
+
+	writel(aligned_word, priv->base + AST2600_OTP_ADDR);
+	writel(AST2600_OTP_CMD_READ, priv->base + AST2600_OTP_CMD);
+
+	ret = aspeed_otp_wait_complete(priv, true);
+	if (ret)
+		return ret;
+
+	data[0] = readl(priv->base + AST2600_OTP_COMPARE_1);
+	data[1] = readl(priv->base + AST2600_OTP_COMPARE_2);
+
+	return 0;
+}
+
+static int aspeed_otp_init(struct aspeed_otp *priv)
+{
+	u32 secure_units, extra_read;
+	u32 data[2];
+	int ret;
+
+	guard(mutex)(&priv->lock);
+
+	if (priv->failed)
+		return -EIO;
+
+	ret = aspeed_otp_unlock(priv);
+	if (ret)
+		goto out_lock;
+
+	ret = aspeed_otp_init_read_mode(priv);
+	if (ret)
+		goto out_lock;
+
+	ret = aspeed_otp_read_pair(priv, AST2600_OTP_CONF0_ADDR, data);
+	if (ret)
+		goto out_lock;
+
+	/* Snapshot firmware's read restrictions before registering NVMEM. */
+	extra_read = readl(priv->base + AST2600_OTP_EXTRA_READ_PROTECT);
+	secure_units = max_t(u32, FIELD_GET(AST2600_OTP_CONF0_SEC_SIZE, data[0]),
+			     FIELD_GET(AST2600_OTP_EXTRA_READ_RANGE, extra_read));
+	priv->secure_keepout.end = secure_units * AST2600_OTP_SEC_SIZE_UNIT;
+
+out_lock:
+	aspeed_otp_lock(priv);
+
+	return ret;
+}
+
+static int aspeed_otp_read_data(struct aspeed_otp *priv, unsigned int offset,
+				void *val, size_t bytes)
+	__must_hold(&priv->lock)
+{
+	unsigned int word_index;
+	u8 *buf = val;
+	u32 data[2];
+	int i, ret;
+
+	if (priv->failed)
+		return -EIO;
+
+	if (offset % sizeof(u32) || bytes % sizeof(u32))
+		return -EINVAL;
+
+	if (offset >= AST2600_OTP_SIZE || bytes > AST2600_OTP_SIZE - offset)
+		return -EINVAL;
+
+	word_index = offset / sizeof(u32);
+
+	ret = aspeed_otp_wait_complete(priv, false);
+	if (ret)
+		return ret;
+
+	while (bytes) {
+		ret = aspeed_otp_read_pair(priv, word_index & ~1U, data);
+		if (ret)
+			return ret;
+
+		for (i = word_index & 1; i < ARRAY_SIZE(data) && bytes; i++) {
+			put_unaligned_le32(data[i], buf);
+			buf += sizeof(u32);
+			bytes -= sizeof(u32);
+			word_index++;
+		}
+	}
+
+	return 0;
+}
+
+static int aspeed_otp_read(void *context, unsigned int offset,
+			   void *val, size_t bytes)
+{
+	struct aspeed_otp *priv = context;
+	int ret;
+
+	if (!bytes)
+		return 0;
+
+	guard(mutex)(&priv->lock);
+
+	if (priv->failed)
+		return -EIO;
+
+	ret = aspeed_otp_unlock(priv);
+	if (!ret)
+		ret = aspeed_otp_read_data(priv, offset, val, bytes);
+	aspeed_otp_lock(priv);
+
+	return ret;
+}
+
+static int aspeed_otp_probe(struct platform_device *pdev)
+{
+	struct nvmem_config config = {
+		.name = "aspeed-otp",
+		.id = NVMEM_DEVID_AUTO,
+		.owner = THIS_MODULE,
+		.type = NVMEM_TYPE_OTP,
+		.read_only = true,
+		.root_only = true,
+		.word_size = sizeof(u32),
+		.stride = sizeof(u32),
+		.size = AST2600_OTP_SIZE,
+		.reg_read = aspeed_otp_read,
+	};
+	struct aspeed_otp *priv;
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	priv = devm_kzalloc_obj(dev, *priv);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->dev = dev;
+	priv->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
+
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
+
+	ret = aspeed_otp_init(priv);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to initialize OTP read mode and secure prefix\n");
+
+	config.dev = dev;
+	config.priv = priv;
+	if (priv->secure_keepout.end) {
+		config.keepout = &priv->secure_keepout;
+		config.nkeepout = 1;
+	}
+
+	return PTR_ERR_OR_ZERO(devm_nvmem_register(dev, &config));
+}
+
+static const struct of_device_id aspeed_otp_of_match[] = {
+	{ .compatible = "aspeed,ast2600-sbc" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, aspeed_otp_of_match);
+
+static struct platform_driver aspeed_otp_driver = {
+	.probe = aspeed_otp_probe,
+	.driver = {
+		.name = "aspeed-otp",
+		.of_match_table = aspeed_otp_of_match,
+	},
+};
+module_platform_driver(aspeed_otp_driver);
+
+MODULE_AUTHOR("Neal Liu <neal_liu@aspeedtech.com>");
+MODULE_AUTHOR("Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>");
+MODULE_DESCRIPTION("ASPEED AST2600 read-only OTP NVMEM driver");
+MODULE_LICENSE("GPL");
--
2.47.3

