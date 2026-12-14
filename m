Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA52606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RM7CVzyH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtGR4AWr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9gb9leVq7swHOL/OgJFZukq15LmfF1/mXrkVayQb+yg=; b=RM7CVzyHNmPXaR
	YGtCkqYBBqIoo8fImvqWu3WLrcvbYu9QaY4VBA3op2e8anLRB1b525WRooXxbBNQTKaWRSQBJis/T
	914E0IurMiMQBhO8axylwTY4vvF7fRnH2CZI3sY1Z+w7RVMgm7f+UZk8qmeHRFM0RdmDJMVE4D1B2
	YOtMG0ANFBfGqk0GHXC8JF5xd0ddRe4Uvtynr++Nm1Nss0bfHDB5Csz0gpAdvF0zgO/zE6cUpSUGj
	cQA7tx3peYvg2c69l0k/rdSfDJrjdKGuIrjNIB3Lfi0m7T74zHVv9VWbXu94JEkj8WqEvX4okFwDg
	/FDqhyzKXjP0QiLkOf2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5iA-00000007aFP-02oJ;
	Mon, 14 Dec 2026 13:03:26 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5hz-00000007a87-0XO3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:03:17 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1412104a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253394; x=1797858194; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gb9leVq7swHOL/OgJFZukq15LmfF1/mXrkVayQb+yg=;
        b=dtGR4AWrdvQ+aFJptw74fAg1TyWaYs6aKIMOlpwYCBaYynH6XnmaOe/lE6vJaN6cqI
         ML6nlD8PN7pXJ3LN0LC2GPRmTLED09Be4DaSCQkw/QV+4QchIhfsdHklswBTOaxsvbWR
         DTLlnvxDw943cup+tXtGZA0YL/B6fqsftrzHb7qGUKXGvoWNvAKn2ejcyvMi28JnX2tu
         Uj4IWSq6tE+PeBC4YozzYXSlouCOJSZ584QwaQsrHOolt/96DzJD95ZZHpKvVrrXwB49
         UcYuM4vczSZ/NjAj2Ij2azewIqgJo3ECcavfWT8X3crwtqYSM+smLi4+4qLc38lIYWpP
         6yjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253394; x=1797858194;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9gb9leVq7swHOL/OgJFZukq15LmfF1/mXrkVayQb+yg=;
        b=I4MFgAPFjD5JwGpyaq9xN3iQEeMJEs9PgphdhFpfVCTM9E4lNjKCDqL9bigQnX5wpS
         MSjpfSeqiogwL4k+5/yZld/AGB7PCcWCsmo8HkOi9u5QxbJAzdMsJHYHAzmrSWRxqUEj
         RELGAHkCxH4JJ/v6i1aGVd6Xu9V1SLlAcduac5Z4ffDU98jDrCw/0ezWoqN1co2veLUs
         6guVgyq+lnBuUbZ8zlllZeOeurr7ayuxI3FStyzU+J34zUEzW2glfCkdETz0ErD9lmcc
         GiMXz4SHC7azRiFUCIimnMAwVt6xQeCBaMp7GtIRbuxPfQ9o1CHgxbIcqd5/43hCuzJC
         hXsg==
X-Forwarded-Encrypted: i=1; AL+hErHLxZSfCQLr68kp9fNqXEkr5nEOK2brgNLd5pnT8bBzCSv8wZO1UdWU2CD8doLnQEOnj7zSQBlzFZ2Dg9rXPYG+@lists.infradead.org
X-Gm-Message-State: AB4q+uHvyRLSRE8PBAVUgjFgAJIjQJbryIJkoDR6hNmrKbMUUaeDCJ1Y
	QDniWhjra6cn+1/T0LZiZ5Gmv0E9C1verZoE84SXBQ5H8oE/OTRpysZX
