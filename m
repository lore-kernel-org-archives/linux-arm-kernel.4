Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B306D606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n1wi0yJU;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Fs04tsYG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=; b=n1wi0yJUh/Hy6vuBdjCivV3WW1
	svKpSf1WS9IVoC2pqFP4WXOXP7T7ZZJ3BTxfmc8o9qTJhY+g/PjGCKL9/LaNiRx4qaVk/pEYIaYqC
	SGgrytwqvmnIr0dLolUZSEIFUMUD4J/rCWQbc8i8KlBjREELK2u6THpad6CPDwvjqwRYTUHtaG4JH
	+Vz/ml0gxPmFIQEPSvYoaI99FAMyIvhuVDGzc0TbHNcQR405s+qCtiJ8gWapRQKQioNYizkKyS/My
	2EvMD1WjFUn5R0tjbahgMTBV6oYwekctWdMpJY6qVb0JVX5M4x0AFMRFOnkP8VLgfHuMti0D3lj8L
	X7K+lBpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MO-00000001xRQ-0mRq;
	Mon, 28 Dec 2026 10:53:48 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MK-00000001xQX-2X41
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:53:46 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38ab58f2d41so12398814eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 02:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455223; x=1799060023; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=;
        b=Fs04tsYG7gbKMy5O9+p9UHp1cGG6UJCH82tHaSZVfIbmyjgUP+jGRr375CqP/tYvM/
         q1eo9jZ20/+Fl4GKkAV8Bw9OeMTrpqvTt5nFOehuHDW7EKpMjvWTAQIiDKLvjBLuQy4u
         mqQYFOr9OvYUUCWjoc/dYTjS/BIFUgS2ihVAA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455223; x=1799060023;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=;
        b=O97f3BjT0hIx7ZzUtCCGjty1XBQ9XaiN9kzgSlaM9Q85ySVBeQz6X2uSCUn7oxLSZH
         v7WtOTs/KDUR09b6mZdis+9Ch4XgyOd4rekKDafNmkTMkr7sMgKr9wqVO3lUHy1+WikE
         v3rltDhkgsKP+/ZYoXHaDp4wZru7S6GtdiBnBUQyvIohmXat4W4kDgwAIbFKoihrVBd/
         a9ip9NYC08N9eEwB7sHST6fMOmu5Q7k26cvXPzJY+t8M6uujBAbL69amLwlCeie18Sdt
         G7sXGxBFsn7DhtpNkKyUpaq70MJAsUjw/xPz4/yTZvrF7epOgq4NQy6O1ufjDTM5lKXS
         u8Lg==
X-Forwarded-Encrypted: i=1; AL+hErFROUoWJU0EA1ma5hj7XQX76uQuK/hCGeWorCCZJwwGnZ9x79dKN6OzvTMcUlbastDx+QV3Dy+SaKw9xCNdR1ru@lists.infradead.org
X-Gm-Message-State: AB4q+uHPB1jTUU4wA6nELCyF05zQnTJCi+zVnpgeQOc1ER1HlyJK1YZQ
	l//vhp/3Lxd8V2CUQ8NIUFDAUMciurHcBXQLiK5cyMEgh5T3nkl51afL+flP1/+p7A==
X-Gm-Gg: AZFdTZdRHgD6/oDFUXE4OrcOU9igjspUG53Rq/uhRJyXJ1ozm8uUEndfQijg3wMMQkk
	oEB+/FybsXkCga4qVipqwKovnwRv/z62eIYOiuqCrH09r61KbbWz8g9mnXntigzyhhTAfhP4ikI
	V2T45clpX8gPQT1w4YThPiTKOwg69tpqppN9PF4Mcrs6gQcIcF+04gudYjvwaRz8OlE66SVQ7PG
	95Lo0PZomAnG4dpjY/lgHBTAFszgKPxohixKsS+xlAh6YyZHRQbB1m6kqs2ttpkn7/+rIUjXxkD
	9A/LVgUOmhSB8XhMl1enGDpxcT0RsePD2olSSiUm11GXXMhBlv2uCbmTPzmBKs7sbVy0FNWQexH
	DSaFyS1ElUUoyE38zTJi+QKUT7eHmpFA3bDcbs1DUK1f4Fr0qJ8sveLJ1VsYZbn9uStxAZ4LXIY
	MwAeJ3mKTilkH63RIIaPbOPQh3lPaAosVOrU5195Y70S9Jl9CBn/88ssf46eGLm5OxRqv/DP8qp
	9a3yTkTNCaZAjGis4uZ3FNOXEEgGphx6tIJVTxroYbkpJq9693y35RaOMElH1HH7futB+e0gRYv
	LZeMOIcMeYEcHfxQWjR0cROBZeK05GgY47rD3kFVUIREtC6pWmoK3+O5H3vR+HMLlIWwMSxz5MI
	nvuL9rPnKNFEFRHvM4gbawE05kG6VQ0qxevajvjuq
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr30031008eec.5.1798455223347;
        Mon, 28 Dec 2026 02:53:43 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:42 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Subject: [PATCH 0/2] PCI: mediatek-gen3: Fix IRQ lock safety and enable
 wakeup
Date: Mon, 28 Dec 2026 18:53:17 +0800
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJ0/MmsC/yXNyw6CMBBG4Vchs3YSKAYvr2JYlPYXx8badOolI
 by7VZff5pyFFFmgdGwWyniKyj1WdJuG3MXGGSy+mkxrhs6YPU9bvpXAyQl4RuxZgyRWFH7ZAMa
 h7a0dYL3fUY2kjLO8f4PT+Lc+pitc+VZpXT+aQsP4ggAAAA==
X-Change-ID: 20261228-b4-mtk-pcie-gen3-skip-set-wake-e903aa6eadd7
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Jianjun Wang <jianjun.wang@mediatek.com>, linux-pci@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_025344_781535_F4095A84 
X-CRM114-Status: UNSURE (   6.10  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series enables PCIe wakeup on MediaTek Gen3 controllers and fixes
an IRQ locking bug exposed by it.

Patch 1 switches mtk_pcie_irq_save() and mtk_pcie_irq_restore() to
raw_spin_lock_irqsave() to fix a potential deadlock when holding
pcie->irq_lock with local CPU interrupts enabled.

Patch 2 sets IRQCHIP_SKIP_SET_WAKE on the MSI and INTx irqchips so
enable_irq_wake() succeeds instead of returning -ENXIO.

---
Fei Shao (2):
      PCI: mediatek-gen3: Use raw_spin_lock_irqsave() in IRQ save/restore
      PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake system

 drivers/pci/controller/pcie-mediatek-gen3.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261228-b4-mtk-pcie-gen3-skip-set-wake-e903aa6eadd7


