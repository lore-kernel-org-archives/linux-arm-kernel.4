Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74160606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 00:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=owl2cIv6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSe8AeI5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AP2D2OXd+1EOa3X5mhpxrgiLmY7LPwBnPlHeeyH9QLk=; b=owl2cIv64AU2ou
	N43oKis8BEc1+lJuysSmy/nFvl+LBh+ojDarD4nOg3fwUU0Q0f+PJzNtcSiz8lUkqeWyvC+iKYU91
	YvfardZw23M97HYAb/iMyLo2HC7HhzbeExuEHPINMFrKrGTjU3GEnzU3nY3Z1GVogo3FLSyaK000K
	cA2L/a4FH+q2v14krJdzorgKCfA6zfeWO3vCFGJ83gddPK1+sqTwYxZ/YWCqcreFrAnTwrzNbEgmr
	QyP6CHONguJTnyHWGinCA7SbPCoZICi9gxCYi8vYtXFReFO8wQQfB/W5kizJtVtTQ+IrS/2mabCgX
	wN/cF2DLmBL55klqD0Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhcCr-00000000NNl-2fWe;
	Sun, 27 Dec 2026 00:33:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhcCq-00000000NNS-2nxn;
	Sun, 27 Dec 2026 00:33:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3356642F0E;
	Sun, 27 Dec 2026 00:33:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC74B1F000D9;
	Sun, 27 Dec 2026 00:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798331628;
	bh=AP2D2OXd+1EOa3X5mhpxrgiLmY7LPwBnPlHeeyH9QLk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=RSe8AeI5cPK4n2fTujrmzTqTACvw9y5F1zS+HZUm5GCovSoY9bMjlPCWVKwtYl6Io
	 OOu+h3oXZqvh+vmS57gMZ6ewPH5QxzJduqv0VZhGqaqkVHRT9loknEhOe9nH6sHlOB
	 LXs+VNG5If0myjgwH4Q6qjE6NU6DpUdiucYyQYwrirOixk0IVn7SCbO2A2SnsSqSo5
	 sFO5uLdA1jWnJmrD3mBL7lWzj+JI2uIasEib/8pSSZpPAQTvogPuCDxBQmq0IC5XIF
	 6gV8nFndrm5k6S3AibhD0is2YbDe7PjdBsAfuS0tAOKYWYu6cEQG21D6xEXVPcHBdy
	 524SfJh1gabPg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id EF0C83F6C61A;
	Sun, 27 Dec 2026 00:33:45 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] regulator: of: Use node parameter in
 of_get_regulator() fallback
From: Mark Brown <broonie@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Chen-Yu Tsai <wenst@chromium.org>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 stable@vger.kernel.org
In-Reply-To: <20261225-b4-regulator-of-get-node-v1-1-60bbd92f572d@vip.qq.com>
References: <20261225-b4-regulator-of-get-node-v1-1-60bbd92f572d@vip.qq.com>
Date: Sun, 27 Dec 2026 00:33:44 +0000
Message-Id: <179833162495.962067.7538941819890139930.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1016; i=broonie@kernel.org;
 h=from:subject:message-id; bh=sEt8SalsGvZFVjrg5bSKbJxv6FczG5pYQPdF+U6XTZE=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGswXOmh+ewjImdg47pI1hWTnuanw4KJ/kebEJliy8I6Ar6BQ
 Yh1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmswXOkACgkQL+9zsLPQOIkRGgD/YTII
 hEjWXf/inTAVze1izzkjcx9jz9jGimcvT2cFvTIBAMwLWuvQ3nWhP66A+h8nUVf8Azg2gfJONSe
 b/PoEwGID
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Commit 5441b6975adc ("regulator: Add of_regulator_get_optional() for
> pure DT regulator lookup") added a separate device_node parameter to
> of_get_regulator() and updated the initial dev_dbg() and
> of_parse_phandle() calls to use @node instead of dev->of_node, but
> missed the fallback of_get_child_regulator() call and the failure
> dev_dbg() message.

...

> Use @node in both of_get_child_regulator() and the failure dev_dbg()
> message.

> @@ -625,11 +625,11 @@ static struct device_node *of_get_regulator(struct device *dev, struct device_no
>  	if (regnode)
>  		return regnode;
>  
> -	regnode = of_get_child_regulator(dev->of_node, prop_name);
> +	regnode = of_get_child_regulator(node, prop_name);

Sashiko reports I think accurately that there are some MediaTek boards
relying on this bug so we need some fixes there to go along with this:

   https://sashiko.dev/#/message/20261225-b4-regulator-of-get-node-v1-1-60bbd92f572d@vip.qq.com

-- 
Mark Brown <broonie@kernel.org>