X-Gm-Gg: AZFdTZcvMdMLAyijiyFNmNfpHBctRwbGQ4jui5HiubaH5bFDcZGEMX4pOotRirgzOOc
	CK8dciMeAhFg4q/A4JUFRNMIaiUOcrh7vul7myNokP6OvEalToWsLTS3DHC8bKfWgEz5HaHQGm1
	w/HKwtn/NWe60ufd/YQwhSyMbPNz809i4DUqaR3LHLtVVl615VB4iQWmCFN6hUUvZMJYEpTzs+V
	WVfE7hXvssDMLqa7Q3zSt9kJxV8VvaKSp5AcAzpvg/5anEswvr7zkGWaWbePcmmwzqKa1qZDycb
	QrGUs+nSKbmMvtNbsO/Z9hRnYO0zQV78KPM8eWEKRwySFoVn01vKtl2owHs14a9oOl3r8I0SqMC
	us/Fl0fnr8hGmJ5cLR6fVGYMoHKY72sWfPmNA92R1uz/AXCj50Djuyw4kiNgR5VstqzyZd1+Xjb
	Ar2pY69HzABdNrbgtpCx9d9aYXAQr0gytvBwqXUoIrvVdAVQdRteoeElPKAycN4t+HiM3rP6eEa
	xjZ9FfNyshUzg6IhB/jX1RxIS42QSTPyJbRCfeHod764vHN1e/w+2HrapLBHeXR4snFnZLT+oRK
	fs0BozSMl3PV9UgOwYkjOboP5Fr+dbmsRHhIb5KVVaGtcGgP6g==
X-Received: by 2002:a17:903:120d:b0:2ef:e044:290c with SMTP id d9443c01a7336-2f4a92b94e6mr48619725ad.25.1797253393994;
        Mon, 14 Dec 2026 05:03:13 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:13 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:50 +0900
Subject: [PATCH 5/6] scsi: ufs: exynos: Track the PHY references held by
 each host
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-exynosautov9-ufs-host-v1-5-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_050315_201125_8C812BDE 
X-CRM114-Status: GOOD (  18.95  )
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

Suspend can power down the PHY while the host still holds its
initialization reference. If link startup then tests power_count to
decide whether to call phy_exit(), it skips the outstanding reference
and takes another one with phy_init().

Track the initialization and power references held by this host
separately. Update each flag after the corresponding PHY operation
succeeds, and release any references still held before reinitializing
the PHY.

The PM callback and the UFS error handler can both reach this code.
When pm_op_in_progress is set, ufshcd_err_handler() calls
ufshcd_link_recovery() before taking host_sem. Recovery starts the
link again and drops the old PHY references in exynos_ufs_phy_init().
If runtime suspend is powering down the PHY at the same time, both
paths can see phy_powered set and call phy_power_off() for the same
reference.

The PHY core mutex serializes the two power-off calls, but each call
still decrements power_count. Hold a per-host mutex from the flag
check through the PHY call and flag update. Keep it across the entire
exit and reinitialization sequence so a PM callback cannot take or
drop a reference midway through that sequence.

Fixes: 7f05fd9a3b6f ("scsi: ufs: exynos: Ensure consistent phy reference counts")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 75 ++++++++++++++++++++++++++++++-------------
 drivers/ufs/host/ufs-exynos.h |  6 ++++
 2 files changed, 58 insertions(+), 23 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 9467077aa631..0424edede80d 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -1064,38 +1064,62 @@ static void exynos_ufs_specify_nexus_t_tm_req(struct ufs_hba *hba,
 	}
 }
 
