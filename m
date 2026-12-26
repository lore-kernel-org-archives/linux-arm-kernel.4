Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09909606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XaS+soSF;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T3itsZZH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=; b=XaS+soSF4OGrsX1NLbP1vxLw5P
	v0+i5bEj2wfwOJ8nd+h+ZRNrsMtsqqYJay6TGsib8A1c5cXCE9X1R90IBcnoBO0NY93NAfU9PZEAe
	K0NMWXb7hTuUw8eUTowl6y2MWMWr2ilZEb7kGcGXL3xVZn1ZQPw3lIXGW3sOPRV+7xZVZiJwJ+ziM
	ccpzv3dSfTgRniY0wABXuqPUKBBJz2WyyoGQn3Hg0C0w5q0ctBPYAgsmwoFQnX96MyRQri3qUmq9W
	0AvBBfSM1aK3n4yQJCGsIkUCK4PA9SYhb5ZprWb3gL70g51ki2cHOpcOHesXUMXG/2vGWwPL1F+1d
	Hf13813g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzl-0000000H9Ch-1GfP;
	Sat, 26 Dec 2026 08:19:17 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzg-0000000H99S-3rcO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:15 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso4230910a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273150; x=1798877950; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=;
        b=T3itsZZHBJ89PsZ39REpo16dB4VN3KwFh+j/AHqh0ty6Yf/BLc8iQYSA8QKEu/9Mz1
         nthJWCTwOIe/F2Nk3fWG5n8zPfu0KMlc1FlW7s6eh5wgKEswikFObxNRRdATxvLJEYR9
         XP7ktPspPAmomDWUMBJ7cLMQYpgIPe3AOBtZjnAuvpibkv84PZ1Ci5mOTuLolaW52Bt/
         c1acyKuTD2O/aMw4brJkSgeppVdLXnRjLAJrVXQZGXDymc/f1+kJu3U4T2pMnvrWamuq
         oBGOy7AQ0piEqRIr4Bo/FMNb6oacYNefh/PSkdtyzhJzWXLea2xnDNHA1swz2IFyz/H1
         RAlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273150; x=1798877950;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=;
        b=C949IIosZCnv7BqV1Rf5AjhxQAlsHbFMiRBiNwOGo84fsLyakujIt+6PboFvjitY0J
         ZHkyL765hlbMbSxfpSVGnh7Ewz/eHbQGld0Fkg0UslFeDJ0tzwY0gLa+O/ajqluKO8cG
         hYJ4aneDuCn6trFBeJXsnL2vKbqmkdnEdJn5law3ateFdTlqgJCzWQP0uNiiiPN3pbpR
         FIjEe0BY+PCEo42AkVk57Xv+luAnPoM0D96KOzoowdZwlpsubXlUUHqzgX0UDqCajlCu
         M6ddcV8DOoY+wXwp5PoA2lmDPqAG0AuXPI8/KTnLR8TAuoryp9GR2AzBh4g8uVKSD47/
         xo1A==
X-Forwarded-Encrypted: i=1; AL+hErE81JpeZXkig0qKa+hjdMbIr8RnnezSGUFPNups+knbEMswNvU/Gi8b9ZEnSjcSofSdPWvr2NxKO7aWs1nnd2KN@lists.infradead.org
X-Gm-Message-State: AB4q+uG9VBL2Onby4s0mawAGrXc0i4EEgKPhFy7p1iZA4bFQ4XRvNtr6
	EIe/QDZH3ZQNKrX9vhrnKjXHm3JYEsuUSYjaTAf8bVKVcgVRj1/xn5jjVAWGgzfzEF0=
