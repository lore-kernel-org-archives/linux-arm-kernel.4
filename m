Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C6E606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jD9NF4Gs;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=g/K9mWy4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nF6jQ6UO4hKJ5Z4kDMHrHBSnZfGG9LleWQBVTLh072o=; b=jD9NF4Gs49RKnP
	FUcC0F3Bzrur/kfJODKl/Un6desqY3BEdgvoO5rbw//82h03YeeSxj6yltcDcsMuN29EGkm5KD/tz
	W6gbMARBb4rjNrHzTLkihVVUSoFtbYBX5resfj7A50flrD5hS+zrZ+feLIgRZF2Po8JVOiq+fWtzE
	C8JyqVgz0ahKk3CxUkAhHv3XP+iOEKWUNOStfJq969r0XIEEaZ8KkczHtA6NFOiSNoly/HvTqYmkm
	rZvLeNFULab+hg/x+D74Li9KbzmD7AQd9LAedYPUWcbJN4iVIsbhPo3FLqfMmPdtIp8iFnvlPJYRQ
	jbp1NYgJNEMNNY9lmUww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6AV-00000005dLs-48VC;
	Mon, 30 Nov 2026 18:32:04 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69N-00000005cXF-0ZDx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:30:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063451;
	bh=3Sf8q8WjJmO/7t6kUU4tGkQNP4+gqwl0AdUxLehtFbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g/K9mWy482KTS2TEDv0hUJ7BxYJo6KbEtEjh6aKVGnnwbIdxYpp2ejvgSGWsFoBAG
	 fh0CFEdTJo6YlSMc8//tvNh3p1aazQtFpFOHBWbXy/pGag/eG6gq5r2ZR2YbJTGsQz
	 +yaylYvaymnIPDJ1MBJRt8oxIcL1bz4J/XNsOiKr3PimrBJNoIalFddRMOsrOLsFdl
	 PvlQJ8/XEgbqQoKFOxnSIGYM+TvJqMpKokxkrQOypGZraOfkaswrp7vplEcL9xwITd
	 3AdRRP5NYMY3iYUzRw4dNJii+0eD64sjssSQP0PYnukTmNNh5XdtTX+A8ut/rHEYL6
	 vSBsmBkkBDMXQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8F26317E0048;
	Mon, 30 Nov 2026 19:30:49 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: sun8i-di: Don't sleep while waiting for coefficient access
Date: Mon, 30 Nov 2026 13:29:39 -0500
Message-ID: <179606297702.348956.2582925171852177076.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104185930.885203-1-jernej.skrabec@gmail.com>
References: <20261104185930.885203-1-jernej.skrabec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103053_378823_6DB7C87A 
X-CRM114-Status: UNSURE (   8.58  )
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


On Wed, 04 Nov 2026 19:59:30 +0100, Jernej Skrabec wrote:
> deinterlace_irq() calls deinterlace_device_run() to start processing
> the second field, so it runs in hard interrupt context. However,
> deinterlace_device_run() waits for coefficient access with
> readl_poll_timeout(), which may sleep.
> 
> Use readl_poll_timeout_atomic() instead.
> 
> [...]

Applied, thanks!

[1/1] media: sun8i-di: Don't sleep while waiting for coefficient access
      commit: f478c1d4f2d00e539a15ddc6e435d5e49411f014

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

