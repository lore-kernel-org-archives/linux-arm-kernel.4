Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0632E606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OrjOVGMJ;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T4arspZy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nWLO19W/NEvYGfdxOaQCa0XxLJYHcuJsthbqUL82gU0=; b=OrjOVGMJGzX1DyXqP2b3f3+HOf
	U8Lo3XcqD9i/AZGt4eetfjS4xafNe6PuA71XHxv8xN8OUK0bRbs3zPiMTV+AfQBBNkUgJv9YE1u/G
	H/2Z0d6cSs7bGoG7dLH/VgvG8VVX3iXR+wYdPtBVp8VNVfGb/Y+3oBp6bc+ymSZ6UtukyJRF80i34
	4mXNALsEAt24u3YbjlXxevYIvA1Ff5NE6LHVllmiioWGa/3eTtHflu8b6HL0KhmaSOuu0i6Yop1nk
	chzZRJyImI07uX/gjPQvMbeXw3GVJ85IN61kbHpo/E96qIL8zbffmfrM7ntDhINf0SaHbaTmIur6f
	5iAa2EFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ38A-0000000Dzq2-2oaB;
	Thu, 03 Dec 2026 09:29:35 +0000
Received: from out-213.mta0.migadu.com ([2001:41d0:1004:224b::d5] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ387-0000000DzpR-1gV7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:29:33 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=JyvL6zE5F+kklFl262uKIlbt15D4qu1dTY/HpaZnJDQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290167; v=1; x=1796894967;
 b=T4arspZy08PaYjQiUqKYlwXRW7E3wzIcmb46ZS1pBxO7ylmuvjJiWNqrU3zVd9STlcZTZaP8
 am0H5sIzjjeI4RDSyWNYzKKaBrYFQu/CUbx+4BhlmJ5DLLWnZmBHc3zvcSiWdhncnNm/z5nEYhy
 VmHqxeIEFfffECdUNcuB0Mfc=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 524e2aa83307b013;
	Thu, 03 Dec 2026 09:29:27 +0000
X-Mizu-Trace-ID: 524e2aa83307b013
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Subject: [PATCH v2 0/8] irqchip/imx-intmux: Fix and modernize resource
 management
Date: Thu, 03 Dec 2026 17:29:12 +0800
Message-Id: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/03MQQrDIBCF4auEWdeiLqLpqvcoWUSdNrPQBE3EE
 rx7baDQ5f/gfQckjIQJbt0BETMlWkILeenAzlN4ISPXGiSXvRCiZ+QLo7D5vTBl0DhrtJXcQDu
 sEZ9UTuwxtp4pbUt8n3YW3/XHqH8mC8aZ0AMq5JMbtLuHsl7t4mGstX4AoB7kpqIAAAA=
X-Change-ID: 20261116-imx-intmux-7bebdcb8c20b
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
 Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_012931_586519_567BAB1C 
X-CRM114-Status: GOOD (  13.04  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When I worked on guard_chained_irq patch, sashiko reported pre-exist
issues in imx-intmux driver. So I gave a look on this driver and found
more that need to be addressed.

Even there are a few fixes, but I think they are not critial for current
release cycle.

The first patch avoids creating parent IRQ mappings while counting channels.
It counts the entries with of_irq_count() and resolves each parent lazily
with of_irq_get() in the channel loop, preserving -EPROBE_DEFER.

The next two patches fix the removal and probe error paths. Both mask the
parent interrupt, wait for an in-flight chained handler, detach it, dispose
the child mappings, and release the parent mapping. The probe error path
also unwinds the initialized channels, tears down runtime PM, and enables
the clock before touching runtime PM so that a clock failure cannot leave
the usage counter unbalanced; a pm_runtime_set_active() failure is
propagated after unwinding.

The next three patches tighten the device-tree input handling: reject a zero
channel count, return -EINVAL instead of WARNing on malformed interrupt
specifiers (including source numbers beyond the 32 inputs), and mark the
multiplexed interrupts as level-triggered to match handle_level_irq() and
the type advertised by xlate().

The last two patches are cleanups with no functional change: use
devm_irq_domain_create_linear() for the per-channel domains and factor the
per-channel teardown into a helper shared by the probe error and remove
paths.

The teardown assumes the default fw_devlink=on/rpm behaviour, where managed
device links unbind consumers before the interrupt controller so that
consumers release their IRQ actions first. With fw_devlink=off or
permissive, an active consumer can keep its IRQ actions and threads while
child mappings are disposed, and a concurrently probing consumer can race
with the deferred domain removal; those configurations are not supported by
this series.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Changes in v2:
- Add a patch to avoid creating parent IRQ mappings while counting channels,
  using of_irq_count() and lazy of_irq_get().
- Rework the zero channel count check for of_irq_count().
- Drain in-flight chained handlers before detaching them in the remove and
  probe error paths.
- Check pm_runtime_set_active() and enable the clock before runtime PM.
- Reject malformed interrupt specifiers in xlate instead of WARNing.
- Correct the devm IRQ domain lifetime description in the commit message.
- Document that the teardown relies on fw_devlink=on/rpm consumer ordering.
- Link to v1: https://lore.kernel.org/r/20261117-imx-intmux-v1-0-189e7e0ad98d@nxp.com

---
Peng Fan (8):
      irqchip/imx-intmux: Don't create parent mappings while counting channels
      irqchip/imx-intmux: Dispose IRQ mappings on remove
      irqchip/imx-intmux: Fix probe error path
      irqchip/imx-intmux: Reject zero channel count
      irqchip/imx-intmux: Mark input interrupts as level-triggered
      irqchip/imx-intmux: Don't WARN on malformed interrupt specifiers
      irqchip/imx-intmux: Use devm_irq_domain_create_linear()
      irqchip/imx-intmux: Factor out imx_intmux_teardown_channel()

 drivers/irqchip/irq-imx-intmux.c | 70 ++++++++++++++++++++++++++++------------
 1 file changed, 49 insertions(+), 21 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261116-imx-intmux-7bebdcb8c20b

Best regards,
-- 
Peng Fan <peng.fan@nxp.com>


