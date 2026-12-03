Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62192606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wWPag5GB;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qexj6nDi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=igkmOKvGSZQdZuA/4izYb1wUZ7YOq1Ne8IabnMSKV8g=; b=wWPag5GBgPOS1le/eye3qVXfz9
	hVksj7mFiRORC2xj2UGZyLh7PPdI4uS6Xee1ERoGKU4uB5rWiLw/0VnggyDuzpuTa5dWXs6K+RnoQ
	I3ay5n2P3xGwBBMAUynjB8r9AFKs9MOxOd7aaQBufFaWehddUFu6mUYOW/RGZHZps19kXdo86K4ig
	rGVTEZUx/3cavI59FqruRZB5BetgUFUm8QWLB5Sxl02OHzrTZsUuzwFwX8/Eoe2Fac4IPvbc/cHXn
	EdpZc7vvnl2RWo91dnspqR8Fkrgo7Jbge3VZJwIek5GYR/NkidrBWRBei0PrTXrLmP2sKowpy0O/M
	DQGaWWXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7aH-0000000EtMp-2VkW;
	Thu, 03 Dec 2026 14:14:53 +0000
Received: from out-72.mta0.migadu.com ([2001:41d0:1004:224b::48] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7aE-0000000EtME-1oy1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:14:52 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7114iyogNex2yvzPuyYGNvUFwkXNsfBSlH7/yHayufA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796307288; v=1; x=1796912088;
 b=qexj6nDi6pN8Ov3vJx3Ac8Fw/8N5RMNBxcxhs7dz0vVKGxHYcsDFBm5X7r1qCbDQYF0SgXaX
 o7l/7cFlZUoIBxVm5rWuNkaBmjPyk7GptDUEsTrIL5hQp5KoF6ZztjMaFeH+MkEpA3p+zW0L8uz
 cHl1tMtbIbzoJm6L0zoCoaTk=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 085b3d489a78af4d;
	Thu, 03 Dec 2026 14:14:48 +0000
X-Mizu-Trace-ID: 085b3d489a78af4d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 22:14:32 +0800
From: Peng Fan <peng.fan@linux.dev>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v2 0/8] irqchip/imx-intmux: Fix and modernize resource
 management
Message-ID: <axF5SLiSMQkIRSMi@fedora>
References: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_061450_815558_888718F0 
X-CRM114-Status: GOOD (  10.20  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:29:12PM +0800, Peng Fan wrote:
>
>---
>Changes in v2:
>- Add a patch to avoid creating parent IRQ mappings while counting channels,
>  using of_irq_count() and lazy of_irq_get().
>- Rework the zero channel count check for of_irq_count().
>- Drain in-flight chained handlers before detaching them in the remove and
>  probe error paths.
>- Check pm_runtime_set_active() and enable the clock before runtime PM.
>- Reject malformed interrupt specifiers in xlate instead of WARNing.
>- Correct the devm IRQ domain lifetime description in the commit message.
>- Document that the teardown relies on fw_devlink=on/rpm consumer ordering.
>- Link to v1: https://lore.kernel.org/r/20261117-imx-intmux-v1-0-189e7e0ad98d@nxp.com

Sashiko reported some issues, I will fix in v3.
https://sashiko.dev/#/patchset/20261203-imx-intmux-v2-0-a6db1eed3b5f%40nxp.com

Thanks
Peng

>
>---
>Peng Fan (8):
>      irqchip/imx-intmux: Don't create parent mappings while counting channels
>      irqchip/imx-intmux: Dispose IRQ mappings on remove
>      irqchip/imx-intmux: Fix probe error path
>      irqchip/imx-intmux: Reject zero channel count
>      irqchip/imx-intmux: Mark input interrupts as level-triggered
>      irqchip/imx-intmux: Don't WARN on malformed interrupt specifiers
>      irqchip/imx-intmux: Use devm_irq_domain_create_linear()
>      irqchip/imx-intmux: Factor out imx_intmux_teardown_channel()
>
> drivers/irqchip/irq-imx-intmux.c | 70 ++++++++++++++++++++++++++++------------
> 1 file changed, 49 insertions(+), 21 deletions(-)
>---
>base-commit: 799dd936553182df5770dde7f38d94c8337df75a
>change-id: 20261116-imx-intmux-7bebdcb8c20b
>
>Best regards,
>-- 
>Peng Fan <peng.fan@nxp.com>
>
>

