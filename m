Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9D6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 00:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vVftzXGG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKJf8C74
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KS4hUKMGgJ6IZamFNhP4bi8bzN/Iogxp1uJubbKbdE8=; b=vVftzXGGSDunK9
	3uJSLzzdHNqD3NsyPtqdi9UjMHzbw7NS38cESY3zZy+pFColV+jL3c0yfNiyfShXCEZ/TaccoB077
	/+hJaBVdiq1F82MyI6qavoeAgGo1lPB55qyNILQX1XuA/+bvS7tGw/ZXHT+ytXYQMv8ZT2J9N79US
	WQdJDI551ixJTKwsiNJQNvFTznui/0Grt6Z/hGmvED964G5hBqr/sjx4vn9Q2FXSAjzHjMx2rfpb3
	xdlJ7k4E6xrw1MaGa55/cHqRiS/YT1F1YrNITm0VNzwL6uQOfjiaJ8RIBdGTmDHW2A21p9sEiYuH9
	ibajtDz/SBVkJusC/DRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFiO-0000000GroA-0rtu;
	Sat, 26 Dec 2026 00:32:52 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFi4-0000000Grfg-288D
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 00:32:34 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so218636a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 16:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245150; x=1798849950; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KS4hUKMGgJ6IZamFNhP4bi8bzN/Iogxp1uJubbKbdE8=;
        b=PKJf8C74fqxRVeOjlySRrgvOv4CFOkG2MM/baoAQLrsURzoWms8NhZ+etczENpmN4v
         m8qmZhi4B/Nvp/fWZvrYNH5W2UiiFoKMLjRDdxoQrXHnSKHg7ReaJFIpPrcMY6Z6TRCI
         VswRNlzawNXB7nb0kqCiHPoG7qOPJpkdBo4ED9ac2mW7wvZY1rclGb0bhRzdi98jAH/Y
         1I0yLYkVJJBG1I3E639A+vbLPqebHHD1nwijey8AX+LfZkXpEKEBp+UCzGU8o1uJcjAB
         Ocnq+ymH8xBhvlzS/Cw/ncKrYc9q7B07/E/EQ+hyw3NkAYL/x/fXUA8I99ydDefF+8Wg
         914Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245150; x=1798849950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KS4hUKMGgJ6IZamFNhP4bi8bzN/Iogxp1uJubbKbdE8=;
        b=vkiypnIEi3b1tlJLGuGBii7llV7gq35MJ94QpfQVU61PQdYNDLxsYBqosv1aFid6e3
         hfArtUtHDIwGj8C2rCN8n5jikfrVMM8Ye2TQKRoVeCpQv7ReB9g6Zbu7DEI8zxbxK6BB
         5q1enVMpFIanPCAIPWUuvk9/fON4J0pxGzW/Agf+4pzM139EjUcNdE5dIF46oVwJpro3
         vleABTmlWi8fpBmYVFbvTFQETrx11Wu9JWipxyFzxr8RiwM99vB41bpxOly1VBbVfV7T
         /Q+a+7pJO43z2eBdLCXWJMBo0tCJrLMYnjl44EpjIHSW2SDWUZ2iXjiv8RNpUFB5kQIl
         pGQg==
X-Forwarded-Encrypted: i=1; AL+hErGV27KqSJYUlgXoLz0O2MHZ+5pKowkipFST1JYqSkQpCEXuuGObu1GPbN0SyxP/8udmKgcNz15FCNIGAY8C63Zc@lists.infradead.org
X-Gm-Message-State: AB4q+uFKfOLgIxa3oZaf0oSCu1tI3qb75a6b4oLBZXSiOMYCW9segCl3
	YRDvhoiledr54t9kL4hw8E/vaMOWoQihB0cmUgIJyWakQzu29HzVhm9/
