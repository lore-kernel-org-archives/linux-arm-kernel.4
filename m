Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1290606A6B5
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nd3g92Hf;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLBA77Gw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u0lOkkqIhy/dbIi85EA9KMmxhg1+ld5ljfBTYl7BwrQ=; b=nd3g92HfL7zxri+4qTXegSNbwL
	9sVZOBM5+V81rTM2xsCvm4qUemXtkK92MgcslcDDjOGM9+35bjYVX5Ab6giZSDtjSAGSNRR357oD2
	eFWaRuZWAWNXwkMLok3h4BnbIrVk/dnx+2ewp9CjFv/9spkKdtFWWLFRA42XZZ83zIsGPLyIO5cP9
	tM36kpdPhn8roOC7+ZeNmz7dwLb9dDq0Yoi9EuUctuZs5drmrHSH3XTgGNW1Wc0B5F+64SWdw0R1V
	jt18qha7TAl+KNcGXpYW4wQB021zAkr4kBZ1hsAmz6sKmi8RXScZMYbHetTWrLuc644MZe+e281tq
	twk0G67w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfD-0000000EjdX-13Bp;
	Wed, 16 Dec 2026 18:23:43 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfA-0000000EjcL-17m3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:23:41 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-3425098ae4bso290537eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445418; x=1798050218; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u0lOkkqIhy/dbIi85EA9KMmxhg1+ld5ljfBTYl7BwrQ=;
        b=qLBA77GwGXWJysGVH891mqL/dnSsX+nL/xrLsq1c2mlESnn0kqrAdVQ1bUtakzVML3
         spm5JKTMHnQnJUOc+Cc5jUzfHw194mL2HG2lCdCF9S37FkgsC4++rrdNudZyQjVFCl5r
         VgERiH4kmTajj8lhIkt3rRhpl5Sx7YuiymhZEJO9jVAfGd7O84NQg8FFaE2jGYt0jOOg
         ADLxFoasx7wDgjWgkMZjHrX6n2FBfhok44WZ4uSGjvQdfyXF0neQeOVazOka+gR2icx8
         D8QeJA1HiRHPJeJ3BT1JHt1vPqm9iiBm6BVnwwOMVlzk8sDQkcvTndMKwOyIlY4pHmHc
         riEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445418; x=1798050218;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u0lOkkqIhy/dbIi85EA9KMmxhg1+ld5ljfBTYl7BwrQ=;
        b=K+winJPw4T0iRV54wnHiQDVW19PgiPKAzvsf4Lb5bbXYzBhhps+b8NzYn8ibP5lAhu
         U0svPNUBM4YElssMvnmJV0AnOXmq1xAvmQsqLYnZ4Fy9Mv80LRc5AAAH/wCthE9m+FWi
         QLdh9hMfNpl5tKXX88SzDpfhnn+LrLwMhjoAlUMxPV/GbTKr+IA47AfBprHN0Gngndcb
         4fV5ZV0UPmj8p1QC0Xn0w9/OXzG+2UZmSHBEHRTgFQpZlnUmOIS7hB2ozFE1ztk0Vad0
         ILedUBAsoRVAzwxgaYj024jtNpECWBl2kekdFUmut0c0SXbvJvj8ODOotP5pRAu4FIoB
         BWkQ==
X-Gm-Message-State: AB4q+uEQ2nGk9zM913mPGWSNgfNH7DAmEALmxuk7qT7p8L+xYbOOdvtc
	Kur0LOZHp/zvU3izNpL0MrV1xgB53VyPm/RXEmyHgspVNcnDhIgk13LgZzCeuHvkkTVKmXdBVUZ
	K3cSrNOF7yA==
X-Received: from dybmb43.prod.google.com ([2002:a05:7301:192b:b0:387:429e:8e56])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:da12:b0:389:f4b7:eb47
 with SMTP id 5a478bee46e88-38a65a470e4mr794516eec.16.1797445417869; Wed, 16
 Dec 2026 10:23:37 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:32 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-1-mrungta@google.com>
