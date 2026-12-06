Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7689606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 09:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vDTCK3n6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecDPtCTM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z5D3l0Urz2AjEwmJg1tCsLQ3Z5IVGLLsTy+tDNQ4t6g=; b=vDTCK3n63+1cej
	W4m/CVcRs+zSi9YJcdxG8c+eFMNexnjpZogbASylUBwRwMzl6iwTlureDE8qa9VHXyno/PnpO1ifB
	JqasgcEVG2zvpY/qaYP1Fs5vSoN/YcTZPswW9DqRZx2/o6O6ABZQ23I8AbG3PXS/mKNXdax4zVLpw
	eYsB4szfcXxY2f9C2H78aidCOyhyI384h9f2Y2GKytBSOm0JgMLp2g9ew27xhNuBMQctBEs51hpYj
	ds0tBrFgHlDbr1jkIFoT7TxK1cQN07XrMmScPJ5tP5/rNGcj9JGUE85ExfjwfUGnIl6QZhFEbLU6A
	qDNKsK1Quye1yfZm3O9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa8jo-00000003RJ7-3Nfj;
	Sun, 06 Dec 2026 09:40:56 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa8jk-00000003RGw-18jM
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 09:40:53 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1338255a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 01:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796550051; x=1797154851; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z5D3l0Urz2AjEwmJg1tCsLQ3Z5IVGLLsTy+tDNQ4t6g=;
        b=ecDPtCTM4TRc+M1MNPa8E1WGabXtogpJBnQLkEZFIeHTJ5Eq1Y4pjk9hk6Go9YGO7c
         47SVhu+c/tvuRGhPIka/TMYcvtt5/G2fuQ7sh78aq4QSYC3KCucyCTG3ohz997Q9LxRV
         MQpe/0qFo9hKr3G4caejqMhbB3U//4ZNUEYM8CFeG0A+F3uxY2vUzWXaXrz3Uj3ALfdf
         Tn2IX+U0uBG3pP556nJ1Gq+2Zy+/XTYh0GMSrV3cNQQADkAvv6QFqOIZ9nLzqjWQRamh
         Zw32ASRv2UqOK28f6stKr48lua7vLTznUOd/OuG/gUDxdkYB8NEy1C2geN7pM2nLSSC0
         AMVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796550051; x=1797154851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z5D3l0Urz2AjEwmJg1tCsLQ3Z5IVGLLsTy+tDNQ4t6g=;
        b=SBhAJIXGlKbeSkuxGF6MgUGcKdFABqNf0g0yrWt1wT1uPaUyRcAohkPqn+uF4+5r5O
         jz8fIkWNVy8k7Ec5Zo1okugsicCHyILb5w4xO7xQdMftxVmy10yvmEz0W14JMatpZ4u6
         zjbC8HKhX0PpPB8H8pPOrchmtOAI+n1hzA4ehA8bb1HEgwNDxtJENO+XqtBKWddoEmvJ
         qdJvv/zmcR6TNYh1gaqLsTGrkQaeiMSoSw77xm/FNo7EwlY4BPIVIvzPZRsyC9ZcMe7B
         dAErZuC4n2MdVkvjS0SsP53hXq5XjO7cGmKdRygJaEjZD3PhvSDQBdKBFVQErl4rOY/v
         foeQ==
X-Forwarded-Encrypted: i=1; AL+hErFH+vNEzHmgYyFctFcdWb4EWFn2l1W+K8V8SVbb58+BhW1g2XCdCr0CvCr84zItQNWPUMA37JMdYdM0yOUG5v7h@lists.infradead.org
X-Gm-Message-State: AB4q+uGP/1k7EbQydVmxz6k0KQAJLCU/+OjnjaqkUhJss+SCQqd4fZ6N
	7nbK2TCLjceqNnn1wijuhld+zi/RuEvHPbBJnamVoyFa8fzYQRf0fA2R
