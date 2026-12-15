Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42FC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zqtYsi5Z;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=omeKu1F3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d+IDxoVSGYqqrrL4RZOmbeKDICe3o9i2bBcbPsUKLvQ=; b=zqtYsi5ZvXSB+g
	d+ZySL7ft/L0RBeiSjVcH4CbtB59OstFgthOpYW9gI8w8do/e80nff4iAeVqi+F0ISZbAaqKLxmYj
	GHf6AXYyAAfpWMSwyIozQ5+ETWc+oRBcNmzoTnjpbtHzv6A/w7AQ1EyQugtnDI0mBjFpec5g6gOGC
	hPObsYxsAAFOv/4maTFbbStEqb0E4SJy2yCmB3/Xed6SDzPqOKITemoUGBgyVYVMWuW0G+ANNsXuY
	aCzC/2meSzcomMJgvUwW3ObINFSSKJgN9GitQn1H5EQfo8r42rlwhRJF0i32rlsS0cb2aS8OMAdpu
	zviUnXH+rbpLPT1cEFTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYIp-0000000BTuN-0Uli;
	Tue, 15 Dec 2026 19:35:11 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYIl-0000000BTsu-3YH1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:35:09 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f47a86637fso6985615ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363307; x=1797968107; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+IDxoVSGYqqrrL4RZOmbeKDICe3o9i2bBcbPsUKLvQ=;
        b=omeKu1F3lWQGbAiARvdUD5jmOmLpJn5VaG+pMkxuoOW+OnSpHZJJYCbN5RJDNYAXU4
         Q6bK4h9i2ElZsUNCNwg/JXo7HjMb0Ofaeb8GDMVqefZWPzKapWVlU+xGmjA8og3cstQC
         B0aW9H/PFFUHLuQXlOSCycr6IDQrSXIHWP6Y8gW3P/8axzDuoaCW9OF9SxQnwQra3hbK
         NosWNM8wsz1AWM+JoFAfSrhvhWG4EJE2rcXb+Npdnv/ezLVerxdPU+A2c3johSY1tfdZ
         Bhc2I4X/XhmoSfhKbtWHaGJN/UHTTEdgSRSdcbJk5W1ET9/2oqiK6mwNlZYUgyCpobfd
         WaYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363307; x=1797968107;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+IDxoVSGYqqrrL4RZOmbeKDICe3o9i2bBcbPsUKLvQ=;
        b=QIgwasIL5kAsracZ+k1XFCu7+lfSAwEUNrH1A1VgvDP4YS+imVWCEXt/A5wFPkFCq5
         ORpMQXYRNYk5y9nIgKE6l6t2/fEg7pSEO/36asOVajiQiaTv3AlLg+eaCnOoqeILqVIl
         ZTSzwSBwprwx0RJMZ0l8Lz47mjPLg32qyipq703TaWTs+GghmE4giF6vSobzIdJEr/x7
         LFM4VvrGO9IEC6fZ39siwPCPxwQH68A/iekXOQxUW07SvPOS9e+TtyFEL6j0jXZ8EdcF
         Q2jTb+RSq2VfCO5qhkTmPGbQeuuyfDIBMSLNYmvf71mipcOhZQO+RiVUWnmgVuVnIisU
         4cQA==
X-Forwarded-Encrypted: i=1; AL+hErFI4Oo4uW8UXVIfXf7x/jhqiMUtPph6Ab5ccCXzAik5Hrq6Zi1hyqVWDRgbCQVT8Lj0CrSXDIKph7iKZ0g+VGhl@lists.infradead.org
X-Gm-Message-State: AB4q+uF+EmuhvwvC/0a5EkVMtRYrRSQTnxt65gFZq4wV3C9Ek86tuFbY
	VV3PaUr9YcFcDz214xy+cdyV8U6d6bpw7mtG7/JxV799sdsGf8CR0v92rArzz2D9qEI=
