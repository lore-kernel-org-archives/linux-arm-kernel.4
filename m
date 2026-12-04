Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E5A606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 22:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QYh4Agbl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2oM/nEx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9tyMkUr9+zYWv3mAdl+/oTYNIcjMUy1JAChBbK6vIio=; b=QYh4Agbl8TJDmKYZQwQRe1OIVL
	awvchyWSxU8TKIlhI6JGfZge4IGLod6YdhqKJYvvTW0jVih+DsTM+pjyVYLv1j3VZhwAS25bhbRKN
	xUoy375HrhIRZ3HYJMKMh0KrEuMV0kZeBV7fR0m6brxAXpbr/Zt5kln58Eo88RQcIRT8CJD2Z8ggB
	Yn9lrtqf9zEhGrQU0MZ74VLe9z9+AHMYYP/cgPfXnvJSxz4l6MNYCH3pleAzFrikzXpTei/Px8yl2
	QPhtI4SFsq78FbWYyQ48eolu7tpY9zfaPk2q8n6CrQFYBwXlDilX0yqh18DJ/Stu9umZ+KI4O/Cur
	1KIX9WHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbgC-00000001e3C-2urf;
	Fri, 04 Dec 2026 22:23:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbg0-00000001dzD-21Ul;
	Fri, 04 Dec 2026 22:22:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB6CC46296;
	Fri,  4 Dec 2026 22:22:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796422967;
	b=zr5lZ4QJiU+UzKo8g0o7DV8vbBxueoECHCnryQrAxX1FCDL8lrkgB+uo2z/4opXMzrWb
	 0tkxkdg9/g0+sHcpzk7FMg6jRrcc+csRIrwdZef0/5wlt1ZupuejBMv+AdRWhotv56awO
	 o34BxaqbQHMytNHvIEcRQpXgDze6ABMTZTMeW1l5Ozckuccl75t2XUBjOtPjhj6rlpFqf
	 r/Zg2Gu9rfwFRfc1ncbhF3rLTNVcxjXkesgPyD9EMdE11CxkiyLv0CBvvDcpfFnp4Pu1F
	 3mQ782vcmNMCXwgR4bzrorD+9+Sp8JnsQd4FRMKpbbQDOJCSqGVhAGX1tAsH8KGy7RA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9tyMkUr9+zYWv3mAdl+/oTYNIcjMUy1JAChBbK6vIio=;
	b=C1g8/vcrGPTWhRwxKztP0+4KzQ22T34KYAWRkfG0WM1ar3EbaiS9rxSevneGcff2Duwf
	 AX20VyRC4e9lAvrAwg0qlBBR5ewHVyriJeNI1vmHTF4dAhKMUUZL5bHFt7rKFoTIg0mz2
	 drTd0nbbxjCbbU4sF8E9i+CbQqUf4TEcw7UhxsC/vv/ie80L+c8Y7+qy/A9VWKeUwUTzg
	 I9qwI9LPyRV9XRMRoXdt2/2bzJDHof5FbzXBZ0/a9HRJORwzO2Q3eTEJxiq9mv1wvgilv
	 oSSugS3OhTCf1mfs2eDuwxjWS/EBfPycAQePPX0mxLHjYjF9uOHR2/dM81druPzKOXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 283CC1F0093B;
	Fri,  4 Dec 2026 22:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422967;
	bh=9tyMkUr9+zYWv3mAdl+/oTYNIcjMUy1JAChBbK6vIio=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l2oM/nExOgb6P7Vj2PZUDyOMb7Bs8X9+QXnLP++k+1IUEQTcgyqNYvNrRo66uSXm1
	 vcW4T4zXqkI+vdbe3PkSoPfCbiDAJtCvVDMcxsCiDZ7iFUSfnT7nwuSKdqCv40RtZj
	 IP+Olse8b1O/aoYlTESY4pggmbyDCv+NvCg8aF9b5RPhR5UHoY4hftkJxA5aEG3WkS
	 PKAHeq6PH3ffPTM5HV3qKTdjsBwl+YBCtb1X+KdAd/H6/vbd+gm1Y8bBA/ti9q//cp
	 8bZfjj1A1wWKkOKdUkIOnEzMBsPTJVGlT+WiBNY2H7DqMbwlYKEFdOyJ+5oBNVC66F
	 J8eYHwv9eNjMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD46D50093;
	Fri,  4 Dec 2026 22:22:46 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 01:22:45 +0300
Subject: [PATCH v4 1/6] PCI: dwc: Export the multiplexed MSI interrupt
 handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-b4-cs7542-pcie-v4-1-6d0101b281b4@gmail.com>
References: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
In-Reply-To: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796422965; l=872;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=Mna9V2FvctfGCov2fj28CrWMP+FmQdEcH5a5uq4pt5U=;
 b=dln1TOShnvuhWFkakrVWolPGjRvjo7+LrRntKHs0AjaGw58EGYJb2ulR+ZHigLDECKEJl+56L
 4tusnkft6EGAVADcDZveBWkZ0lWnYJN6oyVWOqqYwcXroxTWafu5/Jk
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Allow modular host glue with a combined application interrupt to dispatch
the internal MSI receiver without installing a second chained handler.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index bbb02458a..1d076bb62 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -85,6 +85,7 @@ void dw_handle_msi_irq(struct dw_pcie_rp *pp)
 			generic_handle_demux_domain_irq(pp->msi_irq_domain, irq_off + pos);
 	}
 }
+EXPORT_SYMBOL_GPL(dw_handle_msi_irq);
 
 /* Chained MSI interrupt service routine */
 static void dw_chained_msi_isr(struct irq_desc *desc)

-- 
2.53.0



