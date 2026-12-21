Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF89C606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=07mlzUH0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hheeUcE2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=; b=07mlzUH0y6MEoL
	U1Shg4f/j70y46sKZfdEvnJ+LrI35+vQauVgVeA40DtUNUO+/sXbEiyn2Fto9wL5k3Vu8KU06kfUh
	OUgDEvuIgEtnms5w+LanGnBp8LKhVbFm5Ha+Itah9yBsoYKKEIWfIf9Nw16UwugkhPoWMGLa1HgUi
	CNaFKpHKDriAf900f9pC7PQf6cAL+CioG1fzsVWhMP4Y9rpI2wmhU6kSUoIDUvbnzKJtyFBrzyXL5
	EAVwkhHlhZp/vUGp1t4ilsDFTptI/y8Wcg3Li2mclmtj9fk9VzTIhsQStS8a7jRpT4SXw7kbpm54r
	0iNP3F2pwGREDcvlek8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhP-00000008B6G-2rtp;
	Mon, 21 Dec 2026 13:45:11 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhG-00000008AuX-0leG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:06 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38ab58f2d41so2785887eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860701; x=1798465501; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
        b=hheeUcE2o+bepwXTyo5hfdL7QlA1cYvMNueW/BWI2E6UuHxLJ/n+3mYbdiPd83+zAK
         IkesDpQXGFynqF6vgt1U5dYUs79EONtyn2SzC2i+G7WFnwmmZ5HG3+FlREDTH/mIVqKu
         KwmaFTdoUhZsVU6VzZNxWHVQujq6B1C5PYR58a6c6Q15UrIm80RpxXf+mZ2tmLNCvP8b
         v5FQyiU7lt8izha/JSnINMmEFv55T3wF21vkZU6kKjIQwTyMrbzupnd6MsisjNGw5kzg
         z1IZawzV0AcCBI4hhFhCI3838CYjvYA4bdRYj8n6k6apmsa26N4MX2xGs2CnbEq0wGpJ
         6EMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860701; x=1798465501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
        b=FU4Wm9c99uOI54HKsti1LNSN0H88LSQVBM3CdnY+ZxtegIsgbQJ9qa27MLXi+i7DIb
         TLGF/dUl/xK4eS+aGbyuF6o+HuNXzk0GBq2+Q9j/CF6w2vsbXETQr++MmPoNZ8ERckFf
         f52gqgtzi0hQH4QKw7tgS5cHcCRaRnMyvJGfdA9OpLKju8xRqpNoW2m26buKBqBFk5D/
         fJAs9qTobUw4U0iZpBLoTYoVfjvNOnqKA0ZtzwHsyJzsot12v/40guZ3EALH6V8EESZr
         to0wQ/yhrM6fCkO0Ju9WK28HpLq85sy20iWt1FeThGgKlsvsSDkQ0Sm7zkZanhJk0rXB
         g9cA==
X-Forwarded-Encrypted: i=1; AL+hErF6r+d8yqIKRzIzE52k15sTy+Jlv7ITJtZKv4RCuSmZAuiE7eOKT1310ShGjrWtS0zl3wjjPYaNqDnovFheKd6X@lists.infradead.org
X-Gm-Message-State: AB4q+uE/RcNL00rL9OKMYP2Wz/XJNsVHvIcYeuaTwWaTNO5i8kzsMsbX
	KQ8pYUXudtgV8YplRSuk2Wqz2Ztyzi2loeAZ6lmBCasz4p0Q+wc1AjES
X-Gm-Gg: AZFdTZfFTGnK9KZpV4pBE24TpR0W7uA17D5DHl3E7V+3bnOedlme3CdMLybQoP4ywzx
	HaPLhCkJHhFDW0rpgSguARFcdtMwDmR0y/TZ/ex6r8wn49JC7+T99ii1+7evpMygGD3dWMrYj3f
	SKwIWoLfILelVruzlCJ4JpX36XnAMLRoabhjus3Zd+6EEU/P6XkLK/+YRRnmReEQp50rrJXNM3j
	hWjRM1NBccxMGLQelySMQpO/4PeJMuMj4hCy4Are//tZf7QB975/Wua34nwg5sMcFaeo+Y87mLq
	pbAQ1nLcKkeoIu3TsWaQdzfV81eeBfvjyKozNLoLcn+jyOH3Jf9+rBAOTZjC9RWLh2KXtlNYYxN
	yHtUJ0SGQU3TnS0loBC94UPgh7v0gsdFvdPk75D/SL/h7+7yMDC6r/LOGm2xa5EAOVbPrSD52Ps
	AmeH9g3Dw9mxyoGZN7dJJ8CNeWVCaA/fxf/izmStlafXDsvhfMKcrskLk0ycPOJDgoMehoHEhFm
	O3EpAV2Yd+MJHpIdwWyCubrShqGjmB5iF2mSOLKarRLuzAfMU5MjF17vND7okQBNUowkKWr7JSG
	puR4TimYWkUOPvjuXEpOeefuU5SOBTR3QC18hfLg6fF4xa50NEMp6mBFY1Qy5lT2bJH/Kw4iFP+
	jYfQ0upmV
X-Received: by 2002:a05:7300:6145:b0:387:2e08:8085 with SMTP id 5a478bee46e88-38a9a4d9148mr11310872eec.31.1797860701282;
        Mon, 21 Dec 2026 05:45:01 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:00 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 10/18] clk: mediatek: mt8167: Keep muxes descriptors alive
Date: Mon, 21 Dec 2026 22:43:54 +0900
Message-ID: <20261221134402.3672780-11-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054502_253719_0195B67B 
X-CRM114-Status: GOOD (  13.51  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MT8167 topckgen clock provider uses the common probe/remove
helpers. Its remove path calls mtk_clk_unregister_composites(),
which walks the original descriptor array to unregister the muxes.

Drop the __initdata annotation from top_muxes[] so the descriptors
remain available until the clock provider is removed.

Fixes: beb47f194207 ("clk: mediatek: mt8167: Convert to mtk_clk_simple_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8167.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt8167.c b/drivers/clk/mediatek/clk-mt8167.c
index c88c41aa7fdf..d05523294251 100644
--- a/drivers/clk/mediatek/clk-mt8167.c
+++ b/drivers/clk/mediatek/clk-mt8167.c
@@ -519,7 +519,7 @@ static const char * const nfiecc_parents[] = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
-- 
2.56.1


