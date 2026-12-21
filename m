Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443CF606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QaJJZY24;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=c+qJjtvH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8aGBoYm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=; b=QaJJZY24eiRNVz
	Xkxf5lnYQ60vU+fJ2s6pdtdFkZ1CLjfsgsMF94z62YDr6OWT8NtbjA7Z1TTzuQt4HarwRWe9go/dD
	DORm2Ys1Al7hcnr0w7/kaoke9iUjFUul2dGKMJBD73W5id3gIGo4tTDUn55SzlYrl9T2ejA9BckeF
	V9nPZTLh9rh03ON/8PBx+gcivXLkbEIiHXENWqchbv46VwAEhNYX2ouEyAayMsZlr5dqPYckZqdDB
	62rfoqlkpm+1sL8iHLKnlznXsfWS02Bi2V3JjFTemWuV0mBJsu4U7Sp9zPDHqh6utad2yZJ0ykz/U
	PKC7iA4n1hHpfbf+dmBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZVB-00000007Z59-0863;
	Mon, 21 Dec 2026 09:16:17 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUt-00000007Yl7-1SEW
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=; b=c+qJjtvHAqAPCvyUGj19VVPinP
	kX2L/kCxgd+ybxvORO+ziVGP0e4l7l8FMSkUIdRuJR9F4V3zCVBS+qD3QG0VznGnQX5LAOzv23iFV
	BZzaO+Jfhwd3an3VXtYBzbW1DPqD2bc9DttmLfik0dD5u0kjs48UlyI2Pwj32mQoijnlcwg2FJYiz
	Xaq92Zx8w0mcTL2+RGsUfgdJ5jRSV3Wot4l/DsTQqHQeenp+om/V4CSRBLkX/jVzxvXAxaxQKcXnO
	1WvNk6CIaL76rVnOuV1NuMn8UfUSG3jmM7M3R15iIkKxBjw3TmG/OUqawumND/b5MGfFQosfB7qNE
	iYhupp8g==;
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUp-00000009yPm-00OV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:58 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so2065731fa.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844553; x=1798449353; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=g8aGBoYmt6EdC8PCbCGbIciNo7ZW5YQQtC2HHoK+yNQWRldxzc7BzBzh+KJC6s30eK
         9nl2YIqbOyhba9j+9ZkBxGklCtla9L+z/cSOTOvMZ8S0/qELtqWRr8L1C7Xcyh6PxxqF
         AgmcQoRCC2pjj5legPmWpBVFcERKt1bpeyzvk4xG1Z608/GyG8t1Y2GZDMvfe2DVGzsx
         Wfmuvkws16By4wwZWRBD12en1yvOtamuowjfAHl8qQqQyRVzt/4sshvy92xiHIkatocF
         WzF7bvGRTNJecSSnKg4Kh2uTAVEHHc5TCBsWEbyBeZSLS9PKdN9iPEm11BYLGPKVXAak
         9MQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844553; x=1798449353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=dfD60QCoRT70c3K3gmJiALQiltBPwcVV94orFNoCFEVNyCcFu71XTf0+QuenyUmHPs
         Ms58U1s2VGqnhoXCWB7wyLIEuOO+HFA20VnJCSfZuXfqdPovgSRo7RZ7nFxZTkae7fws
         arJ1ntR7qIn457Sg/6bLmyDcA7Xg23ua3jPiI+ZqkgK+YKP7V5vs3i8H8mcBGV1dtCs/
         HRe3PaGnDkOH7oel+wmw9zlI9hPgaFa8Xy0JCc8+SrYcyrItg6hriW1kfwugUXWT8rYr
         c8Rn9P6NXINoYXsHoxyNTkYIEiIBZqUe5PjHqcWTjeQAwc22V14rP7eo84w/LJk97grB
         qj2Q==
X-Forwarded-Encrypted: i=1; AL+hErF1fCDAxfxQCwEe3+WKkZKG0RGnsw2Im1G/uhUUgf/hcUwXk7SY59s8NRggfE7JIbAgDDj88ZRJiqyTqvNC/SEL@lists.infradead.org
X-Gm-Message-State: AB4q+uF9HPm4/hH0dZBFmXMuiRPwSFoTfgCZxgV0NzO7c45gcjEsppHq
	tZcQ4IQrUy5ZqAJz8QshO8UKSDv7eJGr1wygivAFOYIoRHTIwZzPIcnbnZ7OtlFt
X-Gm-Gg: AZFdTZfzVHfC99FNpFAvsBcasJ1RUv0YvPjJJppO0xQzdzQ5cX/A9mcLSOw9mb5sp12
	QsJ67LOHmUky90/NErC7t3hM/6k+QzzF3m3a1lWq1K0kj2vSgmFJD72CXEVcMCO21RQicu5btC1
	11wdpfBfVhmJgEkccZ+pt5jBL7B9drIOiq2BG/aTQQ4aCDaWbl95t87nNuyv/jS2pXN5q8cX2K7
	waP11VZBXtmvIhQq/OwI1ewIGUPxplNm3KFddI0FdwMbIx8N+w473wKR3kx280+wF1dC9LDf5jl
	fAGUXcpT2KTCViMuIvauN0msBjc6cS5pnss19uaQEShIiRjd/Osmm5e8T4s89Eff9dVq5TgVa4d
	7+nlDL47OhnMZ09eCuB9cEGd0rQyH+1QDgSeMtI3hKfKcTW2y20nwPFWCbVRXf4hAvLY7ilQf0x
	mO3nlhq1NxVmy3F0UofgeAXHt6a2f42HwzJjxEsT+x5bl79OM14XQKWbigW0R+G/j7QiPllUEuG
	nXyt//xfNeLRYVwVOkAsIfQ7htNZUinofVPETy6I0U00/SR/QxB9NLk4P87MkYcSKx211TrjZZq
	lVWqpo8JQ9hRJOFrAj09fB2hQ+zY+F9pTEcudgcuRdsP/7reTNdbopEriPYVM8raXCz1kSH1EpI
	YWSQ5WC+3yWQVGIjRVEp0
X-Received: by 2002:a05:6000:2dc5:b0:4ef:d91d:1d15 with SMTP id ffacd0b85a97d-4efd91d1de5mr2995638f8f.55.1797844541626;
        Mon, 21 Dec 2026 01:15:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:41 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 03/09] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 10:15:32 +0100
Message-Id: <20261221091538.17135-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091555_265098_AA6C06BD 
X-CRM114-Status: GOOD (  14.46  )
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


