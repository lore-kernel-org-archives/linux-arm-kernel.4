Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F33606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pZiUfmSm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAip6c76
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=; b=pZiUfmSm8C77uF
	mUG0Ek4jJXJMVqTkeSedN/orn6NvYpVJfhZT1UuNEqKCQSEDaq6EDD2riZdpXFKgovL0YiyIPfy65
	n1OfLywSZTBSsQ818EWiq/TNboFa/7biA+4WyQ5Ktg5+9X2gKDpbtHa3u1oHyEy+pKCwyuq47v043
	iL0uOypNQN5xm4zL8lbMCYQmJn4uXb3mfsvcBsQdxRVX+IbTutbDduLGDKMfm+wtBhfGGvGwklUEy
	66SKaXflfgU17ytghOIw7cpwqVCL90mEyWv7G0EPrUTyKMawazgHiJI0JnA95X2I5JF2gTs2gTD+6
	nlvNW8mIZdR6OS2f6BvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgZ-0000000EHYd-1zzu;
	Thu, 24 Dec 2026 01:32:03 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfv-0000000EH3L-39IS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:25 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-865be8e64d5so1525334a34.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075883; x=1798680683; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=xAip6c76deyE6zuavulhVsat4O6mY6rFNQIAX62c7Acnxm2E2JV059A0Oz9EXatBrS
         uVypcr1ar9fWSpfCpN80sdPgGtb1KDFKCr4uGCgAl3BGmXcS81MLzesADRi6V02dHxlE
         EZQTVIec4j8/WBWza1cr8dYhsL81CbZ3AkIb53BAuI52lmBOsVoRBqZZkC6OnGZiVzan
         26yueI+4xaJCQyu2HHz7RlWWVWjfjzKzi2thLzaC/6SFCSRMehiqriFM6rsqlgnqezmo
         TLzGvaNkibj8mgGNS5/lWBIdZGOcKbX7XXwRnrsEO1Xb9UmIFzGqdoA0alUFGJIc7ip6
         fxng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075883; x=1798680683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=xJuRioKnEngvkz5ty2qlSJkA/5jwz+EbyXNDUE2uX0ZBAw9eWsjmdjKN89IKb11Dl1
         yrH7xHoU9G7poHUIAmI8gj1lTme2Ws541ifBFBk3C7kEObyzldaiENZ9C/A3oovIHvxf
         wmvNCNPYxLgHeOq6qXKBo00EhipIRQij7HaNaCDvrX53ilSBMRMOwcjWk6FdCj6N9IOt
         cH6pfgzt1BcTYqGY8bZ20y1NBu8olr2ezxCiJqbsDRTwDy4myauDWXNL23HSKDdlPDYN
         jaz/6woIG0WRpxoBJDQUvYWzUeq1kIOeemiR/b/ePDwXVKQjgWCp7SQRD7mjByC32PCm
         sZLw==
X-Forwarded-Encrypted: i=1; AL+hErGYjAq4fr8pbSr/qvF8g3RvSSDDhxqq4JvLN+7sMwaw5yobW6vmRp17yGSaZ8m1qn6RnO5XUm6bzb66BDRK/zkH@lists.infradead.org
X-Gm-Message-State: AB4q+uHcUA0jwlzCJ5dufWOfoZRsGoiBWZUwagcELsCDeTyywmM4Kf6t
	ZcZXuQgeu8aLBVk2OjCh5ODegFttKfHMCwBRYJP+VOaYQTIUVqlkTgpb
X-Gm-Gg: AZFdTZehPseBtQ6jhF9ixmoj07f//nNdNzfG4XOU5dUA2XfZNz3pr9Vn8bZfIop/aUC
	CA74xO/iZVF9CLIx68UAuV/oery1/Rj+UkqK5j3fybR/d+18MtijhEDIlbqtla2nXrYtIj3VETU
	WRbTfBaFvq0lBnUoMX4FcW3a6gvHo2d9XvQUKD29Sw7Pl3l/qVBwK2871WMJPb2wNVQSUfMModh
	3WIgU9OpIF1zoFmNKwoCk01TTv9SsLKi8J10M300cwegC4gwrCT7fCpHPBmLxFWR8XHRJDw6ZGv
	TJpkYmxzJivfRx9tx1I1PgaRMGrUGw/hF41ctFMX5wREfCnwiGXEOEwlzRtTaIg7wyLPJYYnHC8
	CHjJE/84Mw53RNIosoor35hA71LQIXFGaRRRVTneWPo1ZuQ1l9DuNvuK7cSlRNNeS3Sn+Uap6JO
	LY5Gbk4eTIpnK25meklmKg7XGwryRGtsu72W3kdEVony/hmVfCnimsTqeYRZoq5UndXZ8G8dkBM
	aWe27JnxlYAIJekMdtO7FNl3UJl2Y3xqfxrKUkkXtifEL7ZlQtVF6TkpcumU249piAcLABqzmob
	/0JCEsx9tWKgb1JEPEQnegz+Y1zxZHTz/gT4TElI56YJLkkHa4q2CbAaxn9vtlOVTvCJkhjCPOj
	PzZr8sklOuoAYXlCW0ebguEgz8ifV0dzWq/jZUYq9PPLGtz8O6Ymf3vAUmacTXnxcv3tIlRokI/
	efeIp4nURQyO3ibA==
X-Received: by 2002:a05:6820:6ad0:b0:726:f21d:d307 with SMTP id 006d021491bc7-73ac6d376b2mr5932908eaf.59.1798075883042;
        Wed, 23 Dec 2026 17:31:23 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:22 -0800 (PST)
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
Subject: [PATCH 04/12] clocksource/drivers/imx-tpm: Release the clock when timer_of_init() fails
Date: Thu, 24 Dec 2026 01:30:20 +0000
Message-ID: <20261224013057.3518964-18-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173123_824484_76ED384A 
X-CRM114-Status: GOOD (  13.55  )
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

tpm_timer_init() enables the ipg clock before timer_of_init(). When that
fails, it returns with the clock enabled and referenced.

Disable and put the clock.

Fixes: 3825603a8076 ("clocksource/drivers/timer-imx-tpm: Convert the driver to timer-of")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-imx-tpm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-imx-tpm.c b/drivers/clocksource/timer-imx-tpm.c
index 92c025b70eb6..78f9ee161deb 100644
--- a/drivers/clocksource/timer-imx-tpm.c
+++ b/drivers/clocksource/timer-imx-tpm.c
@@ -199,8 +199,11 @@ static int __init tpm_timer_init(struct device_node *np)
 	}
 
 	ret = timer_of_init(np, &to_tpm);
-	if (ret)
+	if (ret) {
+		clk_disable_unprepare(ipg);
+		clk_put(ipg);
 		return ret;
+	}
 
 	timer_base = timer_of_base(&to_tpm);
 
-- 
2.56.1