X-Gm-Gg: AZFdTZfxQn043zZg+I3cBG4KjpF0F9hD3jskCYpefU/TWW++DketHmFKUoBpDKrGZPf
	igwPOsJnSES6rB63MxiMOKbqkkVPWX5sFhfrB5LkHo0tRBtshc71orBuO/b3PZNISbzXLErVYZf
	3vnIPLoyxPGqhh7E21EmX/yUY/3qfiivzPzDngMpbxbin4il4OHVEmvmzHKsZi9mnFlj86YZPi/
	vgy/tJSVwX/aPv+X3EcySYCRYYSpWSZ7LozO+BUccldIj3u2IiTlB1dqIxlNxU6yquL19jlHFuv
	osK6Uhf7IFI8PVIf9zNwpTADtzIubPsxbIttypd7TW/JckN9i+/xnDIGPPbFDoogxFZZdwm/uyq
	lc8VcwJI9nkmn6O+/OpQ4N/V8+I/mMT/LZ7IAVicZjWRdj4ZdvDe69h+sO19HsKbpgVU4kU9wAr
	1OCR151r8Js6t7PSllnWhM5ft4FT74z13xlCPAt3QRXiyRdnCN74UHyG+ANdHYVWSpK+l0AZ+iq
	K87bvCYnBief+SrJf5Otn5grOAu0IEboaKlvZjViXdACdXiuqrQfOJ0QDsPqNeaO5wZtKH6sOd9
	Xq5YotE9tXYGL1x3PiY/7CdkMtnrajXD3uTh1TQ41aSvia5werx0eKfZmPNJUInIvhH8CFh3Xe5
	e
X-Received: by 2002:a05:6402:364a:b0:6d4:4f99:5177 with SMTP id 4fb4d7f45d1cf-6d44fa89589mr5141172a12.38.1798245150474;
        Fri, 25 Dec 2026 16:32:30 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm3414853a12.10.2026.12.25.16.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:32:30 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Jim Quinlan <jim2101024@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Anatoliy Shulika <shulikaa@icloud.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-pci@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/2] PCI: brcmstb: Unmask the MSIs in CPU_INTR1 on BCM4908
Date: Sat, 26 Dec 2026 01:32:26 +0100
Message-ID: <20261226003226.2560732-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226003226.2560732-1-kudzo51@gmail.com>
References: <20261226003226.2560732-1-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_163232_560176_3FCCAFBF 
X-CRM114-Status: GOOD (  15.88  )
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

The PCIe core of BCM4908 has an interrupt controller of its own,
CPU_INTR1, between its interrupt blocks and its line to the GIC.
Everything in it is masked after a reset. The MSI block latches an MSI,
CPU_INTR1 shows it as pending, and the CPU does not get an interrupt.

Unmask the output of the MSI block. INTx stays masked: it would raise the
same line, and the MSI handler does not look at it.

The register and the bit are the ones that Broadcom's GPL driver for the
bcm963xx SoCs uses for CPU_INTR1.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/pci/controller/pcie-brcmstb.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/pci/controller/pcie-brcmstb.c b/drivers/pci/controller/pcie-brcmstb.c
index 99495281013d..ef8b0bd2f5f5 100644
--- a/drivers/pci/controller/pcie-brcmstb.c
+++ b/drivers/pci/controller/pcie-brcmstb.c
@@ -159,6 +159,13 @@
 #define  MSI_INT_MASK_SET		0x10
 #define  MSI_INT_MASK_CLR		0x14
 
+/*
+ * BCM4908: level-1 interrupt controller between the interrupt blocks of
+ * the PCIe core and the GIC. Everything in it is masked after a reset.
+ */
+#define PCIE_CPU_INTR1_MASK_CLR				0x940c
+#define  PCIE_CPU_INTR1_MSI				BIT(9)
+
 /* Error report registers */
 #define PCIE_OUTB_ERR_TREAT				0x6000
 #define  PCIE_OUTB_ERR_TREAT_CONFIG		0x1
@@ -946,6 +953,14 @@ static int brcm_pcie_post_setup_bcm2712(struct brcm_pcie *pcie)
 	return 0;
 }
 
+static int brcm_pcie_post_setup_bcm4908(struct brcm_pcie *pcie)
+{
+	/* INTx stays masked: the MSI handler on the same GIC line ignores it */
+	writel(PCIE_CPU_INTR1_MSI, pcie->base + PCIE_CPU_INTR1_MASK_CLR);
+
+	return 0;
+}
+
 static void add_inbound_win(struct inbound_win *b, u8 *count, u64 size,
 			    u64 cpu_addr, u64 pci_offset)
 {
@@ -1991,6 +2006,7 @@ static const struct pcie_cfg_data bcm4908_cfg = {
 	.soc_base	= BCM4908,
 	.perst_set	= brcm_pcie_perst_set_4908,
 	.bridge_sw_init_set = brcm_pcie_bridge_sw_init_set_generic,
+	.post_setup	= brcm_pcie_post_setup_bcm4908,
 	.num_inbound_wins = 3,
 	.quirks		= CFG_QUIRK_PERST_PCIE_REV_CUTOFF,
 	.flags		= CFG_FLG_HAS_UBUS_REMAP,
-- 
2.98.0