X-Gm-Gg: AZFdTZfQrdS5t6myq5RC7bcs5G5KkZIzvDW0vd5/l37pxE3KRslTHoYmznYqYYc/qG3
	F+S8sbvy/pANlRLW9iEBe7jg3/LcCIVXGHeky8VGrxwg0qhod46Ld0L6Hth5msxEZ7fp0cA5DAD
	m+d1QYrF8FLVPsHJhwvI817bJfEk+W+FGRVfR31SAc19DnBNdKzeW9u3+eInnVIqh+fzkh6nD95
	3EgAr5IQuXhcpVDmJi5LbW3zBgrdVmUOzzJEO1oTFbHx1m9iykuiDIxST0HMUZxZp08pt0fLJPT
	pstlb9ZF0vj4xe8v+mjubOdNWNIvYANl7Y/cEgP4HbfDJOlh2y7dEOgxYdla0DfwWN2GuhePDEe
	3Wthf8MPWRok61acRhf/NVIyXbS/T9EmzkoV9DCYvtDxYBZ+x0pMdPhc+boM1njH0nbgbWPsAkD
	fkJW9biwisT363MN7sgZIcWDOi9un15QBsg3J6qqXE+lL5Ub6gpjh8QnXKonHIc1XNTy2y4lhIH
	4VML4fIv/z4p4Q0zyclt8lEvQoHRD7zW2hhqFzYEb/LiJckGFIUSLUQs0WckH8fkQEFcTII7pJa
	3KNFpywHXX1pnbcap9G90WfXNY231Me9Z0lKCY9pfOe6jBKAepVOXU+B2MICG+2WdiZVyx4pGJU
	ipfluTVSdfsraiEnhcV09QqzAHjko0tAZFpW1Xk7B
X-Received: by 2002:a05:6402:1d49:b0:6d2:5ae6:fad2 with SMTP id 4fb4d7f45d1cf-6d300745bd1mr6848786a12.35.1798273149240;
        Sat, 26 Dec 2026 00:19:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 00/15] scsi: ufs: add Tensor G5 (Laguna) UFS support
Date: Sat, 26 Dec 2026 08:18:58 +0000
Message-Id: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAHN4L2sC/02OSwqDMBBArxJm3UB+GutViot8Jm2gapuolIp3b
 zCbbgbewLx5O2RMETP0ZIeEW8xxngrwCwH3MNMdafSFQTDR8jKofZovJrqGTJ0I0knJuJcCysE
 rYYifU3YbKid8r8W51CVYk5G6eRzj0hOthHWNDdxx4ZUzXetRetWE4lRad1xK4X2j4L+lJ7VES
 GpVrZgT0vMvvaqgGGrPWdD9xmE4jh/uU54s4QAAAA==
