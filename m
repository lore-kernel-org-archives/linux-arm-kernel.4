Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AB2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4R61IJ6T;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ziJLbEIc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DTzUCInnOakAm9uh2+khMum5Ejx1ocTirbxACzjov4E=; b=4R61IJ6Tm2vrCds+oYEcK026zi
	7tBb2JPRGyMQ8GK/NAWdEMqHo8ARrnSZM4yJkY5rZL+NgMuQpH9QD3ngEFhpmjtpLPC0rmbnto5mk
	gLY3R2HAirOi4r1MW96Ucj8ADsumoU8gZn6c91I+4ohpcASrHnQmjICRHNgoLXY1QkM/rPON1gfNi
	ojKUul+mywzAEpuemoD4vMdCzwczi+HdhcKTPCf9fVR879ILb1LRX2PZsdfWnshxR1f2K+mB7QYJ0
	4ncq71PAERDTPJPd9tpfAx6THg9a9zGVCu4/I7YU/saLdyeiNBFefFYe0hM1xOUBLd3ziZGkfqKtu
	ZXoNJ/9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxwK-0000000DSOU-0sRS;
	Thu, 03 Dec 2026 03:57:00 +0000
Received: from out162-62-57-210.mail.qq.com ([162.62.57.210])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxwE-0000000DSMU-3bHJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 03:56:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796270207; bh=DTzUCInnOakAm9uh2+khMum5Ejx1ocTirbxACzjov4E=;
	h=From:To:Cc:Subject:Date;
	b=ziJLbEIcKkyJfAdsCZ7ZshkL4fYQ6Y4XqM6K5TRZxpm0gvYp9Wa/1KUuTxuuBnYYn
	 iEoafyAhHSX2qs7tmCZa7TnOg2A3ex8jAqt0/bjGv1NvcPhK9lG5CCkeWxDYb9NGs0
	 FAsimXrWU93v9mQR1/a5AvWmssq1ZtmzDvfP4iDw=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id E2C3E246; Thu, 03 Dec 2026 11:56:44 +0800
X-QQ-mid: xmsmtpt1796270204td6dxxvnw
Message-ID: <tencent_ACBAB383CAF35D4851FC14E0EA5BB7649208@qq.com>
X-QQ-XMAILINFO: MXi6VldghLL7To0dYoJ3CmpLMezZGjSfmo9vAb1I0bLOlre03dC8wiVTh8FjcD
	 2nHg7qhHA2T0pmhU4U/0nt3meJbGAbj2LJOIjUdrZ1gODIY1HmgJOZPqwkx5i1vbn+DY54pnhSyR
	 frkaG2aMCssm7Xju4oMKri7HvzDnqUNxKDn3Qk3YkHxqNPWL2ZfQH+lhEdEomfRGSd0I4os/ERPx
	 LalFzM9IrUzfIOG06IU9+pLsNKJhfoYZaJRcwSYzk5QH+vRRdsJNBYT4DDEZxnbVwjSzGluJvjrV
	 NUOfsQ5yPWilxhl3JjrN60G3NFK8YDGG81xLUROUqCcUIi6fFa7NqWXd1LiP3T6cB20Q030B3gy9
	 WwPt33RVT47cb6lPh8PfguwZe7TnXIDPGe5ctjdwbBprHwsgxM1J0UACSRGBo2pr2duchtWbEnvJ
	 mF6fcgP2i5k9dvKJryjlF0K2Zgf1q+eZCxd8JpC5q6bt5jSk81Ruhz46Qk6PVzVPYkvmyiGl6WYX
	 uhzuOyjAtZj9aef7z2iVtE+aB9iSRXbwKNXcvkikAdE/xGWlh72pnPuRs1YyrxrlTkH+3E7DWK8Y
	 7plhqBMcJloBflOLJs7Qk/V7eMXzMLkxq0VWvKhz9bozc0VmK88lnDUdcKvTvPfDYy0u6H6rwbOk
	 YeDDZkEZWy2I2tvupSqh1J4ItkrJuOgMyVgv9x0nq/gbf8du8uHntvUERtAw0h6FddKH5OBAzLoa
	 yOL9pi++BO5zkqvA3nmBcqLgOZ/NovVRQ9paUoqoGi1TouFyvrEV8wiD995a0FfgxkKkuAZToPIk
	 ShysTKOgcdCZvsvNIoZxq981N5L5cMuD6NXiO9i1WgTk9H9Qflb8ROTht1ikapzrs6cd77JBCJaY
	 HcazVmUVyrBBKA/8+NmJ53mu4Dl4T4+/YR+nfvyI340vhjJhfUrlkOh+pheO8BpcE0xWhSlBXvI7
	 mnd0IS5FZqbuntBpEMxus3GErDUfH/LNvzNMoVE7mDnqV/LeFxqOgxodEshJG5we/hcV3EFf86y2
	 K5yyzUyw==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Yuwei Chen <2522445001@qq.com>
To: Hou Zhiqiang <Zhiqiang.Hou@nxp.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] PCI: mobiveil: fix device node leak in ls_g4_pcie_probe()
Date: Thu,  3 Dec 2026 11:56:43 +0800
X-OQ-MSGID: <20261203035643.2020-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_195655_436300_34184F98 
X-CRM114-Status: UNSURE (   7.98  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ls_g4_pcie_probe() calls of_parse_phandle() on "msi-parent" and uses=0D
the result only as a NULL check. The node itself is discarded, so every=0D
successful lookup leaks the reference.=0D
=0D
Drop it after the check.=0D
=0D
Fixes: d29ad70a813b ("PCI: mobiveil: Add PCIe Gen4 RC driver for Layerscape=
 SoCs")=0D
Cc: stable@vger.kernel.org=0D
Signed-off-by: Yuwei Chen <2522445001@qq.com>=0D
---=0D
 drivers/pci/controller/mobiveil/pcie-layerscape-gen4.c | 6 ++++--=0D
 1 file changed, 4 insertions(+), 2 deletions(-)=0D
=0D
diff --git a/drivers/pci/controller/mobiveil/pcie-layerscape-gen4.c b/drive=
rs/pci/controller/mobiveil/pcie-layerscape-gen4.c=0D
index 4919b27eaf44..4919b27eaf44 100644=0D
--- a/drivers/pci/controller/mobiveil/pcie-layerscape-gen4.c=0D
+++ b/drivers/pci/controller/mobiveil/pcie-layerscape-gen4.c=0D
@@ -198,13 +198,15 @@ static int __init ls_g4_pcie_probe(struct platform_de=
vice *pdev)=0D
 	struct pci_host_bridge *bridge;=0D
 	struct mobiveil_pcie *mv_pci;=0D
 	struct ls_g4_pcie *pcie;=0D
-	struct device_node *np =3D dev->of_node;=0D
+	struct device_node *np =3D dev->of_node, *msi_np;=0D
 	int ret;=0D
 =0D
-	if (!of_parse_phandle(np, "msi-parent", 0)) {=0D
+	msi_np =3D of_parse_phandle(np, "msi-parent", 0);=0D
+	if (!msi_np) {=0D
 		dev_err(dev, "Failed to find msi-parent\n");=0D
 		return -EINVAL;=0D
 	}=0D
+	of_node_put(msi_np);=0D
 =0D
 	bridge =3D devm_pci_alloc_host_bridge(dev, sizeof(*pcie));=0D
 	if (!bridge)=0D
-- =0D
2.53.0.windows.2=0D
=0D
base-commit: 3dbdc13bd4b313b3d94c0f719378a4641a39db46=0D


