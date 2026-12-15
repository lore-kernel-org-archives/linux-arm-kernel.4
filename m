Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BB5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xqmkmih6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLxqwDum
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=; b=Xqmkmih6XnFbjk
	h/J60eXsLEyR+K47F8QQVjpql15zmsWLfjbJNcY+dDeSG3jozL9KdEal+ngs+waBEpHWQ4H3qXZoB
	DtNp7ToTiqUWR2KxMdcgU0zBzsX1vFl5bXoTHCjzhaqipl644DPoZ9ECmOUDSjArVsEPw66otWqnK
	GpQbDdRFgGN7C2zKbZ6+Kyk48fDbZXRQv5Z9l12QuJA9C7E7e8nK9RMURd6zcz1yVB3om8jy8p5/k
	y8k/8SbAjwabDjwwI1tsPBGVExCSgBLEmmICrpGSppzaJ6AAJP+Q/L1FnIXzIsB4/5MHG0Mrpr86i
	1MCdi58ejjh7+r2ZsDiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0i-0000000ACrR-2K3A;
	Tue, 15 Dec 2026 10:43:57 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0V-0000000ACXe-3fsQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:47 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-498f5fa5103so352674f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331422; x=1797936222; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
        b=LLxqwDumlU4R52aqa1TeRL7fUzmPCE70pzZij+wNgMxw3iZptYy19AdCv2Fz3WVek+
         hmItt2lkzkUnwY+6Of7+WY0SjZ21rKMSTwE7FL/YzcTXoedcsS3dqIQpYWWx/lF99LFc
         wHp5ueo6jc4ZwhvrCcOAjB6/8eqvq2Q7/roa6gXJS3F2odLLuWVNKMpOdFGa0PVoiWI9
         B7RIaI6m9+NMe2W22z8ypFxznwDD73L5TBp3l5z16OyEE1KdtzRtq79fdESBrpIQD/ld
         5V0VAi3Rtr6UQjCAOP3ncVqm6KPJe/wkwpRFP7E1h7UipHehs/gccLdiXfewI43I05en
         yn6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331422; x=1797936222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
        b=0A8+IUyXjJWaYEIlVmDP0gWhElNBG4qOm+d8J6v/3dC20Ckkl31x3uwOlQOssLPDS5
         m4+Am6iBnVSfsfrd9+e8nrJLeb6cwWylP3Z2Vlh/FDbuyWL0f7VcXd0ZT87YtdY2GqO4
         TvcPHZc+u/qyrLIyNzvn6yLO1Iwwcz0pnJUQstmJmtvo7js1xtOv9nmGPmYqSQAYgDiP
         33qqQb0auxG3Cfu0vFELn02WNb4G3vOgC2M4J8/jtm3WOQMPe4ZXjTEuMiYg0nQ4c2aq
         ULM3kIWSfeI5XPzhw2sXw35rdBqHKhfN6HFRELQftAu8Sshn0P3QZcLi5/zB+/N6l5wY
         ZIAQ==
X-Forwarded-Encrypted: i=1; AL+hErGFSj+pXhwovmL4pP9Qn6sT3ZkQ/Lbv+Cya+gkpSAVx5x4WxnqTUaDrWpWwwLwXiNQvyMTZ0kizcCUreKUBECKl@lists.infradead.org
X-Gm-Message-State: AB4q+uG1EYjCO5+dVcTiEvXuPa41klwSRyZmPPaM+PzjaMQ586perOSH
	crnuzpmibilYSOYpQGcf1H4vMOO1Z9MVo/1wwMcsO48+IwIIDYP8sjAi
X-Gm-Gg: AZFdTZdeRTdF2RyIlREBXcCsLNxlBgshWY7Yt7ItAuw2KAJR08Hims6eruQDvipWLyv
	gAmWbHrLwbaLTdczJzVoP12q6lnlyKR+Gwx/vr5937uXIYAbJGolXKZx8lM3yPj1rhnjjY2urIP
	biZDB2FN9ZaJm8zJgA6Qa/Ot00IVOfJQMXwCAKi1dQ258nQewu+O5UcTFXh3Z9Qqhgh+Q+oWTnZ
	WynMF86pEJUBQ/geFGzmnx1GusnMUpLxHoVVxUJM2NDkT0pBNa5Nxh6q39S/t79nszj8pOt+hg9
	AVU97dl/bk/dpWSFNrLcuXA+cObv/9aNlzs8VSjspKIjQN2FUY11OlQ2hlow8oy5Hsm6+++JCYg
	RMxHrtU/T65aF8s37z2LTkpLvrbdML8ygHDVF1aS55UmC8KoIt2+lPM2XPIYL3fa95wCQ8sGfVy
	ZqWdAKZX3LmZLW+rO9FqIeuHcrzs4Mtc0MRnBdwNotA/P99C8Kr5x8uLJ5DXm5sJXhhWiBW7S2Q
	kHtbIC2cspmBSjASzPa57mgfXG8e0wTwdGJUrM26iC5BfH5g84xTAxDFkl6nzro9beSJwHehuZE
	QCnRHQEgE97NJpvZY2LFJ+qbDCEa2lemTs+mgbotltKmUFVmfgJknyNPUKYsEsN7dwlGIkCyk4t
	F04vEJGXg2cbzAhGnDJks
X-Received: by 2002:a05:6000:2386:b0:4e5:b38:b720 with SMTP id ffacd0b85a97d-4e55bcf25b3mr14032259f8f.54.1797331422217;
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:41 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 11/15] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Tue, 15 Dec 2026 11:43:28 +0100
Message-Id: <20261215104332.1959585-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024343_942595_2EE91967 
X-CRM114-Status: GOOD (  13.78  )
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

From: Midgy BALON <midgy971@gmail.com>

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index d10934c47..31e020ecf 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -600,7 +600,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


