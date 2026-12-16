Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D92360A2608
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WtuJYdzA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YN6detjN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pZ6U93/EmCej/6Z3cA4idgBuCllsIhzPEZWRmjWyG6Q=; b=WtuJYdzAIOJUw39kMrJEfbBHVP
	tMpXvgLrcQNd+5b9HEdpRk4CTeRG5OsosbCpuzOVBw4pUczdwIfJqu0bpy7j54SQJ25hVtO6C6pJe
	cUnxstyq/EHkkFT31Q8yooX8nmh6enqCK8MFfbcOOsJFRmJexOP24mY9uxtUF9eVwJILdPiLECHyQ
	TVI1vEFqwHYGzzmq6XBXaUjXj5qZxnAT2I/609ncPIc+ZaHZVZjSzUw6BE0oMS4HMQ6Nap4wbcI5i
	myu164ep63MwHNQLy1WN12ouzl3KWXi1Cpi3EviUf+x96VVSYIXMWCfSTHRV33SRuhxqDrG5wtfPE
	WiBNiKGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUX-0000000Bswp-03qy;
	Wed, 16 Dec 2026 00:03:33 +0000
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUU-0000000Bsvw-09J3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:31 +0000
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-702fd86d674so1031144eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379409; x=1797984209; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pZ6U93/EmCej/6Z3cA4idgBuCllsIhzPEZWRmjWyG6Q=;
        b=YN6detjNeWAV2l5OHcaMlPQrv8RQzRrKEoAU060J1wpfwifWGKwfWXOq/ipa++nFxS
         VUWhu3PgtuzqZ+MOBoE0XJiXiP6KYNQKEAjV37iWVzoJuULU3xjuIOBv6u9xGeknSHpn
         ELowHwYSRVl8GtH1/sC4SdnTw9EfSjsFfvO0uDWN2fPXq+OGEMLp/yvYhcvPE6YDTJcW
         aBEp7GUJ/S9g92Q6M7HTQiHgcX8dzYzwDjjFUJhABVycjAC0IagvEQdM6Q3J/NFi5u3J
         0ZDHE+AE3HDndLutlKgXoceTNw6Xg2yzjgnQcZiBK2ImDynUXAhtV0DZwNHp8over1RD
         pEYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379409; x=1797984209;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pZ6U93/EmCej/6Z3cA4idgBuCllsIhzPEZWRmjWyG6Q=;
        b=QSY8fC1TAm3bL9lgc9Ap4nnfEruqMNtTS82ArbxxaZUjwH9dcORPqTJm2nskCX/E+E
         6Z3DZrOJHhh23Tx42rKJsBJrrT3LvVeWn6yrMNvequh4sZKIRoawryjw26EqkNUW7fWn
         81otmxWy+lKdcUfUrcY4mwm3qq3as8PQekp4ea0+ST4972o40gmBu+PoQrO8YaFnDwDR
         tQeBGoQG7YwULxdcvX44cPQUZL4G4ZL36Lnwtu1MQrZZ8UYcJT/tYRH/G4lz1pwnpBhl
         Omry6f8aBZ/8vwACRaOc3ZJsFnE5m2tGeJ5ddQsGrN9xd+i3LmcP/BV8sLJlLOg+cLHk
         JlOw==
X-Forwarded-Encrypted: i=1; AL+hErE23lF6UXGjYmPQQpoSOGsONiz+ifQ+ppCG08ZUkxalyUKtIKy2e1xS3P1fnMXMXpnjIXKVoZpTHypAMb7F3pEb@lists.infradead.org
X-Gm-Message-State: AB4q+uHY2qu9dpm3CUz8qOMUeWtVeQwEvK3JCdP3jQ5QHD2VovmeTLRA
	LEBmCc2EmButWLIyig9QeY0dxX+M+SWPqYWTGz6J/5gZUrklDlf28LyU
