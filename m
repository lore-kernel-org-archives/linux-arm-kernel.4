Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDC5606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CF+FiwOG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyopevCY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=viR67LltEgGPawbYDtRxc1rKpDyZuc3+BACNVZt+NVU=; b=CF+FiwOGEvM8yT4QlGk5SP8+po
	l9Dhsj9F1+SvXoLiKRQaRYRBcEGG3I2cGvGQ1kmESlM6GNqP1Pg8gFggM/xjHWH8kj1t87Sq373u+
	6YnSQBRNPjNgsV5LmwngAGRgI4KIEiJaofYuGWpE6BbNYVpeVbWBsveUHDsjCN+ZTW5QmiPzWEizy
	hZwScbhrrZXIZmzcbNqN607QR4NCcaWYPmazaf2JlQPXAAZ49NJjZ2JdGt2JyMEilV8zZxfgIZlX4
	IrRAtbKCniLgmJ9xHj+ThTtSPwVrOzgLB2NVInuRMIn+OKjDRCG49q680Tb94uPot+KCiUzCwCG2W
	eSAjGAWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXwq-00000003oKF-00fa;
	Sun, 13 Dec 2026 01:00:20 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXwn-00000003oJt-1eAF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:00:18 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-847ac7ccd85so1852378a34.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 17:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123616; x=1797728416; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=viR67LltEgGPawbYDtRxc1rKpDyZuc3+BACNVZt+NVU=;
        b=KyopevCYZRSnNVa/MtLc8Ovf/DDfDh7PTNPtKI7VexHIDnGPFX06HuDCKh6/BqEcgQ
         cEVt5RxvmBOvHwEEvxZrhrYBDyXWY0zpLppn1mnBgGpcNyCSpJfoeHj6IM8BsJblKtFP
         MILt7u3ivENm1yT/fEkluGGPMq8MlJGsCd1tqFxOYSD6H2GKKbqa0YUcV4ULu1NjLWeX
         fPH8rue5BAfX/iw3/Y76L3N2bvOlfPuvuQTbCMbKUSehZBWL5CC1QOOQqk6LC0c/lz57
         LDIGrsjU7c1mbsEFuuesfWIjcNuF91pdRlDkVMBX0quUTl94Fo1LoYjiCOwhSvKYndZP
         t2+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123616; x=1797728416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=viR67LltEgGPawbYDtRxc1rKpDyZuc3+BACNVZt+NVU=;
        b=IFu1KWpCqoUcSO7iVcl8qXtU18a4G7U8hmktx5TfoxxOYELpErb+Jpz46PbmRb5MMZ
         LaIu8jM+eYqfJJiYZROl+PAJPrR4S+UhCPz98xOFY0B10UeFm8sfeVeYcMxKoklf6A5t
         K3aITg+XXt4l3u1/RICfAlLagXihAqQVjf3v6AzJmzlOd2covfYHpHAwEtHK+zxpLnUe
         x5UZJYcknI8Quthbl4CYhYDYJtzf2lbCTSlZh5srfuxs3yjZ/X7s7/M88+Sz3HzBhzNG
         LUhimaetpPlZ/ht0Kj8krldxbpuIwvvM8Mkkj+bWaOrrcqYOBEwfxsMm1jIn/Cpl6WkV
         JnuA==
X-Forwarded-Encrypted: i=1; AL+hErFVcPKtfbbEIAj6Mof3kQN8XIiSMytIQzBuD/M+K/lC5DuPLEpjgk2CFM0ty8JiiU09iJypIqdV/e8qpnUVwzGp@lists.infradead.org
X-Gm-Message-State: APuU4Z/WFMmNXVCwi27iegjmXcB2G79xu4EuaMcm1APOvE+UMY1XuW2H
	4MtNQL5QyjF7UXiNGUzkjWYhFuYZwtSZT2kGbRIlfwnXhayJW2j0bMGQ
