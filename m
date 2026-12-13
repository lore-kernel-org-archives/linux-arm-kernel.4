Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2488606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G498qzEb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwVLJs+9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=; b=G498qzEb9Jr3GA
	jiNmOiXNuuLPXWg7fFBA1shN6QO2IE5BZQsEBdv3KfEPSIhsTU3eHCvUzjCKiTj9u/DDgf3myj852
	6wwGkz+VXviIoMRdHe9BqBEBClaf6YT09UzlL4lOwo1obOfaUVdAxl2ulQAbZOsb+BmYWFmGW3Bhz
	dxrTL8F5ldRwQh1c/f0RQKHOO1DoykaCh97O1JrY42nAF70W5gkiyh0usjbc14MGI09Gp7YO+20Xg
	g8NqX59IAxZ/gJfezpzdKFrHfWcKOxAxXoLPVS8ddM6mzBu4PZOUv5LSZhMwEv15RjXxP1JLOfz73
	v3taBKSRpQu3B5fdknyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr4-00000004jSH-42Cp;
	Sun, 13 Dec 2026 11:35:02 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqf-00000004j3T-0N9p
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:38 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3051296a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161675; x=1797766475; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
        b=EwVLJs+9MR2j+xRokZBS9UFu4npIwXfp02iF6Hhgw5npM1g+8dJ25+SISCGXn7yq6k
         bfhttU1x7SZ1FeBHn9/EsyY2IFicN5fjw8DRI5NuGtAvwd9HmGd+DcsdQxxxNIK7iSsB
         AkVmI4/Xpb8qSRvZPlmqSNNxTfAr3LeYuLoOyrPuXcz1YduiRR0Ycc+h+vbmq9IyoLYH
         HZtGEgiHnhKOL11yNs4S99g5UGpt2G53wnP2dp1XT+s0QhEs+DIchscwHxW948hQJ2pm
         87WHwwB6bWnRbCkw0fTfi3/62PKqtVmAjkBTT3QULjx0nYycW6lNfXXQCd7kiklxMY97
         98Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161675; x=1797766475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
        b=fYbRkVsSXPdJhrpM/aPC3xN4D3K9uoxkANP1tm+46STaHdGrSgQkFjjxJ8iE0REawm
         B9j4+/n1hSr+N57f54ruF73alpp2Y+ouUzajxvpD2zAOZJMh9xcrN7WnoSXxiHMVKQhw
         95UzfrEgQQmLsHJA6eseBKOYmVBoN7awIvt0vRwzXLFJqE3qoXU3aYNUFxACLaJeWnvK
         py+pC6xtq8dXEbQS1c0pa0OAVfbjsCXFeAvpevTe927LmPPjbgG/hc0crp3XSya1HPX+
         wjei+GHP0r+lXbzYZ4685biqPVY0glrj3Niz8k+dLDbSedQnhwlqDdD4VxyYpiQIJYTi
         mDrg==
X-Forwarded-Encrypted: i=1; AL+hErHbOirnSgSY2I+xKH3XX2Wa48ns9uYVyv7bGEJnwaVLifERBtD0b8GKqralWwtx5+H4yiajuKfROhHe2KMCG1w/@lists.infradead.org
X-Gm-Message-State: AB4q+uHPHJ5Put2LAOgOLsO+8cdLoHeuJQC4bdgqQNZfDsxeIVcish8l
	V+tJlAnCFvWkYOccfCqmW31Awf3CrP4bCx43UBaG4eVTxzJ0TiZPelQ4
