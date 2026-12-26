Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96725606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZkQowgXn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey9EhQZo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DZjIYmUG0H+AISlcCSHPLVP1OWlpEuZRj8gZF7VahcU=; b=ZkQowgXnb1QCAIG2C2LW27PM+v
	F+llS79HfsO15IwgoHNfHc2pgaCoyefAMUbUqQ5hzIQBkbMaEpvwzlk1qfQ8cpX6oqeZOrLmr4xdm
	fAKk5TqGgLje0Ao4aFXe5N5gwIQ2i4LdEd4WcfzCujE7Uq3M6tECFaSzuB+DS3nTjGmyiKCQpwxaO
	dH0QLire1ERcx74z/V3P9IGyvxqxIEpik6cGtKWOGPvt/0W+X94V0IHoNMKHHlGeDGJbaUGyR+Us0
	nWYPcce6TS2s5LtV3d1/9ZE0RCsJYQ6Jd0j8Q8QKaPv72+DU4ouclVlpke35uBqxb+a0oMfkILdPw
	jgrV/uag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMmk-0000000H8Tz-0v0G;
	Sat, 26 Dec 2026 08:05:50 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMlh-0000000H8Gd-1Lh8
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:04:47 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24792395e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272283; x=1798877083; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DZjIYmUG0H+AISlcCSHPLVP1OWlpEuZRj8gZF7VahcU=;
        b=Ey9EhQZovM5PXHA69cgvjHilB8OC2s1hKxIxtGydktOgUVuRIh5tQuUArKg7HttM/J
         Y/4Nt2u9JbINWx7z/p3tecISeYq40/OhDH1PNIEaS6wY/9/iAAeQ4z9CNH1d3dmMCVeJ
         LUqoAjJnl+12EXt37kSlMxhMQaJPUvFew2eatlyPstCUiUanAaxajhrpPycT7jnaihSP
         G4UgVk6MK/1dFAnOYoAKYxbda8fZ6+QSGyBcVNQC7rArEbZ8hFsjriBaLGMUGAc6UXM6
         OqPAT9CAoOImQvW08Npaj2mBJvMOJTirnJ+OBx8S0BLPRB/+BLyQqS6UjqY6WB+10KX7
         6Wog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272283; x=1798877083;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DZjIYmUG0H+AISlcCSHPLVP1OWlpEuZRj8gZF7VahcU=;
        b=xtiz0vqQrXKYGrMaOAZks9teQbUXvgye3muLGvIU2RMxVaJKR+n2zCTRLAk/vwUa0f
         NxjDAwNF0W2ZsOgrfIkw4XYoOFbUJ4am08sd058wFr/dDpNmQaKL2GyVs4d3KikDmHks
         E1WgecTJbboUOeQ+AGwRTLoCE3wXp2QCyuolhf7aa//AZ6/GkYK2bSHA68QfDg+QQP+F
         I5/M0BpvI3bxWMlD/4vf+j0ye+Bk6wbGtaPhqH/hQBI3Yv7+bIH0vDhC2aev8Y6CcdBS
         a9y+9nGy0bPCkMe/v9azyjtJGK0FhUUInUFhNIKJ1szEQO7Iz+3yIbHhmXKDZwC71h9w
         zEVg==
X-Forwarded-Encrypted: i=1; AL+hErE0R9Jb4tZ0TNOT3CbAoiyDXb2JjoZzqhMXlvsi7POqzEvOYY3DKMUAq08VgATp/0cpOfncjl8mOJwBseKy3DZ5@lists.infradead.org
X-Gm-Message-State: AB4q+uHqUcCWJWs9OWnpPk1fcUW5GVSJkpz8cGYvMXxeKU7hcq/TWn1c
	Am1Bwi3JcJFS9hlUaxSXQjZXGtlqKdjM9WgGIZWkH73thyIrOv0TghM=