X-Gm-Gg: AZFdTZd7iNPnB5UJHK0bAtjIEMmg+HtvpkxuE6YvTvqVyMrvbcCXbvQLfMt4OHX8UPr
	A27WN4HFn4eXAYFWfPwUE5aOIyHydrLbZFuLWKKpgGOz3g/zw3dvzi8d60whrJaPWwyfg5QZmwF
	zz3vsmEBdeXRDChAR/Nd1HsgIyGyENsMr5vlSm4aJYpecPFbIUb1/sxU+S6AyWxrnIJ58vM20Xh
	DpaFZuwDMukq2pLcn3WrE87fWn0bkgrs2HG0XM6fewPvQM1CFVm5iZOg7Lt/gm1QapvKNZIBc9v
	tjXTHoc7inamH9mUZPF7+qbrPy7+Tm3aTi2+8TPovACsR2StYcJW9eaoM625T1GX3XZR5Wk1Fum
	tcCebtmi423zSA7EK1zqf+w830za6eRboCW1KmUt4U7KEmKdKy+TIdSD4XDenRL+QPrgijH25yG
	uzh/ib0GtQ8lOmCsPDxgDQ9p46diEiI0p5C8VuSrPjLVSh1V+cOHpZw5bDIMlzRqrpp/PX3h34Z
	FX0EOoYDtYbkvWD2u71huDONdwCsm556UvExaLN5OQqP59Wed5RgicOD5UHouKrL4RnGrjWIhcI
	1nCsuDq58NgpXYhbvRhxgH5LccKEuBPl8L7GyFWKZtDizr5wyAJA2lv64sEH434W4dzm1u8WC1f
	MfAiviirtEkzV2hk/93JNOc78/Y91b9dZCh/XL8XqJGzlspm9pfQaqJaQcNkxY6k6VGiFQ34qkl
	BxBy2eMngcu32JwkXyJWJVo24H5dZb5uy9Jygp26/6xr/evBZspfxkE+J2YyIUdQUj1tBLegkLE
	P0=
X-Received: by 2002:a05:6820:4d02:b0:71b:7d6f:d3ff with SMTP id 006d021491bc7-71fd9400daemr369365eaf.0.1797379408662;
        Tue, 15 Dec 2026 16:03:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 00/16] dmaengine: sun6i: fix interrupt routing and
 channel lifetime
Date: Tue, 15 Dec 2026 17:02:59 -0700
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XQ226EIBAG4FcxXBeRg3i46ns0vUAcXLqKW0Czz
 Wbfveg26elmNzEhA+M3/FxQAG8hoDa7IA+rDXZ2qSifMqQPyg2AbZ9qxAomacEYDks32ZgWJy3
 uJ4VHayDaCbCDc8QrxSXXnJa1EbWgKDknD8ae9xkvr7c6IW+g4wZ/dXh4X9LweGtDnQqA9TylU
 W2mVF0ZrWjTMc561VCuwRgpG133VAmqGOgKVLVR+4/RA7TZIcZTaAkZbMyP4B2M+ewHclo6EvR
 ERuuWM7kdbD1kPc7LSFIkcIN1kKe9bMuEtksfbIiz/9jfaaX7HR94kvQVuKBFXRpZC92Y52FSd
 sxTwl1f2U+R3yOyJOoGikprITpT/xX5wyJPIhiqdFd0UMl/ovgWKS3vEcWWWnDdi0oqUf5Kfb1
 ePwEDZSlUfQIAAA==
