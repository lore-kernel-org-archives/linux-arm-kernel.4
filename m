Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC21D606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lPH51iXb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUw3oVrn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BsKgrdoM3HuIIl/d+tLU3jSCi7AX9WUTB42sirD8HR0=; b=lPH51iXbQ7xIryNR/Dtv8oPPfs
	eGNepIIN29Q17wfnpRAY456ZG5zI7Pmwin3sDWU2Dpkci2SLu2ZpuxN+0bmklNyaO5ZDxxqsE2n73
	JOF5Q+Rk0yHPFn/NjTPMC4RBzr+2ootoS3MMyxW0LqMQNzoI5dw6CloDJlz9xvKVunq+DBIcsOazM
	L8UANjVwrA2MmdlUzGwZ9FWEubRYtt+mBRMd4l+k8B3rRkNxqG8G8KfjhPExva0fcFxd49ndVyICt
	dB0CBCPCmagdOnPiw7m52TcFc1Rykj7OsAYKfn5g5MgRK+MmqDzHXnjYd1Yqcz2YpdYeNGFxrKyGw
	QlupRhmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIrP-0000000CK64-1FeV;
	Wed, 09 Dec 2026 14:41:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIrO-0000000CK5P-1pLq;
	Wed, 09 Dec 2026 14:41:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4F4660C02;
	Wed,  9 Dec 2026 14:41:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2220E1F0092B;
	Wed,  9 Dec 2026 14:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827293;
	bh=BsKgrdoM3HuIIl/d+tLU3jSCi7AX9WUTB42sirD8HR0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gUw3oVrntPuc8aGg95qE8bfA4hR2rt5T36yA4EXYGRfU6YlL1SJqbJ1s+dc130H6a
	 /MvsLczwNNCUCG3Ct5WuZ3MjYr/wiU5Y42cQkvwvPXlCk7fBJpu5mfjTDM4yWjc1Bx
	 gQyW9T8+YHFzAQZExKD3bwKoeT5svUEhwHX5n3BGKS0aiaL8VBgglsw4t4ByRtwPlN
	 H86kX8F3h6yEc3EydogmHST8SHgrMdFkTX0CWXW0wJqpls8kc9qDhAzm3UVJ3Pc4YN
	 NGKAFJDKdQhHm2gu0W0R6Se4pYGZGE+62Td9CjEPmJt4U5AbMZwgvzfP6oeeyjoA+D
	 9PAkI0VWHEvVw==
Date: Wed, 9 Dec 2026 15:41:25 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: 1579567540@qq.com
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: i2c: rk3x: Add RK3572
Message-ID: <axlogOQG7afizO6u@zenone.zhora.eu>
References: <20261203-add-board-ok3572-c-i2c-v2-1-507083440946@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-add-board-ok3572-c-i2c-v2-1-507083440946@qq.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cunhao,

On Thu, Dec 03, 2026 at 11:07:26AM +0800, Cunhao Lu via B4 Relay wrote:
> From: Cunhao Lu <1579567540@qq.com>
> 
> Add the RK3572 I2C compatible using the RK3399 fallback.
> 
> Signed-off-by: Cunhao Lu <1579567540@qq.com>
> Acked-by: Andi Shyti <andi.shyti@kernel.org>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

pushed to i2c/i2c.

Thanks,
Andi

