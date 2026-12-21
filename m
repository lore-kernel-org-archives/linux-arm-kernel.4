Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C74606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iPg5j2Ou;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTpnouX+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=; b=iPg5j2Ougv17Py
	6lVxkQM8l9JFE6jTAkFZHpcRx/qLKLoMvU9tXTeFn220gUukf07roy5KGnDJkQNoli8J9Q59xChUV
	QYuDiuvprvFX/HY+S/1JfmHt7ciSxu7H72p4Ristg6PyuovqtMq01ehmCJhCpi+eEC7B9ZasKPk8n
	ljHnKJwZ2CI2A4PdzgsMQbjcKUod3ZbvpMdPg8NXiotgmZIOVqZpqy0edB8llAVO5sfUXvt9mzv63
	w0awbsr07MSgFYkA2kaLQzdO84WtCb1GpLu8W2FJYPTS7croYJf0m8T4NKkVS+IjcPJZ7k61hAtkW
	NGjSHR9GxNZ+pd3Nme6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhE-00000008AtG-1rIg;
	Mon, 21 Dec 2026 13:45:00 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgt-00000008AZm-2Mi7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:40 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38ab585c86aso1399469eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860679; x=1798465479; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
        b=eTpnouX+7fgsj+TuTI3twyqc1eU1Haxvc5hXBSKRKgX9RZlsqaqw42pe7IGEYlcPgU
         on/Ef06bq47zkAnqo3MHv3VgLubkwjl8LmhHPvk8WdmmvOgm/gjXbDf7XMLslXVUld/3
         Lvvu8T6GhVTB+daeKEu9jcF9sOojHCpxRxnceg2gtwIM4rNo7QqsbbEtfxingWvxgnGI
         /m8JGFl5Bh9770zlgUvVKWHwDpIzmkL+xdtnJ83E5vMyTQxFP3YhZaW5SgKjd0O9Je95
         6Rth6Y7fdM+rrRzi1csSIDtbD9jrvIEyc6wPcwlpQr1wTnKEiMWI4ju8liwPTTI0QLIL
         V6xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860679; x=1798465479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pu2WU9eLo//wkjBYvWgK7pbBBm7aSwcBhCC1BcHxMPE=;
        b=Uerb0DM2DJz/RaZiGo7vx6bSFVt/2cIaK1AxFgZoTE0bXNy/2abcaB4/94hU2BGMPJ
         gySNPBtVjLeh5AfvBa/7kWInFz64bA3XnvYZzTFVDr1rUnRprkwd46g7fMcNQnmY7R6u
         +KaSeaZnkeWI1rEXTNEUWEDOzPEVi3XiOJnTx+oNwDQwKAN1ZsIIZZ3igRD1vOsecP+v
         f2cy34red1N9QWw3WBS43fil+oa1uTL3R5pqDL/IhWGqCpKi6l87P/Ix5bnKd7w3UOdd
         YIRckAiPhlnb8Fth1iingeUaL89cvjagNvX/nSOVpTmH73IsJj+VtacdYmWUgTBph/DX
         9mJg==
X-Forwarded-Encrypted: i=1; AL+hErECeF01NxfKhoCQ1u0JnUcjvw7Kep7F8uPfVTAUg2ppU6PCAJih4+5U7ikTm8W3ecfgzhXSaPkQe0WvCttL7cd3@lists.infradead.org
X-Gm-Message-State: AB4q+uGEw0ksqPnfKAdQI5UxBhVdwjGYto+tLlBvL2vHa9wBn8rrGUbW
	pymz1KDY8qoDqSwlo/rPnLl+h9fUFoWyC3X7CLDKDHLjU/0OEBKfDW3hlTnXVQ==
X-Gm-Gg: AZFdTZei2w7XQuPLWAOCXemtf3o6EcD+SWOoOufGTMkW/9MAhdMkylgoLcoQB9L0OWg
	W1xF16eFwjNWCXDSL4lv1qCP4gQE9Wc+7Ox2+GD4uvpnzy1QhEAsJi03wikUtEz3me7covTBgEr
	Yg5wVy+rJq61S7MYeoCUb8zsr96L3lOv2UVp1tFsMENmVYbE1ExLUApIjOMOwA3IvJ1ZPI7AOrp
	26QtoepQntq+3xL3pkobLZFYxxVHcGWfhm3klqaXO8b8ceHt3y69fWmd0WDH4iksHlISrxMHPdv
	i2cQFCaLqztsrz+hycoAaDuqzR5Oj6wq9beZwV7ey8Zg1uiiL/l9qo83IiJ3BG+SSMbWCx3g8rj
	wLMwTHJKXAQ2Duy8aW7wQbjDPv0IHobBUCHQasWuoE6eKn0nFNqtRedrzp3aCvlMVh/HmoXKraL
	5N8TkVt+OmQuXBK+kaCrrin68MYjWd0acaNnAgz8xCCBdTicfVw0RO7kkpBVITziglRSaPHsfJ/
	b/X0sm2R8b5DwhgAfO9sQGpnth/dIqccTv9rsX6S2nf/EkvLtNWwbMMduulp+6/fHq4Flvc66wc
	g3q3MqQnt3gsZWOiVYFl+PlkUMvfd+LJfwvFr9rdI6T8KB/dUMHYh5hGEcqdOVI=
X-Received: by 2002:a05:7300:7244:b0:386:c960:278 with SMTP id 5a478bee46e88-38a9a3621b1mr10683542eec.17.1797860678621;
        Mon, 21 Dec 2026 05:44:38 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:38 -0800 (PST)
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
Subject: [PATCH v2 04/18] clk: mediatek: Document populate_children limitation with pdev probe
Date: Mon, 21 Dec 2026 22:43:48 +0900
Message-ID: <20261221134402.3672780-5-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054439_602688_203E0B4A 
X-CRM114-Status: GOOD (  11.97  )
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

Commit afcec47eb847 ("clk: mediatek: Add child-device population to
probe/remove helpers") added child-device population support.
However __mtk_clk_simple_probe() passes pdev->dev.of_node rather than
node to of_platform_populate(). When probed via mtk_clk_pdev_probe(),
pdev->dev.of_node is NULL, causing of_platform_populate() to populate
the entire root devicetree.

Passing node to of_platform_populate() is not enough due to the
argument type mismatch with of_platform_depopulate(), and addressing
this cleanly belongs in a new tree-wide OF helper rather than adding
boilerplate.
Since no pdev-probed MediaTek clock drivers use populate_children
anyway, simply document that it is for OF probe only.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 1628f073eb29..8b3d01bbf8e7 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -264,6 +264,8 @@ struct mtk_clk_desc {
 	unsigned int mfg_clk_idx;
 
 	bool need_runtime_pm;
+
+	/* OF probe only, do not use this from pdev probe */
 	bool populate_children;
 };
 
-- 
2.56.1


