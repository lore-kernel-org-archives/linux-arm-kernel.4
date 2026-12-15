Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4860606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CedMap88
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4SXNv4M4VQoX7mdg1ZOsSS8EKUw3jk1oqMolYQMcpxI=; b=CedMap88vt6Cg0
	tUwH/YsM9jDsYu1r3LX0JibG4DuLRSu99RBazbES4Fg7zjP8iLNGD1KjihJ2zw/WCqPMDXyZSgJF8
	Kk53YW5tNCTUcMUSooLDsbu8Ys+OvvUKCPvtP0C8RweqEn+7q15dzYMvpGLBwsUebeMZegpT4oS6s
	MqGpuZjlgIruenyWgzGkgaTkZZOJySuLc6rElFaRmtJcs3rffVm5LvpBrk+gwjz9z8JCa6/qztAzI
	9uId0swK7BghD43ZEL2NtToPb7eOyEOklL5P3nIigoRoa2IcFm19k2NY4okib9trzBdywd4q3wiOp
	snl+aUGCyQOSFG34mkng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbWb-0000000BnoX-20W0;
	Tue, 15 Dec 2026 23:01:37 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVr-0000000Bn6C-3nUy
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:54 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd84544573so9785275e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:00:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375650; x=1797980450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4SXNv4M4VQoX7mdg1ZOsSS8EKUw3jk1oqMolYQMcpxI=;
        b=gzmsLz93taUa8CpOz66Yf8ckJXJCwyV9FxQAvv8vbphczrtdHXp6+dBCCBH4YlOwBh
         YyA3jrS7KqQk8Xv/YKZOHaox7igTzc4nL0mP+DetleT8ZsPhj+abGUeuvbZUOdJaR1DL
         KVNWO42kF5x5o1+3X58MZIP+9aIHfoANRc+cQHEDZNDYgHwFcYR1B3CsH8Yen+F00fAk
         rIMSiCjHprUn4EA3icqNTyDwsIPGh0xa84eyhQ0lL/F9s0W4i3vT9PiHlHcIEthpgwxu
         DHhyiIx9CQSJ8ldhbg1vHpaKKDbZW3QGVEXlxi2TcTuMWAOMxchj8CYVoD4iqCUGOwg/
         V8Vg==
X-Forwarded-Encrypted: i=1; AL+hErHBxWGdKKL39SH1aw6ulLhBEGplv+hKC66lBBXxBTLcfzb4R/2+aQD9KXqn/4pl5AxzpcQIhp3U7oNiF+7tmiCh@lists.infradead.org
X-Gm-Message-State: AB4q+uHscwuUKa3BpUjMVG7PE+wLYqjyoYDZ1eP9lX5K+Lh0ZHqDr/Ji
	gjgM3NHghgZAEHY4HY1pAXHz4bpR7GElgsBmER/lsPvjLUxIF6dLibm6
X-Gm-Gg: AZFdTZdeyy5gQsCPqQwA95cG0Ae7EAK3dvG0ccHz/BRW0rimdbVBux18CvP6+iJK2r/
	p9uZYyeDUbSVp2GJ6hIzdELJBg2FT9/vpbr3fHrB7ahJRJ4nmwPDnZwgCAokUjCEnhK4wSB2cCT
	9lSN8/Q6FlFzQbvq9nAFpi7qT+pijLfg8pTA3J/JSjDq1ZkLR8Dy2tyH5m7iwjUOz4VAMw/dkuP
	sBdPcoi1njn4Vdwv12CExWRiuSXNVicDX9QX1i0zHL3AmE8GnWJSv5/QYqTlvbs9pnoh7/pQ8LC
	LQNfYQg+CqJKvsoUDTky/44AfgBQqRMKL3DQlvBR+ckzX4rNGLgZi5dIyE5M+faxtqL8saeWZR7
	zaDYCGoxcm90dJEK31Tf8wY2LFVfLWVFT1GayG2qot3kWhm++kyzKKaeObJsrY8Rs+aDeCTgUI8
	G2PP34+WnfVXN7MBXzO5CbOd2B22HoqDzC/Q70DXb8/fu5EO4fVR9WQZKf5kkYg8OOagGmCXK0y
	iCFo+90klSyRzzzmiFueh9PrvcROFj3L8SxNnE5kDiPFa5jl27B63vI1kDBUqP7e0UfYDu6ytsc
	audfkurdxIN4Kdrst+G4KfSYvCof//cH900Y5r/qVJIbHOUIANuZwiIl3GdmVBuSx8VI7zxxgFP
	qAUwHVO2BVVc9WfGFdInRqfQw
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr12003985e9.19.1797375650037;
        Tue, 15 Dec 2026 15:00:50 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 7/7] arm64: dts: amlogic: t7: khadas-vim4: enable the M.2 slot
Date: Tue, 15 Dec 2026 23:00:37 +0000
Message-ID: <20261215230037.460215-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150052_779403_0CDF1C6E 
X-CRM114-Status: GOOD (  10.37  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The M.2 M-key slot of the VIM4 is wired to PCIe A, with PERST# on
GPIOH_3. Enable it with a 64 MiB DMA pool below 4 GiB, the range that
the firmware call can open.

Tested with a Samsung SM951 NVMe SSD on the Khadas M2X board.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..99f442599737 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,13 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		pcie_dma_pool: pcie-dma-pool {
+			compatible = "restricted-dma-pool";
+			size = <0x0 0x4000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -354,6 +361,16 @@ map {
 	};
 };
 
+&pcie_a {
+	memory-region = <&pcie_dma_pool>;
+	reset-gpios = <&gpio GPIOH_3 GPIO_ACTIVE_LOW>;
+	status = "okay";
+};
+
+&pcie_a_phy {
+	status = "okay";
+};
+
 &pwm_ab {
 	status = "okay";
 	pinctrl-0 = <&pwm_a_pins>;
-- 
2.56.1