X-Change-ID: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Chengfeng Ye <dg573847474@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>, Sashiko <sashiko-bot@kernel.org>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160330_117330_838CFC16 
X-CRM114-Status: GOOD (  14.46  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes lost and misrouted DMA completions on Allwinner SoCs
and races when pausing, stopping or reusing a DMA channel. For example,
the H3 can miss completions on channels 8-11, and the A733 can report
every completion on channel 0.

Patches 1-4 include Chengfeng Ye's IRQ-safe locking fix as reposted by
Nguyen Minh Tien [1], correct the hardware pause bit [2], adapt Hongling
Zeng's interrupt routing fix [0] to the configurable bank size and handle
a partially populated final bank.

Patches 5-10 serialize physical channel assignment with interrupts,
termination and shutdown. They retire completed descriptors and stale
interrupts before channel reuse and keep paused channels off the pending
queue.

Patches 11-13 add the shared virt-dma synchronization callback from [3],
use it to drain callbacks before releasing channel resources, and keep
cyclic mode with the descriptor that owns it.

Patches 14-16 limit how long the allocator holds the controller lock,
report paused transfers with the correct initial residue for finite
transfers and keep status queries local to the channel.

[0] https://lore.kernel.org/r/20260706064123.66035-1-zenghongling@kylinos.cn
[1] https://lore.kernel.org/r/20260926171049.841335-1-tien.nguyenminh@embeddedlinux.blog
[2] https://lore.kernel.org/r/20261021-submit-sun6i-dma-pause-bit-v1-v1-1-38d286b69dab@gmail.com
[3] https://lore.kernel.org/r/20261027-submit-mtk-uart-dma-synchronize-v1-v3-1-aad7a6b3c62e@gmail.com

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v5:
- Rebase on dmaengine/next at aa87fca19b23 and include all three
  prerequisites so the series applies directly to that tree.
- Include just the virt-dma helper from [3] before its sun6i user.
- Serialize shutdown with channel starts and allocator scheduling.
- Limit allocator locking to one physical channel at a time and avoid
  scheduling the allocator for cyclic period interrupts.
- Report DMA_PAUSED together with the initial residue fix so that 8250
  cannot mistake an unfetched RX buffer for a full one. Account for
  submitted work before issue and use the channel lock for status
  queries.
- Collect review tags on the included prerequisites and the pause tracking
  patch, and put the submitter sign-off after the review tags.
- Link to v4: https://patch.msgid.link/20261115-submit-sun6i-dma-lifetime-next-v1-v4-0-043cd476a45f@gmail.com

Changes in v4:
- Explain that reading the pause register flushes the MMIO request
  before returning to the client, following Frank's review.
- Collect Frank's Reviewed-by tags on the interrupt-bank, lock-ordering,
  ownership, completion, interrupt-retirement, synchronization and
  cyclic-mode patches.
- Rebase onto current DMAengine next, retaining the upstream residue
  snapshot and NULL-descriptor fixes.
- Use the standalone shared virt-dma helper from MediaTek synchronization
  v3 as a prerequisite.
- Link to v3: https://patch.msgid.link/20261023-submit-sun6i-dma-lifetime-next-v1-v3-0-ef1acb0be768@gmail.com

Changes in v3:
- Split the ownership patch into four commits covering lock ordering,
  physical-channel locking, completed-descriptor retirement and interrupt
  cleanup, following Frank Li's review.
- Document why virt-dma still takes vc.lock independently of sdev->lock.
- Check pending interrupt status first in the per-bank loop condition.
- Link to v2: https://lore.kernel.org/r/20261023-submit-sun6i-dma-lifetime-next-v1-v2-0-c9e07cc44bf8@gmail.com

Changes in v2:
- Clear the active descriptor pointer before handing finite completion to
  virt-dma, replacing the completed-descriptor pointer.
- Release completed physical channels while their virtual channels remain
  paused, and clear the hardware pause request before reassignment.
- Keep the ownership changes in patch 3 and the pause policy in patch 4.
- Link to v1: https://lore.kernel.org/r/20261022-submit-sun6i-dma-lifetime-next-v1-v1-0-01085f684c9f@gmail.com

---
Chengfeng Ye (1):
      dmaengine: sun6i: Fix potential deadlock on &sdev->lock

Hongling Zeng (1):
      dmaengine: sun6i: fix physical channel index in interrupt handler

James Hilliard (14):
      dmaengine: sun6i: use the channel pause enable bit
      dmaengine: sun6i: handle the last partial interrupt bank
      dmaengine: sun6i: take the device lock before the virtual channel lock
      dmaengine: sun6i: serialize physical channel ownership
      dmaengine: sun6i: detach completed descriptors before invoking callbacks
      dmaengine: sun6i: serialize allocator shutdown with channel startup
      dmaengine: sun6i: retire interrupt state before reusing physical channels
      dmaengine: sun6i: track paused virtual channels
      dmaengine: virt-dma: share the DMAengine synchronization callback
      dmaengine: sun6i: synchronize callbacks before releasing channel resources
      dmaengine: sun6i: keep cyclic state with the prepared descriptor
      dmaengine: sun6i: bound allocator locking to one physical channel
      dmaengine: sun6i: report paused transfers and fix initial residue
      dmaengine: sun6i: keep transfer status queries local to the channel

 drivers/dma/sun6i-dma.c | 317 ++++++++++++++++++++++++++++--------------------
 drivers/dma/virt-dma.h  |  15 +++
 2 files changed, 201 insertions(+), 131 deletions(-)
---
base-commit: aa87fca19b232da913ceff669c8d1a41a2ec7ea7
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git next
change-id: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


