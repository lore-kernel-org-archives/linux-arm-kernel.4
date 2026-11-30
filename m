Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DC1606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qCiZNYie;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=k1c9Q030
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=If45xZ1mmNfgVHW6XdzdNx1QQrTSiam4R9lZlccAcxQ=; b=qCiZNYie1TIJRZ
	3X+7BE45f6UQRPnT90lXfNNNTPgWQIhwqWkVoqhudY7wdp4Tk5uNRDA0OmZyIxY2LyUhy5UplA56l
	8TgBWFz6LZcvXaDFaf9wIxq500NSdDNFQYEktoSc+cr4Tc0yG0G3c/4lSSWzRxcRAfodqaZ7meXsw
	pYU4SwsHvBo5YYJDYTFtmN2zeGw81O20WO/dbj29zJk/hmuH4/a1qN9zdAOBOP+UAM6CeElUjTkqn
	60YXURKB+q8xK1V5wEN7pmdPg1Na+UwNeMT5rxWrVZBHNVPKUS4XS4TXRY9qNCkm5j7oANu9sDMTA
	JGby8bE6KWKD8jejQRpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqmU-00000002tax-00t6;
	Mon, 30 Nov 2026 02:06:14 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqmQ-00000002taO-0gPp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:06:12 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id D240844BB3;
	Mon, 30 Nov 2026 13:06:01 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004361;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=If45xZ1mmNfgVHW6XdzdNx1QQrTSiam4R9lZlccAcxQ=;
	b=k1c9Q030ve5cypiVwmwtpgaU89/q9c5xkusawcHZfd1o5msXPv9WZ38pr879F3bHV5ljF9
	76zOo8h6GCNzKetZxU1Ls9sbi0VBSjk8PAk8q9o5z5hq7Sg7qcgFrDsAogfRvqG69t6+1j
	Nuu4EoLDoQZexnrpH0nPS1YyAURWV2sn4CgBnt67A3qcPU1mjZMnKAMTD1unYe4fFop4j2
	wAP7UwkVlZZas9c1hhopYju4GTSCuHKkqp30uqjUCz09i7z2eY+XoWvLOHCrDClxEYkdqv
	AhR5vbkGdwcOJ+XvmNuGjwN5+kS/On2RtoglVGZw5npmAnkf0yPsSt0WWcFqsQ==
X-GPT-Reason: legitimate_personal_communication. The email is
	a technical follow-up regarding a Linux kernel patch, which aligns
	perfectly with the sender's identity (alastair@d-silva.org) and
	the personal mailbox (alastair@d-silva.org). The content refers
	to a specific technical change (arm64: dts: allwinner) and provides
	a valid link to lore.kernel.org, which is the standard repository
	for kernel mailing lists. There are no signs of marketing, phishing,
	or urgency, and the interaction is consistent with developer workflow.
From: Alastair D'Silva <alastair@d-silva.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Olivia Mackall <olivia@selenic.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v2 4/4] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable Crypto Engine
Date: Mon, 30 Nov 2026 13:06:01 +1100
Message-ID: <20261130020601.3588372-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020253.3574516-6-alastair@d-silva.org>
References: <20261130020253.3574516-1-alastair@d-silva.org> <20261130020253.3574516-6-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_180610_535049_9D375C85 
X-CRM114-Status: UNSURE (   7.42  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please disregard this stale duplicate 4/4 patch.

The intended 4/4 patch for v2 is:
  [PATCH v2 4/4] arm64: dts: allwinner: sun60i-a733: Enable Crypto Engine on boards
  https://lore.kernel.org/r/20261130020253.3574516-5-alastair@d-silva.org

