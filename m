Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39610606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WVU9zWZI;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=tbZ/lw8F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rmGw+PzhsoKYlTnIKlMqyzV+aLvcqkb71fMjyb91xqM=; b=WVU9zWZIzX835900O+aNMvlyz1
	l5O7fi2hjxGCz5AIL0WBJmrQyAt1yZzvbP0XLFXbUPPlfVHQAMaf+9WLB9LO20cc0u5nRBHimoisV
	0jDh5+F1JEjWE13zt/aionim0VwmmLvKusQOxTiFvO3TDK7ekdomFzarCMzBuX+YtRVExheSiGUNg
	IJ+SVJGunPgyhdXt8tMDWS3u6z10gEfp1dGG7WUWVDiVLrY2YkqyBrH0pAc5EBybbKEcZzkOvXePw
	PCxgKdypGTbXeqKghWgEKoPMq6/Rz2/Cpcpc5EFmgJZAP9JB8BnGBjKwqqMMaO4i1jQVF000li1X8
	1xP/pbVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhYt-00000002DZs-1LCS;
	Sun, 29 Nov 2026 16:15:43 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhYS-00000002DSx-0ykv;
	Sun, 29 Nov 2026 16:15:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=rmGw+PzhsoKYlTnIKlMqyzV+aLvcqkb71fMjyb91xqM=; b=tbZ/lw8F+WO4X7La4YOcjLTMzp
	t839W1CT4dyUEraNxmQLvlkaGSBAS/1H5eiqigtFNYcB5uFyPDD/MXqvGN4Nh07GGx37qEQz8gijT
	DPxHfBmiazRL8g+YIAX36wIqfiRubfMVhA1WcvskH5JkmNBMMFaU1g8JIMQ45h3C6l+3xFANNrHw6
	5ysoMtGP8UBb4Yjxm05q7vKEJ6FxQ2qS1BmpnorXe8ylCZmclo2g1ftn4aTeDHWReEJkzDLMRWSME
	WlKC7toBMOqom+92UZkbxP8bgBmvv2fkMHedQP18MjSaVNDu8F6gxP5vI/2sUN9Ugnp7owuByI4CA
	bcINKzdw==;
From: Heiko Stuebner <heiko@sntech.de>
To: linux-rockchip@lists.infradead.org, Abduwaris Nurmemet <daabu@qq.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: rockchip: document io-1v8-domains
Date: Sun, 29 Nov 2026 17:14:54 +0100
Message-ID: <xpo2DErXRhaLkAFzEYdQWg@sntech.de>
In-Reply-To: <tencent_9AD984A6BE60BE89025645C689A413032507@qq.com>
References: <20261129071403.4890-1-daabu@qq.com>
 <tencent_9AD984A6BE60BE89025645C689A413032507@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_081508_320104_925B8743 
X-CRM114-Status: UNSURE (   6.67  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Sonntag, 29. November 2026, 08:14:01 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Abduwaris Nurmemet:
> Add the io-1v8-domains bitmask property.  It tells the pinctrl driver
> which I/O domains are supplied with 1.8V instead of 3.3V.
>=20
> Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>

v2 [0] sent 2 hours later, dropped this patch


[0] https://lore.kernel.org/linux-rockchip/tencent_8CBF26AEE0A30976D669C6FF=
243C03645907@qq.com/




