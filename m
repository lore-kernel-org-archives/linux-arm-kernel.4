Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD61606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 23:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zXeBcBxO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLiZ/qfH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Vrt940AP9V/rLzElVpIuFdOctQq4WDO08nclKsflNpo=; b=zXeBcBxOt8YK2JxbplxTMJVNET
	pEf7mldK8TLWHHXaqgV5TTl8TOkOWCt3AHXcstPDiK711VAwKCJDXVCpkK6vV+13Yfu7pYXi0Is4M
	FX4Vh3kVZtnm7slWATGyWmo3jiriO898V+R/0ZF8DWxqTbRT6qrTH8hf77skNK6X8Wv8N6cqdqcWQ
	Yp9ZcycdqvhodQBO9BLvXCBwVaqjLEtAU8LuTUqAjncB5XAfEQ1L7SDjzeVbqDPBch93u9rcUkGRA
	+9QVQc2pjDaHjSI779s4nKGHIlDzgFDP3ttb+bYb35n6a9AfZrTah0J7tjbaBCjux59iSABreYl2m
	01KZ4sDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdyd0-0000000FLPu-2LBU;
	Wed, 16 Dec 2026 23:41:46 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdycy-0000000FLPX-0JUc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 23:41:45 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso1140585ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 15:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797464503; x=1798069303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vrt940AP9V/rLzElVpIuFdOctQq4WDO08nclKsflNpo=;
        b=XLiZ/qfHmL6Iq9c2yy/AcFHiD7eJJqCJSHps6qMb1m1oHr9jNO9x0/6yYU9dp54Du3
         JAG/V2ih1fcfB0WNT48SOwjVRxWvXxKOlZXO7wJq2mijXcumT279bNIdogJ9hrnjjxq/
         uMD6ILttwz4hkYiCIMazbTT0FxPCJoQGUZhatpj6elUTEQcPz8+DKEqJZYTL4IObpw21
         EOBcDzWZ8w7MvzaiTAGVLp6wUt6dzHfhN2+UfeqTVBsPD+yPQZZZOoXIzi4jJ4RdzRWm
         vUx1IeVNfKOhQfC6lZsFI7f8JYmst8bge2IYWQgQX6Fhv7RnDJXA/Lhu8DSM1E+36rXp
         yiCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464503; x=1798069303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vrt940AP9V/rLzElVpIuFdOctQq4WDO08nclKsflNpo=;
        b=TUlW8LQvCKCFpJeurn10mcDYA1uUB1VVtxwhG2QVvR4NQy6hweVcwjB65Zdy7p7lUP
         M5td/eI5ka+cjNM1cbeQ0CUuPlmvPOv8cE5yLqs9uJpS85LjHKwu4rmZCWQgp0z0zIm2
         D3HaGHuo2i6B+si4550MT8VV5x7+vpj9Ra19bIMHGMxefQB3YCVa0Y1U1g1/1B4+vaWN
         qDEoCHw3acdJxE/A8n06oiN8YMB2V1Q2XWhWWUPAKiM0pRpF18qrn2ZBjvDKsS4QBepL
         u15NY3D6Em/pNsBNR424tiSA1nrhPaatai+euc3mo4ptGrRQuFUL7gzMZhsvyg/PVzUL
         MEtg==
X-Forwarded-Encrypted: i=1; AL+hErFhRouLzr9pQnTJQsMdPUSScQlSjOLcZVY9knHn+lLKsWYKQgAc3j8idr7XTOEw1k9w327yAziE8lpRPq/vJVIZ@lists.infradead.org
X-Gm-Message-State: AB4q+uF6OEWHN08N+zO5s0Lf4NQ/MT20k0JYL7rKXqQx1Io3MvVpWMtP
	OBjPL7zf7dxoN0NRbYu0lvBNx/gD+7X0mhCtRyhUCe8k3nq/mAHe5SeE
X-Gm-Gg: AZFdTZcEXdno9z096XOf6Ydm4eiac5NYfY0seIOAA4JKHtMkb2j6MAlPbd4i265jPWn
	PhHwITczXb4Np11B0uj9bhKLkDnmsoyrk8SW6qTFMPpjwhit2jy8smN5IFpkqt5avHobf/K6c1C
	rL1V+Bm0f0/2FkJR4G657uHrODmux/fYArGksrTBIKu4lWYVDIK7iZTFGsrJaSrWibiHYF9ofQ1
	JLbsUm9UpMuBPg6qrWzX5Pp1PtXfzenDe43GFI/GammjO+NlNGV56KoeL3UtyNHIuygu5Qf2gBN
	MnN22/Uqmreq8e/wBUJxskMFFKhx5C4B2g236fTc3EI3eDB81st7rEY78GxjQTKZKLnedcJgk3p
	XMcAZyJv5DAOeA2Ugrfz8e3WVU6VLcuChfdFK5awtUyZmN5hSpm1FFcoBGRhxmoq8i+EDIoE9n/
	19kG8rKdXa13VSwag8GtyrFw17rcD42w4s+sqWb3nAfBso84YDTmgCBIGkg6WNcIs4a3ZTeoUtO
	fd5Ot8IU0Z39RLZpY5DHpVCGYOk+zksQDdnvd01RERJ/09M2aH9Q0T0fJ/xJjYLJ09Inm1Gdtzf
	lL7O2exxoMlfsy9RA169h3vceoKQheeZB4+5IW0PCoub+40AgY4YQE4SaoIkPMXwAbBbh/cK7Go
	OcgfOvKW9jPhmBrkWA6XQocdOZyc8WNITuye03g6OpTO7/62sblmc/NvmEwncqj9rMsbhlwwq2Y
	kLl8q3gKcspjSENy18LSYW142/5kk13WR0eBiUc8TknEHSGu+tktZU1GhslF8=
