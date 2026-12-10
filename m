Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672A4606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pyb/pv8Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKKChHjl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YJly5nuHoehIX2ktUz54lir/LGQP6vzB7Ejs3eDKQdY=; b=pyb/pv8QAmEMwA
	HE3PmSsUDfweEqEyjLteUvytSygEAtN6Z1CWxcOs3bk753hO2faKR8uJexaV0UsrkQr15veCFoJuO
	sCnGMhnXAY7KIUE9sv0Z79N6i6Oi47x+R5RU4Y+yW1Wsnjh6x/0/grsQbb08mvr7Lezp3ZSl2artq
	wGhhOXa25c46K/FEossaIPHfvpiKUvkSOfT2+VFYJ+YT4ezKLvj4l73BWP7srb2lxpJBMBv7Ed/kA
	TouzlHkA/vTDx7A0QrhJkoQhpDKHTY6Tjp/zURlNEXIDRxJshClo5Vq/2zG4veF9tEhqGGZclPC5o
	C24tgkfv8EZ4KgLhMnqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMG-0000000F0HR-1Im3;
	Thu, 10 Dec 2026 12:34:48 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMD-0000000F0G2-4AYj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:34:47 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f04fab527eso5612425ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906085; x=1797510885; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJly5nuHoehIX2ktUz54lir/LGQP6vzB7Ejs3eDKQdY=;
        b=JKKChHjl2ZU012Cq24K1Tl9f2NJ/td3Zo/rcTfa9YjyI6LKMewnFwih1mdyEsVcAY0
         oCj0aRJcA8VM4omyOy/FGRDY9xqsDwUvZ3Qk575lc6mrs8/uy6I9oKgxwKPB1/2it0nO
         AK5yN0a1lOo7R3XhNKj492JMyWmd+w0AtrSSWHT2W1GG8N9TjBtxgU4/oguC2Xu1grHY
         uATuJnBlfMmhwIsCLLQOYivPe1NUxM0LZWhrWLhM7oVEOJ7ihU4h96OF1Ck7xqUZu9k+
         9HU4o+j9XgdJqgFjiIEj6QCTRbTgWbs4gMh4kZ3qaScjypp0Qzm+mfCf2KEiyDa4mQD8
         M/NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906085; x=1797510885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJly5nuHoehIX2ktUz54lir/LGQP6vzB7Ejs3eDKQdY=;
        b=gZUCdCQ0viJts9g/8cI2pzyiEO2W5kolE87fuXE46hiRxg4TZPI/wG3xUj6a0IO45D
         cSDb5jWl1OAanzt/Yh2ruJRlIT1j2DgwlgLXDIqFL5wxe5p1Y9v9ddaXSNACpyi03m1E
         Qlze7ttSP7McAfeO1g/jCesXdDYeyv8zHoB5OJYaf0U6eYfWZ4eBOTBvjjHmZQHfJSof
         UTr9Z6Tw68SNOSmazDh3sRpvSRHf2NFp1+MBJuObBtrWNjBeWdYSDm4wiNZCq8KZkMTp
         pqK4L5qZw6WjOCdeCGcu/yYoxZl5vUTq7HdXWU2+XkgGieewD52HkU/4cqsdmEbLse05
         p69A==
X-Forwarded-Encrypted: i=1; AL+hErFcRonVGQNpgmF4+xkVFtpBI2xfJbp69+l7scDyWz6uHdPxaQRi4jqt1zb8f7TMTtpPy4B7SJFm6iD0R3a7XEQz@lists.infradead.org
X-Gm-Message-State: AB4q+uEk+OXIf0qC5ljUwfWig/LpyE+12EXjFbczFKMjVmzPl5WD7R1X
	Y6PnNgTYLgmTbfVK14ign0WzrXXcoQVZbgwL/w749m9CWHnK4/za4FFh
X-Gm-Gg: AZFdTZc4ojU/O0jkhOSfxyq0RLmUC4lBHbhXiDK1EbK+3+mN2Mm9QNeeyRy6R4HZzmk
	H3I+PhV9VNfLHvpJg6Vxa/B36Xj/NIt0DX0bGyYBP2NTnSOroBC9bhfmhRokhz4a1dRRVrMhkJ0
	dAwgfdGBdzqBPQjROJIcFQ878iEGTdWu3mO/evSHrbvxTuG8Y3kjrT8wPXkuQGcF4owxEHqE9GW
	Z3MYSN355Rx+ulKV9nmGnvitTC2BZG1qpxJGJMVx1/EiG1L2MSFrIG8QmfRJQpLolv9PuWvBQEr
	07D/fDkZr959FgTEfG8HPXfmZ4qMK0AizR7ufE0q1+Jn/OPvFq9eJQByR0aZse6HBe8nqyDWBEW
	fqV5PeHMp1hj/R8ST8X5qNFox6k54Fqr3utVPEPTgXHePUhiZp8Bx4x0YYFQ69i1EaV3LbFuzqB
	ZXOScxBJXHqGq9KZVvDpyQBmhJGiuzFouwDSdmoJp48Mn8OEgmEEg0vvratiSTxcZtMFpKJkk+s
	iAsj3OWyzuTuLjZuv1klQGPs4wjNHaYgZ3svfBp2cTLxeZHh3UY4HZwb3w8yh3xsHB19DL6uYJv
	Y/SFik6hAdsWs8GVfCMm8z+oPsrc
X-Received: by 2002:a17:903:1ac3:b0:2ea:41ad:e310 with SMTP id d9443c01a7336-2f42c53b6ffmr66467485ad.46.1796906085041;
        Thu, 10 Dec 2026 04:34:45 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm39257835ad.22.2026.12.10.04.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:44 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [RFC net-next 2/3] net: stmmac: add a generic cross-timestamp fallback for PHC mmap