+static int exynos_ufs_phy_set_power(struct exynos_ufs *ufs, bool on)
+{
+	int ret;
+
+	lockdep_assert_held(&ufs->phy_lock);
+
+	if (!ufs->phy_initialized || ufs->phy_powered == on)
+		return 0;
+
+	ret = on ? phy_power_on(ufs->phy) : phy_power_off(ufs->phy);
+	if (!ret)
+		ufs->phy_powered = on;
+	return ret;
+}
+
+static int exynos_ufs_phy_exit(struct exynos_ufs *ufs)
+{
+	int ret;
+
+	ret = exynos_ufs_phy_set_power(ufs, false);
+	if (ret || !ufs->phy_initialized)
+		return ret;
+
+	ret = phy_exit(ufs->phy);
+	if (!ret)
+		ufs->phy_initialized = false;
+	else
+		dev_err(ufs->hba->dev, "failed to exit PHY: %d\n", ret);
+	return ret;
+}
+
 static int exynos_ufs_phy_init(struct exynos_ufs *ufs)
 {
-	struct ufs_hba *hba = ufs->hba;
-	struct phy *generic_phy = ufs->phy;
 	int ret;
 
 	ret = exynos_ufs_get_available_lanes(ufs);
 	if (ret)
 		return ret;
 
-	phy_set_bus_width(generic_phy, ufs->avail_ln_rx);
-
-	if (generic_phy->power_count) {
-		phy_power_off(generic_phy);
-		phy_exit(generic_phy);
-	}
+	guard(mutex)(&ufs->phy_lock);
+	ret = exynos_ufs_phy_exit(ufs);
+	if (ret)
+		return ret;
 
-	ret = phy_init(generic_phy);
+	phy_set_bus_width(ufs->phy, ufs->avail_ln_rx);
+	ret = phy_init(ufs->phy);
 	if (ret) {
-		dev_err(hba->dev, "%s: phy init failed, ret = %d\n",
+		dev_err(ufs->hba->dev, "%s: phy init failed, ret = %d\n",
 			__func__, ret);
 		return ret;
 	}
 
-	ret = phy_power_on(generic_phy);
+	ufs->phy_initialized = true;
+	ret = exynos_ufs_phy_set_power(ufs, true);
 	if (ret)
-		goto out_exit_phy;
-
-	return 0;
-
-out_exit_phy:
-	phy_exit(generic_phy);
+		exynos_ufs_phy_exit(ufs);
 
 	return ret;
 }
@@ -1622,6 +1646,7 @@ static int exynos_ufs_init(struct ufs_hba *hba)
 		goto out;
 	}
 
+	mutex_init(&ufs->phy_lock);
 	exynos_ufs_priv_init(hba, ufs);
 
 	exynos_ufs_fmp_init(hba, ufs);
@@ -1653,8 +1678,8 @@ static void exynos_ufs_exit(struct ufs_hba *hba)
 {
 	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
 
-	phy_power_off(ufs->phy);
-	phy_exit(ufs->phy);
+	guard(mutex)(&ufs->phy_lock);
+	exynos_ufs_phy_exit(ufs);
 }
 
 static int exynos_ufs_host_reset(struct ufs_hba *hba)
@@ -1869,8 +1894,10 @@ static int exynos_ufs_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
 	if (ufs->drv_data->suspend)
 		ufs->drv_data->suspend(ufs);
 
-	if (!ufshcd_is_link_active(hba))
-		phy_power_off(ufs->phy);
+	if (!ufshcd_is_link_active(hba)) {
+		guard(mutex)(&ufs->phy_lock);
+		exynos_ufs_phy_set_power(ufs, false);
+	}
 
 	return 0;
 }
@@ -1879,8 +1906,10 @@ static int exynos_ufs_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
 	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
 
-	if (!ufshcd_is_link_active(hba))
-		phy_power_on(ufs->phy);
+	if (!ufshcd_is_link_active(hba)) {
+		guard(mutex)(&ufs->phy_lock);
+		exynos_ufs_phy_set_power(ufs, true);
+	}
 
 	exynos_ufs_config_smu(ufs);
 	exynos_ufs_fmp_resume(hba);
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index 93d794272e29..67aff9797b43 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -9,6 +9,8 @@
 #ifndef _UFS_EXYNOS_H_
 #define _UFS_EXYNOS_H_
 
+#include <linux/mutex.h>
+
 /*
  * Component registers
  */
@@ -213,6 +215,10 @@ struct ufs_phy_time_cfg {
 struct exynos_ufs {
 	struct ufs_hba *hba;
 	struct phy *phy;
+	/* Serialize this host's PHY references across reset and PM. */
+	struct mutex phy_lock;
+	bool phy_initialized;
+	bool phy_powered;
 	void __iomem *reg_hci;
 	void __iomem *reg_unipro;
 	void __iomem *reg_ufsp;

-- 
2.43.0


