Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF7F606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 10:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yrAgxcPy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mD1EzGLA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HGF0biNsv5TvC+9Fo+kpE3+W+irPXK73QKp2a2rjuoM=; b=yrAgxcPyMS7ZLcaHg/xDKJO+Dk
	wYhdqm2NX3xeNXc+dSTpMW0PDFJnkJ4hZxgeREJSbJKq7v1ixSvJq39MU8Eki74dCH9WinJqPQnBJ
	18oQE+CU5ejcRZqMyF1uCNcsKdw8AVoZ3iyo+Jpg1XxUJlBxyosef+N3tnsNfntvjkQjn/Y5SxYQK
	gnB/xf52mBBzIylQ7XPyQhP/xiKYrqI+Ca+Ofc0OmdQyaaqeVq66NCiPVf5Zf6IMHy0XwUqYuIZmV
	FSgHrK6eIsN2Js+e1SsjeU9nSxC2zX5+KgnWdQ7zkyGDspDERIZha7OLw5Ta8b7gffL+JRpDMWiEw
	OUc+sXrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEZI-000000065Xk-132a;
	Sun, 20 Dec 2026 10:55:08 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEZF-000000065Wm-2inD
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 10:55:07 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4ef905a6745so299899f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 02:55:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764104; x=1798368904; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HGF0biNsv5TvC+9Fo+kpE3+W+irPXK73QKp2a2rjuoM=;
        b=mD1EzGLAfLMQC4MDwYytTfqW83zfkeQ7Fn8TcG/AYeA/yOikiVugORUxGlSHhVDeK+
         fsKC9pv84bTP2TquVnrvb7dzWOlfPM70b2+92BGuozHOPNhkiHEzIn2QSo7CSjE26PL/
         J6M2Kw5LgtdS27k8KCHbZ8Umx/V5Ms9pi2JsXBBS/Csek9X66UP0GG2Lk4UZy4O/8cbr
         LuADuMIKMO+zHdn2R7uL5tii7kD95LyQAeyJ3INRFk2MaETJf/+p906pUQiqhotWkOVZ
         +RiW8IYhizkdggggqp4qCZQpF8XGWpi7tnX8QgLpc0li2OaIsL1nQEZCa75l3Q1JQJnk
         ucyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764104; x=1798368904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGF0biNsv5TvC+9Fo+kpE3+W+irPXK73QKp2a2rjuoM=;
        b=O8+Au9AR5zeMdB/0FtpW5kZ1M2OvuoQpJQIQSU+LUNFmY3zMjJbVBKL8ao9trJvnnz
         uQMCyPJynEtvOMHmQnzLMcdgCovc/LNWT3Eq3Sp8mT9WRKzSwrQfApOu7tZTgLXCCbQJ
         zxQLjWDJ4FnW+ryqB9gtFN6I/fR5RQYptXoIYb02u0aM3/Ex4bb4f5E6k+34AJeyQvf2
         AmmCyc4JopWowaBhkfTo767ERN/huBe6H6JbcN1FNIM0UmbpZR/xaK5OdC/zu6xiSIo5
         2tfxXXg02FPwD7ORD02FzPLnJD17mOqpmeFg3M3yMUBbJX4jGvZ5ftnbUTJe/lGPhz7q
         /SuA==
X-Forwarded-Encrypted: i=1; AL+hErEEWzodLmqCIUj2+WiCGUJTM8QHiLOW+X6eKR5Yt/FabS9+aJCDXaAXohV06JX2f4+q1vEFS19BcBrU51Ewu7gP@lists.infradead.org
X-Gm-Message-State: AB4q+uEwOIjzteyrs868HeFG4AlPhP4cRURMHqEBL3C+AkgZ7chOlKTJ
	K+jIOClpQr7I+dk6hoKtSW7N3R5i79RWgzUXeuho5Fj2VKb/CeY7Ojys
X-Gm-Gg: AZFdTZeBJ45zWEmn/onSCwmaCfWTOH32G3lQbytx/paZo2dvgiEI0GIgS+6dnXisZNV
	LxEoOfdViBj3dLWSFRqU4OQ6I3MaHTHSL1hDzR+rP6zpKDa2tNhVfp4sSQfy1hgDqHMv43Mph7e
	d8urgwYtXDhQxBr0tVE1ziOpxFYVhtcO9L5AXL58dRcW3bIaEfFxxkH/iVRCwsNy6fQK1zUCeqQ
	a4VCiL9yZWj83kBKyb33gXU1c5s6Q2X2tfHgKcB21eVQ4DjyV81EEs6mvLUR+KzTT4IFfZF8Om2
	oP57SZ7y4zQ6ps5mRI8+/nqgKy3uo2xTRc7KqwL5rgR6DYH8zf11Ia+jhcRJzziV0nAekAObTO/
	PNDbe14K6r9OBrScuJcl3BkvgLB8+cmAny2QVWhDWj4iQGQusrYKEIHWsCZPousWGdleLEFjce6
	ik6Ordojbqv6ti3vQM9findD59AAlYrQbrVaYV07Uf33r2P0EMVsb9eZfpCsuP8zpjkQCna13B+
	Vt3wvdzyorZOPd+3KG+5FqVGu5+xFUILXuqRL0bgcWL/6JRfgJoRN9Vk+7JDiS0KjZlXBLFBbIu
	q3ourKOdds0KDwhmx66HzPbrPX8T6jKld2AcVW2Io5vHhYzsrWEFyAe+ld7g6EALU8fJ9mCN
X-Received: by 2002:adf:e8cb:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4eee1ec1c99mr5530543f8f.38.1797764103550;
        Sun, 20 Dec 2026 02:55:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm9618668f8f.8.2026.12.20.02.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:55:03 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v3 0/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 11:54:59 +0100
Message-ID: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_025505_852792_26444D5E 
X-CRM114-Status: GOOD (  10.11  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The sun4i_can driver has no PM callbacks. This series adds system
suspend and resume.

Patch 1 exports can_flush_echo_skb(). The driver uses it to drop the
frame still waiting in its TX buffer, and to count it.

Patch 2 adds the callbacks. The A10 and A20 have no reset line, so the
reset pulse on suspend does nothing there.

Changes v2 -> v3:
- patch 2: keep the clock on during the sleep, and only pulse the reset
- patch 2: keep the queue stopped when the controller doesn't run after
  resume
- patch 2: re-arm the bus-off restart after the device is attached

Changes v1 -> v2:
- new patch 1: export can_flush_echo_skb() [Marc Kleine-Budde]
- patch 2: fix the races found by the Sashiko review
- patch 2: keep the bus-off state across a suspend

Angelo Compagnucci (2):
  can: dev: export can_flush_echo_skb()
  can: sun4i_can: add system suspend and resume

 drivers/net/can/dev/skb.c   |  1 +
 drivers/net/can/sun4i_can.c | 67 +++++++++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)

-- 
2.53.0


