Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B58606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vJURmKKo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzB/AXCL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=; b=vJURmKKoatihgsfzqugqDhoQnj
	P52/w4Q76NTaLOwQVGPBdKxRRtLXeDsV2EHpCqaNqvIG/23OgFyLZ288poqftGiAde/nHvqfsjiGe
	+neCplkLRkSiGisNEtUd3lDHEkemjVanQtSljFkGKvef/my4W+IEcClyfA+qyvoo/SoFLBGHRM4AY
	dwJV/tawlJMO4wKchx09c+hY/GBIwwFxZYHykVyKYiStP34YlCePxNQdy6N3ZyW1ItxoRJjy6yUz1
	tih4XSKtdihtqB70ravn+YB59YZ+FNWjkL9V3l8SUrCbhIrD7s4KUfESy4SuSGdjmkecqBNHEX0Sr
	sxW1VNZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdliG-0000000DDwm-1Bmx;
	Wed, 16 Dec 2026 09:54:20 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhk-0000000DDNr-2dBs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:52 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc36889656so12585825e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414827; x=1798019627; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
        b=yzB/AXCLmQrWI3zMJYc+DHXbSNnAUGMOSivOEohYJf3ZI6V5jci99IgC8ptOtQzKeH
         FhiddoBZ7p4o9rIGV7ClRwVxOFgjbGGdpgLyGm2RDZzWH0Dg+FVlu/CMeksesIPY4JMi
         ST7vFKY+YujKrsc2r5+3s429uj4hZyTdHLZZlazoE0oPFfVoAmJfHeL+Yup4XtxbQMJM
         XrBTV180pAziqhI++hGOS3pJRIRu3D2bxVRixr5z4EnB9W7u+T3oES2S/xkv8/lkLqpn
         pZfrguD0jIqlbbHo1Bcj++qcOB+CkMFT+OCWG8S1PoZ5Gn72enjMg0xWT9G1vrv3Wg2w
         SpNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414827; x=1798019627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
        b=ZMNP1ZmXT87foQuy1ERbv9H5wXIxeLej+TPxJx1lpUNSSbznrwmkFvvfIa89UpmrtZ
         YC+cP1hH5GazNWR508Oq95WwVHySjvU5m6Cla7c9q6FigdEBLYarulRYgoD7VemX6dMC
         vjiCzjDYWz6gND+bG4IolofjZ8dS46YOLPsF2XQKtH95t/P57k4uJ9Pg5qMcftZjtbnC
         EnRT7ungA+QXg5QjToP/lV+YV8JlQicptYdGCduTxrX5Bnk/vXPV/8hz6Xm5E19bwiA4
         3Yk+X8ShHiThBDm6cL/nrfq8uuTx8230wd1FU5LWeywm3LVINB54J+TMpBskNWbqy4ap
         fLHg==
X-Forwarded-Encrypted: i=1; AL+hErF6NHvnV5A1w3/KxN5yYvOw8J3cJvGs6/Dca44nr3ghXX0LZsZjS/FMuxtx9YVXawuomxxiPNrbIaubrfi+BU3g@lists.infradead.org
X-Gm-Message-State: AB4q+uERkwCa4Fr+0MST0BdzHm7Q8/CkaKrQe9+k+acprkyaev7XuBeS
	2IAYMxNptwX1NstPBt5hMoni3w2/FHyT119Bhpg3Z0CczZ6cSuSIkP+6
X-Gm-Gg: AZFdTZcnQ/dkFdAG51Z99VVxt/pniLwQG2hb5b49BXq9/eWilKzWCDGTlGLA3tAOkcU
	ZNgZD1VG5u4eCozicW4eFxTyai5na0bUwKIQldyZHhkzWTglFjFujETyQBY+jkMvwf/2brpC7PW
	2CFc4i/pPzh+51hIexIDxWpDim4a/ym/+IUR54W1hZaKdNOOhsVdgreVWvo0qvpbTuNaqQ32Fss
	w0gxF+KXL/ic7Tp+1ta88tp/TU4F+6Vp3tCmEFyFzWN8B5yOFzcFxDKToXWGN9vIpFMGR1Fm6Ft
	7aIJ0Xho/qPJ4qHrlpLZ1UDxgSCEjINDfkHXeXgn5XBuk69Jzcw1TTE4BH4Dg59qmzFKH9epljM
	5nZUsNSWuTrgtBbtH/VXd5LUmbYYXSoo/Du4M22CDauK0sX9KbtFgi+fz2lsGezZNhwtJ+M+Pn2
	1S4N2c31UQWE7IR/ein/fF5JeLMNzuKPT4mayJe7+hcLc5EAHqHprPubceGNb+iJd4yP4OwJdjJ
	t5TeQtP53KjqJYqHcp98R4paTVp2cYEvFX2WzEEYjD6MNlQZGwOA9hgMv6h6sDLpPF/1J1yh/qC
	ewQ51JeYFAeMdAjAVir2AbCuhYaG+5JE88fto6ATvbF3yUA3ohncn5N05HWOc1NZvCGs27pUlUr
	a+AoARgJ+xv6fo+okBPUrpYJ66VDc/TsGTAeW3OqLTa0=
X-Received: by 2002:a05:600c:83c3:b0:4bc:3a74:5cd7 with SMTP id 5b1f17b1804b1-4bd936a9e18mr32536665e9.15.1797414826554;
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Wed, 16 Dec 2026 10:53:34 +0100
Message-Id: <20261216095343.2504526-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015349_052095_206FDB0E 
X-CRM114-Status: GOOD (  13.16  )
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

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index c366f9cd1..9d618b91c 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -601,7 +601,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


