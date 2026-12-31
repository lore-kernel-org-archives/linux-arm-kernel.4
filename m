Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9758D606A699
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 02:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ztwnMLMV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvHcxqGb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hX9bRaAyIbgonP1QbetknnsPikvX4bOlYXg2xKRnsOY=; b=ztwnMLMVy855Sw
	p19qiFuUZlTopzp+HUOfYqN7W7nf/umdLAi1Rzmv+AMxIkE0dTGSOaW5egxvc1wiN0FVcC8+hJ8iu
	dhu8SzIZdQlKthE0zXFykpbHBQf9SnmNmbPekaYNRsXeXHXjM7r67rB6wuwTD4d9KRPTcQYHlYafS
	uN8vlW75LhpFq3KbgJ4KGtKIPrjhLdExZUoOYz3GYVu9qVuY0INSnd4jHuEHQJvcnga9nciltsFWE
	K+n6O6Tv6G6GCiYxz07ttYnUkod8teBVf1mdz5nAbbQksu182E3/usaIK7esUe1EbwSH16uacfJVS
	pJWLHpyZaavtDzQE5BJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5gM-00000006m5l-1Brv;
	Thu, 31 Dec 2026 02:14:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5gL-00000006m5X-0Agz;
	Thu, 31 Dec 2026 02:14:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3555F60F08;
	Thu, 31 Dec 2026 02:14:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DDFD1F000DA;
	Thu, 31 Dec 2026 02:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683259;
	bh=hX9bRaAyIbgonP1QbetknnsPikvX4bOlYXg2xKRnsOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XvHcxqGbyS8WHmGiLTd+6tOMNA1r/blqgrDws0JYWB8WCOLSLhAGbKyBqKt6T88uU
	 LC7eYzGASMMasptBAYDivgIhFnbjNg7dPoERxXCkRswcOU65k341ECXdpKd0hKRwv0
	 tswrb7xpzvrmTiWgGBGACF7yo+TnT/o4XAiKScJfUEX/BlhDZKR7nCMkVwDQrgCPMr
	 +6Ymzx0lbeI2CXDUoB7QQGLm/9IKN36krOA3zLU9iop+25aVSb7equcJtuU1UJswPV
	 zJGXybgMGI3j+BP+0osPR8UMqTWWBYErT+ZINIeRCRIx3aA8vJ7Nre0SPXWoZfxr8k
	 84QJ3CRbQ4IuQ==
From: Sasha Levin <sashal@kernel.org>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: patches@lists.linux.dev,
	stable@vger.kernel.org,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Maxime Ripard <mripard@kernel.org>,
	hjc@rock-chips.com,
	heiko@sntech.de,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] drm/rockchip: rk3066_hdmi: Convert to devm_drm_bridge_alloc() API
Date: Wed, 30 Dec 2026 21:14:17 -0500
Message-ID: <20261231021417.335342-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNX3AWV351I0.ROIT4KYHE995@bootlin.com>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-439-sashal@kernel.org> <DNX3AWV351I0.ROIT4KYHE995@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 09:56:31AM +0100, Luca Ceresoli wrote:
>Uh? I'm not aware of any bugs fixed by this patch and I don't see why it
>should be in a stable branch. It's converting from an old to a new API, so
>it's a good patch but not a fix AFAIK.

Dropped, thanks.

--
Thanks,
Sasha

