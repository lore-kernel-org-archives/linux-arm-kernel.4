Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902DA606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 05:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KurleVLM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSD7N/8d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tsJ1szEE3q+ntnWa64ZnWn4zPe0XFGUW1A9qbDqNCh0=; b=KurleVLM/DtvKv
	EOZBdq670hF1B4TsrmVzkmT5NTaVqHGWHytTXCSi0dmjYxj+wFOyihcx4ArCu1S3C0DTVgR1kPYk0
	zuK2ZQX1cqiyQ2L7iGW/DAWBRLxnTnWKGoKA8I6U9RbQ2fnFYM3ywKLGJTQeBgLX65904u0lMHCUB
	FOiPsT1xYjYFQNjvsA6mLYs27ZxnL/8anQhvJ6K6zNHaUlaBC7YCam9RjcJdqg1JExyWYeUiEFoHU
	WFaTs7y9X0czNvCdwVmWBpWBP/rEwiaRW7tJXkJrLKz05WaJnGTYT6qxPiQvl5eaZjMYGBijt+unJ
	9XZbi7k6tEE3uQh6M8/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZhwq-000000021Al-3SS0;
	Sat, 05 Dec 2026 05:04:36 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZhwl-0000000219Q-1eCg
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 05:04:32 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8a07078200fso967091b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 21:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447071; x=1797051871; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tsJ1szEE3q+ntnWa64ZnWn4zPe0XFGUW1A9qbDqNCh0=;
        b=pSD7N/8dFb4/FiemLvHvz+rkZq6q/o8Jg/F5O5RQJdhd1+fwbJSwSeo53gHL7fVZDh
         0mSVujjVh/DUNo0zIsz7DYuSWf0ISvEaRBMKwB2qpW2nY6IkY9k7T/dxlmepWzaq3kFK
         NKBe5guahEW165Q5T3jk8IDseE5Km+NnM6TNaQ2wCKU2ckcef14m3nt2e0S4543FJXwl
         aBvqe0Cip8q+EBSSAcYrwn5Ey87kLrtFYcnS/0PLumGhziasca+q5sJ4V0Z+HMW2PSDf
         qvTmMzozkWInQdbmlKwYc+xLvR4ztuEXvOU5zEsyo5xt3P3a+yM7I30kjuXXEKzSx0Df
         I+4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447071; x=1797051871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tsJ1szEE3q+ntnWa64ZnWn4zPe0XFGUW1A9qbDqNCh0=;
        b=G3C11itXPaMUWhu5l+Xphbc2ix0H4UpYKGXeig/4vU8OBhnhrRcoMGppr8Kf21+eUY
         8vH9bj/GiyjHoU/IYOlDmR1v9til/vJApMRkiBlTDW2sx72/Rm99p1AXiHLJm775LPY9
         ot92QBQe7nQmwbLKoUtX/9V9oarpOVf92CRtwggceAKs1acaFj/EuOq9cwsSSZ4cPT4S
         qYD0X7aFmEqghJakFAs2s0swLtBlcqitetLV7HbfZuvT+nhzo5Ysg1yvPwvEOrJHUO5g
         VFXe24G+63vtNk+gjens0ATtmM3IGLPMNv1sQC7TYeUtwriwjc1OxtuGnRSeEh6VwrhK
         i2DQ==
X-Gm-Message-State: APuU4Z9bO6trD/uPSFFcVVOLYq5nw6HqfuGw4zKIq2/Cj4HTCLanbUPr
	O1XxM0+fmMRmfR0ua1SDUTotWYFdOb73R9BHNMckY401diGGPG/trwXu
X-Gm-Gg: AZFdTZcL5/Dg9jOPqKACd2BE+sNQIJDr1RZ9fieY7Ti3Df1nm2GhFO8y9cPeVE/icGZ
	5TiOzqJF3BkHSRPCJsr3wc30gtbHQHNztGYo1GIHBgSuJLm4ufz7t+gmFrbnqU9kVfUNppo8lRb
	mDyIpUhCe+e6YQYxGqcDzL0Mckocw9VKCVldcMkdJsW6IzyaJ4OOlk/myrJrdbkUQRNWOqd0B5f
	7XcALGEYw5Zc5tUbEw8HjfgJXK768J/3TEabtIrvEFI+9JnYJzaebWlHjQ2f31BxO0xzRNW6upx
	g+ZDPI944Aeox3dZmdgFxhGFEctYpLy5cbe+KTeGUqNRivp+QkHE57Yvb3K8L/0CrMhOm8Mb+y6
	70GhX8+SC8+OCUGM4Y6MjZ4Ywr9PR5ZRJ70pyY8faWoAapmIqq8zJlc5sxD9YdvdYgb088ufa2r
	/lnvGOJDa9FnygVX6s0kQk8awouTHclTFW37cun9HVZSrW8BUj7QsfoQks203z8gLNT0AuQeQYO
	i/erN1L0fisLwE59ToRjK5F3U+xykdcMlP4vIlQMbwTL9zjcnApZqy1H+rN/7z389aVbvSG3c14
	7OFGAYtYmJCBiR6xM4/lV9Vqhs2StTN6bR+L5aqxBnACJoaj19fJBlByYylAu+ZzLpEcsmQZ85o
	912g4kJCuWi59VvdQTL4ybeIqHhQO3ycOLykfSHjwq/pbrru7yJdUtXbhLafusO9rQeRlCoUJ2b
	rvOw==
X-Received: by 2002:a05:6a00:3d06:b0:8b6:1c5a:e38a with SMTP id d2e1a72fcca58-8de2a699aeamr3612855b3a.3.1796447070739;
        Fri, 04 Dec 2026 21:04:30 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm2829470b3a.4.2026.12.04.21.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:04:30 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH 2/2] ARM: dts: marvell: armada-385-linksys: use rgmii phy-mode for eth0
Date: Fri,  4 Dec 2026 21:04:17 -0800
Message-ID: <20261205050417.61345-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205050417.61345-1-rosenp@gmail.com>
References: <20261205050417.61345-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_210431_431975_4F982128 
X-CRM114-Status: GOOD (  11.89  )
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

eth0 is connected to switch port 6 through a fixed link. The RGMII clock
delays are added by the switch, which is described as rgmii-id, so the
MAC side should be plain rgmii. This matches the Turris Omnia, which has
the same eth0/eth1 to 88E6176 wiring.

mvneta does not implement RGMII delays and treats all RGMII modes alike,
so there is no functional change.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/arm/boot/dts/marvell/armada-385-linksys.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi b/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
index 58ee283735e0..3005a3afbb59 100644
--- a/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
+++ b/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
@@ -98,7 +98,8 @@ &bm_bppi {
 
 &eth0 {
 	status = "okay";
-	phy-mode = "rgmii-id";
+	/* RGMII delays are added by switch port 6 */
+	phy-mode = "rgmii";
 	buffer-manager = <&bm>;
 	bm,pool-long = <0>;
 	bm,pool-short = <1>;
-- 
2.56.1


