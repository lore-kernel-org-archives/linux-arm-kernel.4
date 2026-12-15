Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A627B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 21:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FGpujSVv;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V1U1cZFJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Cod/AdKhOa5QZ3EHbZ3g6zjHZlAM8ocpcO3GoWQ3oaI=; b=FGpujSVv2nZtDZXEL0HAPmgTUO
	bVlXBEZQkILioD5CbT8xI3PoYWGhxKr+vX0pjvJqL6gYXvvJg5JnBjHKpLduZoVlZxcU9iQ3lnzyw
	IAp47CY8eZJnRIfIJfzbzlFXAposssg1Qjoiy1o26+cJbyaNRUYwJQPsRvgYIxwVZ/7GgQPXV1ekc
	s/B6wehuKBmaBX7423lSoR1NWLRBQfrL9PaEr6cB7B61qKKKRShFu8vYrKzUyUW7LfW/mCyhDXXQQ
	CEaKaZh+QkYMU1nPXGiNWjRQXjazKSEFqSODxvIZFxzHuBgnLwAe4+A0VPetS5/DfUIalFGngNGq7
	4AZEJCxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda2q-0000000Be4b-1Smy;
	Tue, 15 Dec 2026 21:26:48 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda2m-0000000Be0V-1OfL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 21:26:45 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4ab4f652f9bso886307b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 13:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370001; x=1797974801; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cod/AdKhOa5QZ3EHbZ3g6zjHZlAM8ocpcO3GoWQ3oaI=;
        b=V1U1cZFJHGZizhVx+KvwGlgY5yZEFUyWiaPTdfxvgmvyDtcah6+m0We3UPPShl5/xB
         0vqeFnIOnrfolLFAyahni7l1CRINCaAIvmWYw23lAQoB8M10mpQzCyrbY42+LiiuHLo8
         ByhDCzK9s2HSzd2peFtiBR7Vs+HlzMfOznkDvVZKLD3jUQE1Y/X/Qyx5EX0Cr0leUGWk
         5lYCyfthbpH2H8oiwljzUydk7R2albqYLVU+muKxi2KeZEMNCifOfzLdKKwXrkvT1ZgV
         mIPCe1v7B3CXyZni9bBs/9ZrssZ7zIJLty+RzZ8QV0u19dSrZ8ESvQB37IpRK2cueM1+
         HvWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370001; x=1797974801;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cod/AdKhOa5QZ3EHbZ3g6zjHZlAM8ocpcO3GoWQ3oaI=;
        b=JqHGXxrEuSQXIajaO2GgqhgXLOotQv1WVZsxdATUzBu/EN4pV3YBYekzSb0RoO419z
         Ney22LLwtsQOW6M6oBbXAXLvNwtSUmm5CA3LRSExaNaNq1HNRsreyb+eInyLIOdQY/sh
         mgUVIqFvkdtpRHdnxwiHeIShXTkByRG+3R/fPOzAj65k3iGLspP2O5ux8zZxqz7BOyFU
         xNqrfutdvq/TdpQ7v/zVvGuBXFeeIZXmhZWc5BmLhfK1ao2e6efPGGrt93o4h/ScnQhW
         B3NIkE+RJ/tV1OPMHC6ajNcLSxVyvMU7k5dwJGkWDzXCse6vgK0BHY2ybWEbUm0cG9Sk
         PjwQ==
X-Forwarded-Encrypted: i=1; AL+hErFDxNcZCicQrWaf+0CADjx1Jb8RR1Vivm3SrouePR6+FgJ0kww1XDqc0bAjypwzrFzR9DBxdb7HtnOYwjagn5D/@lists.infradead.org
X-Gm-Message-State: AB4q+uFeECMNZVrK1vTDFMlhpgXS1SNRsvEbzAXqXxqxOt1szv7MXLH5
	I30TVZNGKrnDjcUEUhlOTwL/BFK+Fd+ORvVrqcseBDxA3lm8NM9uSxwhtprfgyi22mlnqRZk9TP
	CZK5QrGR9Dz1hgg==
X-Received: from oigq23-n2.prod.google.com ([2002:a05:6808:8917:20b0:56d:f9ec:4f2a])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:244d:b0:552:2c0b:905f with SMTP id 5614622812f47-581e55fcb67mr934391b6e.10.1797370000507;
 Tue, 15 Dec 2026 13:26:40 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:37 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-ID: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
Subject: [PATCH] PCI: aspeed: Use fsleep() instead of mdelay() in aspeed_host_reset()
From: Mo Elbadry <elbadrym@google.com>
To: Jacky Chou <jacky_chou@aspeedtech.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	=?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-pci@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_132644_402649_E19E2612 
X-CRM114-Status: GOOD (  12.40  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_host_reset() is called exclusively from sleepable platform setup
paths (aspeed_ast2600_setup() and aspeed_ast2700_setup()) during
asynchronous driver probe, alongside msleep(PCIE_RESET_CONFIG_WAIT_MS).

Holding a CPU in a 10 ms busy-wait loop via mdelay(ASPEED_RESET_RC_WAIT_MS)
wastes boot CPU cycles that could run concurrent asynchronous probes on
2-4 core Aspeed BMCs. Replace mdelay() with fsleep() so the thread yields
cleanly during the reset assertion window.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Base commit: 9e74372f2d5d (torvalds/linux post-v7.4-rc7).
- Cross-compiled cleanly (W=1 KCFLAGS="-Werror") for both ARM64 and
  ARM32 (GCC 13.2.0) under both CONFIG_PM=y and CONFIG_PM=n;
  scripts/checkpatch.pl --strict reports 0 errors, 0 warnings, and
  0 checks.
- Audited all callers of aspeed_host_reset() (aspeed_ast2600_setup()
  and aspeed_ast2700_setup()): both execute strictly in sleepable
  aspeed_pcie_probe() context with no spinlocks or atomic sections held,
  alongside msleep(PCIE_RESET_CONFIG_WAIT_MS). Verified fsleep(10000)
  dispatches to usleep_range(10000, 12500) (25% max slack) or msleep(10)
  depending on HZ.
- Not tested on physical AST2600/AST2700 PCIe root-complex hardware
  (compile-tested and statically audited only; no physical PCIe RC
  hardware or PCIe RC QEMU model is attached to the build host).
- Disclosure (per Documentation/process/generated-content.rst):
  Analysis, initial patch drafting, and changelog drafting were assisted
  by an AI coding tool; all code, caller audits, build checks, and
  commit text were reviewed and verified by the submitter.

 drivers/pci/controller/pcie-aspeed.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-aspeed.c b/drivers/pci/controller/pcie-aspeed.c
index b7027e2d44..971f11a4e2 100644
--- a/drivers/pci/controller/pcie-aspeed.c
+++ b/drivers/pci/controller/pcie-aspeed.c
@@ -4,6 +4,7 @@
  */
 #include <linux/bitfield.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
@@ -786,7 +787,7 @@ static int aspeed_pcie_port_init(struct aspeed_pcie_port *port)
 static void aspeed_host_reset(struct aspeed_pcie *pcie)
 {
 	reset_control_assert(pcie->h2xrst);
-	mdelay(ASPEED_RESET_RC_WAIT_MS);
+	fsleep(ASPEED_RESET_RC_WAIT_MS * USEC_PER_MSEC);
 	reset_control_deassert(pcie->h2xrst);
 }
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1.987.g2ec0ab4260-goog


