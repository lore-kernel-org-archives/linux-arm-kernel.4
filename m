Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00600606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QrA4VMx7;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KjFbJbz4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=; b=QrA4VMx7IO5YWzyn9d/ICIAI5l
	fpC8jCVQoQjdcLpDh9qsWtpiL7C3fJDDywbUSIm0n1Z4flsmpCuD9MRNMUYUZ8BKCmKggvo3tv1or
	vfADFjjfrQKma/z6KMrXkV3vbMx+gMe1ihNcCWXVY7niQcasxhU1GFk/e/rHuaKKnzFOlxESbbknr
	VrTBKqprfVIBELNkidL3H5vKJsMpKaS012FB5Hwd6fSbYdIFfJdlWr7bBfJeOg+ruumgSjpbFrG+j
	fq1ZfmXJjbCiUE4MaYZlfbRmSk/FAoIOj3JiuZOq+VpxAoPopstk/NlcTJ80vPGDR7/pwTrulWdr2
	iOY7Zgfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAR2-0000000FQAQ-3inO;
	Thu, 03 Dec 2026 17:17:32 +0000
Received: from mail-oo1-xc46.google.com ([2607:f8b0:4864:20::c46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAR1-0000000FQ8b-069R
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:17:32 +0000
Received: by mail-oo1-xc46.google.com with SMTP id 006d021491bc7-7170f8d912aso13981316eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318249; x=1796923049; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
        b=KjFbJbz4bRyJUOs+u3CXmjQQZoE/iDILAe0TLJxlZoLy5uuC+cOm/GrcdsMhVfbG8C
         ooL0ZtJtBxxQVwx2tXjYoPMSgG2Y/tpcQe0JlfL6w06sZ/XVQJS/Y+bqCo+roqFHLpFM
         Un9SvgKm3JYsF0pIX/wD5ToTsMS+j+xYWwqA+/v2auSK0jL1ajKq0t+mR4jI3+AGhmiY
         ENtGlvC6g6z4l6fAbjr+TXNrBoY1T03FRHUYdzsNJVCqrnX0/JicEAVXdkW3VGz4JX3g
         g4WThfiUK58AEaK+OalG7ytY9t006gZ7Gw802Px6yxczYnJ7Y6Mfznq2YJVt6t21shiw
         LZyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318249; x=1796923049;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
        b=mAnOTzbHNdcQRPnFT14tAEY0UJkXqW4DDjD6Vp+XZuTV2KzS+Awa/ac2ipY6447K3T
         8ZbkC4lHdmabLZXs+tVsQwBg/3qxy02wYP50grDEdZ6ZfSNvuDsVP+LkFyU63L6Umur7
         CP/IyOu6YmOZCq8yHPsQ2GmI8dRq92laVQC0UxxesEMwK/WEjq8mQR8ZAZg7EuxWOG/8
         HrUU1YpCDaeir/fkKIFSIYPZcz3lFaPIk98XP1H+lcGCQJ7p6o3G8iT2YydE+rFd8i3b
         QiNZr5I5H7bx6Vmrkir8W6YTnXYf5fOtPqDr8LZ2YvgULo9nvvzSHHe0wXLuXha/k+68
         JUEA==
X-Forwarded-Encrypted: i=1; AL+hErEIsjnxCqpqs8qLiyF4zxM3NpvuaW7QRWaGUQqWR0bukl0T8HUFC2Fix0A263ruMFOBqeVfbHQl4qqyeZWRW8f5@lists.infradead.org
X-Gm-Message-State: APuU4Z+A2VqexLIesX+arifmQYBi5+pmP0C6oZ65aDqALAwC99tXatIr
	Z+LOV6x1dA+82tWszfSCyc2TB8K13JMok8W7OWEwAIFg50Snh9KQq7/ENIL99RpMuhh9KD+WXu6
	Top6bY6JeNA==
X-Received: from otbek7.prod.google.com ([2002:a05:6830:7107:b0:826:a87e:af1b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:441a:b0:71a:f498:3048
 with SMTP id 006d021491bc7-71b394384c4mr34060941eaf.25.1796318249042; Thu, 03
 Dec 2026 09:17:29 -0800 (PST)
Date: Thu,  3 Dec 2026 09:16:41 -0800
In-Reply-To: <20261203171642.440891-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203171642.440891-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171642.440891-3-irogers@google.com>
Subject: [PATCH 2/2] PCI: endpoint: Set .owner = THIS_MODULE in remaining pci_epc_ops
From: Ian Rogers <irogers@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-pci@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, Jingoo Han <jingoohan1@gmail.com>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, 
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Shawn Lin <shawn.lin@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091731_060085_7DAFE775 
X-CRM114-Status: GOOD (  10.92  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcie-designware-ep, pcie-rcar-ep, and pcie-rockchip-ep are currently
bool Kconfig options (where THIS_MODULE is NULL), so omitting .owner in
their struct pci_epc_ops definitions does not affect runtime module
reference counting today.

Initialize .owner = THIS_MODULE in all three for consistency across all
struct pci_epc_ops definitions and to prepare for annotating
pci_epc_ops::owner with Clang's require_explicit_initialization
attribute.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 2 ++
 drivers/pci/controller/pcie-rcar-ep.c           | 2 ++
 drivers/pci/controller/pcie-rockchip-ep.c       | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index e6060bb0bbbd..d5223597b5c9 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -8,6 +8,7 @@
 
 #include <linux/align.h>
 #include <linux/bitfield.h>
+#include <linux/module.h>
 #include <linux/of.h>
 #include <linux/overflow.h>
 #include <linux/platform_device.h>
@@ -949,6 +950,7 @@ static const struct pci_epc_ops epc_ops = {
 	.get_features		= dw_pcie_ep_get_features,
 	.get_aux_resources_count	= dw_pcie_ep_get_aux_resources_count,
 	.get_aux_resources	= dw_pcie_ep_get_aux_resources,
+	.owner			= THIS_MODULE,
 };
 
 /**
diff --git a/drivers/pci/controller/pcie-rcar-ep.c b/drivers/pci/controller/pcie-rcar-ep.c
index e33c66caa1a6..b9df4699178c 100644
--- a/drivers/pci/controller/pcie-rcar-ep.c
+++ b/drivers/pci/controller/pcie-rcar-ep.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/pci.h>
@@ -463,6 +464,7 @@ static const struct pci_epc_ops rcar_pcie_epc_ops = {
 	.start		= rcar_pcie_ep_start,
 	.stop		= rcar_pcie_ep_stop,
 	.get_features	= rcar_pcie_ep_get_features,
+	.owner		= THIS_MODULE,
 };
 
 static const struct of_device_id rcar_pcie_ep_of_match[] = {
diff --git a/drivers/pci/controller/pcie-rockchip-ep.c b/drivers/pci/controller/pcie-rockchip-ep.c
index a20536d50c9c..4a6c9dfeab83 100644
--- a/drivers/pci/controller/pcie-rockchip-ep.c
+++ b/drivers/pci/controller/pcie-rockchip-ep.c
@@ -14,6 +14,7 @@
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/irq.h>
+#include <linux/module.h>
 #include <linux/of.h>
 #include <linux/pci-epc.h>
 #include <linux/platform_device.h>
@@ -704,6 +705,7 @@ static const struct pci_epc_ops rockchip_pcie_epc_ops = {
 	.start		= rockchip_pcie_ep_start,
 	.stop		= rockchip_pcie_ep_stop,
 	.get_features	= rockchip_pcie_ep_get_features,
+	.owner		= THIS_MODULE,
 };
 
 static int rockchip_pcie_ep_get_resources(struct rockchip_pcie *rockchip,
-- 
2.56.1.839.g22a8290db9-goog