Subject: [PATCH v5 0/5] watchdog: qcom: Support NMI pretimeout warnings
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_102340_306643_205B6717 
X-CRM114-Status: GOOD (  11.78  )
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
X-Spam-Status: No, score=-23.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a system hangs due to an interrupt storm or a CPU deadlocking with
interrupts masked, a standard watchdog pretimeout bark interrupt cannot
run, preventing the pretimeout governor from capturing backtraces before
the hardware bite resets the system.

This series enables the Qualcomm watchdog driver (qcom-wdt) to register
its pretimeout bark interrupt as an NMI (or pseudo-NMI on arm64 GICv3),
while keeping the driver buildable as a loadable module and making it
non-removable so no NMI hotpath teardown synchronization is needed:

1. Make GICv3 lockless NMI EOI safe against concurrent affinity updates
   (theoretical races flagged by Sashiko AI-assisted code inspection).
2. Drop the mandatory IRQF_PERCPU requirement and forced
   IRQF_NOBALANCING in request_nmi() so global interrupts (such as SPIs)
   can be requested as NMIs, and ensure /proc/interrupts emits per-CPU
   counts for them.
3. Export request_nmi() specifically to the qcom-wdt module via
   EXPORT_SYMBOL_FOR_MODULES() and export enable_nmi() via
   EXPORT_SYMBOL_GPL().
4. Set WDT_BARK_TIME to the maximum supported timeout in
   qcom_wdt_restart() so a bark interrupt does not race with the reset
   bite.
5. Register the qcom-wdt pretimeout bark interrupt as an NMI (falling
   back to a standard IRQ if unsupported), and make the driver
   non-removable while keeping it buildable as a loadable module.

Note: The watchdog pretimeout core patches from v4 (patches 5 and 6)
have already been applied to watchdog-next and are dropped here.

Changes in v5:
- Added prerequisite GICv3 NMI EOI patch for theoretical races under
  concurrent affinity updates flagged by Sashiko (AI-assisted review).
- Dropped NMI teardown synchronization (v4 patches 1 and 3) and instead
  made qcom-wdt non-removable (Thomas Gleixner).
- Stopped forcing IRQF_NOBALANCING in request_nmi() and used
  data_race(irq_is_nmi(desc)) in irq_seq_show().
- Exported only request_nmi() (restricted to qcom-wdt) and enable_nmi()
  (EXPORT_SYMBOL_GPL) instead of disable_nmi()/free_nmi() (Doug
  Anderson).
- Added patch setting WDT_BARK_TIME to the maximum supported timeout in
  qcom_wdt_restart() so a bark NMI does not race with the reset bite.
- Switched qcom-wdt fallback IRQ registration to plain request_irq()
  for symmetry and ensured probe failure cleanup stops the counter.
- Dropped v4 patches 5 and 6, already applied to watchdog-next.
- Rebased on v7.4-rc7.

Links to previous versions:
- v4: https://lore.kernel.org/r/20261112031629.396819-1-mrungta@google.com
- v3: https://lore.kernel.org/r/20260902-qcom-wdt-nmi-series-v3-0-f3999362a9ea@google.com
- v2: https://lore.kernel.org/r/20260828-qcom-wdt-nmi-series-v2-0-363979fe6b6b@google.com
- v1: https://lore.kernel.org/r/20260730-qcom-wdt-nmi-series-v1-0-3aa86d162914@google.com

Mayank Rungta (5):
  irqchip/gic-v3: Make NMI EOI safe against concurrent affinity updates
  genirq: Allow global interrupts in request_nmi()
  genirq: Export NMI APIs for qcom-wdt
  watchdog: qcom: Avoid bark interrupt during watchdog restart
  watchdog: qcom: Register pretimeout interrupt as NMI

 drivers/irqchip/irq-gic-v3.c | 22 +++++++++++-------
 drivers/watchdog/qcom-wdt.c  | 43 +++++++++++++++++++++++++++++-------
 kernel/irq/manage.c          | 11 +++++----
 kernel/irq/proc.c            |  6 +++--
 4 files changed, 58 insertions(+), 24 deletions(-)


base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