X-Gm-Gg: AZFdTZdDuirKL4+5MNFj7X5wY8QMer9DEKgHUJ2rju8JkPJGHgA1DCxWqyJBUfuVN4+
	5h0xUoYu0LpxY+CQtv64KlHP5kNUTLtEjlW0iwNlVrOb49jlGsJo3c3zaTtNz+Vujc4xS+Ud1YG
	Po1nhODDNAL4HfTZNhzZTdq/1G0KPlvdqA6NQqmWPS/tj0dwd2VkTq1uRIpv9JhciaBlbnzYUJ8
	eDs0L6vctxQIll+GtZJEbLmP7lXL6+L/nq/ZEo9ifgbZL3vOtT+D4ITQnV7fm0Iz26X+9GG3Tym
	DoCxBowKsw8PJlLKDUNV4XrRqlMQjqPfDMiINTcLt87B5f3gq+PzMnyhK1cOzIlqsXqY+jT+P79
	wVmNgegnqeLj9ohMRzicZ5f6HstkfYvucI8d4/LYgJneqAfbQC0NS+8r1uI6dsUdhQ/c0sLMEud
	sttNznKxZzr+ZNs3+YtVH59ByZw1usMqMvWKX0AlyOxgJDbuhNF1AK0najamYGZdT1iI3xOMVi8
	siizpBOpM72ElIK419LbvNNX6gUZy8//jYDMCYKm4vAuOGgOA7DWQOmd1CuGAu6AXIQuWmPK7Tp
	A18bQKn5ZAgO1v3pKF/SHSSGQLFP5bxQdv7IOg1BXmkBJHUYcISqITQo01EcBkf76bD4pbQ4EIP
	/v6mzuOWiy7RsblzpKutmacJjDRb5Uv4XhIvDDeCHMBmtgzXVgns=
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr220410485e9.20.1798272283327;
        Sat, 26 Dec 2026 00:04:43 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm610340635e9.3.2026.12.26.00.04.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:04:42 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-phy@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] phy: rockchip: samsung-hdptx: Validate against the requested HDMI mode
Date: Sat, 26 Dec 2026 09:04:33 +0100
Message-ID: <20261226080434.59946-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000445_410954_00C3C30F 
X-CRM114-Status: GOOD (  16.54  )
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

rk_hdptx_phy_validate() ignores its submode argument. It checks the
options against hdptx->hdmi_cfg.mode, the mode that was last set, so
phy_validate() for an FRL configuration reads the TMDS member of the
union when the PHY is in TMDS mode, and the other way round.

Pass the mode to rk_hdptx_phy_verify_hdmi_config(). validate() now uses
submode and refuses values that are neither TMDS nor FRL, while
configure() still uses the current mode.

Fixes: de5dba833118 ("phy: rockchip: samsung-hdptx: Add HDMI 2.1 FRL support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260901201245.C9B701F000E9@smtp.kernel.org/
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
Nothing in the tree calls phy_validate() on this PHY yet, so I didn't
tag it for stable. I need it for a fix to the dw-hdmi-qp FRL series,
where atomic_check() should validate the PHY options instead of applying
them.

Compile tested on phy next. The same change runs on my ROCK 5B+ (RK3588)
in a 7.4 kernel with the FRL patches and that fix, which calls
phy_validate(), at 4K 60 Hz over TMDS and 4K 120 Hz over FRL.

I wrote the patch and this text with the help of an LLM (Claude), which
also ran the tests on my board.

 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 6879eecc5a9fd..18a17a1bc0699 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -1775,13 +1775,13 @@ static int rk_hdptx_phy_power_off(struct phy *phy)
 	return rk_hdptx_phy_consumer_put(hdptx, false);
 }
 
-static int rk_hdptx_phy_verify_hdmi_config(struct rk_hdptx_phy *hdptx,
+static int rk_hdptx_phy_verify_hdmi_config(enum phy_hdmi_mode mode,
 					   struct phy_configure_opts_hdmi *hdmi_in,
 					   struct rk_hdptx_hdmi_cfg *hdmi_out)
 {
 	int i;
 
-	if (hdptx->hdmi_cfg.mode == PHY_HDMI_MODE_FRL) {
+	if (mode == PHY_HDMI_MODE_FRL) {
 		unsigned long long frl_rate = 100000000ULL * hdmi_in->frl.lanes *
 					      hdmi_in->frl.rate_per_lane;
 
@@ -2134,7 +2134,8 @@ static int rk_hdptx_phy_configure(struct phy *phy, union phy_configure_opts *opt
 	int ret;
 
 	if (mode != PHY_MODE_DP) {
-		ret = rk_hdptx_phy_verify_hdmi_config(hdptx, &opts->hdmi, &hdptx->hdmi_cfg);
+		ret = rk_hdptx_phy_verify_hdmi_config(hdptx->hdmi_cfg.mode, &opts->hdmi,
+						      &hdptx->hdmi_cfg);
 		if (ret) {
 			dev_err(hdptx->dev, "invalid hdmi params for phy configure\n");
 		} else {
@@ -2194,8 +2195,12 @@ static int rk_hdptx_phy_validate(struct phy *phy, enum phy_mode mode,
 {
 	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
 
-	if (mode != PHY_MODE_DP)
-		return rk_hdptx_phy_verify_hdmi_config(hdptx, &opts->hdmi, NULL);
+	if (mode != PHY_MODE_DP) {
+		if (submode != PHY_HDMI_MODE_TMDS && submode != PHY_HDMI_MODE_FRL)
+			return -EINVAL;
+
+		return rk_hdptx_phy_verify_hdmi_config(submode, &opts->hdmi, NULL);
+	}
 
 	return rk_hdptx_phy_verify_dp_config(hdptx, &opts->dp);
 }

base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
-- 
2.54.0


