Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B218606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZSfyYSEz;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oiN4YNoO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lOZFlRLZZt3TqAoQSyGZlsciBu1NzLHjCy0eLRio5c4=; b=ZSfyYSEzbsgW1W
	6lXEZr3t9LDAOa9lYL0a9TDv9WOp8R+V12HEV40wWhYuigjatpXHmb1tiQsFDOJsgqJt7GtUS/Rbv
	vtwsfjmQWyHEuzhJlF7228/6UtpzI1P7E6qCLqaZvHH0jTvHWNB9XaoumI5tIkefxUARYrfX2HFMR
	rjw01jpwIdpTSN/mrUy1LJO7FMu3LBbmN7smiRiWErzzvlvVmPwFmuGN/FTWjsCReNQRUCVc07Ggd
	KypABaOTYWbEbJGS7FIZbYpwv5Cs/zOPVms4eM22EVSpbFbJtyd27LY0UqEo8bwsH3P+zgv24v/Ac
	WoBZsUuBcC8ds1xyD8fQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYJ4-0000000BU1S-1HEK;
	Tue, 15 Dec 2026 19:35:26 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYIn-0000000BTtc-2Swe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:35:11 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce1b324c772so610893a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363309; x=1797968109; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lOZFlRLZZt3TqAoQSyGZlsciBu1NzLHjCy0eLRio5c4=;
        b=oiN4YNoOKGCTWTqoe5TqEC7EiP/ihXp4uK5b9Co4G+40Bjw7PMC/tOFfpy+AnUSIr2
         1SyRaQvznMx1LMqIFxNsREdXrfbfbccJpo23XUGR7V4v56wOe5T+ous4i5IZvfN5wPYF
         GiTsfYxDPWxhfsqBtJ9D+PFb9viSEwdhYgWZ/9LjuoFcfKZTaOWRWpe6J7k6rJrd9mAz
         rfHbr1cpg9vjZDpojFLsRzgb6XuZuko7IVGXNaBo5c/izbj9yv8C0ZB74BJcxdaH/Owc
         mcvMamXwfGt3QVv3jBePglxGefJ2mRTb9J9gtzHjZOloxfJUxqXu4J43je9bxMF1WMSo
         IDrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363309; x=1797968109;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lOZFlRLZZt3TqAoQSyGZlsciBu1NzLHjCy0eLRio5c4=;
        b=Rh4KAP53PohrGD5xy+zPIbSBKyETp1F/77CN7JpPmltaCSuxHUF/p7+2PglPqV9rca
         Zrmbt1AZ53/ItpAw8pKdpnlCiebv6v5eiXNr7LO83UdbLshqZzulHX0T09+tOypG3EHi
         M3hvktbMzhvDbN483o0LGcH6NqDVeVZ/OYOnLTE00iv5FZ5rtZuqE3ULgPsgWz/sD7zD
         DwLmsFA4ClU8jW/9ywZeQJYuQux2K15/o5UJmXSloamcXffl1f6UK3gxL85ZS3zHPMKU
         kHAp9SD3Ig+XkuKux815bHr16f9V6dmAhzyfe9Y8OIXY98icOxdbJ7Orv9117so+tbG8
         nPOA==
X-Forwarded-Encrypted: i=1; AL+hErFcro5vuiPsjJBpt9DmcO+OZ+q4a7+hoHeEbHqDxx7UCqsZzwovT/Q1G3JVV9Fg/Yz2mCPqOtSPMf9qRfteBBn6@lists.infradead.org
X-Gm-Message-State: AB4q+uHIbY1r5uBtzSj+6QcYVJNt4Y6Mt7LpeeBjGrLaYqV0kMKyCyNT
	/Q/cwdjaxJpTWxzOcpna3Ql/UoybygDRtPV6iyDCijwbk1zTzTp15qFqlul2r8+x06o=
