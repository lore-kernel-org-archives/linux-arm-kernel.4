Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B43606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OUoIf7YK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHpO1SkJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=; b=OUoIf7YKk6OWL4
	Oig7u+e6hVnxu87CFJ4oPkTAXx4R9MtV1d9NmYUIDJ+TEuYrSt4xszqJsuSFBMnTIBrj4mdnGbHb+
	HCefKsC0t48qrmcdQYcts+XyarjrstZcLVjhl5ZHKF0aUBkbSKAaV5Ka6GvSo0Mj2hMRiNCyg0gel
	jQhcc+knIM5goCNE13PM/UU2SvQ/4tH8sWEDE8DUdjRNDubiUfrvvKPUDdiAEzcABHEb2KX1twNP4
	0lf78uZy+kmwtMn9P2ojcBF3kcG1kxINpolmpSi7mgBIAVUrgZfTeVDKQ61+rTq9mo0ZdhGOXKu6A
	etZUZPqG1T6dX0hUk4Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXhR-0000000EIQ9-3jnK;
	Thu, 24 Dec 2026 01:32:58 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgB-0000000EHK1-2ysP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:44 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-866a9a463b2so286412a34.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075899; x=1798680699; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=XHpO1SkJddjQlTNE6phOm/oonlwSd5oCE3dT0dlUhbOFLlM2IlYvBs+zaQvELLLS38
         3LVWXwnkdp6TqK0OPvZ+0WiZ3eFWpBzXW0sKlK0vVBa2OrNKZyW36bZfD7MLOyhsnadP
         qNwyS/6dEiQxoAQbRXpo0RNQ9L+fjFiqEy/EsX3AhOoDLuSGGzC+fxX/srhtDlSMryZP
         NDTYNVr5l2JHRYq8Rerm3aj+XdlBYSUXK6KMtjLZCA/SrsIJuAsr6qrqoSFX1H7pZfTV
         vhkv8MH/VAV0u7o36xOihkospfuFnbZxd2djc+nn+XeP4KmqYiNfYl+q4/+VL+E5WMhG
         XiPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075899; x=1798680699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=AcIytczBxQgfA8W+fwyY/MxIsbNTv79ip1SYJ8BJAxPszFA+PzljXZwPP9sqMdMSfv
         HFC9pIBTNLKdf8Q/or5DKdgb6qr4a/p8ICVE8K3y7b/JpebWPKg6eXTv7DMdD3cgmlaP
         ZtXJotST6orQ00KECKLv6B6W3jefUz3P/A1meGqBaOmOXgUVRY5LKW6LjIiD3R9KtS5C
         cZ/h2k1uz38VJhHcVtgPDdVHLVbSsQdmksX0YsQYMaea2g1Y5efq464x0xodtXCTsHHv
         p8SnsEWSN+agf3Lc1scfLGCZqksM8GIsswRbmotxrOqQS/65y2lKUSxStzYzpPsawtyo
         zQzA==
X-Forwarded-Encrypted: i=1; AL+hErEVol0HETAvlJ6sMglk6z98JZs+S3YQCpAUVQrlbo5j/LULeW6bG8M6GfPiWIziTvReMULDcJhIqKUCDt2X4S14@lists.infradead.org
X-Gm-Message-State: AB4q+uENsG8j8UaAO6zClcP4k1NVyhvJNdQQGg6QPW4Ya9+8PtpBdY9L
	y+wfhsbmCQlFAYXikbFPF8pudQiMsyyc4GwlHhgUAZQbqCLZZLA5lLIL
X-Gm-Gg: AZFdTZcy6pVurkFus5sFEispn5d27LrOPK04iLwRWiCnAL8P5yl5tk3wAhF6BAgPv+n
	gXa8Eb//Wf2UloDaOOmLnkgQp5E05zmOXGNlOuDHYoTnx8gVWT6JjDjI/mlRgLye80S5hpnkfUI
	pRZZ7IvSL7KVenQknOcNVmrp526WWSZthk/ljkgS6OhnSiZ2/NT0OW7ZE/4soR1qhgItGEUcVp3
	UzEMQC6pcF8seoWavid9ZTxE6KX0sD6Ae2szyxbQQIg8Ov94rTdx1vYgCiMcjtvdmF7vTYdznqo
	OwIFyz6Wqk4osea96UjxRhGOekCKH7hzzVQqdNqzBZXf6TrhuwlCnitEJx712JaIqY57a+YROK8
	8WGUxwmLoDoqtT8Pa69NIpl1JfTSA2cKqNhhC0PgkidhSqfJpJtLQiiAZs0CPWiZSZlD8leGyoV
	rk2bRV1rjzcmZuawiak17Ase4U31JRSfL/kFsRvq5SH//6tKGBbG2KfJ+oTWdOkueqDjfdDrtrk
	b1M0gShYJps9bnxloXbxqsJw9LghbF9EZzTd7G5f3WLdvYGH2yrGmEcBeaZ5BMDRle54sg4xiZg
	cBpHpygD+doikpNbflO6Acrfhn15jQBsN/geVNcf6iipgyi249GkLc7rjQqa9CFIR0Tl1UphxHB
	75+Dqgzse8yq7eeLdnmuIdUgPUx4BlxRYIxBnamNEnhMzz1Gy4fAQxpPOZBbNEiZ5YWQn4Kiasq
	A4M7DXA3bjpdNq
X-Received: by 2002:a05:6830:264c:b0:866:6b2d:67a9 with SMTP id 46e09a7af769-86684080f2cmr6193235a34.28.1798075898967;
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 12/12] clocksource/drivers/arm_global_timer: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:28 +0000
Message-ID: <20261224013057.3518964-26-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173140_440640_EAA882CF 
X-CRM114-Status: GOOD (  13.28  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

global_timer_of_register() disables the clock on errors but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1b40e447af8 ("clocksource: arm_global_timer: Add ARM global timer support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..18983f387ba9 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -404,7 +404,7 @@ static int __init global_timer_of_register(struct device_node *np)
 	if (!IS_ERR(gt_clk)) {
 		err = clk_prepare_enable(gt_clk);
 		if (err)
-			goto out_unmap;
+			goto out_put_clk;
 	} else {
 		pr_warn("global-timer: clk not found\n");
 		err = -EINVAL;
@@ -460,6 +460,8 @@ out_clk_nb:
 	clk_notifier_unregister(gt_clk, &gt_clk_rate_change_nb);
 out_clk:
 	clk_disable_unprepare(gt_clk);
+out_put_clk:
+	clk_put(gt_clk);
 out_unmap:
 	iounmap(gt_base);
 	WARN(err, "ARM Global timer register failed (%d)\n", err);
-- 
2.56.1


