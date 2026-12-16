Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7F2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BuFbUf3e;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XKTv8GF9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iptBMjtV0bqO63ACrUaVv8pw/j8GgrVmh2opoeHYqx0=; b=BuFbUf3evs/H1Duaqjuxg/Umyd
	dgVtMCdSfUTSm+2SmRvmcJgaMPHmxPPoj8qeQ35k86vjhLGp+LL+gTp6nmgjnElwf7PSiqs4Rn/Ey
	ed0oFwxR1i6ylOdU2tPn0aNOO1RdrlSt16UYxxikB/RwN0KTl+vp6qlQD0fFiq2V76Ov+vwHJIVlZ
	DyT/u3z0Ixa85oyOS7KdMVUbCX40bnjsAfhbf1hprwLzDgAasWjDlQV89LMd2L+Zgd7Za/nq8r5Fh
	kfftgjPX49K38/5ZtN9TsC4ScvR/Mv6Kk1lX/TKPfVrwki3UTl7kjglor1J82GHC0YfO+3UaLkWEI
	5kkA4GHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfJ-0000000EjgQ-2LHn;
	Wed, 16 Dec 2026 18:23:49 +0000
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfC-0000000Ejcl-0ilo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:23:43 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b620482f57so1828135c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445421; x=1798050221; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iptBMjtV0bqO63ACrUaVv8pw/j8GgrVmh2opoeHYqx0=;
        b=XKTv8GF9KKTOH1PEc7Hhl+yUfRWxih898eoKJuMLjvUI+3/3CnjzNdDuIKdHIjUsyV
         z3quISscY89UtO6t7SE++XX5AOK0QDCQc4wnCQCa2EB9zp+9h/FCLy3ovZBjuAVpPWTo
         mWLRAogm+4iM2PJL0Hi0apBcrjhc8ExPpnjdkTDfM5nR6Af18N9F/yPYE1VZWZiQq8eD
         Q+oz5IVl5LOLs0rjqYSZOwtb9CTCNOlKujaq5c8ztl/3lcnygCwxetJ2zShRA+svheUj
         5dvBLrdRCCdQJPKPnrvbKxyd+QvjBpCiydxI8oAsocXE3nr/qz1xBiPVx0S1798T8Wi1
         v/Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445421; x=1798050221;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iptBMjtV0bqO63ACrUaVv8pw/j8GgrVmh2opoeHYqx0=;
        b=DWWiU4vstR/ioG1f/bpwnH/CS2pY5QxRHRd05CuqbwrLKg1UlNBaEH2Kaa6LH9ulP+
         NHiZVPiPjB0pAQgNdlouCx1oQsOdXr+ggDLMiGlpSuLcJRShpbfcMooG7Qzs4CiSaK1C
         82Twlv3DS6W64b5M4T8CFf0NFJlrZ0VFNZwiLADX26xEGZzzfkrp7ciGC11JCFJiSCgw
         FZ0rBIiH9whJL7yQINXhpPctzy3BeWAgYRP5j0nm/d3uFD8EbIXTG2fhkQww7I6esRFS
         8EzWStesIUQV1s8vSUGpgHlciVE8G8mNQVxXFNBabCLuo7pjZDTaFyOjnSYVbEfRiDzo
         w2Ig==
X-Gm-Message-State: AB4q+uEXhEHzKq+TJdxo1EMDEKMv7H/RSq1w9ZkOHR0xXvhq8Ttm+1MS
	lzu12/zPfB81BdwcSetWhh0TgIicReyvffY/mgdjSafP5LAvaYbLE8RrZG7NI+4B3UG/S4E5icI
	3whbo1JpmYA==
X-Received: from dlbqd24.prod.google.com ([2002:a05:7023:b18:b0:1b0:4179:ee84])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:281:10b0:1b5:8f84:57c1
 with SMTP id a92af1059eb24-1b8ed824bb8mr2741242c88.21.1797445420358; Wed, 16
 Dec 2026 10:23:40 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:34 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-3-mrungta@google.com>
Subject: [PATCH v5 2/5] genirq: Allow global interrupts in request_nmi()
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_102342_212116_B0077487 
X-CRM114-Status: GOOD (  13.33  )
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

request_nmi() currently requires IRQF_PERCPU and forces
IRQF_NOBALANCING. For global system-wide interrupts (such as watchdog
pretimeout SPIs), forcing IRQF_PERCPU prevents CPU hotplug teardown from
migrating the interrupt off an offline CPU.

Drop the mandatory IRQF_PERCPU check and stop forcing IRQF_NOBALANCING
in request_nmi() (existing per-CPU callers already pass both flags
explicitly). Because NMI handlers leave desc->tot_count zero, check
data_race(irq_is_nmi(desc)) in irq_seq_show() so /proc/interrupts
continues to emit per-CPU counts for non-IRQF_PERCPU NMIs.

Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 kernel/irq/manage.c | 9 +++------
 kernel/irq/proc.c   | 6 ++++--
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index ec3ecb0e48c..365cf3bd257 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -2280,8 +2280,8 @@ EXPORT_SYMBOL_GPL(request_any_context_irq);
  * An interrupt line delivering NMIs cannot be shared and IRQ handling
  * cannot be threaded.
  *
- * Interrupt lines requested for NMI delivering must produce per cpu
- * interrupts and have auto enabling setting disabled.
+ * Interrupt lines requested for NMI delivering must have auto enabling
+ * setting disabled.
  *
  * @dev_id must be globally unique. Normally the address of the device data
  * structure is used as the cookie. Since the handler receives this value
@@ -2304,9 +2304,6 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
 	if (irqflags & (IRQF_SHARED | IRQF_COND_SUSPEND | IRQF_IRQPOLL))
 		return -EINVAL;
 
-	if (!(irqflags & IRQF_PERCPU))
-		return -EINVAL;
-
 	if (!handler)
 		return -EINVAL;
 
@@ -2324,7 +2321,7 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
 		return -ENOMEM;
 
 	action->handler = handler;
-	action->flags = irqflags | IRQF_NO_THREAD | IRQF_NOBALANCING;
+	action->flags = irqflags | IRQF_NO_THREAD;
 	action->name = name;
 	action->dev_id = dev_id;
 
diff --git a/kernel/irq/proc.c b/kernel/irq/proc.c
index 0c0df16de58..19b344db1ea 100644
--- a/kernel/irq/proc.c
+++ b/kernel/irq/proc.c
@@ -559,10 +559,12 @@ static int irq_seq_show(struct seq_file *p, void *v)
 	seq_putc(p, ':');
 
 	/*
-	 * Always output per CPU interrupts. Output device interrupts only when
-	 * desc::tot_count is not zero.
+	 * Always output per CPU and NMI interrupts, as NMI handlers only
+	 * update per-CPU kstat counters and leave desc::tot_count zero.
+	 * Output other device interrupts only when desc::tot_count is not zero.
 	 */
 	if (irq_settings_is_per_cpu(desc) || irq_settings_is_per_cpu_devid(desc) ||
+	    data_race(irq_is_nmi(desc)) ||
 	    data_race(desc->tot_count))
 		irq_proc_emit_counts(p, &desc->kstat_irqs->cnt);
 	else
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


