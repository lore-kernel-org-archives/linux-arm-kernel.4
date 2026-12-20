Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3766B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MVrpI2be;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8YCNEAJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RJPZzMVVGMX0E7jupjBJxPkUKYInzht5zXLTaOIr5Do=; b=MVrpI2befYqHiL
	mM4x6vEgiaCADrwNWsi34TQCJ4ML9Oz9jpQn963wC84vVaJbof4ntirMRjAcLyly7Mto1MHcear8Q
	yvFsH2e+roSEHPN6z01hby1kWn61bW/k6jC4aAjgGIeZW0BQ7A9eFjo+8zugznwOksIDYAhMpRk60
	FK2uIbKICeZkUUsCRIhcuevNA98KGjAN0K3Pfx0sZ6/DCsPPwRqcQnye9OykIJX2iHtwqGXWIlUO+
	fygg7+qiwOoPaslH+B9hno9eebgLl4B9Gz9yKq2frqp8JDl0lXol2daFNJTrz7p+hA6YhBa2ko4jk
	I6k8NEP9GmCGLrrFDKMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIKp-00000006Otf-16ZN;
	Sun, 20 Dec 2026 14:56:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIKo-00000006OtL-0t8Y
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:56:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 976CC60A9C;
	Sun, 20 Dec 2026 14:56:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0BE11F000D9;
	Sun, 20 Dec 2026 14:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778585;
	bh=RJPZzMVVGMX0E7jupjBJxPkUKYInzht5zXLTaOIr5Do=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=M8YCNEAJkBDDd4VsTJ6IM2rO1PETUTiIgKAa18ll4l13H3cFRu17RQFXzAY0qU/8o
	 e+k9zdELzimkduaQ2SS51bd/oo1ZSqlgKPNRD2X/UEGBu5hJxa4en4XGftTyq+go8W
	 niw38o17RL5u5/S380R8t5LXeSuL/3k25Hw5W61syMHu/LFBj+AbjO6vavOkP9HSMR
	 KXPnyu3N6IJqicqQ1DwyHE5LFSHBmRzakl0P+U+HaG7lEFswOrnEc2N6slBA6+Agk+
	 Z2GYrO4OKlWQeN4m3DcUIRT7I9yDUgfxpydHJtOPhyM55nCErP1Bjsg4jL6klSDz/i
	 4uWxQj6peSKJA==
Date: Sun, 20 Dec 2026 06:56:24 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Meghana Malladi <m-malladi@ti.com>
Cc: <icheng@nvidia.com>, <marco.crivellari@suse.com>,
 <kees+treewide@kernel.org>, <laixiangwu@cmss.chinamobile.com>,
 <arnd@arndb.de>, <horms@kernel.org>, <afd@ti.com>, <parvathi@couthit.com>,
 <haokexin@gmail.com>, <linux@armlinux.org.uk>, <vladimir.oltean@nxp.com>,
 <rogerq@kernel.org>, <danishanwar@ti.com>, <pabeni@redhat.com>,
 <edumazet@kernel.org>, <davem@davemloft.net>, <andrew+netdev@lunn.ch>,
 <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <srk@ti.com>, Vignesh Raghavendra
 <vigneshr@ti.com>
Subject: Re: [PATCH net-next v11 0/3] Add Frame Preemption MAC Merge support
 for ICSSG
Message-ID: <20261220065624.42f8cdf0@kernel.org>
In-Reply-To: <20261216160344.166468-1-m-malladi@ti.com>
References: <20261216160344.166468-1-m-malladi@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 21:33:39 +0530 Meghana Malladi wrote:
> v11 adds a preparatory phylink migration patch (patch 1) and
> addresses all v10 review comments from the sashiko automated review.

Still lots of findings. I haven't checked if these are pre-existing,
because we need to wrap up for the upcoming PR :( Please resend after
net-next reopens next year.
-- 
pw-bot: cr

