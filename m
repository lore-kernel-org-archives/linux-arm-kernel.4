Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBBC606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C9f21ecH;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xe/I6T83
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yTj7ejgLsOlZOpwQc30KaEk8JQGW3ZPGj9TTtYeiBN0=; b=C9f21ecHTXQlR2o25cXCy0hVxA
	5D4UXAy6lTXILSaPMQsG4WEsp18XesJE4+5uCIBq5iZCsXI4K3+LvJtNp1ElifB9su/qdp0Z2EyFk
	5QZrJ0MldEk+cgtsJLQ19fmxbumfGAkIkSLdWqjN5r7yx5XCfOLWH1xOGCRAuURCHgQH2rtZ5BJD3
	GnPIl/SmYw5aGrKj2H4Opb5zKyHxMhIGT1RjpzvPrgVbLJ74jX9nb/vrqeFh679X/utzLay45WB5d
	B+U9QqxcaYd+Anh1PH2iVV+8QixxJ6qPiFeNuXatR0no2uD6EyMKuZYvnXFpVlqnsKv/WmW+ENgma
	rCtiF8ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfJ-0000000EjgB-1toW;
	Wed, 16 Dec 2026 18:23:49 +0000
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfB-0000000EjcT-1FQH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:23:42 +0000
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-4cbf700ddccso1441161b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445419; x=1798050219; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yTj7ejgLsOlZOpwQc30KaEk8JQGW3ZPGj9TTtYeiBN0=;
        b=Xe/I6T83Rl/HfxB/F30/r5qs0ZyQwJ/EmuLoEPxOeclrM7yCpESdiytQs21QaMWlGh
         tD/uWI5u4TAR+yS25u0fXjMiVHxSKlHPnc1lh+gYYAC4EKCw80YdsJB2yb9EDcQu4juf
         slAXKTo5iO6Aj8lFNH2cSMdvJ93HMonVd81bccETI8mUDnzzsCPMhYTHhju5+9zDQfFd
         Osq8T/TSgVRzQYjyR2NworWWja5By95Pn+CSLcmyYOU70jbTDQC5kSBT0mMgOVDJqduZ
         nBYb5ZKkHTC8cbH2dUzSQy78k16FbT6hHe2nBB+qi09zaqNeqTt84eFeP/NBi4majRoO
         jmlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445419; x=1798050219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yTj7ejgLsOlZOpwQc30KaEk8JQGW3ZPGj9TTtYeiBN0=;
        b=ghTKTPxuDyQ/68vRXzCstMdAt1wUIf7kngcVO7Rxn7X1NOmtDMjuhq4Pgp8oxOeYY1
         qEEDa7C4ufxcAxKq8GlwhYJxLO51AGt0HVldA2c+HVFMFFGn9NeFM+8uql6TmjA1/oTp
         bZ7YmnR2z6AqyV/ZfLfejK7w1R5l13zPmfLgkcoxi2Z97oh0Z02hwMOnPfCLC/4uMY+Q
         TtGdxTwLCYYd52FNWw1oBOaFDQnnJnYii5n7WdtEmlbhAq7+EuQJks0/JJJueGb0v6V3
         0xgjTJqKWfBQ3hiYGG6uMXXMQ5Ur8oXDTZU5zerMDjLDg0pRIsyprgc4g49n0ihF8cUK
         SAtg==
X-Gm-Message-State: AB4q+uH+FWmcL7z2MJ8kYbL8/ue7Usx283vrKWdK/rjpt7ZTCJHf27/1
	lVWcCFzgpMGDe5qRmiJqoV4LGbSen4OBQqBFVPtTtOjw1YAldp0j6NRipBJbCe7tQg92lvv1jmc
	QxE4u8VOAHg==
X-Received: from oicw25.prod.google.com ([2002:a05:6808:199:b0:57f:f725:b8ed])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:670c:b0:571:de49:991
 with SMTP id 5614622812f47-58242668bb5mr2421159b6e.43.1797445419274; Wed, 16
 Dec 2026 10:23:39 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:33 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-2-mrungta@google.com>
