Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C814606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TYuaY5RI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=X24GP1ri;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b39fb7aA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=; b=TYuaY5RIoTXwjW
	2+RSjQxwWK6hp/TX4U+3shZBa1kU95myHml446LaOv/mmr74ArN6da4AiBD/mbQ8A+TxkkTG37vrT
	zJpFktlUpORook3JOOBDRXffOLT4ct+kiekLdmZIFucT7vR3PXYclULpTNr4AUZaGNi9f7LIG0KlV
	Z/PXZ0bB+LVH/XSmlT59Dpv4pFm3D8/ZC2HuZqsdjIWCHnlnORWca0/5R9ezRJrpze3gQYnWQfpUA
	+EFYrj78KScUtXDeXEz0t1DskFD2hkpHR41MpugVFy9wfCtskQuqXRB1HTRMB0TPR5fLDwAC9NenU
	yKaXqITG4GJ2TtO9geZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdi8-00000008C6Y-1D3u;
	Mon, 21 Dec 2026 13:45:56 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhn-00000008Bj7-0abS
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 13:45:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=; b=X24GP1riGHoB1vU6kMRlXaVjDt
	unmxyD7CavXNCv+G4sS/P0O6nWZJoUzWNsf8N2cWAlZBQzpYzXsrXo3Pe8LzVgsB1Z0j1HiqI9znD
	nul17JHv+glnnW7JI1xgDUQ50vE3Zq3edmCE3VpsM1slX7gCh3jraxrEtgopHnsGqs/3ojDyYEpKi
	dggKrBh/AKpwySei2lrktzHOfHSTf6m0RZzXzoj3BN9ry3PkD8xNCCPoMZnKfcX12pb0ymTBBbUpg
	eLCioPEkIC53Ndin+tCui9bC1H9XVLQVxyBYzfbTqwvPvWS0ZSeZ+gf1wwY4x53vHZmaDoCW2WAtL
	jzDcs2Dg==;
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhj-0000000AUMs-3p7D
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:33 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-15ea896ddc8so5342661c88.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860729; x=1798465529; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
        b=b39fb7aAItEBzUijDd406N8t9avF6/DaLJPWhREsuSBYzT+i+nxCmcCjHzhLHa8P+8
         LTKCrAsKnfkwOSUltVaM/ZH7VIQUgi8mre+sqfvezUAvri1oBJLqlgwmbCpb1Sv6HQqS
         LaztXp50RJ0nJCaYOU5UyrB8AyHEdl2CG0Z1a2LlGMdEGJoVOnLy6tB5ZW6FNsANDZxt
         w2QtyHe9n5lp7A3s5Lbc0LbVF/zVptrHd8TG/vY/gC7o0m8bc4d29qm3ZCFP6rEcXKVk
         eDTf2GSTxJc02L0z4U76q4Ew7vDbKuRtChI/gQ/OgJq0Fa2J78KWN3l+vWOaMDWyQ9Jw
         XqHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860729; x=1798465529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
        b=W++achJXic/gAt8xd9oii4G4JKGXl6hbt0lMFJZ/EiGqCK1VKEpBj5zjfeYNj1advB
         KKm/PbPdNF9QYCjzEtVGLtcF8Pe00umuIAbhFFz8csgMo5xzWzdhmlaMwkwDgT92b6v1
         e9PpFUkNdQsD9UtqBKbtou1rhiu4bcexSIPOqR8VFwdfbhnKPecetoCh1752P0Xk3GsE
         P45okddKVjrtCNwAqGevlZvRZgbJ3gXpNYcpo1gDUt3MT1Bm2WR9BDYOy+C1YQcEV6Yj
         ldh3wogiaxUsb3DMimpZmlskbfi4B7m3zFQCBXaQqVrBvFkGWGuC+M/ZVixHLGwV6Q1H
         PtnA==
X-Forwarded-Encrypted: i=1; AL+hErGgNcOlslCHqVeAuZjRFvoJaNoe2O2GEsx9lhBxlqVnf1v7XqVV5UEoYiNVkqU+chRhcWWwGfcV30XDt35qkl1r@lists.infradead.org
X-Gm-Message-State: AB4q+uH5IafNRJNbjqv3TDiAojJbbBGb8Ue4dEKLHmAtmWadJYJ+rbte
	VbSHbGpO3wD9SHjz1ISpQI2NRfUvRWflsmpUDh/oO71elgigAcQvRTF4
X-Gm-Gg: AZFdTZc5f84lArOKWfcISAZZi7sSjUdz2NvgmBIHWb2YTuBvPN0b3LMFjYcf/c1pPx6
	ksTrdCisrDaMnHHC6Iuu3br8nH5WkMbfhZkfAoRhRTob59N9sm7jo6Gv0qUKM76EbEQYk/FjQmJ
	c3q5eHkW5AJYlBYGxGMNrMBaGn00VAWQ+6LFPTZ/ISJRTnuYOIIrSAXAV6Zr6P1icfwd19TouZR
	eRpxauOKRp41/4MCtp9nDG5NlIhY9ZefjDFrh8iUb+lmgggnPFUo5nUIp0RVuHTDkz3VMbk26xM
	Cht62YUGfKW4tKS8pCiyoWZYERquY0V4UWpWA3mTVWjq1npaQVYsbzuZoV6d+v4eWWMKFgCqYJ7
	7iI3nWquvQXn/n9cOUV3wybwWuQwcE3ZLdnlww2TUCLKVxlq10SuGlgfocoxD6QMtoYNSd1JQmX
	khW9BZLgAXSIy02ibMSoMZc1pzurgoWG4c+to0FMnqVF9QIdktuBARhi2P9kviFhznA2gOSEicG
	sD1EHYl1vfGkuJPhrbcIarGTrKTQrHrn3t6dVKw17o1MaKFm631iiS/kppVekViDUxP13Du401Y
	KGyCruGw/PhKTPYy0HYfe1JdCgs/f1YcV1GIlg1vs1R2xhdWy9x6dT9QVQ5GRVk=
X-Received: by 2002:a05:7301:2f8a:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38a99fedb33mr10078289eec.4.1797860728694;
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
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
Subject: [PATCH v2 17/18] clk: mediatek: Fix MT8173 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:44:01 +0900
Message-ID: <20261221134402.3672780-18-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_134532_177227_444E4AB3 
X-CRM114-Status: GOOD (  11.93  )
X-Spam-Score: -0.2 (/)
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

Migrating the MT8173 infracfg clock driver to the common probe/remove
helpers stopped using CLK_*_NR for onecell data allocation, causing
a out-of-bounds registration due to an missing dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez
---
 drivers/clk/mediatek/clk-mt8173-infracfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/mediatek/clk-mt8173-infracfg.c b/drivers/clk/mediatek/clk-mt8173-infracfg.c
index fdd994736e83..2feba32da252 100644
--- a/drivers/clk/mediatek/clk-mt8173-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt8173-infracfg.c
@@ -47,6 +47,7 @@ static const struct mtk_fixed_factor infra_divs[] = {
 };
 
 static const struct mtk_gate infra_gates[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBGCLK, "infra_dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "infra_smi", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_AUDIO, "infra_audio", "aud_intbus_sel", 5),
-- 
2.56.1


