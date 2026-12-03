Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B33606A335
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 12:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PxYm2fqf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHtoZYgb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gGBPYJUqehUDRD0Q6zVqhjZO2b5MRuXk6nL7JCDo0tY=; b=PxYm2fqfFVxN0C
	4apGUa4X5HXX9tZI3PpDFLt/pvJxIkhUZ/Mcb6NAJxY34UL0iAVIUKsYMTwbl79AWrSwad2T19A03
	jLXZx9BgLVKC5MFnV9zi9AfIvCjWI9YC4GVAfnyZqmpo3T+3VH0qINjp1c9q6DlmvXm1Ng+xOZk+d
	EeWvLD9vNyv9flXYse5yFiJbmeI++0AfudFSJV6sdjJHfyT7UWJ+7kn/OQZjOrlLMLh0/UMOejCgP
	YTVL2K1Pm5zdA6ty8KxEXeXgdSg4u8ksx8xScC/yB5SmFeJENNO1USsgQmpZnDkAF2Rg51jreGQl3
	n1lVTTkaO/sxG+EJ2VOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5rp-0000000EZZn-3wrG;
	Thu, 03 Dec 2026 12:24:53 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5rk-0000000EZUB-1UMY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 12:24:50 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-386ab9ab619so21632821eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 04:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300687; x=1796905487; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGBPYJUqehUDRD0Q6zVqhjZO2b5MRuXk6nL7JCDo0tY=;
        b=QHtoZYgbrd1HA0/bSbEarqnIZwCDb8w1+kTJh33IJhQPbsYC/mxKhN96gc4N3V44Be
         2xK2xO1TbjtyNGCnVK98yvmLnSXTJv/cEAdExvC6JzEJ4ISiaU91luwKl8R6EIvFnj2F
         3GgWuZA0UnPpxc2ob9j3SoIUs1uOO6iTN3zVVmj2ZSbcynW+D2vU36ltzzEn2sG2IxZU
         +BFS5+HgT2JTPF0u4IihrPKs30QnQdMnNYmBPhbY3s6EwuIg8i7idmQKX02g9PkZLB35
         +0FJw/4pF8m/nMgjKPvfiRHZKSWqCGwHPGTzJKAqtRcjgTSW/rHHQ/R9C2F6kWQnoQZ1
         a0xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300687; x=1796905487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gGBPYJUqehUDRD0Q6zVqhjZO2b5MRuXk6nL7JCDo0tY=;
        b=X6emhibSNKSA7+5Hjzhx7wFrxHVbk2wQGZYX34/WLW7XukonPNAUxE0P9zaSqi4rEc
         X1P11/Dfd2jYSQMEEqsKFpmuFWtiIsmh1PNecM14ZzCVgdIxUg8k1klghJcFbFEfPXWQ
         swkpPcwLfx5NJAXNkRQpPSHYz+aXmRXZL3EGNr1MvmfaWhgqA2AVWDxrD5FHd6hqhju4
         YsXHOWsEpIG6IM5ASpE8wH3ogu94Et+wcws//mdg6etaXhvf+B76g6py/JWWxw0WuHZt
         R/yED9HdwamMdM0d08mLkqnz8zuaXc7/XH+9RcBVK9wwXj8TzgjX1fpBu5G/aFLbZPYf
         QkhA==
X-Forwarded-Encrypted: i=1; AL+hErEfpbTs60HZbTkvOqZJxPShxIGlbf/cdTVho9FLHFqk0tmQmnR/LG3QXrX1YJzsYoxbnQUoKxFMSFJHtPkpgyG9@lists.infradead.org
X-Gm-Message-State: APuU4Z/X2i1NhsRXIHFUcGFG8H8vULU+3sTz54iuImkRqOqs6YYFfAo0
	2h2f4bCdbR3EEtiibgK879UhV+QDJwcNFuv787CMILcJpSsaLkXb4F1Q
