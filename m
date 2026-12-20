Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E178F606A6AE
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PEp/oUin;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eujej21s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BXFgeY/0RZIgmQGY9DsSPmH8GFHJIBDaFA4S7LTrRFE=; b=PEp/oUinz2oEUZb2ERB4Y0WwOO
	ox0mkHF6lSOKVgKVyre6una3NJpib7resHRth2hbfiHRRzT8l7mjtoWmdPK1s4jK40g02oEzKLXlI
	sqona0mwJUQ1OWXU/G7Hwy17dADFawcGyywIsW//sANmy5yJjqrCVZr+jX8simj1srUsBodYp8XCI
	7JdA8A3N8vDeh7k7Nf9qokh56YdrP3Ol9yUMoyvUd9/GbqYu/b5Mp2KqDhk9z20ylqRtRozI5fwJ3
	Vk/CZq4rsXJFzWU7LPjRav3DjT/NYfEp3jaZWj/MyTo+Zx0YELKfrkYl6+FX+YL+wlvjodWeSX0LU
	+DacpodQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hS-00000005XQh-3YrL;
	Sun, 20 Dec 2026 01:26:58 +0000
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hP-00000005XPS-0GPp
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:26:57 +0000
Received: by mail-oo1-xc2f.google.com with SMTP id 006d021491bc7-70bf1671c21so2169172eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730014; x=1798334814; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BXFgeY/0RZIgmQGY9DsSPmH8GFHJIBDaFA4S7LTrRFE=;
        b=eujej21swXI45doO2tVT30+9JeFqgMR2/Zi/CDorrJT2a89vHF2m1DpFTehHpmU+IB
         UcFw4251LMDuKCqAuAZeZ4TsgQQqzECnIV9IK8FTPy2yFtCKG5LqqV7dC+JzK8wRIq5N
         Ibmp9HTdqF/kTPmF+c73vmw9L+b/u04KvXfdfOHSPFssBT24J5DwnBbOPBfBFzE46lpK
         oF5fhO2tM+8NltYL8Wj8pRao0ylWyofy7mw9KlIlzVLnnPxCDeFo/JFmer34tXgPT2sc
         vGS6nJXdScZFIcRqSeR11XEn8mNFTeftngp6FAb0/hYYh7tLmX9Aogv7cd4sC5Xk1HDr
         924w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730014; x=1798334814;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BXFgeY/0RZIgmQGY9DsSPmH8GFHJIBDaFA4S7LTrRFE=;
        b=MttpJJVtqkWGcTkj2E7SPl26WQ2Wl9YBucDMjT2TqwdjWLUoEbTRTzLgTsQ4aKHtl9
         Ij2wcOzfDE5BEXlRZjzfuZCzDOM1D1TEuONMzUBrmKYwmGYnr5w0O6nmuvINKxXsESlC
         w4lpawhtVqkcOugE/gumCvgDpseZrCQEN09GVrakpPKPgeL8uZflRr8JSZ1gyiUNV39+
         e9EpdakW+ME9QbMDbo3VuQqr4kp45kJLgEvQOLsXJJnbN+L4vzXsroIp1yOhgBvzYRUc
         J2F2D14LNFRbrw8A1hg5H93cF9EneerPCmPIwyWZPjX9wRHvCOdIxi8RL3UrDXnkwND7
         WssA==
X-Forwarded-Encrypted: i=1; AL+hErFAl3l5FnpHs4yblz5MPnWWgNW0sbqZIIAQEbVsLsHuS9UracM4uLgO6QDlf8oWo4lXSn0nkjbtXtmPEWZCfyT4@lists.infradead.org
X-Gm-Message-State: AB4q+uHTcUNPGQst5lyQKE3GFe2Ugko/hoTgpuUdWrYaazRLkd/CyvYN
	QbESVKhU7XBTP72yvohQoSg00IeAFnEUqFjt0e6MJLoZgTwbxo/TQFXL
X-Gm-Gg: AZFdTZffmNx7eUDwdgnUThGiImtIhYwJjOwZS5tt2pYEtCf+dnQi96QlcatlvyUmQJD
	Vo6ZRKJKdt1ZJfw1BxHRSpKDpQm7TKm1cuwV4pYheMFBgCD061BEkbnRseu77ZXoDznJ7g1TXOz
	21HDszJBsk0SuyfSJuwFehWgzj5+uAY/OPtfj+IQxf9V7WEof+10LWtn+A87P3dxQfQ+8L3HCDq
	Puen+J5nbBkgJ4PyUbGmAMQq9MKnd+sksaZQD40giK8Jgp8zU5Dazi4BwXc4HdCQDtWBqTAj4H8
	RFyTcV6+NYlaoscb4LS1OOtgv3mnAXYvBM9HidU06ZYJxfWKFgr6cssB2IFw+aoDEFQ2h8FMKo6
	sPfbMrmnLbCmJP43fS1783klMSqSlxd5IuO6F8I/XvLwo4Oja7jrpXItcQnIzXM9wk4WzAELFRe
	IsocqiWtvlyA2kMeG5soto+/y/ZJ2rdDihs01sIqhDs5DdPkOguUI6TPgYidBohhmTM+DjyF/pE
	0ptih+ePADj3l6ynv8pg2CXaXx4NE9xkDmHWsWemVS71+d07bUtBipEQLb78HqyN0NSavr0dDz2
	GjSDtRxirkfSz0yr0x8VmDxTcmf+fJIzQIL9nvA8rUPT8rtGDI2Jj+DByzmCzW3gyid2ysNatm5
	GVOV0o4Pp9YCVfHFmxqXv56HbFc80YiQEeiInsCGaRAsrnlfRNaYsfJuLGloCJHMyNx5L7kX60d
	IxFGv9cISvRYEERdW8LfitRvNw+H8Lqk21EL7yC7Ms+0K+DdlVaE8A32VjiljrVwdZuiUwUzzCD
	j1v66gCBwoYyjDKZfXvqtCcdw==
