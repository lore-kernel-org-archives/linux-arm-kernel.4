Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F60606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0A2RQrOq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk4/utah
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T4rax96c4q+upiBbkNVm7YUP9eGm8J0xVGeJZApEM2A=; b=0A2RQrOq8wpQV4
	7K1LxMWutYlrWE2JAEP07FEILSPJVGikJW3TPgBPfvaEqRWCRYx7bMC8pAYV2F5LwGXMBAx37ZLRu
	XaEjl/YnHE47y1BYq+jkiuyxZ/CxyPcAt5EuflcABk3CsK8cuxUbVltEMJYEVDUqIhIYbThy6RW52
	CxOjJtIGvcOqv7yphj3A849IvUIenYqCbBx2mR5hR+BjR8kyMG4HXxg3ycaVbUji16NwA395WQSkC
	tyGYDStoY+zPqOTs3FLdGYe+TSDu9zKspFFK/HjSy3v/y2wNH/KQs4OdLxdZCaojVyuK6cFHJnWft
	Icyxmhklm77cLAtvjn5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIpl-00000006Rp6-0Co0;
	Sun, 20 Dec 2026 15:28:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIpj-00000006Rom-2tqc;
	Sun, 20 Dec 2026 15:28:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D2D9E6148D;
	Sun, 20 Dec 2026 15:28:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0E71F000D9;
	Sun, 20 Dec 2026 15:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780502;
	bh=T4rax96c4q+upiBbkNVm7YUP9eGm8J0xVGeJZApEM2A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Pk4/utahwFlnEJJSG5cZH+d8r6M9sU6K2JMbUjPM77jzXRK7QyLL+F98YzatqfY9y
	 ou8WZhIbaBcENhvPQheqB/trY/0/mHQ7L4B5VW/qu9bf7hBt2XwtrHUcYOrP7wPL0Z
	 RlcPCkLjY413Pk4yh+0RZHXODcPZz/ZmJnHKbVErv6Nr1+Btgr9mY9545JSClove6P
	 vEYxSv8tE3u48ribGssXEOiv6bdoUKJYQxQxrbFLPEtjfek4iDfOnVAhRZwzFKdwAZ
	 FrFnya0jovI9EcuNiIiEoy3ffRQsp1TFk74FoWVCudt4Gw70X70DZutbTpklZ2Fq73
	 ovI51Db1jBNXA==
Date: Sun, 20 Dec 2026 07:28:21 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Sandeep Haemoon <sandeeph@loljews.com>
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Russell King <linux@armlinux.org.uk>, Daniel Golle <daniel@makrotopia.org>,
 Mason Chang <mason-cw.chang@mediatek.com>, Frank Wunderlich
 <frank-w@public-files.de>, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v10 2/2] net: ethernet: mtk_eth_soc: add 9K
 jumbo
Message-ID: <20261220072821.01e8b873@kernel.org>
In-Reply-To: <patch-0192168308dc1a48f369ac6930336118@loljews.com>
References: <patch-c389a2c7359fa031d97b153db89af4c8@loljews.com>
	<patch-0192168308dc1a48f369ac6930336118@loljews.com>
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

On Fri, 18 Dec 2026 04:52:25 +0200 Sandeep Haemoon wrote:
> The driver caps max_mtu at 2030 bytes and programs the MAC max-rx
> field for at most 2048-byte frames, so an MTU above 2030 is rejected
> and 9K jumbo frames are not usable on the 10G XGMII MACs.

the commit message needs to be trimmed down for human consumption.
Please find the appropriate guidance in the process docs (not 
just ask your AI to make it shorter)
-- 
pw-bot: cr

