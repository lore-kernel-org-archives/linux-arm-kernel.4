Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10A0606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 02:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z3EfOetP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAw9JNmc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w5p2cbG2pfmVuU8dZmjZsZZfGUsJlA3vEE63Mjq7xcg=; b=Z3EfOetP2aXEbM
	UGwXBbJK+GCkNtU3d0RbSEpRjMIjaQe/0aCK8RRpBIF3r9HIhYsNzmxHfVwZespK56oG2RlfRT9oY
	cBHkVnnhQdtvpcGEmAIgBXknvtmojuBvqSNDGJeSF6FAQLhkUWbzl/Gqd/nb3WYbrXVrwLsMjzo8B
	1f+ag6QNSvpIeAqG0+wlrEOjmRsPXZ3b7KsaiuifNbPNRYgBudxGflxjvf/lbXuIPoLt9vC1yr0QE
	pmCmo+uSTLFXEANuh7GC/OYABs3tNlOr0VVfZlNhNL+PB6/6B0mhOgp7TSo9H9SCmeb8bcf2gTS/b
	I61IjAxb1e6uoV0eBd3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5ki-00000006mOP-04l4;
	Thu, 31 Dec 2026 02:18:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5kg-00000006mOE-3GuX;
	Thu, 31 Dec 2026 02:18:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 24F4E61140;
	Thu, 31 Dec 2026 02:18:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9851F000DA;
	Thu, 31 Dec 2026 02:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683529;
	bh=w5p2cbG2pfmVuU8dZmjZsZZfGUsJlA3vEE63Mjq7xcg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RAw9JNmcZbdd0eeKzzGP29LkttVRUwgX2Lwu3XGC9WjFmpvfkWulMqZ0/kUVzrDgs
	 qQE+tDO/qTVWXTe9zTvGn12iWlCBB1kdFvGfxq5dMLyTc2SrDIlp0cOnPoTZNnCwYy
	 qs2RKBo9QOhynZP2rBaC688g83iKR06md3ui8svnytXan1A6wgjCWe/V/aNWMBq6jf
	 sGvre4iJ26IHLrOVW+dYCmseSORTDzd671AmCtOW/eRa0/le1oZa7pa3uvBv/gkxSX
	 f1E+Ks8ti/zEnFRECsV6rmqBQ3ADWLU6AeXlndWSD2QdSy8UGrmhSSFddkblDvNjaE
	 +qzGmQyaUe4Eg==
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
Date: Wed, 30 Dec 2026 21:18:47 -0500
Message-ID: <20261231021847.345967-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231021417.335342-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-439-sashal@kernel.org> <DNX3AWV351I0.ROIT4KYHE995@bootlin.com> <20261231021417.335342-1-sashal@kernel.org>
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

On Wed, Dec 30, 2026 at 09:14:17PM -0500, Sasha Levin wrote:
>Dropped, thanks.

Sorry, that was too quick. I've dropped it from 6.18, but I'd like to keep
it for 7.3.

Since 17805a15d175 ("drm/bridge: add list of removed refcounted bridges"),
drm_bridge_add() calls list_del_init() on bridge->list unless it is an
empty list head. rk3066_hdmi gets its bridge from devm_kzalloc(), so the
list pointers are NULL and list_del_init() dereferences them when the
driver binds. This is the case from [1], where the conclusion was to
convert the driver.

7.3 has 17805a15d175, 6.18 doesn't.

[1] https://lore.kernel.org/all/DLKSY3W6CGW1.3C0J6DHKV8P2Z@bootlin.com/

--
Thanks,
Sasha