X-Gm-Gg: AZFdTZecqcCN7dbIzckUG5G8htW9a4qE+1m9xs1kqjhkcXomPU5TJxr7qff+Lz7/X0S
	5QmA/H66KF4P0w1mYtqebVGCjIT8TU0mhN8fxVFhW7ZMfKh7yC6G34uRtJNVA7DdFdGLFp3mOVV
	Z2MFYbpMpMqCzPsWeu3ZdhlQJCHT0aIqw/7AOcX5f+Ex/229HIkP4IZafljL5figNe7OQ6aQfPu
	wizG9l5sqSGezAvKJ3NL9mDXU6catDiduhEcBIlaWfY5utZF2Rs5nVOapv894YXG5bK06gxgC7Q
	2eoiMCbBQLuvldhQXckxhL1+4bwTo8xc+pCINaLC7I42Gr+euIPjeu0uR9MlBTWnqs82qrLDFcU
	XlRL5Xp4Omq+z1K93pZNaALxvewX0VRj3ft5//aObSCDTvEd+oFnrZr0mqTFxgpbDGR81rMyshq
	4vpzdqEhHSi9BUxTu5m50Y00qr04KRDaIrmNjawvnJ/i+M65JDXlHHa6xCwpNVioZlyB19/Anx6
	uzpCrdUJ5o+KgG9s+VE1U6jNQtqZI9fG6E+Zqrh5Qgm5CmlociLzL9pN7y3MOu0sDupN9uB8Dp/
	vZFA1u3idcIozlPwuoyJ1VgLOg==
X-Received: by 2002:a05:6402:4504:b0:6bc:ab23:6f79 with SMTP id 4fb4d7f45d1cf-6c3c3abc80dmr1455697a12.5.1797161675091;
        Sun, 13 Dec 2026 03:34:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm1031457a12.31.2026.12.13.03.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:34 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 11/25] bcma: Reset the second master wrapper
Date: Sun, 13 Dec 2026 12:33:46 +0100
Message-ID: <20261213113411.2139181-12-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033437_184955_63838B73 
X-CRM114-Status: GOOD (  19.29  )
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

The d11 core on the BCM47622 WLAN bus has two master wrappers. The
vendor driver puts both into reset and takes them out again, the
second one first. bcma only knew the first one.

Remember the second master wrapper, map it on the BCM47622 WLAN bus
and handle it in bcma_core_enable() and bcma_core_disable().

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c       | 70 +++++++++++++++++++++++++++++----------
 drivers/bcma/main.c       |  2 ++
 drivers/bcma/scan.c       | 18 ++++++++++
 include/linux/bcma/bcma.h |  2 ++
 4 files changed, 74 insertions(+), 18 deletions(-)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 37a5ffe673d5..1cda615a5a21 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -9,14 +9,30 @@
 #include <linux/export.h>
 #include <linux/bcma/bcma.h>
 