X-Gm-Gg: AZFdTZcV4rh7ZdLzkiMEZyKoclOY31TXdkSghkZ3GkDTjMX0vpckDk19kuq2lClQaC+
	l48sh+RNnPxaXLhHrzAJlH0bLyq/GDO0hY/ilGpIoR0Rp1f0K81P8XOBIwRIWa5XpyVDP6o7h6b
	FK5rvKD4UDrIzYX0vIIYSMUJFo/N61DmKObOEa8xUY1FodfvgSW0CNJ8FM6CP5Eh4tsw+woQ+NW
	5Crf2FssmWpX3fFVeW9ot11nrb88o42Bj/9FfKZb1k+umDGjjIKsV8UHp9dnn3Z3xbBRqt1rH5k
	WwRadCtDig25Z+vtLUlv6DDUXn8zP9EE6QokJlBktjcIoncnfOk/k3S3d4vxqBLwH+GRe7lWxPc
	jg6flYdqTH1ikwN1CUl60YFREQDJwAQzWUwSi9je7JI5BOv17OWjEYs/VT8nWApA5BBS97Z2iQX
	48bUsXjQ43qqfLcXRp79tyyumy3LI9qDqTNgo7EKsN9oajyx2gGbJdg500w0lhLU11ztJi6ekwR
	eupWvcfbdPXXxrZ6inHRlVEepcJizwLvpPKFJtBT29l0f7mJim6huBmZRGfyU1VOc+QaqFOnIf0
	vbjPeBTZn/wCrWeAjDPwPI+me9YajQieoNcOfjP0oeDxLp1eNxFx6vtQ7Ujj2YMTRNXT/HMJwGO
	hqEE+e3pxHFOimiYuLvRFh/em3fEmkw5TwrTuD68bxgGmcYZ6P2U2JzUhQdzWMIZRaAM=
X-Received: by 2002:a05:6830:82f5:b0:863:43a6:24e7 with SMTP id 46e09a7af769-8646f77066bmr4588712a34.23.1797123615900;
        Sat, 12 Dec 2026 17:00:15 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd1010asm2393871a34.4.2026.12.12.17.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:00:15 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>,
	Haotian Zhang <vulab@iscas.ac.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/2] clocksource/drivers/cadence-ttc: Fix the clockevent setup failure path
Date: Sun, 13 Dec 2026 00:59:24 +0000
Message-ID: <20261213010008.1256808-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_170017_441760_3EA072E5 
X-CRM114-Status: GOOD (  10.23  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When ttc_setup_clockevent() fails, the TTC driver leaves behind
references to memory that is freed or unmapped:

- the clockevent's clock rate change notifier stays registered after
  ttcce is freed and clk_ce is put (patch 1);
- ttc_timer_probe() then puts clk_cs and fails the probe, so the
  registers are unmapped, while the clocksource and sched_clock that
  were registered just before keep using both (patch 2).

An LLM helped write this letter and the reproduction test, and run
the test.

Tested in QEMU (xilinx-zynq-a9, TCG, zynq-zc702.dtb) with
multi_v7_defconfig plus KASAN, on tip timers/core a4a28ae06571. A
test-only initcall holds the TTC clockevent interrupt, so request_irq()
in ttc_setup_clockevent() fails with -EBUSY. The system keeps booting on
the Cortex-A9 global timer and TWD. Userspace then switches the cpufreq
governor, which changes the CPU clock that the TTC clock (cpu_1x)
follows, and selects ttc_clocksource:

- base:
    BUG: KASAN: slab-use-after-free in __clk_notify+0xc4/0x124
    (the struct clk of clk_ce, freed by clk_put() in ttc_timer_probe())
  followed by
    Unable to handle kernel paging request at virtual address f0ab5018 when read
    PC is at __ttc_clocksource_read+0x14/0x20
- patch 1 only: the same KASAN report, now on clk_cs, and the same oops
- patches 1 and 2: no KASAN report and no oops; ttc_clocksource can be
  selected and reads fine

A normal boot without the test change still registers ttc_clockevent
and ttc_clocksource as before.

Yuho Choi (2):
  clocksource/drivers/cadence-ttc: Unregister clk notifier on
    request_irq() failure
  clocksource/drivers/cadence-ttc: Keep clocksource resources on
    clockevent failure

 drivers/clocksource/timer-cadence-ttc.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)


base-commit: a4a28ae0657155778d652c3bebdbd658512521e1
-- 
2.56.1


