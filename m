Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13655606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z+M3rppF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQR+qbkQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=h3lKYrAav2yeb5ExDpxLLdINVbW8OKQxEwnqWuTj5iw=; b=Z+M3rppFSf+l7YYoXKthieyVQ/
	JxLXyv7ACppcfeFmymTSjDn/fKh4pm0FSxDJf4ssdtQHUJmC8pHPreebD20Oe6a36NJtA5mcB4RzO
	Ke3DlxsNWbES2WjDGUleV3pM8zFU2bufNMp9092yHi4bTHPu9VH19bpJ+4yJ5a8slJ5rWXk6gIC/k
	iRb4z4lL14ksYz3h94IiKLOdoqj1TXN+6jzsCq7kB59KvbYyWuB89PcU1y+uj/0D/p5zvZCZVxoMH
	SjoojHeq2t67vHs0yOv2MBr+PI7pEaxpNHDGQVp9slG+GHjNK9wgb0OOCb29+79yKD3W6UyqlW/Dj
	eydVh/jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZPC-00000002qU2-48cj;
	Fri, 18 Dec 2026 14:57:58 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZP9-00000002qTK-12HY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:57:56 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so595991a91.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605874; x=1798210674; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h3lKYrAav2yeb5ExDpxLLdINVbW8OKQxEwnqWuTj5iw=;
        b=hQR+qbkQE255Y3awzogFtW3/1VJoi702RvUpQaPlrKcOFK/GRWhCmwWqH79h+wiA1Z
         Vc2mchw5eAPertd/kgWF5YI1H+n+8OlitGVp6cL8z9jTyHey1QSOs6DPZcdpkjRAYkH2
         rFMXqk8WFI9h9SimYDmgZVeduLrrpvpdu4EIrUaDaH/UHWcH2Pac84Ugj41MgSVAy3gC
         50qzqcGtXRPDRhI80vWlY6DITMbtm3pvRzP3QT5jjQNRIykn9Ku7pMpnOeq5BOL4yH+3
         Rjc2pIATe1S5GFNvgiAlv2bunL/IVsQnvmkWES6o7gxkHfesQvAZgwDibpoFLlPssJ96
         szsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605874; x=1798210674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h3lKYrAav2yeb5ExDpxLLdINVbW8OKQxEwnqWuTj5iw=;
        b=HoSWyywGMv27hbDVOndlmDsRFMLctkCsptyd5lzrpkZVV23zZFAS1aR+lzkM9N5m+O
         vmNnNkPCZD76hhhKtaV0tIuZ5l6YW/9KRqzqFgSR5Plk+OzkRgeGPWFHDrMt1eHQXgFZ
         1vpM4bfpuDpG5JNGHM1q3V+25rqRqGn+375xkih+pETtDby7/wd9wxnviQVftzmXT79g
         mQWdItFGrHShn8hUEZmIHo1VddbBGJtypBBXDPvLtTBlnsNw3fMrLS7eAugfMQUQLR0f
         7mNd068Ig2dVUQFAARU0uK++fzZ9d1Vip4xlSxdQCye9S96cjMN9jNjYtHtKYM4Jx8eN
         M1XQ==
X-Forwarded-Encrypted: i=1; AL+hErEt2F7XPXHKQg4qIiP9iCyWHsNZvs1P8b9vw8eQA7jE3opw1UhXmy1vDm30QL4u1sP+Mcvysp1KS0+aVjC8yiom@lists.infradead.org
X-Gm-Message-State: AB4q+uFI0eYe098Mn1LEXqupJ0uoDO1pB2wZ3lwfs7m+YWcjPwFuz151
	k7CXnZPgm/F/q2oZVXkrz+HN7UVPRS8GTjBMnWKYo8hW5I1e7RQ/4qEk
X-Gm-Gg: AZFdTZfqYKqMBpw31KMzjldKNTxSSLekQXdF557qXC0h2eqz2O/JWBOtKi9m5I4am7p
	H0ao2andqA6qnSGZvNzVOCzOCl6jAtAoXZvUwJ4Zci4a/jt3wZ0NMe9s4PwWQ0U2WgedIgqNeU+
	HKjoQR8+VljgKs2gP4XDzGmuJTWKpNDJceyeQgAnXtYW2TEmuZVsLJfZzdVkL7VfrbHsyFVu3Lk
	N7Zg9aCd9JLJKfTCYfqTJslYUb1bhFnrcLIvJcoF5ef2AmlXZHE52FJgknC3/b4K0J3ypL1AKa6
	Z2wV4Dp2TYUykP2CaY0IjpZMc/RjNCohMDG0LBO3wxCUnIIh+jytGrNdrBA8myG/fEI4L8qjU2R
	Y+rA87jJOzeysMvl/JARxhcN5BuAe1BG5pum9wihGsyvtbbkYqmmOdPBJniAI9Av1y5ogL7zCh9
	XKBz26tfu7DQ4FvJ4nUoaQBzjLZOtlojbbVodTaFAipPnD2WRTUof8nQ2v0pCetywi+5koxzQCk
	BVHykp+L34TI4YDdJE8gZkLwWcAMtnq+Xeqp6K4La8iHo5jf4AoFOJqV9lFZiDYjaJ+58PbwJMS
	lMWO0G1MraZHMhUZxSwm8oNkkSid8672WQ24RTA4v3BMQ5QnVL99+XrXliHt5fnIcD9D112y79D
	oYKfaMO8VhHGOeNx8jx4AhmuSLqPFXEpOGDXu6PlrWf5uFV1cXE/VdPMZ5X6S/2m5
X-Received: by 2002:a17:90b:1a82:b0:3a9:79b4:d85 with SMTP id 98e67ed59e1d1-3b9a65c51c4mr73068a91.32.1797605873635;
        Fri, 18 Dec 2026 06:57:53 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-19df-e520-541d-525d-362e.dynamic-ip6.hinet.net. [2001:b011:2019:19df:e520:541d:525d:362e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f01bef44e6sm9555382b3a.9.2026.12.18.06.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:57:53 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] PCI: j721e: Fix runtime PM usage counter underflow in ctrl_init
Date: Fri, 18 Dec 2026 22:57:47 +0800
Message-Id: <20261218145747.13760-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_065755_283008_3E7A9E50 
X-CRM114-Status: GOOD (  11.09  )
X-Spam-Score: -1.9 (-)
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

j721e_pcie_ctrl_init() drops the runtime PM reference before programming
the strap settings and takes it back afterwards. The error paths in
between return without retaking it, so the caller's put underflows the
usage counter.

Retake the reference on these error paths.

Fixes: f842d3313ba1 ("PCI: j721e: Fix programming sequence of "strap" settings")
Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/pci/controller/cadence/pci-j721e.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d41..78bfd5f843f32 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -302,25 +302,25 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	ret = pm_runtime_put_sync(dev);
 	if (ret < 0) {
 		dev_err(dev, "Failed to power off PCIe Controller\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = j721e_pcie_set_mode(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set pci mode\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = j721e_pcie_set_link_speed(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set link speed\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = j721e_pcie_set_lane_count(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set num-lanes\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = pm_runtime_get_sync(dev);
@@ -336,6 +336,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 		return 0;
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
+
+err_get:
+	pm_runtime_get_noresume(dev);
+	return ret;
 }
 
 static int cdns_ti_pcie_config_read(struct pci_bus *bus, unsigned int devfn,
-- 
2.34.1


