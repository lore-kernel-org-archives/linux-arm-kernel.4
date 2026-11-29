Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9EA606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B9LYxkaD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGs1m8gg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=; b=B9LYxkaDqcm75p
	pIrNUNcw9hd03BgOdigtWSyt/A9kK8a2bDU2L0qWGI7camJGMBQMIioFLavUCzqrRwdV1grotFAVd
	gICwBQYU1+eTVPBFoW9lalG05gxBGjKJv/J/vVvfOPWByBJA3PerGEBu0wPjoBvfy2bXLP4vh1mEq
	TSmfQxFotzTZg74OPpO+jnuulFeXSecBO5ZTsrDyZPf3ScB+gp1CgohwhqllOSUz6XNQ4yA5pm+fy
	mB+IG/4i3mXfKy4Js6YKZtj0KPzrpxwLq2MppRko6a7/PNJc2WBqTZdCScAfsvf1BEXUEMXOD07/C
	tkNE/Z8zh6eNTUk3ysbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU5X-00000001TON-2EkN;
	Sun, 29 Nov 2026 01:52:23 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1Y-00000001QFk-0nor
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:18 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-380c28f9e35so10179785eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916895; x=1796521695; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
        b=DGs1m8ggPAPoiULydMhgH54VjIi6KjFkUTBHijlDNfvFeKT77beACQd4DsoqC9Otnh
         X6DsTnQz6wzaRCdPSKwoFx3O98Ddf06+dUd4oOTzDIEcraw6M3BiDPioYHbyEsWTsrwf
         ztYhhpK7+FfWKH8Xc57jI9FCiSS54QI9VeReknR+PfW+jtQ7LKAAwRaIt6h8sYe4oKiD
         ML6iC202Y1wgrFbWpwV1Xz1/p2LurvoKEPiSAge94VoM7pJOMwjxy5jrtTngKxzGUB5Z
         V5eIqQ51MSJTJqiWY7nH5MhEI+gMf25fU4WreeLPrxYTL1htybYjqE4JJnTEZVsxHp+E
         4XpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916895; x=1796521695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
        b=ioAkpxyp68+zwnuor7UjeGgVJn6tsSg7EYEBbujtQakUKfKZYOjU1dGFIqIrwfgj1O
         ujyA/hiHKIBgv3DMMycT/CDEURsCget18aHnGS1cnG/8cChuiMqCkRzIlH6RWbrLvrtR
         rIdCS6+JkoK4JcWm3568X6ikDOAZCoRpoBSJenMirZd8NLJNShVOcDh5s+LxKmH/jIoN
         +k++hkmpAqB3Tb9B1YUh4wB1EcCP0remEw36ZpRKAl8O/pBFYITjqSOwpXaKbN5ghRf0
         GJ26a7s6hawifffsuggmGUrXe0BlFWv+ApVGz9ZKhp6lNQvLF58X9pSES7etS3VRFniS
         qcgQ==
X-Forwarded-Encrypted: i=1; AL+hErFuVzyY5P4wBwsoTCMAF5U5Z2YLam/niWcV7jNeT5YvpAR35ldOJLTyns2RdY2VETKR8g0J5u1L15fCQ/O/VRec@lists.infradead.org
X-Gm-Message-State: APuU4Z8QnfTjWoKySPG2AfEX8hdvx9LI2Q7R5/6/lk4ARAc6P5BKLOU0
	7UrcgeQ+ODULVlmVMGH0Ih9OWL1Iv6ZRwdfip5nWtreu2Ev/JT1kQoS6
X-Gm-Gg: AZFdTZdg1MKl0W067A7WsaLcD655am1Zegi/494HCu5yXKGYCYGz7RszGmgy+n54sUm
	IheoMNzSgqkZXrXUkfPH1E5grSXhpFUcCI84V36YrdtrKm9cJg70FMxmtVF7g/KLfSfHd6Y9rCB
	Ro+lU9w2EjdmEtePf1eI+8n0B1bDLALNaS98kPC35Xqd+tQsptjnr1AEbqO34kHnfXmFS2kUj5Q
	LVkGwYatLRPHPB5UqLUCxLmY9zvt9RWM0k0yqHR6G5baDvLL2zX5W3uNb7vxbZ/nSbWLwKQc656
	hxicDx+YT5h8oE6rwH3YbR8Whedj6+Cown8NfbgjND4LgQRUAvk2BgBqKZHvZvDSEhhX9Azac9P
	cgvFHG7ZefZbORNq6rRia6aYgG/e3PvAvSSGh54P6XFMbOT1ZgRCMInEnfuLFrjnCyHoru0fIVm
	2WANgXs1rLPXKUHg/F4fCgieOHzd7ib5JJ7Hwwugddd72VsEWMObMT2iz3XE1pCQkdmdKoRo/Jb
	9EPhZ5Iw/ru4sR3UnlWwnX0g/4Y82EuM0ozQaUwlecT/XP4+AVca/mmie7IHfzA3KMQXQPI2ySs
	wizbiGiX22JqoU2CF6cYNWje/j3sxY4+aUVXJua3rA==
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr21212141eec.15.1795916895248;
        Sat, 28 Nov 2026 17:48:15 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:15 -0800 (PST)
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
Subject: [PATCH linux-next 13/33] clk: mediatek: Fix MT8135 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:25 +0900
Message-ID: <20261129014745.3375923-14-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174816_249673_3EE8B052 
X-CRM114-Status: GOOD (  10.89  )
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

Migrating the MT8135 apmixedsys clock driver to the common
probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing an out-of-bounds registration due to a missing
dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 3dba20de43a0 ("clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
index fe868417de48..2de7ed9b1510 100644
--- a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 
+#include "clk-gate.h"
 #include "clk-mtk.h"
 #include "clk-pll.h"
 
@@ -47,7 +48,13 @@ static const struct mtk_pll_data plls[] = {
 	PLL(CLK_APMIXED_VDECPLL, "vdecpll", 0x304, 0x31c, 0x80000000, 0, 21, 0x2b0, 6, 0x0, 0x308, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixed_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.0