X-Gm-Gg: AZFdTZefwOwbUpiZFEUKCdtioGHqeDwES3LVtqd29lWqS80fmK5U+cuEuxKGJ0mwfEm
	NaY3CQabn0wqxmqjNqUyjbaCj5gU6A9dsaArLx2Q+gz2gxeeEOoo74Xv62PM6siluNmz32IFCO4
	m6VaV+n9CdU4nOpiJJ1Qb3UEYZuD8qqtOlqtGIQbJbX8rxoNRDrGZmGq9dWe53bZDedLA8pMbf8
	xr7b7zq1LuCydz8lkGclX+jUqcbyPcucbY3G/H4m7YJvxW+34cZXR5REjrV+MFbNL9YOL3CtaKM
	SSbcCYrgnf+gHtBfWZj/w625yeVYM26JmK52Y9IWS2p3xZgfhfUveTPW6cQPKurqjb68Zj1b37j
	eCjUjZSRkfUv00gf7FNhYKuAWTYZeEnIu7Ok8azx5EUKmfrp+VInxsWn0EDEXqyCbY9IIC8n0FC
	2iJyyhPriu9sEeqQX6UJaf2iZI6Ef32vCJdVQCx9pJsxLqcdTFrCwxqaS3HP7L9cIOexplBRmn8
	m8qTZNqvpLFEoyYwlodeupGiLs8dWGPHG6KEL+N7kLNCQnqRhQk7Ob0GAV1JKCt98KZq2QCx6m4
	yCwt4TYlc7suyNSlKZQmneynEjRTCNv2/eRac+qWQAYjb7c=
X-Received: by 2002:a17:902:e891:b0:2ed:3eeb:b0db with SMTP id d9443c01a7336-2f51f41693emr2539285ad.17.1797363306891;
        Tue, 15 Dec 2026 11:35:06 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509a288e3sm26817705ad.17.2026.12.15.11.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:35:06 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 15 Dec 2026 11:34:53 -0800
Subject: [PATCH 1/3] pmdomain: core: Add support for devices suspended in
 retention
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-topic-lpm-genpd-retention-v1-1-733b7cdacbd2@baylibre.com>
References: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
In-Reply-To: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 linux-pm@vger.kernel.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8699; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=ckIQLzHM5TZ7C+EohEvah9nS2/oh3+Jd8ye0EqoSjj4=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrIZZpaR2EPz+BhvHZB6np7UYQtt71BokvOPI7U
 JpvLshlyhWJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayGWaQAKCRBZNxia0/vG
 ZWxaD/wNuXTrn3N+WNn34n6Uz5umi1T1Sm2bJdnOk3sweK/fIVhH0GTrl9w3SnbcothNYQJ1hvX
 51odKX/SJRzPsvu69woPZHCS7pRcmGFnb/FnFA9M5Tvbz4LX/3+o7v3BFbqMC7yGfe5auNnxvQj
 aCbsFZoBMmjK6mF/EYyHecZ1II3WyXRGh1wYaAoUplM5D1vGK+8gcdtvPkckj3sUU/GGjjItt4Q
 xwzjTmZGZ2ewR21ufybH5j6k8+jaHNMliZI8pmVYCWy54Ko2i6fTlsbvdHc19m4rsgjUiqQw4Oo
 /3j+Pnn/CjaENTOEepHtk7i/0PNj6p2TCP2Bv1XwwhT1/U1zGmtOFeyfuSeS0aB/GkGRG2mNLdn
 lDeQG1Td8qo7UxD/eakOrNYZPC//DvHhTXEJDwYPSu6v3tCBhFOkTS6ZXqIhJCE3c28c4IfLsN1
 Irej3cQWtsyfV6kiEPzvW3JKV0eby0MQo0S8sQRvxBFQrt8uvrTmHGX+e+/PXGe4IJFEvPlNeuW
 yBk7TVtu9J6XXOhZWrK0Dyuv9xKFkxjI40XwuKkjpvlKwW4wzeAAA3gGZMdp5FGYPP/h3u6D0aH
 LgyNOX5XYdsO+9il8/OSGtpsS0OGucEC7M9PRduqdBJFDQ/TeTN6BUl/y4rtS0KRM+E10lM/e3d
 9vVt/eywr2yrEag==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_113507_916600_B5BBF817 