Subject: [PATCH v5 1/5] irqchip/gic-v3: Make NMI EOI safe against concurrent
 affinity updates
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_102341_339411_85788103 
X-CRM114-Status: GOOD (  20.33  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-28.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for allowing global SPIs to be requested as NMIs without
requiring IRQF_PERCPU or forcing IRQF_NOBALANCING, GICv3 NMI EOI needs
to be safe against concurrent affinity updates on another CPU while
handle_fasteoi_nmi() runs without desc->lock.

AI-assisted patch review (Sashiko) flagged two theoretical races by
code inspection that would only be exposed if a global SPI NMI is
moved across CPUs:

- On GIC-700 silicon affected by erratum 2941627, reading
  effective_affinity locklessly in gic_arm64_erratum_2941627_needed()
  could race with gic_set_affinity() and skip the required
  GICD_ICACTIVER deactivation.
- Reading immutable flags in state_use_accessors (irqd_is_per_cpu(),
  irqd_is_forwarded_to_vcpu()) during NMI EOI could race under KCSAN
  with concurrent updates to sibling bits (such as IRQD_AFFINITY_SET)
  under desc->lock.

To address these, unconditionally take the erratum 2941627 deactivation
path for non-per-CPU SPI/ESPI interrupts in NMI context, and wrap the
immutable flag reads in NMI EOI with data_race().

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
Note that this issue was found solely by AI-assisted code inspection
and has not been observed in practice. I do not have GIC-700 hardware
to test erratum 2941627, could not reproduce the KCSAN warning under
stress testing on SC7180/GICv3, and have not seen any problems running
the qcom-wdt driver without this patch.

I am not deeply familiar with the GIC-700 erratum internals, so I am
including this out of caution and deferring to the irqchip maintainers'
expertise on whether it is actually needed. Please let me know if it
would be better to drop this patch.

 drivers/irqchip/irq-gic-v3.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3.c b/drivers/irqchip/irq-gic-v3.c
index 94873646d46..ab7c7a6e384 100644
--- a/drivers/irqchip/irq-gic-v3.c
+++ b/drivers/irqchip/irq-gic-v3.c
@@ -660,13 +660,17 @@ static bool gic_arm64_erratum_2941627_needed(struct irq_data *d)
 	range = get_intid_range(d);
 
 	/*
-	 * The workaround is needed if the IRQ is an SPI and
-	 * the target cpu is different from the one we are
-	 * executing on.
+	 * The workaround is needed if the IRQ is an SPI and the target CPU is
+	 * different from the one we are executing on. Because handle_fasteoi_nmi()
+	 * invokes EOI without desc->lock, a migratable (non-per-CPU) SPI NMI can
+	 * race with gic_set_affinity(); always apply the workaround in that case
+	 * to avoid reading effective_affinity locklessly (IRQD_PER_CPU is
+	 * immutable while active).
 	 */
 	return (range == SPI_RANGE || range == ESPI_RANGE) &&
-		!cpumask_test_cpu(raw_smp_processor_id(),
-				  irq_data_get_effective_affinity_mask(d));
+		((in_nmi() && !data_race(irqd_is_per_cpu(d))) ||
+		 !cpumask_test_cpu(raw_smp_processor_id(),
+				   irq_data_get_effective_affinity_mask(d)));
 }
 
 static void gic_eoi_irq(struct irq_data *d)
@@ -688,10 +692,12 @@ static void gic_eoi_irq(struct irq_data *d)
 static void gic_eoimode1_eoi_irq(struct irq_data *d)
 {
 	/*
-	 * No need to deactivate an LPI, or an interrupt that
-	 * is getting forwarded to a vcpu.
+	 * No need to deactivate an LPI, or an interrupt that is getting
+	 * forwarded to a vcpu. Use data_race() because handle_fasteoi_nmi()
+	 * runs EOI without desc->lock while sibling state bits may update
+	 * concurrently (e.g. during affinity migration).
 	 */
-	if (irqd_to_hwirq(d) >= 8192 || irqd_is_forwarded_to_vcpu(d))
+	if (irqd_to_hwirq(d) >= 8192 || data_race(irqd_is_forwarded_to_vcpu(d)))
 		return;
 
 	if (!gic_arm64_erratum_2941627_needed(d))
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


