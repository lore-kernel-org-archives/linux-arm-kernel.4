Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BE6606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 10:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kwnV2Ray;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPv+nxMT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wSlF1pQhvvDtd0T6g3CfjcjHTw2IPLTLNlgNtp4rPlo=; b=kwnV2RayaDx0HC
	hPkcnuzn7umef9mc5HxH5kuA0CUFy8gngmFEEZUuXntyjeaKYY2b+EDMt0cTjNxOheb5runzPAEdZ
	CIKtagvlDnuKzzzKubAQRa1PboS3/GJI3YBzG/6nZs4Gg4nLPodO9V8/SZsazbShEcyQJDYhY0ll9
	ndgwpvhTSX1TwytaeH7F2KebKUsdp2ZEfX6JIgQL7VPByoffow5yOKbZ0vUGKGmLMWsTlZTAcAy51
	1g0DA92b81YL6DvUMP6WPH7OV96fbw8lwT5JRuKNPxRW0WVPXz6a6OtBnSmSuapvtMzYB9zpkH0GD
	NlYo3f6S4lTP/axviqvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnE2-00000002Ieu-3AwZ;
	Sat, 05 Dec 2026 10:42:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnD8-00000002HxP-16om
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 10:41:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0A74E4330B;
	Sat,  5 Dec 2026 10:41:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1EC51F0092B;
	Sat,  5 Dec 2026 10:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467305;
	bh=wSlF1pQhvvDtd0T6g3CfjcjHTw2IPLTLNlgNtp4rPlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FPv+nxMT5anc35xPn2Z3wPHbgxPOXCL+XUM+p8TTMCcR2FzViKz/VmXdpgVvwBb/o
	 rdJ+I55Rk+5iIZwvIX+zTPGDErUOA9YJsVWS96CF2+H/ta2lKrM3wr0myCAL8uNkRT
	 ZV5q3NXI8mwpyy2MKo+dW1P2qZWRzAXd1+WhJZdQpYDR5ORrXPCq3ZCEUYs09kdeUn
	 DvyUxncTmzffp0OV83q/QCnpjXk4M7bQmi+2sLL7f3SMxbGtf7MLUoSP5Oof3KqUcn
	 6/oIFDxxBSar4j1Ww4sEk7jvG9jyL6PHNH3m2TlZLK7tC6Xxnd1RUVvD58YVxCnYye
	 cNCtn7RKvjTzQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnD6-00000007UWT-0Bh3;
	Sat, 05 Dec 2026 10:41:44 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	stable@vger.kernel.org,
	Stefan Teodorescu <fane@google.com>,
	Damiano Melotti <melotti@google.com>
Subject: [PATCH 6.6.y 3/5] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Sat,  5 Dec 2026 10:41:36 +0000
Message-ID: <20261205104138.1432063-4-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104138.1432063-1-maz@kernel.org>
References: <20261205104138.1432063-1-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org, fane@google.com, melotti@google.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

commit 6ddf1c750857c66c25bf1e7d13b29bcfd06634f5 upstream.

Do not blindly trust the vINTID field coming from KVM, and reject
anything that is out of the boundaries that the hardware ITS is
configured to support. These LPIs can still be injected as purely
virtual interrupt.

Fixes: d011e4e654d7f ("irqchip/gic-v3-its: Add VLPI map/unmap operations")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 0794bb3e89a94..8a786d95547b3 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1934,7 +1934,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.47.3


