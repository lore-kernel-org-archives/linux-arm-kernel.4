Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E74606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CLwagS1O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYy0bqn2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=; b=CLwagS1Ox8+GsxydMt67ALJhbl
	7F+WLS0O6d0WMEf5Xfo/PxQN0qfeKLqR+6AoYF4EXfSomyH/F/vAcYwXTe+IywirexdxoZMLyJWgV
	9CZXpiIhrNzf8z964MUMViD7eHFy1QQcgMN1vOYh/o46jjIwghIvm1OBsDcSTdqnEjzrHT74Yv+mP
	JSt36EjOO8xO4eKnKXKnKH4Qn0DOjs+QjWQZS44v6bZeZEYiLjHniZ88yB86wmhW4ve4FRia0WdJ9
	5i/VOtEJmZWmyKU02OL0yky6RHinuIX7CxZCsSLvrz7Vjye1GpYwAFSfbSTsh5dPtalz53bPGdiZQ
	OVpj8YsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ89l-0000000F0lL-1XXi;
	Thu, 03 Dec 2026 14:51:33 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ89h-0000000F0i2-05e8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:51:31 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so9835516b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 06:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309488; x=1796914288; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
        b=QYy0bqn2xBK5Dn5OvM5ayZINBrXKsf1SuBmQaMYVoHm17vaT2UimIS+oSxWO5oDuSR
         anTsMJhj4iH56etd8lYJ10IR2ryKJS1AP1koTJpXIaSrvAPNvqwp3OSFCCuLX2KEMzIw
         H49GfuduLXLdL9YGP9fNshBgtZLDHpyAxWn3a7zKWekcgwhREWoinPJmrzJJrgm1JgU7
         CXJwkJL94k4xd5NMFusoJ/gbhigLjbXm/u8uKiG8cKNmNHt/RCEslvgnWvrIdXULwmdi
         1Z4m5ZtX1xtOKqE0t9yLp7OllVe2IIqt+jyT/m+X6jkGibwr1UGAaGoIkpEogttaHLpc
         nmAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309488; x=1796914288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
        b=yjzsY/vjXntL/XM6XDeNinVwgWWj8nXWZbkH+L9IMwdCvxRTbXB/ep+1k/vqI1cS0t
         gsTypVtquXzdgWfKBeeYnZRn+i9eq62iiitu9U8lmKd6/rotgdMdUMGomUrv9GlTO/9q
         tMrIkZv5rfe3D10m5iDvQZyti32dQteZKDZfy5ZSy+ElnzDP2qa9Lrt67U/JJepxCTDI
         D03pFmQoIIsRWBuxzEk1QgEr4K2YW2CJTZtKl2oRH5OC09KPkASp/Ti7i+qwXixNsF7f
         I4oolbtrkr4eS6ibNaX7L3TfAOw7H8VK2w5PeAkn1pdOF2mrph8Fw7Pkz8Fq6wh2uil5
         RSBA==
X-Forwarded-Encrypted: i=1; AL+hErFfAwyE0sLcvr6qOcZub3ltqjmYZu/YwHaPj+o91nXQ6GlHk5ujIHWvWmGYTFhiot70e0ZFZbBzSIs7EMtV3i+O@lists.infradead.org
X-Gm-Message-State: APuU4Z9kD+B+ReFFGbaqYovlH7ixBeDf+FajRbtTmEN7XAaafs2HyZ6G
	Yub/tQU+9Dh/InY99Fuqpuxq/v70GHTTv8UDW8BGpabTATTDX5l1ldc=
X-Gm-Gg: AZFdTZdFCE6UOyl/fY5Dv81ckkGcUDZ477YtiKAAt6UVln45+oMfLOJwJBOtwEIaYZF
	WggsL4WweeFgfktXVfa0Hqzu//mME1xXzI1YiBnwo4WMXgqIcNNZnxa9PRj+/EAxT5iAi/jAJaV
	r6jT2sAExzZMXKz0w9Q0p9/Sxk7Pi3a/W8UByAHo0F6TgMDScN+QY3L1QmPEoEAUi9guH/7eUi3
	x2hPJCgKc58itt1stM4zsqM5HspweIuIF+7ej6GZa+LfBjmAR6lNv3L8ijcyKkzGdfFbEtyS5W2
	UUcJybsQ0gHuRuO8d52mFo7+Hr/u+SCSD3GMhfNqH1GN4RBdcKAG3tz91T3awVWSuLbIQ+3eYHP
	lh6+gUzTQg8O/NTOhING77rjugWpQGSBgbxixR8RIcQilr9P9QgyQAJDs+XT3DGGFOFRseesHAg
	D7dahcgZWGz3HZ90QK32PhK2lU8jvt3zxHKXiAKFoAz4shk/GTurUMPVR2jsl5BVk8K4wzS/L1D
	xQ+j81DE50EOcfywurZd607xeUDWzkahM1DgNKo6+22VwzQY/9SknvX7P6CKLz970Dgos38uspj
	6xzROQpG9lt6xFEzzqmNNPYqaHFXiDQ8MLM+xGE1vcuEa/XxRVGs06u8CB2B8cgbg6kQ
X-Received: by 2002:a05:6a00:8a09:b0:8dc:926f:26e8 with SMTP id d2e1a72fcca58-8dc926f339cmr2077633b3a.10.1796309487677;
        Thu, 03 Dec 2026 06:51:27 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm18114545b3a.20.2026.12.03.06.51.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 06:51:27 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v2] PCI: mt7621: Release port reset controls on host registration failure
Date: Thu,  3 Dec 2026 22:51:20 +0800
Message-ID: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_065129_745561_1AFA4DC9 
X-CRM114-Status: GOOD (  13.64  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7621_pcie_parse_port() takes an exclusive reset control for each
root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
error from mt7621_pcie_register_host() without releasing the reset
controls for the ports on pcie->ports. A subsequent probe can then
fail to acquire those controls.

Use the existing remove_resets path on host registration failure to
release the controls and return the original error.

Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Drop the change to the device tree parsing error path, as requested
  by Sergio Paracuellos.

v1: https://lore.kernel.org/r/rc-b1-20261110-vc-184-61b6257957f3@gmail.com/
Review: https://lore.kernel.org/r/CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com/

 drivers/pci/controller/pcie-mt7621.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controller/pcie-mt7621.c
index 79f973f8a605..9ee0961ef050 100644
--- a/drivers/pci/controller/pcie-mt7621.c
+++ b/drivers/pci/controller/pcie-mt7621.c
@@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 		goto remove_resets;
 	}
 
-	return mt7621_pcie_register_host(bridge);
+	err = mt7621_pcie_register_host(bridge);
+	if (err)
+		goto remove_resets;
+
+	return 0;
 
 remove_resets:
 	list_for_each_entry(port, &pcie->ports, list)

base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47

