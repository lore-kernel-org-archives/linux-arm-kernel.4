Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD637606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lVWEsgEx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oV8RfAfv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=; b=lVWEsgEx9iUT+s
	h6Oz5BPqaffvDUZJX/F74CHXm0/DbXMOIM3gkLzY15ue2t3QqqTAcV3oIUutvLn1weMed8qNh2Wbm
	ovkBU8zbUpK0TS4sLZrecwlPPXHqL5UEcVgJMXT78c28hhgWEIBl88wGi46421RkqDuxZ8XQYg20y
	0Q28/UAr8eB/GuwgCfkgzEeAkOBDiQ/KNsbmIGLsE7A3OvhcNLXGH6y9j1GTTE2Nc/W1XXXpq+UhS
	/GZchdpXez4lbMgTm3Vzxl72Gpj/P0Tn2OK75LCIVGGxvZRHzzXPOAU9Nhmn3jrcARyDWTDyEhTF+
	3yLGqFFoA02qNEAEu7+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzC9-0000000FNiV-2xyy;
	Thu, 17 Dec 2026 00:18:05 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBn-0000000FNMD-0qWk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:44 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so378193f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466661; x=1798071461; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
        b=oV8RfAfvOn9io1546q4/il7yyinkVFaJI5lo8LD+zzdWs3z8FTjDx4qouia+pbmcj5
         4PFycsOfV4bmyzdyXkL6c00LlzZ/hGEB0fm3H9/3Xe3AMGMhFmQs9BFwTg/PPcsJfqtC
         +8L5AQYhaZ/fxg0nGs2TfUNxSOB4jmhUQAxmwa0YEth4b1r6k4y2YpHd0KO3dZBX4EYe
         Dj/zHAGLlKh022bJ1yNaVuZI7qwbgI40DPxAPgT3lAdIvXySXlARbBH87ishkkHa+NJN
         cbwc/3LJeIuPsTLMoUoBadG4X4Um9eXVt2v4hKI/64NX/O+I+J2w3s60nQLEatdsaiTI
         2tHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466661; x=1798071461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
        b=YNQUlsRg9SkSRzxspM5hlI0JwiO2ZG8Ux5XpGmh4Hxg9VRo37I16skKCAYgQCYFqLO
         fiQ50C7PRAVuCjJdz/ZRsb78LsNNX44MPM1YY2r/JEgNoBPJP7wfMnFNC0sXpPKBzyda
         5pCLapeYH+tKhnoU8+TbXwnEQND/DpMEgkpg/s6O6Xma+DwQoNYJerh9VkGlm1fcAsiC
         CCvuSBhx99A6NQJQK28NSDofmvCsPVysrE8eFcuk3QOrZbJordL33uKAtXRxtySKx4j6
         en9kFZETQuTFzhgcdtG0QaihjIqko6Nv3wSqgyEoE5QqT/OUXMBxVANMnoJsJHFiZm19
         nzxA==
X-Forwarded-Encrypted: i=1; AL+hErEIfiWn9eVD5+9Ne89QwXJAvSPqX3fI1c6DCCJE0XOCUfhZrnPWvXUOvBaJ3QowQWwIIxU29ZGJ1CHJCauSD2GR@lists.infradead.org
X-Gm-Message-State: AB4q+uFUnUxZLUFkIIC4ujw+XMSE0RZq19kuaI3Xz+q0t6m8/T5iUKYX
	hpJ+SO/TPeYDTT1rZuMXGyxfZ9YiRyY82ajf8STbhUx2N2vq8Zv/6viG
X-Gm-Gg: AZFdTZdB10kEhDLD8RE55S71hSG6hpQ6+monvwJZSXzbXR4UkK7d+qtQk+RylX2CfpZ
	N5HkIqnRRxahMc+IOLpXu9xRQssKS15mq2xaYEJbyJCZ7vivLztr46E/lebyGt8vMJvf9pjVn9q
	xExHMqmjM1tFgfBqpaacicy+WacLRboU+nenlMurtbXNhG0aMc8ebXGtX+N97dBUDElgJLqqrot
	DViUACmRT9q9L3kvVjQ0dTfZJ4enQJkx3WTh6X02mBm2C96lU5tgHdZ59FVqUMLl6Xsn8vrK58o
	mcEKqyd84T8yN0axEasveMSyuQPimJcRBKuw9KFxXCsW7Ma/wNqdMWs8LqHFGrKgtqHhdP47Q3Y
	i/UEVKhGu2PNHCojr/VQIUAsYdpQCyqkmpe81FvJFWs7x4JunufzsqPrVrf0fhVsAt9/v9sW8Wm
	oEAmXRHu4epIXz5zlw5atIJCH9GoPojnIdIZ+ea1V4EMFG47L2Wvbr3JO7LrNPUn1l37/jm3+Fm
	V+FmZAGZLEgADaQ3d6JA47UUjgGYi+9OI639BhQ92dbkCMBJgOTOul/lu3BaM48tz6rAY/EI51n
	Gxw6n0QGh2MEVTe8IqtniXEMjcAa9A4xJmn+qHHXP/8OM0U/IBI2X3FewDwlHwJuWPz3CN8R+Ev
	a9rH9ybW1EqKLShpIE2XeGJ+u
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr3832822f8f.10.1797466660991;
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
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
Subject: [PATCH v8 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Thu, 17 Dec 2026 01:17:26 +0100
Message-Id: <20261217001735.3242899-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161743_252466_6D4F9A28 
X-CRM114-Status: GOOD (  13.00  )
X-Spam-Score: -1.8 (-)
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
index 99d297167..289f02aa8 100644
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