X-Change-ID: 20261202-blazer-ufs-c2f3c3301d32
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001913_151888_46A612F4 
X-CRM114-Status: GOOD (  10.11  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add DT bindings, UFS core quirks and MCQ helpers, and a DesignWare UFS
glue driver for the UFS 4.0 host controller on Google Tensor G5 (Laguna
/ Pixel 10 family).

Overview:
- Patches 1-2: extend ufs-common.yaml for per-queue interrupts and add
  the google,lga-ufs binding.
- Patch 3: fix UFSHCD_QUIRK_MCQ_BROKEN_INTR to also mask IAGES on the
  main interrupt line.
- Patches 4-9: export MCQ IAG helpers, widen hba->quirks to 64 bits, add
  quirks for IID=1, AH8/DME serialization, and AH8/SQ-abort, and add an
  mcq_set_irq_state() variant op for host-managed MCQ IRQ teardown.
- Patch 10: export and parameterize ufshcd_dwc_connection_setup().
- Patches 11-15: add the ufs-dwc-google glue driver, Auto-Hibern8,
  runtime PM, 16 per-queue wired MCQ IAG interrupts, and AH8 controller
  power gating (with M-PHY power gating left disabled).

The companion arm64 DTS patches (lga.dtsi and lga-pixel-common.dtsi) are
split into a separate series because they depend on unsubmitted Tensor
G5 platform patches (power domains, clocks, interrupt aggregators,
pinctrl, and PMIC).

Prerequisites:
- "scsi: ufs: core: fix four concurrency, clock, and MCQ abort bugs"
  https://patch.msgid.link/20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org
  (change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7:v1). This series
  is stacked on it to avoid merge conflicts in
  ufshcd_dispatch_uic_cmd() and ufshcd_mcq_sqe_search() and because
  Patch 6 (UFSHCD_QUIRK_SET_IID_TO_ONE) builds on and functionally
  needs Patch 4 (lrbp->iid in REG_SQCTI) on the abort path.

Testing:
- Boot-tested on Pixel 10 (Frankel) and Pixel 10 Pro (Blazer) with the
  companion DTS patches.
- Verified with checkpatch.pl --strict, W=1 builds, C=2 sparse, and
  dt_binding_check.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (15):
      scsi: ufs: dt-bindings: allow multiple interrupts
      scsi: ufs: dt-bindings: add google,lga-ufs
      scsi: ufs: core: mask MCQ IAG interrupt with quirk
      scsi: ufs: core: export MCQ IAG register helpers
      scsi: ufs: core: allow more host quirks
      scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
      scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
      scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
      scsi: ufs: core: add mcq_set_irq_state variant op
      scsi: ufs: dwc: export CPort connection setup
      scsi: ufs: dwc-google: add Tensor G5 glue driver
      scsi: ufs: dwc-google: enable Auto-Hibern8
      scsi: ufs: dwc-google: enable runtime PM
      scsi: ufs: dwc-google: enable per-queue MCQ IRQs
      scsi: ufs: dwc-google: enable AH8 controller power gating

 .../devicetree/bindings/ufs/amd,versal2-ufs.yaml   |   3 +
 .../devicetree/bindings/ufs/cdns,ufshc.yaml        |   3 +
 .../devicetree/bindings/ufs/google,lga-ufs.yaml    | 181 ++++
 .../devicetree/bindings/ufs/hisilicon,ufs.yaml     |   3 +
 .../devicetree/bindings/ufs/mediatek,ufs.yaml      |   3 +
 .../devicetree/bindings/ufs/qcom,ufs-common.yaml   |   3 +
 .../devicetree/bindings/ufs/renesas,ufs.yaml       |   3 +
 .../bindings/ufs/rockchip,rk3576-ufshc.yaml        |   3 +
 .../bindings/ufs/samsung,exynos-ufs.yaml           |   3 +
 .../devicetree/bindings/ufs/snps,tc-dwc-g210.yaml  |   3 +
 .../devicetree/bindings/ufs/sprd,ums9620-ufs.yaml  |   3 +
 .../devicetree/bindings/ufs/ufs-common.yaml        |   6 +-
 MAINTAINERS                                        |   2 +
 drivers/ufs/core/ufs-mcq.c                         |  83 +-
 drivers/ufs/core/ufshcd-priv.h                     |  14 +-
 drivers/ufs/core/ufshcd.c                          |  94 ++-
 drivers/ufs/host/Kconfig                           |  12 +
 drivers/ufs/host/Makefile                          |   1 +
 drivers/ufs/host/ufs-dwc-google.c                  | 916 +++++++++++++++++++++
 drivers/ufs/host/ufs-exynos.h                      |   2 +-
 drivers/ufs/host/ufs-qcom.h                        |   2 +-
 drivers/ufs/host/ufshcd-dwc.c                      |  54 +-
 drivers/ufs/host/ufshcd-dwc.h                      |   1 +
 drivers/ufs/host/ufshci-dwc.h                      |   5 +
 include/ufs/ufshcd.h                               | 112 ++-
 include/ufs/ufshci.h                               |   6 +
 26 files changed, 1434 insertions(+), 87 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261202-blazer-ufs-c2f3c3301d32
prerequisite-change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7:v1
prerequisite-patch-id: ef6fe4753d1b2fa3504d1ff5e25497b131c89987
prerequisite-patch-id: cad50be1b524e5b6f5c3c198529da03e76d0522d
prerequisite-patch-id: 40da0557ad83802621a48b9ecf683f6129df452a
prerequisite-patch-id: 4e0db8b7d6acbc9c9d50cb3682d2b226f3c23657

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


