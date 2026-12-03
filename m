Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DC5606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 10:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H9XHF/VR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3uM+ekF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=; b=H9XHF/VRIru048G+0kO6+qYSCp
	9nVBnkbku1z0Aj1jBNSqfUI0xsb68bfBic9Hjo5RyQh8WG9elB9bWctCWEeLCosp2Ytp9p43Xj4az
	fdgWswme36OhuSS9T7tWcLCaa5IUN2JRPszzx4h2ZoKdfzN5QWDJ8hDQ5nJwZxkVQzLLkF6N2PSn6
	b0l7Tlrzbyjdi09QhGAizLXkdvLezIYGhEi0w6zM0BhnFlFqQJzoWOHpcIMwTnCikDAzO95Hp0n8C
	IPFKLdeL5587kvNucybCmGikgNA/956Z/nAio9sklKOeMcbDK9/vJ2aW8hMQOQ3WMd+RXa3PBwqBB
	3eSjLBXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4H5-0000000ECAQ-0qp9;
	Thu, 03 Dec 2026 10:42:51 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4H1-0000000EC91-0yco
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 10:42:49 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso5960215ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 02:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294566; x=1796899366; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
        b=I3uM+ekFPGuaVzwc/Y/QV1BA4gzZrLZ/16Nqjqsu/C+ku1++r4Yk+Xzw+uLYjn/cpG
         In+9Q9CLvJmSWKzr6Bgqwd5LgX8OEdENfULJ5UQTkHmfW3YBOVI+NFLQVUctOX4x/t6L
         FOklDnB+CaBL6u4rke9FVMLUzBz9oOmUnNUInQ+bcOMTeSyObUPqdx96P9FK3LeL539u
         gY/HxnWN0iq/pgioE/yLi1gAT4XWzCQx+wboELmZG2fCbv8Mt2mosAXSYgjex8COEn7k
         JJ5g8TtcxivWiDCL3fLOI2dhXt2aQBIcMhLWQyZw37UwIO3zmd45nk4sXpvCSHj78d/m
         az4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294566; x=1796899366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
        b=RtdzQF92uFEUnhpxVx6H1aSs7M3nOMwql3YKbM9TQ7ft/rCj1W3yNFyQ1S+QU/+VVW
         ySLA+q3DooGzPVypyEjFSNhloPoxx5uv5qh+JyGLVNqhNwX0oCWaN8h1LJF2lLgzfx8B
         Y78e0ZeI9/5b6IWYBdT9qEhUDBWiLpaxK7SJjQvqqP8ipQqQjxuUJmGTXoPgAUrqkOZu
         nt3UqLsslt+qL0xJTnmtPCPCH/GMh8BSnbfACqg6NSABTThZ71EtrOcd16k0FQp9NeCi
         Cv7Rd5RYtv0pQk7zPVXxA8gMrtwvHz2ThKoSMqrxd1ebGOFJsQ6BZW0PH6gVuLeEj/Dx
         eeqA==
X-Forwarded-Encrypted: i=1; AL+hErHqT81WAiMxP60TSwkJ9vJgVrr21A48fmC/1dLViWhwSkt/UfVOZ8UvRnUjN1yLZuUDUQrE0CDYnw57sUTlVGA3@lists.infradead.org
X-Gm-Message-State: APuU4Z/wDZGx2OfX5xsfoY1DdUARcTxQfv/iDQizNJ3+PqEpJjMNx41j
	5k//GuaYX0bNn9Y7UsZAbvPj3Xow/9oMiB3ZVGldRmr9bKMSrim4Sxk=
X-Gm-Gg: AZFdTZfg5YO5nRysnQvJLm2SOnJType6G0cUC20PttIRDvm4ZsX/I4tDB2imxn05EEN
	2ZiN8ExHUQ8p5ncSwJmKTbnhgNcRj+8P9CtKDWzZMcfF/rs3W7zrY2GaNqOxknVblaCw/4eIXZX
	EiktTEIm7TaQqd2DR/ODD2soI9RD4XmjEaubAZEges8N1iA4vwz6H/LCNueTxm4HrcfFUWDN/+L
	8/03Z2AscNFfQ1mZsEvvMUJbLzybSzlUHos6pA+H0sSPXOVcQoCdnxdvhyx+tGyMBtX6liFRnoy
	thez0FINUO2oaN6XKPA2GebGitnaRw5G6dTsnx8wukdYzti4pORYvgXMtMcs8Fl/dcJ9pNrAlG3
	j7aqxLdsPOrBw7qoX5T8TSPVzLHBOpf9ihU8gSy4LQmVUD6UIuvMlmxWIJTFj599ybmJDzpH0bB
	uVfd+QHR5Ir5unofGUlXp3QAslJT9em7ZfI+3CAuF5Fwrorvm/3iXYPPzncxEhLgO4CoemaCQ88
	uEA4g9lvbuV5JWGB2frbExl0mhtB/AS5gcUe0j2AXpHGjts/EsjXK97Q4ExErIBcQPO/0qX7s0/
	4FP/izx2FU4RKqLur41v2/N//xfCtjtHetdCR74tMkk9y4Sio73GdAwXBmY3SORbvZV4
X-Received: by 2002:a17:902:f685:b0:2f1:3f2a:d2a8 with SMTP id d9443c01a7336-2f1970dbf05mr13669135ad.29.1796294565957;
        Thu, 03 Dec 2026 02:42:45 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm60132705ad.36.2026.12.03.02.42.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 02:42:45 -0800 (PST)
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
Subject: [PATCH] PCI: mt7621: Release port reset controls on probe failure
Date: Thu,  3 Dec 2026 18:42:38 +0800
Message-ID: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_024247_279047_4F1D201A 
X-CRM114-Status: GOOD (  15.11  )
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
root port and adds the port to pcie->ports. If a later port then fails
to parse, for instance because its PHY or reset GPIO returns
-EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
controls of the ports already on the list. A failure of
mt7621_pcie_register_host() returns without putting them as well.

On the next probe attempt, of_reset_control_get_exclusive() for an
earlier port finds its reset control still acquired, warns and returns
-EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, so
probe continues with an error pointer as that port's reset control, and
the later assert and deassert calls warn and fail.

Jump to remove_resets in both cases, as the mt7621_pcie_enable_ports()
failure path already does.

Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on linux-next next-20261109 (630059a5a632).
Compile-tested: arm64, GCC 14.2.0, W=1, CONFIG_PCIE_MT7621=y, COMPILE_TEST=y; baseline and patched pcie-mt7621.o, no new warnings.
No hardware or runtime test was performed.
Hit when a later root port's PHY or reset GPIO defers (or its DT node is malformed) after an earlier port took its reset, or when pci_host_probe() fails.

Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak on PHY initialization failure" (now in linux-next as db7c929526a3), which covers the mt7621_pcie_init_ports() path; this patch applies on top of it (checked against next-20261111).

 drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controller/pcie-mt7621.c
index 79f973f8a605..2e5f42cbefb0 100644
--- a/drivers/pci/controller/pcie-mt7621.c
+++ b/drivers/pci/controller/pcie-mt7621.c
@@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 	err = mt7621_pcie_parse_dt(pcie);
 	if (err) {
 		dev_err(dev, "parsing DT failed\n");
-		return err;
+		goto remove_resets;
 	}
 
 	err = mt7621_pcie_init_ports(pcie);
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