-static bool bcma_core_wait_value(struct bcma_device *core, u16 reg, u32 mask,
-				 u32 value, int timeout)
+static u32 bcma_wrap_read32(struct bcma_device *core, bool second, u16 offset)
+{
+	if (second)
+		return readl(core->io_wrap2 + offset);
+	return bcma_aread32(core, offset);
+}
+
+static void bcma_wrap_write32(struct bcma_device *core, bool second,
+			      u16 offset, u32 value)
+{
+	if (second)
+		writel(value, core->io_wrap2 + offset);
+	else
+		bcma_awrite32(core, offset, value);
+}
+
+static bool bcma_core_wait_value(struct bcma_device *core, bool second,
+				 u16 reg, u32 mask, u32 value, int timeout)
 {
 	unsigned long deadline = jiffies + timeout;
 	u32 val;
 
 	do {
-		val = bcma_aread32(core, reg);
+		val = bcma_wrap_read32(core, second, reg);
 		if ((val & mask) == value)
 			return true;
 		cpu_relax();
@@ -39,37 +55,55 @@ bool bcma_core_is_enabled(struct bcma_device *core)
 }
 EXPORT_SYMBOL_GPL(bcma_core_is_enabled);
 
-void bcma_core_disable(struct bcma_device *core, u32 flags)
+static void bcma_core_disable_wrap(struct bcma_device *core, bool second,
+				   u32 flags)
 {
-	if (bcma_aread32(core, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
+	if (bcma_wrap_read32(core, second, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
 		return;
 
-	bcma_core_wait_value(core, BCMA_RESET_ST, ~0, 0, 300);
+	bcma_core_wait_value(core, second, BCMA_RESET_ST, ~0, 0, 300);
 
-	bcma_awrite32(core, BCMA_RESET_CTL, BCMA_RESET_CTL_RESET);
-	bcma_aread32(core, BCMA_RESET_CTL);
+	bcma_wrap_write32(core, second, BCMA_RESET_CTL, BCMA_RESET_CTL_RESET);
+	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
-	bcma_awrite32(core, BCMA_IOCTL, flags);
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL, flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(10);
 }
+
+void bcma_core_disable(struct bcma_device *core, u32 flags)
+{
+	if (core->io_wrap2)
+		bcma_core_disable_wrap(core, true, flags);
+	bcma_core_disable_wrap(core, false, flags);
+}
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
-int bcma_core_enable(struct bcma_device *core, u32 flags)
+static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
+				  u32 flags)
 {
-	bcma_core_disable(core, flags);
+	bcma_core_disable_wrap(core, second, flags);
 
-	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags));
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL,
+			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 
-	bcma_awrite32(core, BCMA_RESET_CTL, 0);
-	bcma_aread32(core, BCMA_RESET_CTL);
+	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
+	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
-	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | flags));
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
+}
+
+int bcma_core_enable(struct bcma_device *core, u32 flags)
+{
+	/* Like the vendor code: second wrapper first */
+	if (core->io_wrap2)
+		bcma_core_enable_wrap(core, true, flags);
+	bcma_core_enable_wrap(core, false, flags);
 
 	return 0;
 }
diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
index 4b35604260b7..9b67b3db6ae0 100644
--- a/drivers/bcma/main.c
+++ b/drivers/bcma/main.c
@@ -123,6 +123,8 @@ static void bcma_release_core_dev(struct device *dev)
 		iounmap(core->io_addr);
 	if (core->io_wrap)
 		iounmap(core->io_wrap);
+	if (core->io_wrap2)
+		iounmap(core->io_wrap2);
 	kfree(core);
 }
 
diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 7c4dbac4206d..70a037addedf 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -185,6 +185,12 @@ static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
 			goto out;
 	}
 
+	if (core->wrap2) {
+		core->wrap2 = bcma_scan_xlate(bus, core->wrap2);
+		if (!core->wrap2)
+			goto out;
+	}
+
 	return 0;
 out:
 	bcma_warn(bus, "Core 0x%03X is outside of the bus window, skipping\n",
@@ -446,6 +452,8 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 			} else {
 				if (i == 0 && j == 0)
 					core->wrap = tmp;
+				else if (i == 1 && j == 0)
+					core->wrap2 = tmp;
 			}
 		}
 	}
@@ -484,6 +492,16 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 				return -ENOMEM;
 			}
 		}
+		/* Only tested on the BCM47622 WLAN bus so far */
+		if (core->wrap2 && bus->embedded_wlan) {
+			core->io_wrap2 = ioremap(core->wrap2, BCMA_CORE_SIZE);
+			if (!core->io_wrap2) {
+				if (core->io_wrap)
+					iounmap(core->io_wrap);
+				iounmap(core->io_addr);
+				return -ENOMEM;
+			}
+		}
 	}
 	return 0;
 }
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index 74ff88ef0bec..aa306df8a53d 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -281,9 +281,11 @@ struct bcma_device {
 	u32 addr;
 	u32 addr_s[8];
 	u32 wrap;
+	u32 wrap2;	/* second master wrapper, 0 if none */
 
 	void __iomem *io_addr;
 	void __iomem *io_wrap;
+	void __iomem *io_wrap2;
 
 	void *drvdata;
 	struct list_head list;
-- 
2.56.1


