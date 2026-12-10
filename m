Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F7A606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3WFSk1f;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm2 header.b=eHU68Kgd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oeLEKxS3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N3rgV1l2pMBBMjoW0dQyQItVtlPMsGoxbRXQcGE4Pmk=; b=E3WFSk1fJhUaZH
	Kpi3WRAVVYqMUxvz/hza0XZMux4WV9UsgCmmwGtIEk2wCgvbT9s/jWho11LBkQg0loiNOmDG/DNcI
	backdkvK/9l59C7CQXSHq5H0bkjAxWRFiRJu/T3g4zfIUJxvjdKyvAPgbfeyHDYvDCbs4O1LN0Avt
	BLlJFZBkGu/ALxM70qrGGplnIftBo8sMgX99uED4S6rtrl1eMjPZqBAGvf3Xt67USmc/4E6M06xeG
	O/PFfE3anYygrNkBJiuTkEA34hoFrDrxpbDZX9yGtO0akVWCITHgUdzyiC6Yh/MFPxu593HICkbZz
	fyVbR6pCH0QAhitbd68g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbV7U-0000000Dp8P-39NB;
	Thu, 10 Dec 2026 03:47:00 +0000
Received: from fhigh-a5-smtp.messagingengine.com ([103.168.172.156])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbV7P-0000000Dp6A-2nPY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:46:56 +0000
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DEA881400216
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 22:46:54 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 09 Dec 2026 22:46:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796874414; x=
	1796960814; bh=N3rgV1l2pMBBMjoW0dQyQItVtlPMsGoxbRXQcGE4Pmk=; b=e
	HU68KgdtEQSi8Mu6L2X+PhAsfrUBuGZHCowpx1Hp3VV/1sXYht/90mg4vHfpjos5
	ZDjnsA6dm461o798zb05xKuKADdOcPD8aR/fCOtCBixMmCUvvp6aIQaLhpJtlKgh
	AvDmGQJ96l4PFX86leInCOzY0hzwKt+66Gcd0atiB/EwI5ocxESGUIzW/JJvC4Ri
	sCa3QGApYpeKJp0F+EtZglOa1MQF15ljOg/+XNUTraUhCGc5mf8B+cEBzTfm8WQj
	duqQRtnM9D8Dzl+OLRfzGF++6urIW40nfhPaL+ZHy6ikt/nLM3yjLp3TW+oYwT4q
	Hv02cI2K/HznDMMFMjT0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796874414; x=1796960814; bh=N
	3rgV1l2pMBBMjoW0dQyQItVtlPMsGoxbRXQcGE4Pmk=; b=oeLEKxS3XaGqdLAVg
	I4nyGtZpkZeg/drirb9r5+jU85/7b5uxBpZMVJM2TijJswluETcOLtLYNO3Tr9rM
	y4IGoY07sJHfNzcc9COZSQfyZZtGB6vqP8q05Bo/cz8Lxo2UdeFOQi/PDiP444fE
	PG68TdX7rhYPwIw2tnJngJCFAz5azDJHIbELNxP440d5qgR26a237p2wO8NrB/MQ
	q1OY2k4GMZn7vgHvE4hfk2xFF2ztaDxCQeZUJgE+E0+cz/TJ1f0QhZEQ1PQHGeYk
	QnlkyMD+ieu25YM3tBVG0M5Tas1erKcEsRtTKMj9WM86mi0z4i1lOGggPVEju3CS
	oHdfQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796874414; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm2:rsa-sha256:DOVK6fc/fQzf/6wgj10edumnYOEjmOjwkQ7ozPusy+cI680
	i2T9eXHP244MqfQlIXTlNxBII183t0GAbdHD0S+l8xJukIC+wYqJdJYyWFjYXJXm
	pXfu0XHSEcfN0bicR9AhriK+0+yN0ARVtenGa2atxz0gqOaX1WLjyrKF8/a7Kuh+
	pUIvXLrfo2tN2DLWWdUIlNxtxQSqUkDWuzt+qlie9i7HsIS5U6qGof3T5vk3qqDQ
	7FNcc4v7KcMYYLnQeN1r5uEHJfhwJ9oeWmbkTJsFEZrhbGM07NpTk50s0Ju+fTls
	Cu2Hdg6E0xma0AZMItGa2OWXY2WtCxy22CjHLug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:25jZ7m2/GIm+dYOhPbPgfbNQ2E86lpG3HT1Jo+sdI+c=:+PHZ7C0/nYZlDdSdy5+YlX8XxBMfpg6u5G6adgHWg6Q=;
X-ME-Sender: <xms:riAaayTKurmRpnYqon3NtVkZi1jY84-e9tNw6ofjSXXku1u4irH_Iw>
    <xme:riAaa0VQIO_VP-8_0cpnbCtEuzTlxRXrHFRpaIIcHDOhAj2dRyaPSS4QivrA4uI6d
    PxB_mEE5MT_yxrJkRSsb3zLw3iqUf8mX9mJFFQPhs6awuqeOKnLAD0>
X-ME-Received: <xmr:riAaa0RkIiKETsn80ppu0XhDimgC1Ge7lXKSg3h-LM7HL4SJsMZAoox1HPGhWhDiKgYnVzn1TJiY2zDQi3foYGtDU-MT2Rm_BpD6H9l1YA>
X-ME-Proxy-Cause: dmFkZTE0x+WB+YkwZqJ00NAPSQR+fLe+woDlPrH9kgiVJEQrfyB4TFIrS1wCQQidePVf2K
    KCiWiu+0x6h2jRRBs2500oU3fJuf8OVKCPCeb3HMVx5kpi//gfKZeiir03a7H8p/2ULrS0
    Udz2sSANAFToTT9YNGfPVtBxR6EKDriCRRI+m+CItiukdO4PlyJQNnCWg+WrDf0gZneTnz
    noRH0loT+a/C1H7Pi/Z3QEmsalgx3jv7MdmrfqNtn0AX61eQu1dsImTvKtjEM5HmQ/k2So
    A5wrnwU7ttIsqmMmLBbCxbC3nz0g9pqWSOlUEvPTiym/Oon/UAQSAtfQWznF/4x+PcOhLY
    nhEL77do9EUr8H8OuXytXNbAFPgMAp4dXxBeI8FcvAbpJyjbwrNCqetpCPgnZfvaAMn6Tx
    5FBeU3/64QtPJyQq58L0UOIDkD+tHetjaYdUzFKdc4k4FevWbXRpNGZwVJt1zV508/ZGry
    rlRCFAUFBrS9WD+2ITe1S9he0yqItePzuppJR2sBR5Y7aZSEevg84qAZ/KBgKgfKQJ+LhV
    y44PU8LMUk/9SkF648T6pbzSqJIOS4e4wUMPBil1rDm8yn3I9K5KEz7IZvg4gBTW4OinIM
    A6T/TerrusT+l3sAbudl0VLy92WfpAtlkdVZeOF+bW/pHP8I2YrZ40rILfiA
X-ME-Proxy: <xmx:riAaa03K3gWXHy1wU_lRBqkCKMvJknUM5-84lnKHE50ax8ZqGnn_lA>
    <xmx:riAaa8cot0r7WBdQ7Cy59F0K7L3qjV6HyL-Igg8Lp8HuB_7ce8YOHA>
    <xmx:riAaa0OeFWFUNFVp4YjGXGK5u50ziFaWtW5wLSAIjf_f8oEKiR7vag>
    <xmx:riAaa4X96FXl3eYaKXPB5-qdeYfwCK9heH6IYt9b0J6weUft1_QZPQ>
    <xmx:riAaa1kr7J-TCIVgxsLzH4OJWy9luXkAzEN2uayTBnf_sHaM207zgeTg>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 22:46:52 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 1/2] dt-bindings: arm: rockchip: Add LCKFB TaishanPi 4M
Date: Thu, 10 Dec 2026 16:46:23 +1300
Message-ID: <20261210034624.430113-2-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210034624.430113-1-gahing@gahingwoo.com>
References: <20261210034624.430113-1-gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_194655_780313_A81B3912 
X-CRM114-Status: UNSURE (   8.86  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LCKFB TaishanPi 4M is a single board computer based on the Rockchip
RK3588 SoC. Add a compatible for it, following the TaishanPi and
TaishanPi 3M entries.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f34..c76cf4fd0fca 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -866,6 +866,11 @@ properties:
           - const: lckfb,tspi-3m-rk3576
           - const: rockchip,rk3576
 
+      - description: LCKFB Taishan Pi 4M RK3588
+        items:
+          - const: lckfb,tspi-4m-rk3588
+          - const: rockchip,rk3588
+
       - description: LincPlus LincStation E1
         items:
           - const: techvision,tvd8322r
-- 
2.43.0