X-Gm-Gg: AZFdTZfJ8i2iOMvkdi8AmnExKjHWUQvqKVxIbuTF4akNRbNqocifX2ZZEtG8vf/edtb
	RukgRcGU2qvdZ8us62FN6p6Kcow1AFTqhBNms/UZk+v2WMUwNdUWz4rqLKWFPWT+rrWAw8+HqmP
	H/baVOuVbM4q9o7kTlSo+tmdhv9xrOF/7A3QoPmtuzeN9yXo12Jjrgi0ACW3ayRl6tI1PxtuHzs
	mYSYKk6hrxAG4vz6gye610hGmXEbBTly1VrlSqhA0MiIIwoIaAzyf1BWlJGZmu1SdCUUw/vF9ca
	1vdez9v0i3iHhTKGyLJuaVAabNnxgVSUyXpAZziKZO/r85owS+vD0MoAmjJy98+qNvVDG9Xoun7
	rXuKCoZyjKGQp0BFItcd/XSpiSA3mC1rGGEPjY94lbT3bJZCh0W5gWr9MrAzfdn8NQRsuXc240c
	HAef8oc1lZ7Xgz8IXNjGpDtGyC37kOQMUYRS6pHoRZpyiCj+PaudpeO2AgbVdTjuKI00UqYgIYy
	zOWJ2+9lZVOqzlJBPjHb6Q32gpNuBL8AvkPoRO2L45DtS9fptDLruC4mjYWbeXhFWA36zfEnPFg
	v2Ftqm7mbjmnvaiZLkj8NwFfqU47SqAuD9w9YlG1m1stACNwiVpG1gLzjV2MCVN6NI0GiG3SwcM
	=
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr38142055eec.11.1796300687378;
        Thu, 03 Dec 2026 04:24:47 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm108777099eec.25.2026.12.03.04.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:24:46 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 2/2] nvmem: rockchip-otp: Add support for RV1106
Date: Thu,  3 Dec 2026 12:24:12 +0000
Message-ID: <20261203122416.682071-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203122416.682071-1-weihong.guan@gmail.com>
References: <20261203122416.682071-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_042448_414901_FC3AA829 
X-CRM114-Status: GOOD (  13.57  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RV1106's OTP is read as the RK3568's: 16-bit words through the same
user-mode sequence, 0x80 bytes, as in Rockchip's own driver for it. It
only needs two more clocks, so add its data with its six clocks and the
compatible. The RV1103 uses the same block and compatible.

Tested on a Luckfox Pico Plus (RV1103), the node as in the binding: the
OTP reads "RV" 0x1103 at offset 0 and again at 0x68.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 drivers/nvmem/rockchip-otp.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/nvmem/rockchip-otp.c b/drivers/nvmem/rockchip-otp.c
index 7eb834516..43712b6f0 100644
--- a/drivers/nvmem/rockchip-otp.c
+++ b/drivers/nvmem/rockchip-otp.c
@@ -387,6 +387,18 @@ static const struct rockchip_data rk3588_data = {
 	.reg_read = rk3588_otp_read,
 };
 
+static const char * const rv1106_otp_clocks[] = {
+	"otp", "apb_pclk", "phy", "sbpi", "arb", "pmc",
+};
+
+static const struct rockchip_data rv1106_data = {
+	.size = 0x80,
+	.word_size = sizeof(u16),
+	.clks = rv1106_otp_clocks,
+	.num_clks = ARRAY_SIZE(rv1106_otp_clocks),
+	.reg_read = rk3568_otp_read,
+};
+
 static const struct of_device_id rockchip_otp_match[] = {
 	{
 		.compatible = "rockchip,px30-otp",
@@ -416,6 +428,10 @@ static const struct of_device_id rockchip_otp_match[] = {
 		.compatible = "rockchip,rk3588-otp",
 		.data = &rk3588_data,
 	},
+	{
+		.compatible = "rockchip,rv1106-otp",
+		.data = &rv1106_data,
+	},
 	{ /* sentinel */ },
 };
 MODULE_DEVICE_TABLE(of, rockchip_otp_match);
-- 
2.47.3


