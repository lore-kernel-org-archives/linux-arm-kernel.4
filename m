Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABDC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lgniMF4H;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGH9H1OT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=; b=lgniMF4H6cOn4yTc84x3G1Dw7e
	ilXG+Ag/6hd0PjIWYEueJIvh1IVgSSGlVL4zmtKTxrDD752f26dSw6ze9t1+s94+MMN9PGyyZHslC
	QyifYOWpkVUQWrtaJsCl4kV9rq7KycX4+O4y+5zxRp79ieE12trJUx/NtFzPcYXvSTA+MjiQGtSXI
	5gokv5Mnyjiis2TUobxEHYxWldKkDzlZxs9aXWzNWVO+oOvRmpafkk470tqk1wYI+QzbGYBvrTAwB
	X9GAiATqHincEjny1WuABZxrHtZVX3c9c7LoqCjsyd8SHVIpE+J5IdSZtwT5wXNvnLrA9bDeGJlu0
	I0FHrkow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSm-00000002gbU-3Gzw;
	Sat, 05 Dec 2026 17:22:20 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSi-00000002gak-3GhO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:19 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8b271e573adso912800b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491335; x=1797096135; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
        b=RGH9H1OTYo8I7FYUv0f0OA2N7YCp2B2HoMhmlXI0TDuQ77ZF9t9qatVGws455St8fX
         wUjcI0ipadRz0dm6YmEH/OysEfdcnOHAirW0zpAsRhNpC7rejT17encs3kWZL2GkwYWU
         f3RWL8nNxVOSBkAN7bB5YTEU1eCVy9ah/VSbqZFhpgsRlFcsJ6Udd/3J2xv5Cb2CCzMF
         IcHBdGFnU8GJhjozSTxeI0vf2WtHzM2kAZhuVu4Ollr15Fira+a6KP69LfrHu9CSKJl0
         U+1cfOKsmXXIMbfe1Lk5ISC8vl0cdDHu4CYEj1ouKQiAiWKy/4XeerkcdMPLT1q/kEwY
         jnkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491335; x=1797096135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
        b=XT7NiAr6L0M2LNgWlPNu4wdOg8L16JzOLhJMGsP/e7Z5f73e8yJFeWABEvIwJQYB0M
         ZZyg+vWthtS9WQBXfFG3F3yT/7Jr+eyew2KgKr2PuHPnECXbtu6QFj66vocn15FNUIJA
         v7xIh6X5hLFmNFVd4gWrIL/zuXIFu0TWhoGqZ25xmJywUh/t6ZAaKqieek1z/ojFLw9l
         1eKXkhlnsR8iawHNCjjVonCwa89R8lfQYlYqQkZMG7JlsPHydhKRVogG5utn2I2QihqW
         kcGqionF4qtNzg9gQQm+lnXYm54fKY7roy7Ve+mQG0F3n8ZH9rEn69EBEGORqPHgKKL5
         E0sA==
X-Forwarded-Encrypted: i=1; AL+hErG1kRB7Kwu9wZSWKBO0jBTo9k14LQvrdiqrtGsB/TF/X3KJ6kXK6PWxxIp65bbTsVHR59cC7ugUeDuWvqxJgHFu@lists.infradead.org
X-Gm-Message-State: AB4q+uG3x1so8qFiiixDDYEJ5EQU61sA1LYV/OMKtTDpPOblKYMi5K6l
	IEg3hSaeAK0TYm06Oy3YBzE0UbMZYmM+Fn8YrcberxO4nYcyJtJ1I1Yz
X-Gm-Gg: AZFdTZcKaOHI12G0GbI4pXxr4I111LkaHkluZrdEEaMbjkr6qG2VC/uhiGuIaoPh2aV
	QvQK0o5KMaNfvmJmehEjODPdVoDiFFY7D5wlpjUPQOS5XHvXBYJb7ulr52OKTOpFXeL1UR+P/EK
	fdnNZP1lwSMy8Hfk/yU1xIxavpuhm+wbpayxFo5nfSjggiCMbSpOmUit+bVtKib45hHSIEVa8Hc
	A7Au2GwqMhPr1VLRG9lYpiReMCe5fCkfItBaL6IcPntGNAel/JX9mD2WymvrUVwZe7SbL0eBEn7
	a7BKu2h80Wf69J0s2cplETfaQz2S+qH2/hoDlyumY38YKfQ8kHAwvNtCFasjsqDJMy+dFUqWcdr
	oQ1QKC6qPlZxwwPi/SVJ86vdEnzo4h2PAg1dIfMp5lRXu7bwsKM0sdXz6k2mwrmH2SnIwTcExan
	QkNhEJ9pH7Pn+DUtJBpykMKCikPuREhv4TDV1N4xgW2kZmudsMRWp9rawaBsZtUlsqquHEJnUUN
	YWkjFetPsDQfqwgOvXRk9EUzG77sP6dlgp4Eu3ajWxeiXMOR7IQt9OYbIHQO8zsCIYofWivgP9I
	yZLcJ1KxWOr3Sg37lgW02cWihRLuCSQfq/6S9X+MSLLnpyxC/UDDIRMLjVEeOLnppH5tAx3IdSL
	LQNToWc32ChQr17HIwaYicZNMmLSgm/4Oe1buX+zzjdQxfw==
X-Received: by 2002:a17:90b:3912:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b5e05d670amr5066961a91.23.1796491335549;
        Sat, 05 Dec 2026 09:22:15 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:15 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support for RT3883 and related SoCs
Date: Sun,  6 Dec 2026 01:21:39 +0800
Message-ID: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092216_888409_D4FC7764 
X-CRM114-Status: GOOD (  10.83  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds support for RT3883 and related families to mtk_eth_soc. It is
similar enough to MT7628 that it can be added alongside the branches for
MT7628.

Tested on ASUS RT-N56U, RT3662F, an RT3883 family chip.

Not tested on the other chips added in the patch series, those patches
are RFT. If there are no testers for this,
I will remove it in later revisions.

Related OpenWrt PR: https://github.com/openwrt/openwrt/pull/26849

MDIO, the PPE and reset recovery are not supported yet. RT305x also
needs a driver for its embedded switch, which is not upstream.

The rt3883.dtsi ethernet node will be submitted separately to the
MIPS tree.

Ho Jie Feng (13):
  net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring
    setup
  net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the
    register map
  net: ethernet: mtk_eth_soc: add a per-SoC TX done interrupt mask
  net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
  dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
  dt-bindings: net: mediatek,net: add ralink,rt3883-eth
  net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
  net: ethernet: mtk_eth_soc: add RT3883 support
  net: ethernet: mtk_eth_soc: allow building for RT5350
  dt-bindings: net: mediatek,net: add ralink,rt2880-eth
  net: ethernet: mtk_eth_soc: add RT2880 support
  dt-bindings: net: mediatek,net: add ralink,rt3050-eth
  net: ethernet: mtk_eth_soc: add RT305x support

 .../devicetree/bindings/net/mediatek,net.yaml |  67 ++-
 drivers/net/ethernet/mediatek/Kconfig         |   3 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c   | 383 +++++++++++++++---
 drivers/net/ethernet/mediatek/mtk_eth_soc.h   |  75 +++-
 4 files changed, 466 insertions(+), 62 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.53.0


