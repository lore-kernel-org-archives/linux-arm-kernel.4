Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175D1606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HyuDpsjX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GboV5+hk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=neVYGIti0lh5HoGANpaZrV2q1Sm+AunPRgtYP15bj7s=; b=HyuDpsjXJxC5EtylIQuY7FFu0R
	ZKYiLn70CHZHQhF1gkGPvni304Kfh2kiZs3bE/wghLA3/W9ArEmMxuHvEz13OX2OI980RnxOZdTJd
	VAvkhe2wo8QyJ/YYb9xkSjvpS99Kwde7YmJr0p+EgyMOj4swWk6B91GMvEn0YHeHQ4E2nA0QAzN41
	bI9SxDGMDL9+DbeWSr+THAGDh9S+Jgxm0fWnwSnL1NeVHw6L76d+8mHA9i+zOb1czPVEVdnGMzO7L
	KLLSaboy6nweIkKL0gjiqJlRE6rLSAE9v75Qpyx4r60pmfhmIa3+heoDjfSzEzkmmYeKQqE72sD1N
	bZPLzcLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTLI-00000009BOb-0ZKS;
	Tue, 01 Dec 2026 19:16:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTKy-00000009BKx-3WCv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:16:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3022B600E2;
	Tue,  1 Dec 2026 19:16:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152583;
	b=iKR/mPssSpjOUtwPjY1bhVZhsEicGtoNXogbysxckVcxGaY/aIhYFOBHUPdkjBah4h3C
	 mOt+E0cp/cCM8wCxEUcPYwM9eSj+Uch/kOcqGmr19276AnYJVOp7sLTapYXWdQzik5xLX
	 4FdjMgaYEJ9GoraN+qpKRxBmyrKC6T3JQgVPPZs/UAKQ0rLCaw2x06vVk6IjI2Awals9R
	 V4O3oqhARSWe0GJ0YsnLjAlcWXQkqu2v0SOgN8fCJ6iRkg2LpSwsJl8iUk92QUhzcUhc0
	 h/f4rMdCpoEof4oTTlY6ZFqXCMmpm3rSBRX4DiMtdMygtC8dj/yjznK+qeL2J5tg7Zg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=neVYGIti0lh5HoGANpaZrV2q1Sm+AunPRgtYP15bj7s=;
	b=oNi4kKk4Z0DzLQW7ZQMTYsJ6UlibLs6bHuDKxd5n2FRWiMJVvs2aSZHU2S9RyaPiBhxR
	 97nzju/oWmhImzF9IAIIhbK9/vEElXBz6nNGbuLuOUkvSlPkeeprRdAdMfihof+8VtjLS
	 NX6ImAQ8vjucLlWPh1ODuY23zdeh1EtpCm+MpFqPMBKlbrnc3FAqnSnAfbJtXxWbphRsH
	 lYMd2dQkrdWNjsrW6w0yAQvzfpSmPCOltePFseKL7+pi1olcuCUaDlA7kO1EJNaNW8m1T
	 EWOiaZFDzRe0bghqzhZ9cmnXl3GhrtDhhNKo3Eov14VenpKO4TerptvBJGbxKUeS4JA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 545A21F00893;
	Tue,  1 Dec 2026 19:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152583;
	bh=neVYGIti0lh5HoGANpaZrV2q1Sm+AunPRgtYP15bj7s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GboV5+hkAaQ/aFxRVUWo1hfE1pKCZ6Le1Jt5/ubM5bdQoi99WGx4O9Fa0T+XiIp/g
	 U9FRZmjvZ3d/5T7kVebqxEHfmWQdtR2vJxg7v65Z8VaDccecqxzFghYsqEh0ni4Klq
	 8WCbgCcDrgCIQXAT/xBsonM6IJYOq5GnsMZXveDbBfxT1R/ONK8BGXTv05FIx2KJIj
	 rkS25g0oPhsJYNy9YP5nWEb0ar8gTceAv2Iz2PEqGih58KNgW0VQrMT/eN1kEoiS39
	 8ikNF3WtY6qoCeZqJw8BgAVN1hcSqhCDqa4pKcmLMf1raSYZrWpA5mpuVMYzB9OAAN
	 y8WS34U7YAUaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2CFB4EF5B;
	Tue,  1 Dec 2026 19:16:22 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:14:13 +0400
Subject: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBQFryJv3UCSihivUrqI5qvfRZR8lULw7
 k3rcoZhMoQSk6CrMhKdLLzGAuZRYZh9nEhxKAyrbWOsNkrspoLRT1Vr713t2t61ASXfEo38+a9
 eiLTjfUs5+oWG/TfBdX0BchpjWnEAAAA=
X-Change-ID: 20261201-s2p-d103-40aa9498b98d
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Philipp Stanner <phasta@kernel.org>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152581; l=2145;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=rFvvbm+G/C1TFRCWgLXbVSwvaHvzktYa44u7OeGvpRE=;
 b=bWXn+vizcWOQjMhOIiiMTzKwMozEJL32rbICRLDFZa5w8K5l9+A5dvU3GL8C4h9+8wZkpH6yC
 fGfR0TN0dvlDTLYlxw90E9Zl4Q9jFZhHb4qxfojbL9CauHWEeNgKkmD
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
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
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

intel_eth_pci_resume() calls pcim_enable_device() although the device
is enabled in probe and intel_eth_pci_suspend() does not disable it.
Since commit 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled
status bit") each call raises the enable count. Since commit
f748a07a0b64 ("PCI: Remove legacy pcim_release()") each call also adds
a pcim_disable_device() devres action. Both pile up with every
suspend and resume until the device is unbound. The call does not
touch the hardware, because the enable count is already above zero
there.

The device stays enabled across suspend, so drop the call.

Fixes: 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled status bit")
Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
I found this while checking the other drivers that call
pcim_enable_device() again on resume, after the discussion of the t7xx
fix:
https://lore.kernel.org/all/20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae/

With the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix. Not triggered at runtime. Compile-tested only,
not tested on hardware.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
index fcd8008545c2..d624f61a35d9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
@@ -1269,15 +1269,9 @@ static int intel_eth_pci_suspend(struct device *dev, void *bsp_priv)
 static int intel_eth_pci_resume(struct device *dev, void *bsp_priv)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
-	int ret;
 
 	pci_restore_state(pdev);
 	pci_set_power_state(pdev, PCI_D0);
-
-	ret = pcim_enable_device(pdev);
-	if (ret)
-		return ret;
-
 	pci_set_master(pdev);
 
 	return 0;

---
base-commit: c712df600d056cc35ef7621e43c8e12513bae886
change-id: 20261201-s2p-d103-40aa9498b98d

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