Date: Thu, 10 Dec 2026 20:34:20 +0800
Message-Id: <20261210123421.2340826-3-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043446_038703_C23358BB 
X-CRM114-Status: GOOD (  20.82  )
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

When the platform glue does not provide a cross-timestamp callback,
stmmac exposes none and the PHC shared-memory page cannot be refreshed.
Add a generic software fallback that samples the PHC (STSR/STNSR) and
the monotonic system counter together via ktime_get_snapshot_id(),
averaging two counter reads around the PHC read, so it works on any
architecture.  The shared-memory mmap is then opted into per-platform
via the STMMAC_FLAG_PTP_MMAP flag; the PTP core validates the system
counter before publishing the page.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  | 74 ++++++++++++++++++-
 include/linux/stmmac.h                        |  1 +
 2 files changed, 72 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 062fd26eded5..147825c30f9c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -11,6 +11,9 @@
 #include "stmmac_est.h"
 #include "stmmac_ptp.h"
 
+#include <linux/timekeeping.h>
+#include <linux/phc_mmap.h>
+
 #define PTP_SAFE_TIME_OFFSET_NS	500000
 
 /**
@@ -247,6 +250,51 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
 	return ret;
 }
 
+/**
+ * stmmac_crosststamp - read PHC and system counter simultaneously
+ * @device: current device (PHC) time, filled on return
+ * @system: system counter value read synchronously
+ * @ctx: context (struct stmmac_priv *)
+ *
+ * Samples the PHC (STSR/STNSR) and the system monotonic clocksource counter
+ * together, averaging two counter reads around the PHC read so the returned
+ * counter value is aligned with the PHC sample instant.  Uses the generic
+ * ktime_get_snapshot_id() so it works on any architecture.
+ */
+static int stmmac_crosststamp(ktime_t *device,
+			      struct system_counterval_t *system,
+			      void *ctx)
+{
+	struct stmmac_priv *priv = (struct stmmac_priv *)ctx;
+	struct system_time_snapshot snap_before, snap_after;
+	unsigned long flags;
+	u64 ns = 0;
+
+	/* The refresh timer stays armed across suspend, but the PTP block
+	 * is unclocked once the device is detached; bail out instead of
+	 * reading gated registers.
+	 */
+	if (!netif_device_present(priv->dev))
+		return -ENODEV;
+
+	read_lock_irqsave(&priv->ptp_lock, flags);
+	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap_before);
+	stmmac_get_systime(priv, priv->ptpaddr, &ns, NULL);
+	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap_after);
+	read_unlock_irqrestore(&priv->ptp_lock, flags);
+
+	if (!snap_before.valid || !snap_after.valid)
+		return -ENODEV;
+
+	*device = ns_to_ktime(ns);
+	system->cycles = snap_before.cycles +
+			 (snap_after.cycles - snap_before.cycles) / 2;
+	system->cs_id = snap_before.cs_id;
+	system->use_nsecs = false;
+
+	return 0;
+}
+
 /**
  * stmmac_get_syncdevicetime
  * @device: current device time
@@ -269,9 +317,19 @@ static int stmmac_getcrosststamp(struct ptp_clock_info *ptp,
 {
 	struct stmmac_priv *priv =
 		container_of(ptp, struct stmmac_priv, ptp_clock_ops);
+	struct system_time_snapshot snap;
+
+	/* A snapshot taken before the device read serves as the history
+	 * reference for interpolation.  It must be taken with the clock the
+	 * caller requested (xtstamp->clock_id), otherwise the framework
+	 * would interpolate the requested clock against a monotonic value.
+	 */
+	ktime_get_snapshot_id(xtstamp->clock_id, &snap);
+	if (!snap.valid)
+		return -ENODEV;
 
 	return get_device_system_crosststamp(stmmac_get_syncdevicetime,
-					     priv, NULL, xtstamp);
+					     priv, &snap, xtstamp);
 }
 
 /* structure describing a PTP hardware clock */
@@ -346,8 +404,18 @@ void stmmac_ptp_register(struct stmmac_priv *priv)
 	if (priv->plat->ptp_max_adj)
 		priv->ptp_clock_ops.max_adj = priv->plat->ptp_max_adj;
 
-	if (priv->plat->crosststamp)
-		priv->ptp_clock_ops.getcrosststamp = stmmac_getcrosststamp;
+	/* Fall back to a softirq-safe software cross-timestamp when the glue
+	 * does not provide one.
+	 */
+	if (!priv->plat->crosststamp)
+		priv->plat->crosststamp = stmmac_crosststamp;
+	priv->ptp_clock_ops.getcrosststamp = stmmac_getcrosststamp;
+
+	/* The shared-memory mmap is an explicit platform opt-in; the PTP core
+	 * decides whether the system counter can back it.
+	 */
+	if (priv->plat->flags & STMMAC_FLAG_PTP_MMAP)
+		priv->ptp_clock_ops.has_mmap = true;
 
 	mutex_init(&priv->aux_ts_lock);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..d08332e28eab 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -211,6 +211,7 @@ enum dwmac_core_type {
 #define STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY	BIT(14)
 #define STMMAC_FLAG_KEEP_PREAMBLE_BEFORE_SFD	BIT(15)
 #define STMMAC_FLAG_SERDES_SUPPORTS_2500M	BIT(16)
+#define STMMAC_FLAG_PTP_MMAP			BIT(17)
 
 struct mac_device_info;
 
-- 
2.34.1


