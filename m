Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF93606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fjVBSs51;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeQRyfTb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=; b=fjVBSs51+ID4wf
	/9f+9Xw+Y/ZDEegHdNlmB08flMK8kLbXoBI7Ho/1aKkguGpKUyJwbgqSdfmrMTbBI+Pz09QEG6C1Q
	6OolxTEXip6X0erBwRTFuVG68NU0w3Kjx9a+Zdd8bzDDRmJNvqEx6ykivGMDP2J2o1AQt0jB4QzQc
	ittD0A7/G5G31qo+A0z0MdPHezOqQcEpBQJSyM/48xnsNUYcf8AfzIECvr9YZjS7c8Ou6Y0KlnzfV
	qA8hygK20nQ1AcSesOLWy8Zn9CFJVw6HcSrJJb/afNgctjSsZxyB3BXw3E1mCKiohDrLFs05D0Q51
	eJgNI5NnCZ9buENE6NjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU4L-00000001Scn-3N73;
	Sun, 29 Nov 2026 01:51:09 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU24-00000001Qx7-4BHE
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:53 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-385c497bf94so10914721eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916928; x=1796521728; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
        b=SeQRyfTbOLZdkOyFfVOq5qXeifh2DRTF4ybPQFFoFi+LyVj+QsPEUMIhJ6YCZPR/5X
         g/mnPgyn6gEgucgBp8iyrtLJ0+xMR1XPM4pJtxyMU/Y5XAYtPnNDBXH/eqPZce6lvluI
         qXGfofeaMzGtRG76frn2nHifDEZRHvOyp09c9ktBhntA/6wo87KGy5OPHUEusmVC0HiB
         hjg4QxJVjN+aluAPLmKNUlJkInobdaVVeG0qRk6ne3TujC+aNIhxukvCiT3ubaruQWCK
         timA9h4quXVW1Cd7thwAjAIsiznus0qI03BfH6JbcUBt9/2clJXoiBTGPbdnylPWZunA
         BpIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916928; x=1796521728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
        b=dPJ7SFZSFTiFYBDlh9sC9xLJBEIvpd1Bjs/3SXbADEhd+KyZVLDJpSxZIGMXMCDSo0
         Heajd9J/uPCb/8XAdiinlAqI2lBlfGfLGiwoU5BVlv64G1ZNKLzyP1DFJPoIWRqYLvQX
         AbpkfA1jQJHPPBbV81LEP7zWDI66+lFyFAWTC3KLHL6F7tWZV5S/uU9fCdXCiTtelnbc
         tq7ygXMtEl3BcwPItLNdXjOVkGK3DHsvPnFzdTxaoCORrh4Cs3IirD+BemVPXpHczIdA
         SKiV5ITh78VYfQGg0v7MImZ7rMGwgr4dqby1wy8jmsFCMWOb9D+/+fHd5XrehLK0TWfo
         dvDQ==
X-Forwarded-Encrypted: i=1; AL+hErEf7KFszluXNX25F60QoyDIDTnD509HQBRGmdFVNdArDmFnHP0N8ceMGik8SJf/2K1QYm8gKOp31CCl4VxanRBU@lists.infradead.org
X-Gm-Message-State: APuU4Z9MHn4KpWNePqU38AxVhzgYXTaal3PLq/pDTWCN92UP6ppyQE6N
	KkPOpujOGpiw4+ewuJtDa9h2MExarIIHAxKD7eBDHLsA8eYuJX/LSPCU
