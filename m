Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3340560A3803
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1plxO18W;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SNUasebX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yIY3mXoEoygql4LKU9Lmp4Uf9aHOjUS107RAq3kH9KI=; b=1plxO18WriTo3SljQ/sKxq1xNs
	BiHcRM2bLirlOs8WK8uUSNTeDKt4499v1jqI8nWYbWaF/UTr46LCeDY9SvVTUp0IRnqNi0pAxAWVC
	QM3pQsHiAZ3Kij+b0Q3RL3PGd3824Ho/WeZLtikmDGfOEtO6cFjNG5h08xpcHKzA3qzsZ4URmhFcH
	+DmIFkFnFgRJPbFYmkbSqx05xa5ad1TE/4OGv146/IhjtHMS1RGTO1e4GnHB1XYF7Apuoi3DuV2p+
	pZbIA+Aas53paKwc7K6zYpxiPYwW6H/0+H2zzyEUI0PwaJ/eHIXYMzOkW6JY6EmApwbklElXaCZeu
	TkF2nxcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7c3-0000000GBRm-03oC;
	Thu, 17 Dec 2026 09:17:23 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7c0-0000000GBQH-02Nl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:17:21 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so372833f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499038; x=1798103838; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yIY3mXoEoygql4LKU9Lmp4Uf9aHOjUS107RAq3kH9KI=;
        b=SNUasebX0q9c7nrWvwb0dm9nV/JaSDeUoaXQ6wFmvR/sx2nPlFKjQ9hfjQQ/AYRGhz
         SDCe1xhllenHnK9NYHyI/eCUz02G4L6llX9oAJaXyn5yna0jNrs9KfMD9fsCzCjTZ8hI
         A2RvAwk4Mdr+TevBO3nScJT6xvaw28PPlWzn5DMctxgJrUw/YCQN9ijJDH9IUr6giPBS
         SroOp4Wqg940BnPOY2RAnRChduneYksoVscJ8NcajQQBsGG0vGgguTXZiuzmPN5dLSHd
         IFc/3+5vHBILDF4v1rjZ+mg7aZypjaoey8ATgvnqk09VXUrfM5PFzxTJxN7sXBVqxOwQ
         ps4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499038; x=1798103838;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yIY3mXoEoygql4LKU9Lmp4Uf9aHOjUS107RAq3kH9KI=;
        b=Vr1O+sFla2nrg2CyGREUaBAEkd4d0ZXphGXlU1nJzmQPoUmp0zRIgbrqEeMiMrPys5
         Bz73U9Kzde7czNeYsw3hGwVWrJ5XALvGkxEVrFUhU/S5YvyH70uD3NNZgFlH+L4b7iWH
         rsaTdfBooEtFhstX+XkgAGf2ii8hMOlsJY8KutqrHZslyyaT3Ygp24rCSTX+e2ABOYC0
         TDt8tQYmi5d0m4cy9bFS4jbGt50bHb9nOrlqzz5bqZH+ZloGgfVhWuYtIW+YIXBNnG6m
         8dYZ1NaJEt06Dj486aBurf6GYEyKskLNVw881a5BM9+YRMfJdPB1LjHg2RnkpqUD0QAE
         gifw==
X-Forwarded-Encrypted: i=1; AL+hErHCDVCWkvKsafq0c3JKE1gA2FFbUIo7d4ZHkhb9HWTzyGKsk8HcUZ4LM9GyZF6V6tYMIFZI75Bi23/Vcrhn0aXR@lists.infradead.org
X-Gm-Message-State: AB4q+uFE0g2HYzISwefO3PSJk+frOziCvKGV7dZd0w6XH06L2TBKHfu9
	euh5sAAyXtaMnGJvpHJqkgkgYdYNp4nvO7ouSZajEZdePmCwFF7UWJsHKlUAPXq9M3U=
X-Gm-Gg: AZFdTZePZw8QYSQvbXvMoFDp53Y1IORK9F0KCSVbYG5pAqrC/uSDmR39Z2/iMX7oLz0
	HLOpsVNl3aszQX+tj8gfOXy8xZBgu2OO5OMyvD5LXj3Jb7Tn0wOEPDCoqOipUU+0y7cQ0tKKYgD
	yhWiwe9WcdV/e9azcB/VP+TeJOT/AWRhymmzM+8VcIqyIhInseh3h7TqiaReBzORtOGhncdbPyr
	SICog5WjjnEOre9cLOuyl4vOJKmi/e12nnNGje2S12eZrJqlOeLKecauU/b45dKKZT2APLN7SQ9
	PbQqC2sDgypaRLDBe0dLU1HXmZ3JdUAoUM5cgsrFkSl2E5X5BHSqdu9DzJ27MRnPltM1zCtotP0
	H1zxJ9/En62O2KK7otHatSaFG8ciTXVVFn2GEI113dQ741pnrMJMSjUk5Lz+yvIW/97X8gi6tnO
	uEOuUSnNlkYv3zMpOSS0UqUHQ0Zc/fEcwmw726fgWPvKJpdqiNXpniVA2gF4qytKEWbmKlOvYN6
	OSzMXvYsDj2hXyPgRWXfxb59xyObNm4oNo/jcwE1XICjqcZt85WOPr9ds6h+sP+FPvqYl6wb9vB
	4hILh0Lk3zGbG3Gm90+/uARSNJ3k/nuDhg+mEeJe2NnTambaTimqWrafkRa6bGA=
