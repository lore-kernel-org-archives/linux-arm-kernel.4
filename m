Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B7F60A2622
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FQ8tTUaL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQSMhRI9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=g3l5HPFAhlS6ldq/Og8NkGvVSy06/UATJd8X6XDhD58=; b=FQ8tTUaLOIL94rDMQfaXL39ULS
	2XxefYtM55w2R5GDIe9Tn3FjVc1H/hSvukKqooUFCLyUe/OTiIOrSDEdfY4QYnvYNvjBws0qZqkzc
	OCXsC/hJGy16CUviynFKsQbWP8MxdXUXmExQXkJgK6TVTmjZNixNgxspU0cClDfnOd6znnuqhpKMA
	44NMXwBnqxyfeIVEzk/ERqVJcNEucM7dWskSu7OA4/HmBDgaRlFEyX+DDlozDEDJt2afLkD6C45SH
	a3NdF8qzd/AZIPo+WCxqCJw+3ErT4d92bK74bnKSY7Bmqw58cWMJOLQLrVZX+4kHFu+g7uFO55Civ
	3RtUk7rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3s-0000000AdGo-0QD4;
	Tue, 22 Dec 2026 12:33:48 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3p-0000000AdDr-0aiO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:46 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f06b3122d6so399017f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942823; x=1798547623; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3l5HPFAhlS6ldq/Og8NkGvVSy06/UATJd8X6XDhD58=;
        b=bQSMhRI9YlaI708+FHN1Baj8hG23GNlHrRzpBZqYi4oe0tKwkcgd/7Tm1tD5JAwLHs
         SbZw9yg7JOAHu49xUrtY4+9vukzGWth9iXUcQmHFaEglQj9EofwCifHIeCDb/wTXmWy4
         exrK5BTKNwiPj8R3yoeJjW23LoTyeuso01ZWMr5ArMX0DDnJLMEJu0HLj5XGduWChpsB
         XJmKeP1Oi1dIn1bA1G7iJTIrhs+xvJInVnxgVx7jbUMGFyXs82y95IU0DxBS3qSeMwXd
         NoKXsvAQoVup321QM/nSe7kAfD9dY3/19pudxchaKggl1IVioOnGSB0JAcJFQI5Y7iFv
         Z7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942823; x=1798547623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3l5HPFAhlS6ldq/Og8NkGvVSy06/UATJd8X6XDhD58=;
        b=aCpaNZ6QyMqAzw/QNE0CGAUrzyhiutb4531CIzKZu2fufyYXJR520jO78jtjsw0uXI
         pmIhdhg3gYZlI+DpjvQNSASQ4CZRgozry44UwsX/ZHuZAe5UK9lp3Q8YlgRU2ylGBcCn
         3CWp+UShF8sKWi3jdZgn3dqLJb380ezxKlnHZKYhtQ0QUZc0ZT7AVFodeFrCiRgE1MUi
         OWMYK2QRr7UwoGxMPlFC334kuWAFqI+tGAFU+YVDroSAJn9GxtU8+VyVVNAHVlM++p6d
         0qZ1GFuEAA8173WhxSMEhKBygRdxKpeI9OVEp4COH1Oao6ZpKmGIxZraH1QYYGZOzbin
         Kz4Q==
X-Forwarded-Encrypted: i=1; AL+hErGFO07WweAjoI76UQn3nBlGMVyQmm8LIuQq7tt7vowtmFYCOR5Af4CS2IS+XOuULCsjltZwtJ/T0XohZbhKww/A@lists.infradead.org
X-Gm-Message-State: AB4q+uHAgqHX9Aa0zFc7YZEAB8KSinLzCDHtuoadxiW9dQ3Ubmkt2Z50
	s1LrhBwApLCRnyLXYl8YzGLJlGfK4V+IaPwK9QJ/lPUVZm/4b9Jg/wRs
