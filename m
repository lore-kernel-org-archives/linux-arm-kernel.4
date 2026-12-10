Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32F6606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GhBL/9o5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=001/5mTs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iBiFZShG5Rvrld4FDcuSvVsjDpKyvWOTdi/GDYKeHSY=; b=GhBL/9o5u1AERl
	7jhc/r+ieDwBrcX/qmy2JTxaHx/Gf9YMC9WQD4lhUxyQuYwNx6dwE+HCMZ7j4sjmptYAfLGR/JcSJ
	mN65EOXbYKHAIvWnHq1FXZTk8rEUWoJuDc7mYTFV7vCzrUYDsc3Mnq3o6tCk94RNAAsj6YzNtJGoz
	fh8r4rVLtGEtoNS1FyRTSb5mVva5YlncZmAdGhC1sjsu0PPO//d78x92RVKF/NX26tf6umyP7e4Sz
	aMVzBxmKOQ8reM1UVXUSp3oEhBS9F37tDdq+QvvZ4jDHBDLG11LIZMb1sM8Fuw9/1SM12hkNHTPTv
	0M7yGF4Qk4q8/Wp4X8zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnlg-0000000Gs11-314b;
	Thu, 10 Dec 2026 23:41:44 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnlc-0000000Grz6-1k0W
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:41:41 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386d1859e1cso89753eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946099; x=1797550899; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBiFZShG5Rvrld4FDcuSvVsjDpKyvWOTdi/GDYKeHSY=;
        b=001/5mTs6jLMu8MrOkfeo1ucOT6kM3VweP4y2Hpmg50E9cXLBzIQ3b2j8ZheJmLJ54
         4ogAOT64FoYzxGoIS9OfAUtuQ5hjpWCFuNXikZWvDIVTg21nx9EpqBRYvev30IHoJl8U
         t+aKGYGwB2+9bms6frFsJYc6WocD5v3VpAYq5xSBxtxbUJJP0ADjer4i5PyTEz9XHurm
         Ugi0vllJ1BhSPKgk8C263Xb8g+e9Ct0cv/NrdYzfzo2veTWgXsCuHmg0eGIZuaORBE+L
         YJ8vIL4ZBM8uteNGtURMEkyO60Pb4jrJCWpAPgaNGoaSXMprl4lweP4NjFXmz6Paq/UG
         2gzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946099; x=1797550899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iBiFZShG5Rvrld4FDcuSvVsjDpKyvWOTdi/GDYKeHSY=;
        b=dBQKCqkdcpmXL+eQjvTN0E0oDNVo1Rgp23QNZ+QAqpBK0uI604gAc0quOUL76Ks3jX
         iwuYGT74mkWhjoaaShIaS9eSZU6SLiEVx2AOzlU9zz9IZ5uqajz3wrtytvSpv/Bp7L3N
         Rsh3q3mP8nKJryJ5EzF7GkfKdKohj4R7f2Xyq1pJ2Q7lTsoLua7fOxPkE/es27qQdSrB
         ekeoJNmqH9is8rXbvyWv+/JJ++T5yCAhSvqpf7wyH+KpAlBhyEjj9hgUNi0dKff5Llc7
         b8yZ7k98wb5CBiL2SSi5TJh1YL1/BDAGUkC3hn/568YhnFXDrnE/KK8oW79o3mzEu5Rh
         JFCw==
X-Forwarded-Encrypted: i=1; AL+hErFZEFrcHCbYVdXR6uXKRUPrn1s0j3G8Wti1cbCFxJ8LxTy8W0o3Dc1zFKX1F+gfjSydF2hYzmm7sphCIQWUg4Ha@lists.infradead.org
X-Gm-Message-State: AB4q+uHZhGCis1i2UzNMiXhvq6g9dDSuaDo+Q9E8niutyS4HcGpYW0QH
	ybYvftXQclIgtYSRegQHDmD1QFu4AFBbDTdHjrMezkqQPQdCdV4VZ4Gl
X-Gm-Gg: AZFdTZdrt9Cnt9rZ2c/cycbhNu75BVEvgZKWuI4LjDbGn41GEQFBB0uGD1VMEGiUvPa
	U4WuAMUj7JFtyMJq4fukrIJG+AUh7BS0Qmy49ITYxjqoKVN2q6n7u8hZ20zhq41LSMf8UXTG+Vb
	/I2WgDem4H+P1kxoM4wGe7VBAycb/tw9a5oDyBe7IlNJ4TJ6e2nMscted7eusIjY+fY5V5fysAb
	l/g7zYsHmK0YtU7bsZTS5WRioBUnEG/wjachHGtpXh/+IZpYvVLh3syxpcXBTUrreGPlxe+U/TU
	OlQXBKalD9DKTwUR6up9cvs/0xGD7gTcTvO5UKvhCwcRblI2pu68cufBjr4SknDN3BqdQX7z5O8
	UyoRy4vv/qWtokDDK6kxDWzxEFOcQo/F2/OLNXQD7XglYKXwnhbNl3JQpPtUukeQrN7/05WQUwf
	MfMTuV5fXgZckppNBujmwKGFwbGKjkdcxA4hVVoePuERwzuhpi3qgec45WrytZ+mcFSThyCKzRF
	vHEeaBhzpcRSvIK3nG6NHrawLzJAO+ieNUMKL9m/N5y6fImk+5Uwb3/HEGb3dRnlo0DNxuViKL/
	TWjxF9gT808fvwi8gikMjiuNbf0DbBl1Du15c8ETbQFhcJ7MBqmAKbZ7jTSGeTjvf15K0CG38kn
	hnnywHP4mI590hy5MDHVTFwuVz9ry0AZJy6izp5tRYvibq1ONNoDsNB3Vmh07MOy/rBIIaemNjl
	rOOTeHZgWQ2sDnjQvlqgjHgMSPHXAnYUsW1re8ZQPQWsyOCZhZk7YgqMscWXsX
X-Received: by 2002:a05:7300:dd03:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-389e3a12f5emr518975eec.15.1796946099445;
        Thu, 10 Dec 2026 15:41:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4ba6sm1014192eec.23.2026.12.10.15.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:39 -0800 (PST)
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
Subject: [PATCH v3 2/3] PCI: Export pci_reset_secondary_bus()
Date: Thu, 10 Dec 2026 15:41:21 -0800
Message-ID: <20261210234128.373447-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234128.373447-1-rosenp@gmail.com>
References: <20261210234128.373447-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_154140_476293_594F4507 
X-CRM114-Status: UNSURE (   8.71  )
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
index 50e8e248058a..db723b89146b 100644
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