X-Gm-Gg: AZFdTZeLZ1EsTYmBLbN9IS3VCLBc9RpfWWndgJ3lkOL95kPF64oHSFuJt9n2YLY7X5b
	9Mq9Eln9d8Yi/uZKYHucHldRyR87eMGHhAbcvsU0z+Txi990biRa51OjrLOw3MsfqpCpgp2+JbQ
	8Cpmyt8RbqINyu3xRdpbe2y3itO86vPRbaOu/Ox8aUwPY9xlN58JQ3OSVyXzb1n0glQrGlq0l2z
	EaeNsjwdCoZS26nB8/uXisAmd28caSJjFdJeOpE+/tLYRBl023v+nYsEQOwQO/tMie9hBrRYZbJ
	passMco8jcVIcZZ0aHRWjVZaHymr+t32jvPvOy26y2WdvYAupM8b5A3WT5vxA3eEbhSJAlJWytE
	7azTMciBdvT0mzjAZOBWJr0FnEHVNfQ3OjmVA1KfHSj3F9EkUhYcmFaDMSXSXLaZKg4eEbmwbiu
	4D4rCadGeGuG31vYbgqV1fQOtq2k4rWKECTuVWUm0Zx6OOPHOZ2uS1oiqxLcQTvQR353fROKj3v
	VG2wA5aset54A4CauUcOTlojVBrGqJ7dfspPnYEsNZoqEqWcGdB+lI8Qre69MZtPxqyqN3VmwzN
	lGWpk4xmysdoV4Y/apWE2XK+yfheD+mmXWTLutMqflW25HFK+wTR2HFPSQQ4GltkmeXBHoEmJ1o
	zZlBRqS+hd2gsTyXdhUer3sjDrgp8lmDiyvPiopUmeEgT+wQr8F+/1eozFu50qaWft8U9wTlmOI
	GOCg==
X-Received: by 2002:a17:90b:2d4c:b0:3b5:a68:297c with SMTP id 98e67ed59e1d1-3b5e06a6c0bmr6674166a91.66.1796550051287;
        Sun, 06 Dec 2026 01:40:51 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm18102513a91.3.2026.12.06.01.40.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:40:49 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 1/3] PCI: Save Root Port state before resetting it with reset_root_port()
Date: Sun,  6 Dec 2026 01:40:31 -0800
Message-ID: <20261206094043.971494-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206094043.971494-1-rosenp@gmail.com>
References: <20261206094043.971494-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_014052_377685_512A567F 
X-CRM114-Status: GOOD (  17.06  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcibios_reset_secondary_bus() restores the Root Port's config space after
host->reset_root_port(), but doesn't save it first, so it restores
whatever was saved last. For a Root Port that is the state saved when
portdrv probed it, before a device below it was enabled, which turns
memory decoding and bus mastering of the port off again: a function
reset of the device through its parent bus (e.g. pci_reset_function()
on a device whose only reset method is "bus") leaves the device
unreachable.

Save the Root Port's state right before resetting it. If a reset fails,
don't save again on the next attempt: the port may be left with reset
defaults (e.g. cleared bridge windows) that a successful retry would then
restore, or with its clocks off, where reading its config space can abort.
Keep the state saved before the failed reset instead.

Fixes: 3fc686d550f6 ("PCI/ERR: Add support for resetting the Root Ports in a platform-specific way")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pci.c | 16 ++++++++++++++--
 drivers/pci/pci.h |  1 +
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index e2607cc84ff1..66ed89142a65 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5100,11 +5100,23 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
 	int ret;
 
 	if (pci_is_root_bus(dev->bus) && host->reset_root_port) {
+		/*
+		 * The state saved when the port was enumerated or probed may
+		 * predate changes made since, e.g. memory decoding enabled
+		 * once a device below the port was enabled.  After a failed
+		 * reset, keep the state saved before it instead: the port may
+		 * be left with reset defaults or with its clocks off.
+		 */
+		if (!test_bit(PCI_ROOT_PORT_RESET_FAILED, &dev->priv_flags))
+			pci_save_state(dev);
 		ret = host->reset_root_port(host, dev);
-		if (ret)
+		if (ret) {
+			set_bit(PCI_ROOT_PORT_RESET_FAILED, &dev->priv_flags);
 			pci_err(dev, "Failed to reset Root Port: %d\n", ret);
-		else
+		} else {
+			clear_bit(PCI_ROOT_PORT_RESET_FAILED, &dev->priv_flags);
 			pci_restore_state(dev);
+		}
 
 		return;
 	}
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 202c52c0a83b..972ca609458b 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -825,6 +825,7 @@ static inline int pci_dev_set_disconnected(struct pci_dev *dev, void *unused)
 #define PCI_LINK_CHANGING 5
 #define PCI_LINK_LBMS_SEEN	6
 #define PCI_DEV_ALLOW_BINDING 7
+#define PCI_ROOT_PORT_RESET_FAILED 8
 
 static inline void pci_dev_assign_added(struct pci_dev *dev)
 {
-- 
2.56.1


