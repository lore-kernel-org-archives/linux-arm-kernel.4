Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD30606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3TPXiWSc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRirmrn5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=; b=3TPXiWScRqVABt
	naHS5qH27hbxI0gwSmUM2+hYyu1cfYjG/LjuJLJdEHscg0n2e0OX4itAr5BYqQcflVUA0pLxZTIa8
	Q9tomGMKq7Od6QHQBoGqzkK43cp+8wVxTC2LVu28zK3o6qKtxMuR5HYF9tWMHhI/LCkd4s28xX3of
	XPikTAiNuZjfp/MIVB8t9ioKNTsXndOWrYnDLhgV/vd1NxLW/wv0TWfJ5452SU6IuLuYEFMKIaM+I
	hkylIt3qm99tZ91hDAysCQ8u0lkwOOhQofo9c4l6fwtFCZVt/d3An6M3oI48a0jzHN90CXWADC4ro
	eaYHv8bs11L3erUYuYig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0B4-0000000AnQt-0qYm;
	Tue, 22 Dec 2026 13:45:21 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Ab-0000000Ami2-2jGg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:50 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so6623605e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947088; x=1798551888; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=;
        b=eRirmrn5FQPsFp5E83OerQdIHvpUP96xHcLAq55+3j8r0/kDBcTKW7IN2OaJkDr/6N
         wW604OwDzfkuQ1hoeqOcUDvfB4BQHr5YhKHtETwj6e2yTUuCzt/FHpCTXBpVuU4n5c08
         /bBzQtLXUJVpg0qLNS6V5Xoo3gFB1lKPcmLeGye0sN74bLu9pF8OJIDQbPB3bmgbbsw/
         c7jUIzGFWgtmisdnwRK5MwzV/VjfCUa59y9dw6zPfEgqhJBuVq2/ZXsaqmTOmjcJE6HD
         /d9ibjtYWHIS8ZkFf9cUn9iECrcm5ohmwzwKRWmKHxpeZXEpWxNjzPZodxmbO0zeE6aU
         NBwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947088; x=1798551888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=;
        b=bhFdKz8dhj7uu88QiPezktIxc18MjFL8q/rSIb5CH9FaDUSvtgyKtiB+zwgwB8JtXm
         THv36u93BMhroJ5HqcWlXn+pEyv7lfrC51sPAdjf9JLWMSlc2zUsjjOBKBywCMvsR89F
         KzDue5kD98Pt85VGvI7WXFdtSnNai6py3dpgn+PtaigdsYyQkhpZCaFb22qFNfkfHIOC
         oP+C+tjMW42/MT2hvayF2riW4ybxZ2jU9h9pVFDRrGgJHQjvB/LaBUQvaC/k++GwhQgA
         vAuFmyivqpu11yJ6tRCg43xnLOWA8j6rdTLuUYfmBu3sFj8+7Mx2DQsSHwgKNOpEJ/B0
         /ICQ==
X-Forwarded-Encrypted: i=1; AL+hErGgSOEWFf2K9KiyQKBTCrvd/seuIS9uh/lVVAsQogse2sPyugut+Ey74g+hEK0UnURcQNIOIHFCO85GyYDM+Ita@lists.infradead.org
X-Gm-Message-State: AB4q+uHnyqAlT+l9Msdytu87VtRoQIxG6Q5nyZNuxmPJIZEeYwzRsAtl
	SnhDsidqfh7Rqdd39z7wjNKZruY46HLKekcdFsu2WKdTbeSSMwR2LFln
X-Gm-Gg: AZFdTZdE6qJcaFJJoKKG/hbczPK2m+Ic0dVJVcF5W5VGbhhqsQpeDEGMz8ZFYILJzoi
	OmH9FjaYfjtOhBceyz29Le6wosrb1JE0Jcscqj8iFOTzZoBzNjgIylpKo6b+HmDOoKXI22h76DI
	KodePA1Ify749c7bCEGaVnKWXUTdntNnlT0kZ/4Ux7FhbCfBz6tkZRQIFFbKvXDPLMbioBifF2p
	H5b5IstxGk0jI838BJeBmWTrVxyQSKUi6ZzR65PPn5uPG7mmEnJ+z5ChlD1gyrhICgjWGqylKQs
	lrx7mAeLrea4q+XWEs0jB+GdLlWfdg0EbQwrfEDb9UQEH22fXssR8Z8V7h6pYP8LC/4Kl1uKhsd
	Z3UpfxXswsn4kaYEiGKL1JZKU07+ZkeReOvrdTZZkqpRyZypbRzyCWYyUKN0hCqT9j6pXxLiDD9
	esWcEyfrsfRLvBIpAN20tRhNb5mQQIhI3SKwyiD1kAR8ETrTvq2xhThM43Qw0OU/6L9xkm5zvnW
	e3AOzrdqhd20OzuOKOTosq90Qbppuw59Pd+ZkQHLzDvbwJ2HWlZdnarLTWM5RLjchLGEfDxPHPd
	/9vfczpZk7UL2n4jQ8EzddSGB8puz31BImQWoswayFENdMQF05RqjIvaqFk22DvWiVmv4SljMx+
	lPRC6qheGKCnGHJTFe0ty
X-Received: by 2002:a05:600c:34cc:b0:4bd:c57c:ed15 with SMTP id 5b1f17b1804b1-4bdd0107caemr36873865e9.14.1797947087571;
        Tue, 22 Dec 2026 05:44:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:47 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Tue, 22 Dec 2026 14:44:43 +0100
Message-Id: <20261222134443.120120-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054449_717457_E7F52852 
X-CRM114-Status: GOOD (  13.91  )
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

Give the RK3568 NPU MMU (rknn_mmu_0) its own compatible,
rockchip,rk3568-npu-iommu, so the IOMMU driver can keep its page tables
below 4 GiB (the v1 page walker is a 32-bit AXI master).

List "rockchip,iommu" as a fallback compatible so the node stays bound
to the generic v1 ops even when the driver entry for the new compatible
is not present (e.g. when only this DT series is applied), instead of
deferring forever without an IOMMU.

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 185595250..26138f859 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -43,7 +43,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu", "rockchip,iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


