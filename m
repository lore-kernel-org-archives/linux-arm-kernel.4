Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913B2606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=duLKJW8V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr3QoodZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=obgK1XAh0HznjEMtA9kf8ePFl4FtW2qFUcFFY50DneA=; b=duLKJW8V9bM9Lg
	LT2P2uHErKc+jZj2/Xn4Nc4ZPyo67LM89YQnELCQHOu5bRS2gqJ6vZuqIG1DNh7B8mxRq8jlSgkbX
	gnI0TI+UV9yy66BtkwvpFW1FYmZRr9DX/E7zS4lPjBLw6Sekxz4RTqynVoj8i+2SPtSHE2Dz+UDLx
	qOSG2VQGUM5RalAPG4RYTMu5BH+LuIp+2mbt4InJ7OIASH41rwqnkDbyXRWnh6CnscAJuBgMTOYfg
	Ujv/+I2hQBMop2RDJjr8pyNCZH7zesUeO2BqovH6TXsuqZw+235dS772xpcHlHvwzlFC9Te8QeOTN
	ef5uOBwn39lWJNFQgKDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJz2-00000002oTy-1J5U;
	Sat, 12 Dec 2026 10:05:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJy8-00000002oN4-3Vhj
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:04:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49C4B6181C;
	Sat, 12 Dec 2026 10:04:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C8E1F00936;
	Sat, 12 Dec 2026 10:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069884;
	bh=obgK1XAh0HznjEMtA9kf8ePFl4FtW2qFUcFFY50DneA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vr3QoodZqyrQMZlR1K2JJqCEr4fnR9iBlyxnsjN9nFMYMNej7KtD10w94UkVoGhNY
	 g3Y9e+566QJ5I3rX2UWfMHMkyzKlgZgMI23gBU+QcUbbqkseYPJQmnV8KHPSwfNykV
	 R4sb2/sd25y9AOErySlEGHvvgZ3MBjaG1A6rEl0qzfMxNjDY9h98oxquGNtMk/y5Gh
	 bE3tAnjiIf9gY1UC/4MMIIi5NyBNNmu1C8w3BcN7U4wdsMkV2hisActkFndoWeQtyl
	 W6vG5RtgiKXVWyvrlCbFt7plPTWcY8MnWLW9KQOpzTehhtfrWO3Lyq94XcNkLPlrjV
	 RGIdv8IN0tW6Q==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: Christophe Leroy <chleroy@kernel.org>,
	Scott Wood <oss@buserror.net>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Anthony Pighin <anthony.pighin@nokia.com>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH 0/2] DPAA1 QBMan fixes
Date: Sat, 12 Dec 2026 11:04:10 +0100
Message-ID: <179706983801.3104288.6212347362514087531.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208201803.645869-1-vladimir.oltean@nxp.com>
References: <20261208201803.645869-1-vladimir.oltean@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=826; i=chleroy@kernel.org; h=from:subject:message-id; bh=/LEr93pTYxfS02D8DAueOFO3oeMM3O1x/qjpbwuCz3k=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLyqh/v/8t0tTIfjnnzJRJCYvnSru+l24vmZhi8uHu1 JPyxb17O0pZGMS4GGTFFFmO/+feNaPrS2r+1F36MHNYmUCGMHBxCsBEbA0Z/koYqag1qp27aPcz 4JEK0++O37eZ9xY+O1u5aG3NAYEt6dEM/73WGpz52uXk9X1yz7/f6w80lz43X1u8jbNB9o7MzpT 95dwA
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 08 Dec 2026 22:18:01 +0200, Vladimir Oltean wrote:
> This is a set of two fixes on the DPAA1 BMan and QMan drivers, that came
> about as a result of this discussion:
> https://lore.kernel.org/linux-arm-kernel/20261203160158.766599-1-anthony.pighin@nokia.com/
> 
> Real world issues have led to investigating these areas, but they are so
> rare that it is not yet known whether the fixes presented here will make
> those issues go away completely or not.
> 
> [...]

Applied, thanks!

[1/2] soc: fsl: qbman: fix race between finding and filling an RCR entry
      commit: 2d7c619ca6c7a7ae779350ada95debf80bf83364
[2/2] soc: fsl: qbman: flush qm_set_memory() on Arm64 as well
      commit: dad67106b0653d804241bf0f90a1a23c7cdf18ed

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>