X-Received: by 2002:a5d:5946:0:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4ec1f58441dmr1433329f8f.14.1797499037773;
        Thu, 17 Dec 2026 01:17:17 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:17 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Subject: [PATCH v2 0/3] clocksource/arm_arch_timer(_mmio): Make timer work
 on Qualcomm MDM9607
Date: Thu, 17 Dec 2026 10:16:21 +0100
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGaoI2sC/32Nyw6CMBBFf8XM2pq28nTlfxgWpYwwhlIzRSIh/
 LsFXbuYxcnce88CAZkwwOWwAONEgfwQQR8PYDsztCioiQxa6kxmshSGXTzbiZEcsnCOvEDD/Sw
 aLHOVpuW5wARi/8l4p/e+fau+HF71A+24DW6JjsLoed7lk9pyP4+SfzyTEvFtVa5Vgbaok2tPg
 2F/8txCta7rBxn9MGTVAAAA
X-Change-ID: 20260609-arm-arch-timer-mmio-early-de97155938e4
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_011720_101569_941D2848 
X-CRM114-Status: GOOD (  18.56  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While working on adding support for Qualcomm's MDM9625 modem platform, Jack
reported that MDM9625 stopped booting, bisected to commit 0f67b56d84b4
("clocksource/drivers/arm_arch_timer_mmio: Switch over to standalone
driver"). The same problem exists on MDM9607. These platforms rely on an
obscure timer setup where the global memory-mapped architected timer
(arm,armv7-timer-mem) provides the CPU timer interrupts. This setup used to
work fine before TIMER_OF_DECLARE() was removed when moving to the
standalone MMIO driver. Without a timer, calibrating the delay loop never
completes. These platforms are not fully upstream yet, so this is not a
regression.

Per discussion on v1, the goal is to avoid restoring the TIMER_OF_DECLARE()
code path in the MMIO driver. The delay loop calibration can be bypassed
using the "lpj=" parameter on the kernel command line. However, with the
MMIO driver registered at device_initcall(), MDM9607 still hangs in
ci_hdrc_msm_probe() -> usleep_range() between asserting and releasing
reset. Patch 1 addresses this by moving the arm_arch_timer_mmio
registration to core_initcall(), while leaving the actual probe code as-is.

In addition, MDM9607 has a working architected timer (arm,armv7-timer) in
the Cortex-A7 core. Unfortunately, I was not able to identify any
interrupts for it in the GIC. I suspect it is not wired from CPU to GIC:

 1. The downstream/vendor device tree does not describe an arm,armv7-timer.
    Only the MMIO architected timer is used.

 2. The CP15 counter advances and CNTV_CTL.ISTATUS is asserted when the
    virtual timer expires, but none of the typical PPI assignments deliver
    a timer interrupt. Scanning all GIC pending bits via GICD_ISPENDR shows
    no corresponding pending interrupt either. I repeated this experiment
    multiple times, in different configurations, always with the same
    result. The same setup always finds the timer PPIs on other platforms.

 3. The little available hardware documentation does not list any obvious
    match either.

Patches 2 and 3 add a counter-only / no interrupts fallback to the
dt-bindings and arm_arch_timer driver. Enabling this on MDM9607 lets Linux
skip delay calibration without specifying "lpj=" and enables vDSO counter
access and the event stream generation.

[1]: https://lore.kernel.org/r/46A20F89-E208-4091-8B6E-B5C38BF82B42@jackmatthe.ws/

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
Changes in v2:
- Register the MMIO platform driver in core_initcall() to enable the timer
  early for built-in drivers that need timer interrupts during probe.
- Add counter-only support for the architected per-core timer, to allow
  using it without interrupts on MDM9607.
- Link to v1: https://patch.msgid.link/20260610-arm-arch-timer-mmio-early-v1-0-ac17218ec8b4@linaro.org

---
Stephan Gerhold (3):
      clocksource/drivers/arm_arch_timer_mmio: Register driver earlier
      dt-bindings: timer: arm,arch_timer: Allow ARMv7 timer without interrupt
      clocksource/drivers/arm_arch_timer: Allow ARMv7 timer without interrupt

 .../devicetree/bindings/timer/arm,arch_timer.yaml  |  9 +++
 drivers/clocksource/arm_arch_timer.c               | 75 +++++++++++++++-------
 drivers/clocksource/arm_arch_timer_mmio.c          |  7 +-
 3 files changed, 66 insertions(+), 25 deletions(-)
---
base-commit: bd97f3b85fea74b184905bea1b8d8ea683fd691e
change-id: 20260609-arm-arch-timer-mmio-early-de97155938e4

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>


