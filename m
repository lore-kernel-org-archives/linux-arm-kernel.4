Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A39E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zCr5MkiQ;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jMfJywFE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KkfQ8VxBUyIfZqq3ZwcGK9uPff+PW+EhlOAhCH+2RKk=; b=zCr5MkiQakpc27yoK8yfrn+3zD
	58wFmlx5JsERWI+xcaB13kKlPhchFW4HrBkZLba6EgovWZDKDjBxg084Av5fwopDS0uKSa2D8rZDj
	QEGI2qVihxJ4kCgFooFR/cfQQrFjp1Jy+JYvFcxULpt32nNwdp6ODk76REnTF6lPrRrhNxdslyOso
	pkvGhGtoWbkwmiRZR3a5gOXV3z8CR4ggAgUXRrocAKUlUMoviyijZ9tYJW8r1vUy3ENLVrHsEJbKO
	Ubwgr4oLmSu2IwxuNZ8Q3A1/9dPqcYl28L7UIAh7JWOz6XYp3hDKkcVaznH4tjDXUKNd/xvJivWo9
	FPhL7zbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipYY-00000005IEV-1YFk;
	Wed, 30 Dec 2026 09:01:14 +0000
Received: from mail-m93212.xmail.ntesmail.com ([103.126.93.212])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipYJ-00000005I2N-3yp9;
	Wed, 30 Dec 2026 09:01:02 +0000
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b9fd9e1;
	Wed, 30 Dec 2026 17:00:52 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Zhang Yubing <yubing.zhang@rock-chips.com>,
	Frank Wang <frank.wang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v1 0/2] Support lane polarity inversion for Rockchip USBDP PHY
Date: Wed, 30 Dec 2026 17:00:10 +0800
Message-Id: <20261230090012.347079-1-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c62e4d3303a8kunmc015dac67e76c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGR8ZH1ZITkkYHkIYSE
	0eHR9WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=jMfJywFECu8P5B+lcH0JdTWnFVBcn7dSejsU0OxUAzUAyiqTDbNzlm+w1XUnESVrgkXHg+BQ0IYInKG3ksnxB8++oGXFvRFjODC8qd9bFtVqEQtD1g3h1esR+8fAJJm/yeZhE8PTv84ctM06/6TQ2LoiSXnIRJk2e4bk3rsfAyM=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=KkfQ8VxBUyIfZqq3ZwcGK9uPff+PW+EhlOAhCH+2RKk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_010100_210342_F1046F39 
X-CRM114-Status: UNSURE (   5.99  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rebase after:
https://lore.kernel.org/linux-phy/20261114-b4-rockchip-usbdp-cleanup-part3-v17-0-1af5f566408e@collabora.com/

Boards may route the USBDP PHY DisplayPort lanes with inverted polarity.
Add support for the rockchip,dp-lane-polarity-inverse property.

Verified on the RK3576 IOTEST board with full-size DP connector, 1080p
works fine. This board intentionally modifies the DP lane mux and polarity
to test both features. Relevant DTS configuration:

dp-con {
  compatible = "dp-connector";
  label = "DP OUT";
  type = "full-size";

  port {
    dp_con_in: endpoint {
      remote-endpoint = <&dp_out_con>;
    };
  };
};

&dp {
  pinctrl-0 = <&dpm0_pins>;
  pinctrl-names = "default";
  status = "okay";
};

&usbdp_phy {
  rockchip,dp-lane-mux = <1 0>;
  rockchip,dp-lane-polarity-inverse;
  status = "okay";
};

Damon Ding (2):
  dt-bindings: phy: rockchip: usbdp: Add
    rockchip,dp-lane-polarity-inverse
  phy: rockchip: usbdp: Support DP lane polarity inversion

 .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml       | 5 +++++
 drivers/phy/rockchip/phy-rockchip-usbdp.c                 | 8 ++++++++
 2 files changed, 13 insertions(+)

-- 
2.34.1


