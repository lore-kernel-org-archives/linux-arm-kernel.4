Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8020606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rn15Wd3h;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzlNmmVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=p1ci/0lIgmBmsiCJCwyz6PnmgkyYtlUQkwE5aJ4McDE=; b=rn15Wd3hLr3F4NRoJH3UHWXcMG
	IihvyS8i0vSNQcZKV2I1HjsDp185PUyxt9IjgsO8MBg78fa/T3CgiHNe76GxktLSenTTTlkHsmrZo
	MueFQoYyq22xq3IQJA2kbSVadtdlQRcFuYAHNniJ+0HUQMBZsOJ8JxIgvJDEgbbXhtwRtJ23NJDx2
	rAOfrxLcPcssPeiNZbtMsbEVaQ6copqL/3JEvz4ji3dU3EkuJ2nxETD+mM5mFSsQFw6/pWd8Fx5jn
	P8JEA5O5gMC0y7a2ycSXidS9n9r1O6l6dNtW97pp4ECvO61+jSCiEOBjjmA/EuGdbvCFCAvLMPDZF
	uvvxwfdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gj-000000025P5-2E9I;
	Mon, 28 Dec 2026 11:14:49 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gg-000000025Nv-0mNP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:14:48 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8dfd7870927so3024149b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456485; x=1799061285; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p1ci/0lIgmBmsiCJCwyz6PnmgkyYtlUQkwE5aJ4McDE=;
        b=JzlNmmVrT6Qx9d9+KmCfvgjOEbYqk1fErtWicZRS2ZfXe7x3tQr4hSWn4b2c0MuPUt
         FJAaouhJeQMbTTpLIZbqUPrLBCjadQuZfs4aaWoh0kwTspty8hLQNYzq1XM9lY7XloDP
         LaeeG2CaduCZW6nyppUcyjN3iPplOj1MjKvrgAveKv8pkcQWFb+QVp1XOR+42qBCqWvq
         1lZ4I0CKbqjb3EI14qMij+tX2v2qvLJVZ2XgeeCL7Kyzwj404l/ilnRw7APTrcK2j2fs
         NkBbeoHyIH5hGNlJrLHyRAWern2xS/69UqZcRkPqgNkbnzB7hEUFkFW3qjmcoi56UoK3
         BNhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456485; x=1799061285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p1ci/0lIgmBmsiCJCwyz6PnmgkyYtlUQkwE5aJ4McDE=;
        b=vkD5tt1a885ruvpjxKPYlwyz0+ZO+qBzpZ6/FkZwJUpJBzheIEI6/Uhzg37WR32R9L
         A3dxqKfVGCeKxpUAJjrT3EinvS8aitm+AK0F8BTyRI8IYnQgNspwPDRkn4RxZRir13yb
         I6nhmFc1tlgzFwSVDJOmLXwOnkUu3x3ew9KJB/WNIbsuYZ3LVyL/TxZAWbcg5wop5IMb
         /wiqM7iKOjNiOAJmgAL+zfGGQJncAuZSxTvMckpm5JUcdXYncZ14V3KF6sj8HtYaO9CC
         sA0uBNOCps4tMqf5iZVl6vQMuwsW7SNYB+raVTNdo570oF2JYMSCm9CasKQTM5VzUYPG
         d4fg==
X-Forwarded-Encrypted: i=1; AL+hErGyqfxJp9sxWYlwMMG8+6cGTkkMeue9yEVSQlvcaIetqNAusCrOSk22nXX5V1p80f8TA8747OE9CBfJBrlqE4l9@lists.infradead.org
X-Gm-Message-State: AB4q+uGR/jtnaYiSXuIFXRPlmPkllXdaaORizNmjNT0ge3a+j++mRFEF
	twEWBknFJPxvmxwBJGOb5Z9pHmbvWJynu0kGtjua7p2b6c46X2QWjwkQ
X-Gm-Gg: AZFdTZfuOLLGIdBBl+mwXe86qbSN4LHrNMCRM/JZxuoPtahmPWCRGbRhu0knmGHuctr
	SJKrCPm+iG+Zo5NOaEVnBh/xVYjph9dSrVnVOiOkTTDQbe7XITztn32KGAJGGNkJm6hdfo3w0F9
	7OUPVOjSUJ+d+GZzJdlJfONFi+VH0GRvfGRpIzuN05a2OK6+zX8A2jY5QyckHaKA4R3He85Vaeu
	50OeAR4E6GewtgkZKMgxwsTR7KdLx/sA0BFlrwqbR7mDESmxn/ljHQK31L2s2rWpbn56l5A+Bv/
	ufICk3XlhIYaohDXEDqe/jy7mJSI4jWPt/4q7NYq6QF3d+gu9slFrraqDOKXVkCJjCxgrTpsZqm
	ZerlPAtkIjCMlGPmxM23O+dooBcVgz3uHA/nzQSGXAPX2nxaiBr0HTuRImh0b3EScQkXqhu9NM2
	cenafwrdxtBdq/JzotcN9aKXIWKvr5EF0NcXAtNBeR5Jnrjx/0Ozx5GN1RzXCVvc4HFvVvBrMgi
	XpMRRMevhFlDgh7DltReSVxZSAWCGPvSBcw+BXIozZcbw4mhF+KbaKMWaTa7FyplqD3j6EqC1mf
	ToPXSEl8UUDSnmYGn+0luRrI2j3e+sLolmUrsku8cBNV2Rf2IFhPEp16jlK/FSw0CWe5raWU/+Q
	IYygZKW+BuSL01cV6HWqwbERGW5xu1eUNF6mY5nH9JUR2ZjtI9Wh020liIjDqI3ZNkA==
X-Received: by 2002:a17:90b:4a47:b0:3bb:fd09:9f0b with SMTP id 98e67ed59e1d1-3bbfd09a268mr10750178a91.57.1798456484857;
        Mon, 28 Dec 2026 03:14:44 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:44 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM clock management
Date: Mon, 28 Dec 2026 18:14:23 +0700
Message-ID: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031446_232900_8F04830B 
X-CRM114-Status: UNSURE (   8.62  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series moves hclk management to runtime PM so it can be disabled
while the device is suspended, reducing power consumption. It also
fixes a few issues in the error paths.

Compile-tested only.

Link v1: 
https://lore.kernel.org/all/20261223053905.184995-1-phucduc.bui@gmail.com/
Changes since v1: 
 - Set the regmap to cache-only mode in probe()

Link v2: 
https://lore.kernel.org/all/20261223125105.4862-1-phucduc.bui@gmail.com/
Changes since v2: 
 - Add Heiko Stuebner's Reviewed-by tag.
 - Add a blank line between the two clk_prepare_enable() calls.

Best regards,
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe
    failure
  ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

 sound/soc/rockchip/rockchip_i2s.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

-- 
2.43.0