X-Received: by 2002:a17:903:41c3:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f53b4351d2mr11099375ad.12.1797464502782;
        Wed, 16 Dec 2026 15:41:42 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56039sm55920055ad.27.2026.12.16.15.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:41:41 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4] PCI: mvebu: Assert PERST# during Secondary Bus Reset
Date: Wed, 16 Dec 2026 15:41:35 -0800
Message-ID: <20261216234135.270591-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_154144_170157_F5FED8F2 
X-CRM114-Status: GOOD (  16.46  )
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

A Secondary Bus Reset of a Root Port makes the emulated bridge put the
link in hot reset (PCIE_CTRL_MASTER_HOT_RESET). Some devices don't reset
fully on a hot reset: the Marvell 88W8864 and 88W8964 Wi-Fi chips only
return to their boot ROM on PERST# or power-on, so once their firmware
has run, the driver can't be bound to them again until the board is
rebooted. A "bus" reset is the only reset method these devices have.

When the port has a reset GPIO, also assert PERST# for as long as
PCI_BRIDGE_CTL_BUS_RESET is set. pci_reset_secondary_bus() holds the
bit for 2 ms, more than the 100 us PERST# minimum (Tperst), and
pci_bridge_wait_for_secondary_bus() then waits for the device to come
back, as after any bus reset.

Config writes run under pci_lock, a raw spinlock, so do this only when
the reset GPIO can't sleep. Ports with a GPIO that can sleep, or with no
reset GPIO at all, keep the hot reset alone.

Tested on a Linksys WRT3200ACM (two 88W8964 radios, PERST# on MPP45 and
MPP46) by unbinding mwlwifi, resetting the device through sysfs (its only
reset method is "bus") and binding mwlwifi again: without this patch the
driver times out waiting for the boot ROM every time, with it the
firmware loads again every time on either radio.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
Changes in v4:
- Drop the core patches ("PCI: Save Root Port state before resetting it
  with reset_root_port()" and "PCI: Export pci_reset_secondary_bus()"):
  instead of implementing reset_root_port(), drive PERST# from the
  emulated bridge's Secondary Bus Reset bit, since PERST# resets the
  device below the port rather than the port itself (Bjorn).
- Only use reset GPIOs that can't sleep, as config writes hold pci_lock.
- v3: https://lore.kernel.org/linux-pci/20261210234128.373447-1-rosenp@gmail.com

 drivers/pci/controller/pci-mvebu.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pci-mvebu.c b/drivers/pci/controller/pci-mvebu.c
index 4e9544d61622..b08c1aa42b12 100644
--- a/drivers/pci/controller/pci-mvebu.c
+++ b/drivers/pci/controller/pci-mvebu.c
@@ -775,12 +775,23 @@ mvebu_pci_bridge_emul_base_conf_write(struct pci_bridge_emul *bridge,
 
 	case PCI_INTERRUPT_LINE:
 		if (mask & (PCI_BRIDGE_CTL_BUS_RESET << 16)) {
+			bool reset = new & (PCI_BRIDGE_CTL_BUS_RESET << 16);
 			u32 ctrl = mvebu_readl(port, PCIE_CTRL_OFF);
-			if (new & (PCI_BRIDGE_CTL_BUS_RESET << 16))
+
+			if (reset)
 				ctrl |= PCIE_CTRL_MASTER_HOT_RESET;
 			else
 				ctrl &= ~PCIE_CTRL_MASTER_HOT_RESET;
 			mvebu_writel(port, ctrl, PCIE_CTRL_OFF);
+
+			/*
+			 * Some devices only fully reset on PERST#, so hold it
+			 * for as long as the Secondary Bus Reset is set. Config
+			 * writes run under pci_lock, so only a reset GPIO that
+			 * can't sleep is usable here.
+			 */
+			if (port->reset_gpio && !gpiod_cansleep(port->reset_gpio))
+				gpiod_set_value(port->reset_gpio, reset);
 		}
 		break;
 
-- 
2.56.1