X-Received: by 2002:a05:6820:209:b0:71a:ead6:faf3 with SMTP id 006d021491bc7-72ebd12d474mr2107671eaf.10.1797730013864;
        Sat, 19 Dec 2026 17:26:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 00/16] dmaengine: sun6i: fix interrupt routing and
 channel lifetime
Date: Sat, 19 Dec 2026 18:26:09 -0700
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRyW6DMBAA0F9BPtfBG2Y59T+qHrAZEzdgUjAoV
 ZR/70AqJUoviYRkDQxvFp/JBKOHiVTJmYyw+MkPAQP9lhC7r0ML1DcYE8GE5kwIOs2m9xGPoD1
 t+pp23kH0PdAAp0gXTjNpJc8KpwrFCTrHEZw/bTU+Pq8xIl9g4wr/ZYzwPWPxeE0jpp6A2qHHU
 lXiWGmMZYYZVzZNYY3kKnOi0Y1yeY19SeakALZS249xBKiSfYzHqUrT1sfdAcYA3W4Y2/Q4m3S
 yfdr5MJ/S64c1J10Ow9ylOBKE1gfY4btknYmsTe/9FIfxZ9vTwrceX1gJPowyzorM6ULZ0r23f
 e27HU646Yu4F+UzokDRlsBya5UyrngU5cuiRBEcry0uGnL9T1Q3kfPsGVGtUytpG5XrGq/sUcx
 uonhOzFDMudFlJktW5+ZevFwuv6E8tcPPAgAA
X-Change-ID: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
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
X-CRM114-CacheID: sfid-20261219_172655_204305_B5E48954 
X-CRM114-Status: GOOD (  14.42  )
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

Patches 1-3 include Chengfeng Ye's IRQ-safe locking fix as reposted by
Nguyen Minh Tien [1], adapt Hongling Zeng's interrupt routing fix [0]
to the configurable bank size and handle a partially populated final
bank.

Patches 4-9 serialize physical channel assignment with interrupts,
termination and shutdown. They retire completed descriptors and stale
interrupts before channel reuse, then keep paused channels off the
pending queue. Patch 10 corrects the hardware pause bit [2] after those
ownership and pause-state changes.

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
Changes in v6:
- Use the same interrupt bank count for dispatch, register dumps and
  shutdown, including controllers with a partially populated bank.
- Skip channels that need no allocator work without dropping the device
  lock. Still release it between channels that need service.
- Apply the pause-bit correction after ownership and paused-channel
  tracking so the intermediate patches remain safe.
- Rebase on the current dmaengine/next tip.
- Collect Frank Li's Reviewed-by tags on patches 7, 14 and 15.
- Link to v5: https://patch.msgid.link/20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com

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
      dmaengine: sun6i: handle the last partial interrupt bank
      dmaengine: sun6i: take the device lock before the virtual channel lock
      dmaengine: sun6i: serialize physical channel ownership
      dmaengine: sun6i: detach completed descriptors before invoking callbacks
      dmaengine: sun6i: serialize allocator shutdown with channel startup
      dmaengine: sun6i: retire interrupt state before reusing physical channels
      dmaengine: sun6i: track paused virtual channels
      dmaengine: sun6i: use the channel pause enable bit
      dmaengine: virt-dma: share the DMAengine synchronization callback
      dmaengine: sun6i: synchronize callbacks before releasing channel resources
      dmaengine: sun6i: keep cyclic state with the prepared descriptor
      dmaengine: sun6i: bound allocator locking to one physical channel
      dmaengine: sun6i: report paused transfers and fix initial residue
      dmaengine: sun6i: keep transfer status queries local to the channel

 drivers/dma/sun6i-dma.c | 335 +++++++++++++++++++++++++++++-------------------
 drivers/dma/virt-dma.h  |  15 +++
 2 files changed, 219 insertions(+), 131 deletions(-)
---
base-commit: f09bbc0b0bf9dd8cb3145f2d6d4f7a26130f32e0
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git next
change-id: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