X-Gm-Gg: AZFdTZfHZPcNm2+A2JqCmITm2vJVH1R431OeiSXrw6lMCiM5NNNBTidUlqWhyUx/nxv
	O5Rd+o7SJKqMFvwjLQ6O7dP0E9tWpNa2JlcQ2JW2uMjQCk+7nbaKKRLE2IhTjj7Y4E96dWfc3s7
	dICdnvpNGx7+etpFJBo/S6cJjtBpbysGiyfazOAYNIP6jR5WWQNBj00Wz1FHP2+m45mML/KL7vw
	6f79Ia+GsHNleAnpif++w+Rajue0ex1haJLFmvkDqfIO1LviFIVD/ZwK4Bg9fWzqMf7gN1JU6RQ
	giAkb735OKt/d4e+XP60Q6tEA5dq2yfqmjLDv3uVpUBmtnV0grmtVEneibovs6kJzIgLteCVlo3
	UuRtEjOM59YBAyW9vTyMLruSHktib5bYm/WKJD7+8+BgDY5PT9xZwC6ZO54HLh8CS4rlWUGfZKY
	+JD53x56nNySgOgIjf3D8MZTFSio6ii4z+2AZ7h/bGNINEIXqvx+fU3fHSu1kbOLG5LQBbDFRcZ
	KMDESp12jioxhGhz0CGfZGyGlG7JQar9U98rnn6f4LeQP9GOxPJUwoEnREn7mV2oHOlUkzqtWoM
	x4ZJ0B6TQEIs5YGhRaNiIObKjmc+clP1AlN9LcnmIoJssdztsTCSx8QFHpVddyYlb5Ugh3DsfjU
	QfjACuDcytO4c1W4rUkv5
X-Received: by 2002:a05:600d:650f:10b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdcf85c5f1mr23763785e9.1.1797942822718;
        Tue, 22 Dec 2026 04:33:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:42 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 00/09] RK3568 NPU support for the rocket accelerator
Date: Tue, 22 Dec 2026 13:33:32 +0100
Message-Id: <20261222123341.89205-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043345_198956_251DDC9A 
X-CRM114-Status: GOOD (  15.86  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v12 of the RK3568 NPU support for the mainline rocket accelerator.

This series contains ONLY driver code (drivers/accel/rocket +
drivers/iommu); drivers do not depend on DTS. The dt-bindings and DTS
changes are split into a separate DT series ("[PATCH v12 00/05]
RK3568 NPU device tree support"), which this series does not depend
on: the driver matches rockchip,rk3568-rknn-core from its own OF
match table and simply does not probe until the DT nodes land.

Changes since v11 (sashiko review of v11, 2026-12-21):

- 03/09 now wires pc_data_amount_scale into the command-stream
  accounting together with the new rk3568 compatible, so the scale is
  always set before the compatible can be matched (bisectability);
  06/09 keeps only the RK3588 scale value.
- 04/09: rocket_device.c now includes <drm/drm_managed.h> itself and
  allocates the core array with drmm_kzalloc() (moved up from 07/09),
  so the drmm_mutex_init() calls introduced here are properly declared.
- 04/09: the hardirq handler does no MMIO while the core is off or
  resetting (a pending interrupt can fire from idle while the core is
  runtime-suspended; reading INTERRUPT_RAW_STATUS then aborts).  It
  returns IRQ_NONE when reset.pending or !pm_runtime_active(), and
  otherwise only reads INTERRUPT_RAW_STATUS; the INTERRUPT_MASK write
  lives in the threaded handler's job_lock section.  Found by on-board
  testing: without the pm_runtime_active() guard the first inference
  after autosuspend panicked with a synchronous external abort in
  rocket_job_irq_handler.
- 05/09: per-core vm_lock is now actually initialized
  (mutex_init() loop in rocket_device_init()); the array is zeroed by
  drmm_kzalloc() but a zeroed mutex is not an initialized one.
- 07/09 no longer touches rocket_device.c.
- 08/09: commit message corrected per Jiaxing Hu (2026-12-22):
  drm_gem_lock_reservations() returns -EINTR (not -ERESTARTSYS) on a
  pending signal, and the replay comes from drmIoctl() in libdrm, not
  the syscall layer. Code unchanged.

checkpatch: the whole series was run through scripts/checkpatch.pl
and scripts/checkpatch.pl --strict with 0 errors / 0 warnings (the
remaining "Unknown commit id" notes on Fixes: tags refer to commits
not in every tree and are ignorable).

Same base as v11 (v7.4-rc4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact series:
conv2d-cal int8 maxdiff=1 (computes),
MobileNetV1 int8 top1 match, 20x open/close of /dev/accel/accel0
after submits: 0 WARNING/BUG, no job timeouts, no BUS_ERROR.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (8):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

 drivers/accel/rocket/rocket_core.c   |  68 ++++++++++++++++-
 drivers/accel/rocket/rocket_core.h   |  26 +++++++
 drivers/accel/rocket/rocket_device.c |  33 ++++++---
 drivers/accel/rocket/rocket_device.h |   5 +-
 drivers/accel/rocket/rocket_drv.c    |  73 ++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h    |   6 ++
 drivers/accel/rocket/rocket_gem.c    | 139 +++++++++++++++++++++++++++--------
 drivers/accel/rocket/rocket_job.c    | 106 ++++++++++++++++++++------
 drivers/iommu/rockchip-iommu.c       |  34 +++++++++
 9 files changed, 415 insertions(+), 75 deletions(-)

-- 
2.39.5


