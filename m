Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C02B606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FHrsbwUt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inW2P8I0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2Cyp72EqaArE9c6rfHp3RIssFAxlw8UcuVnwxSbcjkE=; b=FHrsbwUtzXqU/m
	JulnrzrRcJF5ajsvodp7I6YH3dga5BirzS1gomPL5TdnUjhQgfWnSUcSUZjdOkI/8MScBbCe7SiuA
	ZvKzeLzZe7XpqWlgnSMAzzM8bjGIYTkwFNbxM6SE/3uZx9C303hRi2c0xPGFuCgG608C3XOm7TDg3
	4os2PRUG3F5Ofe6bBqu9q6t66KK1p0GilBoi4g5PiH8svEREx0s+o6yT7I6CuzaCz7OH3H6XG4sBP
	cblMuSbkgnibqK0LdwHkFhqsuQ8a7Lfij5Oz/VZTs4m/MsXp5oG0rWkShKJ14oM3CmmaK+V3H4yY/
	60qgAke3iAWTn2eE1Gmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkhj-0000000BdHn-2kcE;
	Wed, 02 Dec 2026 13:49:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkhi-0000000BdHG-2PVv;
	Wed, 02 Dec 2026 13:49:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0CF47612B6;
	Wed,  2 Dec 2026 13:49:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37B01F000C1;
	Wed,  2 Dec 2026 13:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219341;
	bh=2Cyp72EqaArE9c6rfHp3RIssFAxlw8UcuVnwxSbcjkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=inW2P8I0GopxZxkZTPwh/uOC9BH4Uj2JUplm21BIHuavaxo84KGPSHH6ORWNL5+7k
	 ZalMR5RuPMkHE8R5xfUlIfB6v+6wX9b/7hNGqMwzH9JFfdO/zJrLv37kIAYgQqV/kQ
	 VSCJGsQIYOa6Qddyb9J+YRexWIKPWnX15L2qdL3G5/SVx+lxdYOG2gxSM/TKnf2014
	 03WB5uVe/71Dp14VMM4dQ3pKbxt7s83YA/LDTNcD9uXAsNG7ShEHv1ZcXKPWo12ZNo
	 K+AHFyim4v6+JWnEfi9iktSkRMluPhO7IfpMUPcKsaaQ7i7paXGV9nD66WFijoGxt2
	 yyx75YUIZ7DBw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Andy Yan <andy.yan@rock-chips.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	Sandy Huang <hjc@rock-chips.com>,
	Maxime Ripard <mripard@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18] Revert "drm/rockchip: dw_hdmi_qp: remove now-redundant call to drm_connector_attach_encoder()"
Date: Wed,  2 Dec 2026 08:48:21 -0500
Message-ID: <2026-12-01-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129232003.1013697-1-samuel@sholland.org>
References: <20261129232003.1013697-1-samuel@sholland.org>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> As a result, in v6.18.65, the connector is never
> attached and HDMI output on RK3588 is broken.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha

