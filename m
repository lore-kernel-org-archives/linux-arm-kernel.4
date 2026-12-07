Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AD5606A699
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1xvuRFTe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvd/6CJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SDxd9jQmohamiUxSd6R2TvQiZ35mLzC2zb/wJoqmst8=; b=1xvuRFTeognHhUJXB10dUNcyTJ
	SApW2srNAEZhsiaZTUwoaKhjFzabQWJ0mmz2uoWgP1MEAEad7zJelebZWCkN+t2euKFEYLaqDuR8o
	vWSBM28Q64zYSchJckWOLcYTbH1wQeyQ9h8cyYHavIxiP4jwI8ivVo0GgxtR1QffXxpxuB+yQ4D0A
	X5n+Rkz00dYFk7u76oYn+oILlZYXdkKfe/l2ZeUdLr3fuwVGrFO7aaYtr2QZjWIaAHoCPgcDoCoXx
	nQC+LovGt0cKnolJyz9pK4R+ITaER2WOlRv0CLvhA8w0Kt31NaxsyeVBdjn868XButP/2Scwy53DX
	6yottftw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeG-00000004Krm-2ieV;
	Mon, 07 Dec 2026 01:36:12 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeB-00000004KmG-13qY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:36:11 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2455243f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607364; x=1797212164; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDxd9jQmohamiUxSd6R2TvQiZ35mLzC2zb/wJoqmst8=;
        b=lvd/6CJKXoHxs+EtuM1uBf1NDO3ZngtigW3OiaqU/xOAhR3qW8QT/XiLOoPoMiQoyl
         8ILIQ4bnbHJQNkVzMCmYBRBgQ2X3mccfLlJN3PH6KsoTBjxcT4qRjT2hd8cbTPBJYY/z
         d+HcFexMtq4UK+n0q8qzu+1WiPcIdxm4mAWcQ8brBdMtzEK0vlT+0T7KVU4CPXXyqZ7B
         KkmURmKReHyVuk0WFl5thocGnww6/LwnlJPBQs0/3JDGfVvSj0/JblVz9ICqa3xkn733
         Ho9ASA5nfIAmdiGZAdYt0IFY8NmeG9g99t3v/MnUJnx1uXkoJlFKujFBEWYI8prMK7jj
         0TSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607364; x=1797212164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SDxd9jQmohamiUxSd6R2TvQiZ35mLzC2zb/wJoqmst8=;
        b=JI8wIbUK9MkLcvD8N9qyuZNLrkIEyI/fui9q88hTsnSf233Cbex+dR91Y1D1e7ix6p
         dT+41BrVs1l624RoSsHhfxOOQ2cMEz8xXUL29UnLgnlUGksky/xhxDcLBzZQ89AI1EnW
         rrkQUlaEfyv2XSpjRzTDEJecOZEej/LqOMqYDoR833n+4ZRMFxdK3iHh6EtLbpuR0UMK
         VZt2VnR5i4SQiTbFrGEeSexBfRS3TwyAl294gw+lu/J4fBWvaIunJC2Fbz3NTpRh6Cd7
         dBjpnreiy/KdzC6t0xrcsk4N47gH/eWFjVETfVPPp1NP1KEXhn9skGPMvpfjG4EYdaCd
         Mi6w==
X-Forwarded-Encrypted: i=1; AL+hErFvDFmmWsjsgzBN7kyShnbd2DtdsfCdUcBF9EkG2pnhUDgsh4gTMBlMPrJQuXVZzo1v+tJ5SkIPg750ilqKEzTZ@lists.infradead.org
X-Gm-Message-State: AB4q+uE4sqvzTY4re6K3XsJErODNFMpMHCgRNrnibI+0NIqc1aGvxqgL
	ngOChwKiFOq9lG2eyeFlxULbIAWXsFtdz4Vb+dUz9I9zfxhowJQE12l4
X-Gm-Gg: AZFdTZeA4lUqO12pMxeGwkrXqlL5osVfRbvYMSScPvKyF4+M74aJ99Ia9TvtEqQSn7I
	gm6NExrgeSEjcOgxpa9QXDKEJEt9X7/8yYMxOp8h6FiRE9yJz4yQeN61Y6cFRCXfXm3m/RWeFdT
	0iFXoY5mOs6xquJEzLXVcWu/kg0E3MGBjyD7aESv2z5+0dsasAgG9L697mLnFpz7vU+xcMbP/qF
	hTRQm7n3jsoeumIEjN50BwZMHUxd1RdoEzWioEndCkerMIZA/FjYanqVrDaBaWp/alAxP/5nU1R
	AL37cdxD5bxlqAdBZ/GOlOL+QwnsXTPaJ/IV6ogViU6FctlHxtweiicgjjCpfASshCgkd09Ma1z
	GjnVsTitA5y+PrpSQ7FISr+Ordq587waAB1Akh6MNdaZvt3nhJZbwOtFncQFskioK51XYW2mWRT
	9mitpcuhxu0YtEx6SvVXA3IGi8+1y4+n97ORFZP6ulGCMbh5Q+oTuSbVf0Q3VHCVA0LdGgbCldv
	A84sFl57h+oUIILahbhVlomo1pE4UP+O0Y15RfyBReYOKXAUoL0fp2uGQXEkVofo16afNh+VvDP
	8EsEqSjogieOORQ8KyPmI3W7q9roriLjB9czfDyjjy0FGYzig+7n7KnM1D3i2Y6B8+suV/nLyGX
	45zJZr4YCcyH7Z/mULFwars/i8gmBw/djB2onRlAL
X-Received: by 2002:a05:6000:4714:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4d1ec16d2f3mr15481506f8f.47.1796607364147;
        Sun, 06 Dec 2026 17:36:04 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:03 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
Date: Mon,  7 Dec 2026 02:35:28 +0100
Message-ID: <20261207013537.329845-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_173609_861861_A4DA89D1 
X-CRM114-Status: GOOD (  18.42  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This small series adds calibration support for Airoha AN7581 and
AN7583 integrated PHYs.

The calibration logic is quite big so I decided to split
the driver from the mediatek one to keep things organized.

Minor change were needed and just additional symbol to use what
is common between mediatek and airoha PHYs.

I followed the naming pattern of mtk by calling the new source
airoha-ge-soc and related config.

The calibration use lots of static table and software calibration
at runtime instead of using efuse to calibrate.

There is one pecularity where some register and calibration needs
to be done on port0 first and then with the related port.

This is O.K. as port0 presence is mandatory for the functionality
of the integrated switch and it's assumed to be always present
on the MDIO bus.

MAINTAINERS is updated to reflect the changed code.

(this was tested from a long time and also verified by Airoha for
correct order of calibration)

Changes v7:
- Readd missing patch for __mtk_tr_write
- Better handle EEE
- Better handle master-slave config
- Better handle locking on trasformer selection

Changes v6:
- Fix deadlock with phy_package
- Lock the bus when using the MMD package OPs
- Better clear and handle cross PHY register
- Fix non negative offset in calib table
- Add imply for Airoha SoC DSA driver
- Fix wrong documentation description for function

Changes v5:
- Add review tag
- Add additional helper for phy package
- Use __phy_package helper instead of phydev_p0
- Better use lock and unlock for phy package
- Configure base address for the phy package

Changes v4:
- Fix typo in Kconfig
- Prevent out-of-bounds for zcal_ctrl
- Protect concurrent rext_sw_calib_done
- Validate port 0 presence for calibration
- Correctly set shared local variable
- Use phy_package_init_once for shared tables
- Better handle early exit restore
- Better handle phy_select_page

Changes v3:
- Address comments from sashiko bot
- Apply review and suggested changes from Airoha
- Rebase on top of net-next

Changes v2:
- Split header register patch from cal_cycle part
- Fix missing EXPORT_SYMBOL_GPL

Christian Marangi (7):
  net: phy: mediatek: export __mtk_tr_write
  net: phy: mediatek: move MTK GE SoC registers define to dedicated
    header
  net: phy: add additional helper for PHY package
  net: phy: mediatek: split Airoha code to dedicated source
  net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
  net: phy: mediatek: add calibration logic for AN7581
  net: phy: mediatek: add calibration logic for AN7583

 MAINTAINERS                              |    9 +
 drivers/net/dsa/Kconfig                  |    1 +
 drivers/net/phy/mediatek/Kconfig         |   23 +-
 drivers/net/phy/mediatek/Makefile        |    1 +
 drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
 drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
 drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
 drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
 drivers/net/phy/mediatek/mtk.h           |   16 +
 drivers/net/phy/phy_package.c            |   59 +
 drivers/net/phy/phylib.h                 |   78 +
 11 files changed, 2686 insertions(+), 531 deletions(-)
 create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
 create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h

-- 
2.55.0