X-CRM114-Status: GOOD (  27.68  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A device suspended with dev_pm_genpd_suspend() counts as off for genpd,
even if it only entered a retention state, as a CPU in s2idle may do.
genpd may then select a power-off state for the domain or its parents,
which the firmware can't enter while a device below still has power.

Add GENPD_STATE_FLAG_RETENTION for domain states that keep the power,
and dev_pm_genpd_suspend_retention() for a device that suspends in
retention. While such a device is suspended below a domain,
genpd_sync_power_off() limits the domain to its retention states, or
keeps it on if it has none. Domains record this when powering off, so
their parents follow it too.

Existing users are not affected: states without the flag are power-off
states, and dev_pm_genpd_suspend() is unchanged.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 drivers/pmdomain/core.c   | 64 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++----
 include/linux/pm_domain.h | 17 +++++++++++++++++
 2 files changed, 77 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 964e44c2f78f..9a4609f522ab 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -1511,6 +1511,11 @@ late_initcall_sync(genpd_power_off_unused);
  * Check if the given PM domain can be powered off (during system suspend or
  * hibernation) and do that if so.  Also, in that case propagate to its parents.
  *
+ * If a device of the domain, or of a domain below it, is suspended in retention
+ * (dev_pm_genpd_suspend_retention()), the domain may only enter a retention
+ * state: a power-off state can't be entered while a device below it still has
+ * its power.
+ *
  * This function is only called in "noirq" and "syscore" stages of system power
  * transitions. The "noirq" callbacks may be executed asynchronously, thus in
  * these cases the lock must be held.
@@ -1518,7 +1523,9 @@ late_initcall_sync(genpd_power_off_unused);
 static void genpd_sync_power_off(struct generic_pm_domain *genpd, bool use_lock,
 				 unsigned int depth)
 {
+	bool retention = genpd->retention_count > 0;
 	struct gpd_link *link;
+	int state_idx;
 
 	if (!genpd_status_on_unlocked(genpd) || genpd_is_always_on(genpd))
 		return;
@@ -1527,11 +1534,16 @@ static void genpd_sync_power_off(struct generic_pm_domain *genpd, bool use_lock,
 	    || atomic_read(&genpd->sd_count) > 0)
 		return;
 
-	/* Check that the children are in their deepest (powered-off) state. */
+	/*
+	 * Check that the children are in their deepest state, and whether any
+	 * has a device in retention below it.
+	 */
 	list_for_each_entry(link, &genpd->parent_links, parent_node) {
 		struct generic_pm_domain *child = link->child;
 		if (child->state_idx < child->state_count - 1)
 			return;
+		if (child->retention_below)
+			retention = true;
 	}
 
 	if (genpd->gov && genpd->gov->system_power_down_ok) {
@@ -1542,6 +1554,20 @@ static void genpd_sync_power_off(struct generic_pm_domain *genpd, bool use_lock,
 		genpd->state_idx = genpd->state_count - 1;
 	}
 
+	/*
+	 * Above a device in retention, use the deepest retention state that is
+	 * no deeper than the selected one, or stay on if there is none.
+	 */
+	if (retention) {
+		for (state_idx = genpd->state_idx; state_idx >= 0; state_idx--)
+			if (genpd->states[state_idx].flags &
+			    GENPD_STATE_FLAG_RETENTION)
+				break;
+		if (state_idx < 0)
+			return;
+		genpd->state_idx = state_idx;
+	}
+
 	if (_genpd_power_off(genpd, false)) {
 		genpd->states[genpd->state_idx].rejected++;
 		return;
@@ -1557,6 +1583,7 @@ static void genpd_sync_power_off(struct generic_pm_domain *genpd, bool use_lock,
 	}
 
 	genpd->status = GENPD_STATE_OFF;
+	genpd->retention_below = retention;
 
 	list_for_each_entry(link, &genpd->child_links, child_node) {
 		genpd_sd_counter_dec(link->parent);
@@ -1603,6 +1630,7 @@ static void genpd_sync_power_on(struct generic_pm_domain *genpd, bool use_lock,
 
 	_genpd_power_on(genpd, false);
 	genpd->status = GENPD_STATE_ON;
+	genpd->retention_below = false;
 }
 
 /**
@@ -1848,8 +1876,10 @@ static void genpd_complete(struct device *dev)
 	genpd_unlock(genpd);
 }
 
-static void genpd_switch_state(struct device *dev, bool suspend)
+static void genpd_switch_state(struct device *dev, bool suspend,
+			       bool retention)
 {
+	struct generic_pm_domain_data *gpd_data;
 	struct generic_pm_domain *genpd;
 	bool use_lock;
 
@@ -1857,6 +1887,7 @@ static void genpd_switch_state(struct device *dev, bool suspend)
 	if (!genpd)
 		return;
 
+	gpd_data = dev_gpd_data(dev);
 	use_lock = genpd_is_irq_safe(genpd);
 
 	if (use_lock)
@@ -1864,10 +1895,18 @@ static void genpd_switch_state(struct device *dev, bool suspend)
 
 	if (suspend) {
 		genpd->suspended_count++;
+		if (retention) {
+			gpd_data->suspended_retention = true;
+			genpd->retention_count++;
+		}
 		genpd_sync_power_off(genpd, use_lock, 0);
 	} else {
 		genpd_sync_power_on(genpd, use_lock, 0);
 		genpd->suspended_count--;
+		if (gpd_data->suspended_retention) {
+			gpd_data->suspended_retention = false;
+			genpd->retention_count--;
+		}
 	}
 
 	if (use_lock)
@@ -1885,10 +1924,27 @@ static void genpd_switch_state(struct device *dev, bool suspend)
  */
 void dev_pm_genpd_suspend(struct device *dev)
 {
-	genpd_switch_state(dev, true);
+	genpd_switch_state(dev, true, false);
 }
 EXPORT_SYMBOL_GPL(dev_pm_genpd_suspend);
 
+/**
+ * dev_pm_genpd_suspend_retention - Synchronously try to suspend the genpd for
+ *				    @dev, which keeps its power
+ * @dev: The device that is attached to the genpd, that can be suspended.
+ *
+ * Like dev_pm_genpd_suspend(), for a device that enters a retention state: it
+ * is idle but keeps its power and context, as a CPU in a retention idle state
+ * during suspend-to-idle. Until the device is resumed, its genpd, and through
+ * it the genpd's parents, may then only enter a state flagged with
+ * GENPD_STATE_FLAG_RETENTION.
+ */
+void dev_pm_genpd_suspend_retention(struct device *dev)
+{
+	genpd_switch_state(dev, true, true);
+}
+EXPORT_SYMBOL_GPL(dev_pm_genpd_suspend_retention);
+
 /**
  * dev_pm_genpd_resume - Synchronously try to resume the genpd for @dev
  * @dev: The device that is attached to the genpd, which needs to be resumed.
@@ -1899,7 +1955,7 @@ EXPORT_SYMBOL_GPL(dev_pm_genpd_suspend);
  */
 void dev_pm_genpd_resume(struct device *dev)
 {
-	genpd_switch_state(dev, false);
+	genpd_switch_state(dev, false, false);
 }
 EXPORT_SYMBOL_GPL(dev_pm_genpd_resume);
 
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 14e0e346c610..3767ade60b77 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -183,8 +183,20 @@ struct genpd_governor_data {
 	bool cached_power_down_state_idx;
 };
 
+/*
+ * Flags for a genpd_power_state:
+ *
+ * GENPD_STATE_FLAG_RETENTION:	The domain keeps its power and context in this
+ *				state: it may be entered while a device below
+ *				it is only in retention. States without the
+ *				flag are power-off states, which need the
+ *				devices below them off.
+ */
+#define GENPD_STATE_FLAG_RETENTION	(1U << 0)
+
 struct genpd_power_state {
 	const char *name;
+	unsigned int flags;
 	s64 power_off_latency_ns;
 	s64 power_on_latency_ns;
 	s64 residency_ns;
@@ -219,6 +231,8 @@ struct generic_pm_domain {
 	unsigned int device_count;	/* Number of devices */
 	unsigned int device_id;		/* unique device id */
 	unsigned int suspended_count;	/* System suspend device counter */
+	unsigned int retention_count;	/* Of those, suspended in retention */
+	bool retention_below;		/* Off, with a device in retention below */
 	unsigned int prepared_count;	/* Suspend counter of prepared devices */
 	unsigned int performance_state;	/* Aggregated max performance state */
 	cpumask_var_t cpus;		/* A cpumask of the attached CPUs */
@@ -304,6 +318,7 @@ struct generic_pm_domain_data {
 	unsigned int opp_token;
 	bool hw_mode;
 	bool rpm_always_on;
+	bool suspended_retention;
 	void *data;
 };
 
@@ -443,9 +458,11 @@ static inline bool dev_pm_genpd_is_on(struct device *dev)
 
 #ifdef CONFIG_PM_GENERIC_DOMAINS_SLEEP
 void dev_pm_genpd_suspend(struct device *dev);
+void dev_pm_genpd_suspend_retention(struct device *dev);
 void dev_pm_genpd_resume(struct device *dev);
 #else
 static inline void dev_pm_genpd_suspend(struct device *dev) {}
+static inline void dev_pm_genpd_suspend_retention(struct device *dev) {}
 static inline void dev_pm_genpd_resume(struct device *dev) {}
 #endif
 

-- 
2.47.3


