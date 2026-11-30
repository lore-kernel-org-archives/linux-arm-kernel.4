Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFA7606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zwOKrK2S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUn28by4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5hZAg0nkElTv3Neq6ihUus6haw6JhnQFKsAwOUgeuBE=; b=zwOKrK2SfatugM
	zQYhtenDUYW06JkhQr/rLpNovlcSgz72IUyATRegxUWQ1fPZD8D9e/knBI73k2ie87xh5QIxgGuxQ
	TOgvXhvY2rVKFFxW5qWGkV6JU84i4riLRGnCPLfyGzfv26SPl3YGGB4/ecXsdpCffSNDry+/7ZY3l
	k8GtdBEjaGJMPUxk9a6GihVUqx03yDo+igFTyH/KKH3RHDz1XdRR73DuOh2tPSbgUfqu7Z166ukDV
	2K71xcO5BBb5HlVuGQVxJ0VpCjGg8t7op0J7B+rV9B+TqWGRPLdwNFaXFHwQfliPt/q32zsfaCz8i
	skEa8MoIJDMxsZj67QEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxAV-00000003r81-2uIE;
	Mon, 30 Nov 2026 08:55:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxAP-00000003r5R-0gMz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:55:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 701E361E10;
	Mon, 30 Nov 2026 08:55:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743081F0092B;
	Mon, 30 Nov 2026 08:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028920;
	bh=5hZAg0nkElTv3Neq6ihUus6haw6JhnQFKsAwOUgeuBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TUn28by4HjBn+49tCBbjGQLDuSU3t5Ak5xxZguY7rF/E2zQFra/9MAKvMZ0ev6gxw
	 IX/HBNS5LXLMNMXcX/k3+nbICMfIbaUTkBAJ+T+M0FB1BbxYg4HXa9VeEz8SP9YOrf
	 75UARq2PFZbKLLaZnHOu8u8N2fiffBUyiSsmjE2auhKVQwRvrwONulDh5rPKI7/7NJ
	 RA0OIJqSxHXeRWw1jEZDMtzVO1uoBggnwvhPlr/lF3bAZMlJAn+ppTQ9xLMFeLEzCn
	 0RJ/U4TLZQI161PqvxFf4//6Jh+aq8URtFQ8+f3AO+sCogLTkSwdsDAxrfuIhpHvH+
	 qFZwDUTzf1zfQ==
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
Date: Mon, 30 Nov 2026 09:54:35 +0100
Subject: [PATCH RFC v2 3/9] driver core: platform: Add static ACPI nodes
 IRQ retrieval/mapping code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-acpi-static-table-irq-probe-defer-v2-3-7e854fe7aecd@kernel.org>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Leo Yan <leo.yan@arm.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>
X-Mailer: b4 0.15.2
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

ACPI static fwnodes types are not contemplated in the current

platform_get_irq_affinity()

implementation that is there to retrieve and map IRQs for a device.

Add acpi_static_fwnode_irq_get() to platform_get_irq_affinity() for static
ACPI fwnodes to overcome this shortcoming, enabling IRQ retrieval and
mapping for the ACPI static fwnode type in the generic platform IRQ
retrieval API.

Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
---
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>
---
 drivers/base/platform.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/base/platform.c b/drivers/base/platform.c
index 3593d45f4a7a..08a53e44ee26 100644
--- a/drivers/base/platform.c
+++ b/drivers/base/platform.c
@@ -228,6 +228,12 @@ int platform_get_irq_affinity(struct platform_device *dev, unsigned int num,
 		goto out;
 	}
 
+	if (is_acpi_static_node(fwnode)) {
+		ret = acpi_static_fwnode_irq_get(fwnode, num);
+		if (ret > 0 || ret == -EPROBE_DEFER)
+			goto out;
+	}
+
 	/*
 	 * For the index 0 interrupt, allow falling back to GpioInt
 	 * resources. While a device could have both Interrupt and GpioInt

-- 
2.53.0