X-Gm-Gg: AZFdTZePZNBgp+2oKE3j2hhEn6mexhWkXuuYLOa4SWkSDkV7B9OprgmqRszsCiCFCHl
	a0BODl/ya/OW+wh5CQdRCuuVp6Ol4/HQTm5HUwcEYO1KCghVYoTVcYfqCY9ShO8T3qtyoWujqBG
	nA9zbKKqiK8CzKAhHeRC2lYIX5WyiJ/qMk6Zigk0UoDjvcelvMDo5cRf4gUIdWBzn1raDh6qX8Q
	5x78AwqqqjoOrMWjF4kvNiduOOuaGJRbe8RpgA+XbvgwCGBxhBSet75L9f3AzFvlVK1bcQb6b9Z
	5y0TXRO0ZawVVMJ9kstWf07hpV/Fe6Dvic63K4aBm40nwnFyg83dqDPgk/CrLRsxCa0brfYuDQB
	tspUH+usxw+TIc9vE3wTO8t4CYkb1UkF48aPKnorUW0Yl4Zx6hCJdYjg36aZ/sbRhveldksetyH
	5xUxDIhG74+sSh1M4dgJkSTFKN978wBE07/Nb9oz3ChPVRS3uCWQnlWOZELins9qma0bHg4IElG
	6IETvW3jz1WPZfGLWb6nN1fc+o6+s938gF2O551tLjJI9B8Wm2+oZJay1Q4QKk32Jq4E4CnrM1W
	A781Vj8MnVue6E02d/PuVWrEZkIaHtw5yQSa2U6LoH4MzX4=
X-Received: by 2002:a05:6a20:430a:b0:40a:4a90:8c2f with SMTP id adf61e73a8af0-4282fe0b8d2mr326787637.19.1797363308671;
        Tue, 15 Dec 2026 11:35:08 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3daf9a112sm149296a12.29.2026.12.15.11.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:35:08 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 15 Dec 2026 11:34:55 -0800
Subject: [PATCH 3/3] cpuidle: psci: Tell genpd when a CPU suspends in
 retention
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-topic-lpm-genpd-retention-v1-3-733b7cdacbd2@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2920; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=kRCbjPM7qEEh7t0mwDNAlKg1ljR6VyAxVc67QdhSvg4=;
 b=owEBbAKT/ZANAwAIAVk3GJrT+8ZlAcsmYgBrIZZp8UOynEE4X5oNshj5K/2QqwrAjrfg+R9+Z
 H+TfZv2BzuJAjIEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayGWaQAKCRBZNxia0/vG
 ZRCzD/dmaoViZMy4YqqjjWzsQDGqkldKjFAqg/Lp3oKNhY045JolRKGQpB/yGzmQe0AI4JW9tgN
 KwmCz/iDBUSXojshDq1DnspgiYQOytIbVTh8RZUNLy5pBD2n6bUlEqpJCUapo/DOV9hrGDKbtBI
 BHNyCSYGrOgkGXs0ZI5QpLRS+zE1AYd6DSLIh/5WjzgEI8VmKIS2ibg7Obrm2ZRIlP3tJnXAKiF
 TXNf0y3b8ORuSCDSHDrlFu4blUvDn8Qid0FE3+Cbr2/Kd4eRD2pQTuSOjaaCyM6uewYC2VllwI5
 0Y8g5RmNNVpcZ9ANFSLRb8d3B+gRUzrPGJH6S8ZLyIXYyroVtS0kbDnkFijmkb4o7ZvwEOiFrQ3
 P1l1oXymbMn/TRD67fJPRk43VdCHbICiivt5u476ifb53qFdYdDwajpbNY4v2cHqIsnz4EBoA2V
 vaVMUSQ5vOP0k37pS4I2PT9Qp3/yt5WqTg1WKjfzauc0j++xB4KdyBLyRXrR5hag7dveBQcQ3QH
 OoGrTdzFHvHw0grVoNvrAhWP/552ahlRyJsSdjjbH/MuDoe/OAH+crxrRbkUlLaVP3iX5/X7lZI
 q+sntNpErSf7Ze99JUS7DLpLW2LqcDxOIfODmDh0tVHWoPGI9b4NGXgY/2pfJToxBIM6jWjuTi5
 RyE7XVq8IDIax
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_113509_644971_3045694E 
X-CRM114-Status: GOOD (  17.87  )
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

