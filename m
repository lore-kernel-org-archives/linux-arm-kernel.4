Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80733606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hXYy1cno;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwMjVd8s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=; b=hXYy1cnobi6eSzzjeDSklp1Oeh
	SFLUVwp3BF4W2L7g7pAoruGYZGRkerkgai6OfDcboO13aMLczp7HGIfcqQcvBSp6AIaCl3TFcghY2
	YMdvlmLDpTumkUGCcna/17zggPxBOKqrECSXhXWr4PDGNui6Wsf3slltZt0ldMavl+97NO6ZLh5Cv
	EsEPEZ7//MkSSENTh1hrCGhGm59meKwOJzAm+PyxLlX7jSX0Mhyq12wQ6fP1D1abqmQR3L2VceQmL
	h0exwlf3nlgDCGng5839AcjRnBkqSCDloEV0NruK9BHlTlFlP3u5Qks89f0jRz40FkJ3rf1lk5LA/
	PIjNfwyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduPU-0000000ErsE-1ivM;
	Wed, 16 Dec 2026 19:11:32 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduPO-0000000EroX-0rro
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:11:28 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f037bc348dso17309695ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448285; x=1798053085; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
        b=CwMjVd8s1tpIakTdcMWgu49kvO8427bBwyzbWBNZR/rxRlfo3R6qCnAUEEN3UnjLEA
         EQFpBZKI5GwKppwQ+pskLhfebNTHJMbnR0A/tG3hSMUnSxQEo6aYgNSt2tPgvITKgmXu
         GKkEqGhiv0L8DYrZyBHOMnb2N17MUNYdQaax045eDShayAr8Y//jIW+49q4gHUSSIAsR
         R4O4/CoelbAEBDDnr/c3a5v3+GsQcIDUTPvwJQcFLe3eaBO99CV3+Ze4x5bjvBILXwKT
         5ictuDnUzHExiodjPRgFk1ADJAR/1eRkkHRZoVMSqTgfElL08QwS8y6s/3APsohXuh0I
         Om5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448285; x=1798053085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
        b=IsPuLfAuV9VgrOUGAqt7msPzuE18bg0/nRbCo+Y57txACwhMmNGU9QgiCT8FkRnOkq
         hrci5FtG5KRxrdL4KtiESzKwT+cZl9xXyc9p1xt+OXfM9RFqE6+ra/JTWvAfGGIc61zE
         ljPOeyg9ehrM6/VoVs1FyvvcNGkdGIGQyzKyCCXAZGQUg4vhyYzl5mHN/t1hXnuOS5VG
         Jp+ZrEeVMlKCFi5ku9fHBVEzQILoI/bkq5+aUEBjs6JFtCjPtYa19h8vDVS71pWJfFYX
         2tYdVxmz3ImVovWN+gnIX8J+/Vb8QxHn+W3y0WKL4R2gBbhwh6300pgtlbUdVxf7LQaL
         IugQ==
X-Forwarded-Encrypted: i=1; AL+hErFnFq8SIIDr2lwFKbwF5gw0E3PJpU4hzb7tZs/ezXljxlVWk+gf8ipc3fkyNKvqWSJLNM8GfAd0+v5LWWeZ/6wy@lists.infradead.org
X-Gm-Message-State: AB4q+uEvK/yQN//w0jcP1l+dGB7xH8XbAB7LsLh14AhZRwZr2kDOfHdE
	ubOt80TwhCqDJL/r8uGIygE9TzsNgAm2d0vlHLrYfFN33GV8WVKAq+U=
X-Gm-Gg: AZFdTZfSGKCKRxB3u98mox0cAUoePUhJUkNhJZgqlH5vAtl1hZH6UKAiMqOLHX1MlQq
	jZWdjFLu5Fg1w0ew8yoG4v0ofmni3SOv7sTnGSyV4Q0K9QfgYIiMCykqdfFdHT+knY81w/QebJo
	3d+W7Tt/XLPel88w1vmXOBfNqb0faSPX2r09CtA4cJtZpklKUayWb1xWUa/RTW4iRrRP1u2Q1Q2
	mOApWpG1xFJrG6U4RHJIBiNL5ujlboXB3cImoTEL2JlgKJgO51itviyBZaoBT+eW5nOSvIjzlmt
	x8qoM+ZzdG3bIkcbmE9XQ6G2WXbC12wYkTSCLODQEF51qjF4chwlEU6hFv13yclizNxOXWfMl4I
	4AHjrWxpvpIl86gHagt2Yj+NnlGpSHSOnr9mrUPXh3Xs0p+1HgWnZW/vhluYa/pwSxY6hife7JC
	lJ2xo0n0gKnrfLiAgp3sZIjOar0r6RnOoGq8CPkE2qBEC46ZvjjvWKT+0cx+yDH6zoEwGSNmULg
	SmZzZR70M+sE+GrIfDVJvs3UERknKGJEK/YWSmEmxpIxLoBLGPqQcTDBQwLMU4o3V0AgU+z1RNJ
	T2q0oLi2w67V1vbcdkUnL1GHayeqVz6zrQN4O+qQkqbhF+hfkqQ6RvzpteAESUCzRl05Mv5zESF
	QRBXIF3KEGhZUOYraApOvqa1u0nPv5klfSqs=
X-Received: by 2002:a17:902:f645:b0:2ed:edf:4e7b with SMTP id d9443c01a7336-2f51ff8d21fmr36677525ad.38.1797448285063;
        Wed, 16 Dec 2026 11:11:25 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm55784375ad.9.2026.12.16.11.11.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:11:24 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: g2d: fix GEM object leak on repeated buffer register
Date: Thu, 17 Dec 2026 03:11:17 +0800
Message-ID: <rc-300c-20261202-vc-245-ee4c8ef8d715@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_111127_385949_B919F204 
X-CRM114-Status: GOOD (  13.77  )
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

g2d_check_reg_offset() lets a cmdlist set the same buffer register,
e.g. G2D_PAT_BASE_ADDR, more than once. g2d_map_cmdlist_gem() takes a
GEM reference for each entry but stores it in buf_info->obj[reg_type],
so each repeat overwrites the reference stored before it, and
g2d_unmap_cmdlist_gem() puts only the one stored last. The overwritten
objects keep their reference and are never freed, even after their
handles and the DRM file are closed. Any user who can open the render
node can repeat this with DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST and leak GEM
buffers without bound. The Sashiko AI review bot reported this leak in
July 2026, in reply to Pengpeng Hou's patch that bounds cmd_buf_nr by
MAX_REG_TYPE_NR; that bound alone still accepts repeated entries.

Reject a buffer register that is already set in the same cmdlist,
before any reference is taken. The kernel appends the only
G2D_BITBLT_START after all buffer entries, so a repeated buffer
register has no use. This also limits the buffer entries to
MAX_REG_TYPE_NR, which keeps buf_info->reg_types[] in bounds.

Fixes: 9963cb6ef9e6 ("drm/exynos: Deal with g2d buffer info more efficiently")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260722040832.80135-1-pengpeng@iscas.ac.cn/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM=y CONFIG_DRM_EXYNOS=y CONFIG_DRM_EXYNOS_G2D=y (object only, no new warnings).
Not runtime-tested.
Trigger: any process that can open the Exynos DRM render node (kernel built with CONFIG_DRM_EXYNOS_G2D=y, on a board whose G2D is bound, e.g. Exynos4412) calls DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST with the same buffer register twice, e.g. two G2D_PAT_BASE_ADDR entries.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..df7081597260 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1026,6 +1026,7 @@ static int g2d_check_reg_offset(struct g2d_data *g2d,
 				int nr, bool for_addr)
 {
 	struct g2d_cmdlist *cmdlist = node->cmdlist;
+	unsigned long buf_mask = 0;
 	int reg_offset;
 	int index;
 	int i;
@@ -1056,6 +1057,11 @@ static int g2d_check_reg_offset(struct g2d_data *g2d,
 
 			reg_type = g2d_get_reg_type(g2d, reg_offset);
 
+			/* each buffer register can be set only once */
+			if (buf_mask & BIT(reg_type))
+				goto err;
+			buf_mask |= BIT(reg_type);
+
 			/* check userptr buffer type. */
 			if ((cmdlist->data[index] & ~0x7fffffff) >> 31) {
 				buf_info->types[reg_type] = BUF_TYPE_USERPTR;

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a