X-Gm-Gg: AZFdTZf2PyL9yZzVLbU7DYppN6l9OU+0dPeW0lpYQ4PYqn4CGOBlJ2zNp9+BQNS32TP
	KxpybfpQfIMKGdlnDURu1lBUcV+zWskc6CMEvyN/tgi10EkNgO/XJmpoHYiF8XU2yv09g5harnv
	Taiekmf5F4nGR7jnma/stK08hQMd1dEflmuqMvjBAo4m2iiyP+TyZtoMK98RWnpnztOwRMjWkM8
	hDgml2oYwPjj3NJbD0WEtOoR5alnPw2WHxCc94NmnXyvImgT1W0dHWQFSNes3OvTmx1uLwGBGAA
	9mVq6VYVLLqmNCWkoW26FcYCmfMeRlWR3BnGKVphvIIlui67kXz0q8BwqZFd26o+2EJWcGlU/to
	RLZlMmTqef3Taz+G7v2nquAcg65D2VrG7pa0Mzd14TGjISNgBvpEoqCOkyL8zMYlR1XXwSWTGVq
	4PL7/tiOZby4J5j++PuWviAYrIoM5qXH1xIWiTlxziyUxA0EglTSxMywUKELwqEExTAr/TtxfLJ
	3Lt5ZB7k/oSdSzr+E9QHhkFyy4zU7wbkdRvt77ERVzCuhRPRwVEpop2qX8Tz0JcF+GmlK4g2lx0
	4rLNf8YdOrorxDmjUC0n/E2XeEKR3hDMOYmkZ/gtCltUfE+lXZjJrb4/dO9+WvM=
X-Received: by 2002:a05:7301:1402:b0:386:119b:731c with SMTP id 5a478bee46e88-386119b9d83mr32141325eec.35.1795916928419;
        Sat, 28 Nov 2026 17:48:48 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:48 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 25/33] dt-bindings: clock: mt8167: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:37 +0900
Message-ID: <20261129014745.3375923-26-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174849_071060_BD0FB902 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- MT8167_CLK_APMIXED_NR_CLK
- MT8167_CLK_TOP_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_VDEC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8167-clk.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/dt-bindings/clock/mt8167-clk.h b/include/dt-bindings/clock/mt8167-clk.h
index a96158edd817..527186fc592b 100644
--- a/include/dt-bindings/clock/mt8167-clk.h
+++ b/include/dt-bindings/clock/mt8167-clk.h
@@ -17,7 +17,6 @@
 #define CLK_APMIXED_TVDPLL		(CLK_APMIXED_NR_CLK + 0)
 #define CLK_APMIXED_LVDSPLL		(CLK_APMIXED_NR_CLK + 1)
 #define CLK_APMIXED_HDMI_REF		(CLK_APMIXED_NR_CLK + 2)
-#define MT8167_CLK_APMIXED_NR_CLK	(CLK_APMIXED_NR_CLK + 3)
 
 /* TOPCKGEN */
 
@@ -64,7 +63,6 @@
 #define CLK_TOP_DPI1_MM_SEL		(CLK_TOP_NR_CLK + 40)
 #define CLK_TOP_AXI_MFG_IN_SEL		(CLK_TOP_NR_CLK + 41)
 #define CLK_TOP_SLOW_MFG_SEL		(CLK_TOP_NR_CLK + 42)
-#define MT8167_CLK_TOP_NR_CLK		(CLK_TOP_NR_CLK + 43)
 
 /* MFGCFG */
 
@@ -72,7 +70,6 @@
 #define CLK_MFG_BMEM			1
 #define CLK_MFG_BG3D			2
 #define CLK_MFG_B26M			3
-#define CLK_MFG_NR_CLK			4
 
 /* MMSYS */
 
@@ -110,7 +107,6 @@
 #define CLK_MM_HDMI_SPDIF		31
 #define CLK_MM_HDMI_ADSP_BCK		32
 #define CLK_MM_HDMI_PLL			33
-#define CLK_MM_NR_CLK			34
 
 /* IMGSYS */
 
@@ -120,12 +116,10 @@
 #define CLK_IMG_SEN_TG			3
 #define CLK_IMG_SEN_CAM			4
 #define CLK_IMG_VENC			5
-#define CLK_IMG_NR_CLK			6
 
 /* VDECSYS */
 
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB1_CKEN		1
-#define CLK_VDEC_NR_CLK			2
 
 #endif /* _DT_BINDINGS_CLK_MT8167_H */
-- 
2.56.0