In OSI mode, the firmware should reject a power-off domain state while
a CPU below it is in a retention state (and it does on TI SoCs). In
s2idle the CPU then returns from idle immediately and retries the same
request until wakeup.

Suspend the CPU's genpd with dev_pm_genpd_suspend_retention() when its
idle state keeps the power, and flag the domain idle states that keep
the power with GENPD_STATE_FLAG_RETENTION. States without a PSCI
parameter, such as the default state of a domain without domain idle
states, ask nothing of the firmware and are flagged too.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 drivers/cpuidle/cpuidle-psci-domain.c | 14 +++++++++++++-
 drivers/cpuidle/cpuidle-psci.c        | 16 ++++++++++++----
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/cpuidle/cpuidle-psci-domain.c b/drivers/cpuidle/cpuidle-psci-domain.c
index 5722365b943e..93fd6632210f 100644
--- a/drivers/cpuidle/cpuidle-psci-domain.c
+++ b/drivers/cpuidle/cpuidle-psci-domain.c
@@ -49,7 +49,7 @@ static int psci_pd_init(struct device_node *np, bool use_osi)
 	struct generic_pm_domain *pd;
 	struct psci_pd_provider *pd_provider;
 	struct dev_power_governor *pd_gov;
-	int ret = -ENOMEM;
+	int i, ret = -ENOMEM;
 
 	pd = dt_idle_pd_alloc(np, psci_dt_parse_state_node);
 	if (!pd)
@@ -81,6 +81,18 @@ static int psci_pd_init(struct device_node *np, bool use_osi)
 	if (ret)
 		goto free_pd_prov;
 
+	/*
+	 * Tell genpd which domain idle states keep the power: those whose PSCI
+	 * parameter does, and those without one, such as the default state of
+	 * a domain without domain idle states, which don't ask for anything.
+	 */
+	for (i = 0; i < pd->state_count; i++) {
+		u32 *pd_state = pd->states[i].data;
+
+		if (!pd_state || !psci_power_state_loses_context(*pd_state))
+			pd->states[i].flags |= GENPD_STATE_FLAG_RETENTION;
+	}
+
 	ret = of_genpd_add_provider_simple(np, pd);
 	if (ret)
 		goto remove_pd;
diff --git a/drivers/cpuidle/cpuidle-psci.c b/drivers/cpuidle/cpuidle-psci.c
index 0187d6a9096a..048fc9585dbc 100644
--- a/drivers/cpuidle/cpuidle-psci.c
+++ b/drivers/cpuidle/cpuidle-psci.c
@@ -76,11 +76,19 @@ static __cpuidle int __psci_enter_domain_idle_state(struct cpuidle_device *dev,
 	if (ret)
 		return -1;
 
-	/* Do runtime PM to manage a hierarchical CPU toplogy. */
-	if (s2idle)
-		dev_pm_genpd_suspend(pd_dev);
-	else
+	/*
+	 * Do runtime PM to manage a hierarchical CPU toplogy. In s2idle, tell
+	 * genpd if the CPU keeps its power, so it doesn't select a power-off
+	 * domain state above it.
+	 */
+	if (s2idle) {
+		if (psci_power_state_loses_context(state))
+			dev_pm_genpd_suspend(pd_dev);
+		else
+			dev_pm_genpd_suspend_retention(pd_dev);
+	} else {
 		pm_runtime_put_sync_suspend(pd_dev);
+	}
 
 	ds = this_cpu_ptr(&psci_domain_state);
 	if (ds->state)

-- 
2.47.3


