Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08040606A326
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 09:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d+IUZ0Mj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVGPEx5f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QR9inJ3lURUmGsNijWhAMCRl2uPzJnhByxdmLyNwDkE=; b=d+IUZ0MjgROUwb
	kaxa9Z72bs5itMFg51+yt2O6Rl2w0xsgL7P0iu+mpJidm5qN6HXX3w6IkmcqdA5G2Dlyrts/4drqU
	2e7RyarqiEnVlQIIBgTdllKukRIB7N1wEp68H+GLz2uf0RMp/6RRnOBIfkAAWen1zkSYztHGLOFQ/
	vh0/P9ZyvBXU5ijyQDbgeuXgG24BsX6DIjvrP/y7Dj+brow0FWYoStw/irKryzfQg3JI0/SK+nenL
	F/86hWVpXfZ5t3hJl2T8VBe3GHk64HuXI0MkSuAN+t/gtfTHkUblL1zN2J3QjPMsgka0PmAPChc1D
	9UqXBG/BYts4v6S4k1UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa8jq-00000003RJx-499z;
	Sun, 06 Dec 2026 09:40:58 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa8jm-00000003RHe-1t4v
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 09:40:55 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1622014a91.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 01:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796550053; x=1797154853; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QR9inJ3lURUmGsNijWhAMCRl2uPzJnhByxdmLyNwDkE=;
        b=uVGPEx5fB9jHvnrUwO+l8DdUfyNcu4A8lUW0ZKUjhuPVp7dD/kF3WxPQFNBX30Psy6
         nM2aILxyX9dCq52wk9cMB0lRX6PI+29D/FLmhIZtGDfHbrV5SZMVfKOkSik6uKwPIZqb
         WiOsZJxE4pfZ4jxy4bIjpZf7Zq344xAEwxvpy1i/VFelWstLqeGf5aCJ+WqiP+geYefb
         KSfvWxzMe7Vh08HdLnxkp6oDgq8NGRW82hgd9U7jOFAJS7kdsZdYVV0KrXSHoTk0W4Bm
         f9AwxCcxk7yb3tSYQObPO6DgPHNpFq9DtKK/cyQK3kxJtkmlyso+yBtKaVBo2xeAn6zd
         w6wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796550053; x=1797154853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QR9inJ3lURUmGsNijWhAMCRl2uPzJnhByxdmLyNwDkE=;
        b=JZ3WxjYyDJduG2I1BfKbMzH2JmMmFj4rj+PSgxCJTalRsmoCNzXTeA5PdOBXnKGt7L
         xBw1tFgviUxpEYlIyQQwa1yoAufZZiRNTB4GBX+49jbqoW5+YKN4NtjPvHrNTlE9MglT
         ZvS6YP6Antts4GmUnH+uxaqEvRzE76VNQ7oXGbu2gY+JZISEGju4xqYgVocx+1kzKIFy
         cIsKm1hbKo9ad9LLXXn3ZiKk49ywALSBy9EXR1zs+3sb0ksEYyJ55O3FsS7PjHs9LKRg
         2p4ZEJweP4xEQhXwQ7BgSX9M5maaBeQ99vmKah7QOvmjCJzuqyPcyj457ptu6hnSXbeX
         N23A==
X-Forwarded-Encrypted: i=1; AL+hErHVFoolVeydUq2Cx0eHl1c6m4+bMWJoo9bljYowkjA3TDYyucQyGFAgdRrFrrOnHEmDO19WGXN7yyUwCAOmZ/Jm@lists.infradead.org
X-Gm-Message-State: AB4q+uEQtLIdz/NWyZDG2AD7wkhw97r0OrfRk2XoRAXFslVtPps7FJ2w
	AIz2CxgL0gu1OY5cHXy6/aQNn0evbeFCjvqMJSTEXwoznsibNTrxPRvf
X-Gm-Gg: AZFdTZcqGihH+X5d5lit5Emy5/52ZVasV7emklFRNpuz6ezn67T5qEFGNkxIB1FABYZ
	v23tZUlW5QTBuuawVcNEiOAe0Q4+lYSBK9UtIhQ2OBfihQqe+0l4gepTXBDxCwHAz66MNS5jCvE
	fgkm3iz5lvHMhIyjhlvKMyd1uBvJJpNLTLUWye6mZzNzE0quyAhAhOrTy3x2aXEfLQ7KcKc3ElW
	AHbjCZ/1cmR3Ed/I97ZDF1qh4TP9utuIVvrZKeto37+cFOYGinliGciKrI75ZyAO0Z5A209xDs5
	cQb9gxm/rP96Zqd3VshhAzsxbEYlDdWjRtC/T0/9J1VrZUDlifTBCpsWsCYbcqc0mwOlzpHEDKU
	EhwoSltKOP4ClIr/e2BQ0Qy5k7knW/WZ0JW7RpHInx0bId1oJ6+XuCA05Mexq0DIK3FidX9aTXt
	7TsOgd1aB6Dvl3kn+3tZg/NOiUvEiwCweZln8PWjzspEexPtXQM3Zvkap6Tl/tAkqcmW2hUvhuJ
	eu8/yKnd8008gEmw6Zhxb22F9qiGRWxeoxGHycJRKRVhbPQkF02rsKpAb1OhV+yQbDS/pOiOBYM
	SOW7DbIu2UFMOHZYujrusl42WHkW3n0e7nVvUre78bcsH2bwFQ3Jeg/mO+yyudvcWQLbVzU/pb/
	wL4k7a5s6mofsz98wKTQG4gZBFlU2osRzZXnqToApg6RzAAVbNmdsB9yhOsRY5+lgfvh2wfslhf
	nthA==
X-Received: by 2002:a17:90b:4acf:b0:3b4:a90:7f2e with SMTP id 98e67ed59e1d1-3b5e053b0c7mr7912246a91.5.1796550053540;
        Sun, 06 Dec 2026 01:40:53 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm18102513a91.3.2026.12.06.01.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:40:53 -0800 (PST)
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
Subject: [PATCH v2 2/3] PCI: Export pci_reset_secondary_bus()
Date: Sun,  6 Dec 2026 01:40:32 -0800
Message-ID: <20261206094043.971494-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206094043.971494-1-rosenp@gmail.com>
References: <20261206094043.971494-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_014054_551880_570BE666 
X-CRM114-Status: UNSURE (   8.20  )
X-CRM114-Notice: Please train this message.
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

A host bridge's reset_root_port() callback may only need a reset other
than the in-band hot reset for some of its Root Ports, and fall back to
pci_reset_secondary_bus() for the others. pci-mvebu, the next user, can
be built as a module, so export the function.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 66ed89142a65..99b1ded27e83 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5093,6 +5093,7 @@ void pci_reset_secondary_bus(struct pci_dev *dev)
 	ctrl &= ~PCI_BRIDGE_CTL_BUS_RESET;
 	pci_write_config_word(dev, PCI_BRIDGE_CONTROL, ctrl);
 }
+EXPORT_SYMBOL_GPL(pci_reset_secondary_bus);
 
 void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
 {
-- 
2.56.1


