Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B4D606A6AC
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cJ5pVagy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MD/gyE1B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=; b=cJ5pVagyyCCLWz
	fIxOHoDCJYeCO9nqFScquxmo98KtgL6hffX76rvD6wxLz94vUaljEfoFtLJ8ZIw7TVY+Nv/Tlz5Gj
	ysw/LPXm1hjP0vYIT4JVQ9118KfzLuPBUs/r8xksOiQEeavBOUn424BX7Wnm00YcoxNfMySUAsMOV
	hKdgLAu7odlcqoB6r5yMTphi4/zp1+XTakrhHfOKwLpC4XTjAXQ+6YQU/BPz+IkUYLrLjIAEj4Cl2
	QK2srbIWroCXgIapz3QQ/7eCRxX/+zWEuXLGoXUnZeMzgIl11KSfI6FOe1CWOogGTIJ4Ftf92BeWX
	uBEZkyWIOCmAJiZ6kDzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc10-00000007t9c-3uWe;
	Mon, 21 Dec 2026 11:57:18 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0p-00000007so2-35G5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:09 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd84544573so30808855e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854226; x=1798459026; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=MD/gyE1B4CaGtcPSN2ejmXUORjnc3m0gdYStZygRr17t8rdFjmynH3o+SfQU5/XPYt
         gbhPCdyE9+5Jb2CFnE4qFgjwfx+pto1uL7mymuiw3M+/3bTSYvlHQioNkMrMXZoROFhU
         VJPX6RUGLXpe09xgfBVweMYvu6mzL7WFwmpwDCOkzmmIStIMcqHHFbBHUX05ipOFSYz5
         wi2d4YATx7mabWzjQUUmaqStnaGyHm/9rofb9srYmhBbNtjy56qFd5RMiuRbNHZfro0c
         fMqL1Svfjc/SshO2zqBFbfxBWLOXJaBw+/E+36rRnqXGm4MDbqnaKpx46I+wnBrxkCR8
         exdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854226; x=1798459026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=m/cTQ5nXgpJjSCyAEBb4d1h1Gr1ST+D+nJXnHjuT6setN5BHGAX745TaczhY/0knSX
         VE5rxfT63BFf5q3UO5DkYTHpLzHVP4jr/Nf87npS+Xtx3yTiWlzWCbdcAKodjNXoPnF2
         zGWvJRuY82QgRujLjiVr8j2z5naKt4DmVaDKt6igdj48WhW0KaQmNFgWvG31tHcELm9g
         B7c8Bg5rOx7UaugyL1y7Z0Ksr6Sq0yukldXU8Y/kCkcxiHrchuXLmpp2TcmAhVm2hTr2
         a4RwgntlE+er4hmE/zNEM2AW5rN71sxhLypHobVHyDNuI+TsnRxKKGE5tya0rZ7vrd7H
         AUBg==
X-Forwarded-Encrypted: i=1; AL+hErEqB+fAbPyy53/AhVo795VghjSfAlHSaP3WFgFoq5PuKOPsbuuakR92m7lRdVerjeawFtonAzrEG1Peiw3Lt8re@lists.infradead.org
X-Gm-Message-State: AB4q+uGEf1Clrok1Vk3k/hpezXAz3wPQGKEQWW0SmyazVk6GL3iJnrML
	HFpOE+hfyddJEXDKAxSgt5pir6LgdiKXRn67M3X7wHTekekvEhGRhWZJ
X-Gm-Gg: AZFdTZf97sB0kenT2yOso95vKORHP7xFArSCWCBA9UfFQRhnboEq3VbtLVUFXofCCDp
	Arad65WEVrCFNUwaFAcYvD/1Flc3xtf6L9iBpWzCr5gaBNRATr6DuAjq45KRxbgKJjp/X/DS+i5
	FkZTYhwbdgrYhp3ilA8P1OV/BWm77HhLaH1I8DlH8qZKDPeoDDfrzDJuR00tsqFQjBq+TTBdWcz
	q2l99prvCiW9YojjIPzdfhIuqukzz3bJR9wt1I1mFu0xD4U4MkgwO7p/MgJywkyX9tbevjMAV7+
	I1xpXhVpX5maN0gmMrbnH0wmKseMJqHo/Rufbxok7X4GbO6hQiQr86k7czLJCa38m1sm8z61f/+
	Lc6rouAI8NnJTaySvsx42sdIIlN3MQp5xF/UQKnYDy1WSelw23GZOguL1AbCyr57/aFwis8X6T4
	VplVzVIRW1+HoPo2pVOPIaN+2JBsiHUFthddn5miFt+3d11ihkVAdEZqmCRItAEEdO0h5Ax6s33
	q6Hv6Imz7B0hhL4uMH7ICx58nLgs8brlD99y58p7dpPY7SoH6HSJNan5vQWI8WjazcR0pJyKPGd
	28NTwX4vDi8KZ3GqdxippE/QLz8pFsgRY2ifR97jKXonmzFu0zw+WygSnt6PTsOV0vXkVXzwD3R
	K8h+nYC92JUeg+4Esycqj
X-Received: by 2002:a05:600c:1d2a:b0:4bd:972f:d350 with SMTP id 5b1f17b1804b1-4bdb253d906mr121073775e9.8.1797854225833;
        Mon, 21 Dec 2026 03:57:05 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:05 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 03/09] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 12:56:56 +0100
Message-Id: <20261221115702.99742-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035707_803912_80E16E0D 
X-CRM114-Status: GOOD (  14.65  )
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5


