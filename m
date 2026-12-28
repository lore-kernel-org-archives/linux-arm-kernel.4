Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B746F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 12:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RCE7MJrc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N34qwniP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bZSaXkjxKPT8zYAn0D83riQS3FsfRY/4bNdIPyqHDfk=; b=RCE7MJrcmd1EhG
	inc/z0V6nPU8SmVmfWTTuGYBjqmxOT1JduHnVUSxIfgOTZFWZw7/JCfmer6rX2nIwFYos6meIgoSf
	rePjr9ALti9VkNHPcnkzCETYjf5Rz7qIyiPxxZG5vItxkBdrE9Keu1YCX8mocvFToavejXI1u7Buf
	3hQ7h1WaeRxbacNg5fXdx01MCjXRFpkFuKEOEmfvPnDRjZwojEHreuSE1xVg0VNWD06rmjVUe27Vv
	1kc/sIj2FGizBQcIbpaZf3Xc7y2yg/hrky6rM4yAiBib2A7gZc9qreDVDT4wsw6BmqB6V7QxlSTCf
	pvrSOIP66xq06XavxlCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiABU-00000002F0a-3NPj;
	Mon, 28 Dec 2026 12:50:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiABT-00000002F0A-1BXL;
	Mon, 28 Dec 2026 12:50:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4837261265;
	Mon, 28 Dec 2026 12:50:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73031F000D9;
	Mon, 28 Dec 2026 12:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462238;
	bh=bZSaXkjxKPT8zYAn0D83riQS3FsfRY/4bNdIPyqHDfk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=N34qwniPYPIyJmd0rvHigbd4UlXfbUUMAuJpNAb0kuvC5wx2arm3IHLf5WeVn8O3k
	 dJAn73XahgUjL3/qxaJRmOYSuZqdHs8hHclcyU50nfhvH+vMNkNMdm9sHgKEhajSyq
	 hFHG1BVgLkU5LeTv7Ze+gRA6FSen2fxqrV6geTcJgyuODvw3217AmXN6dbdTs4+6sV
	 MybxX05I2q/ll8RghIIGMct9cUpregiiB3FbhqB52ZCwE3KXACuQZiwdpSH10xi0xi
	 LBZSNR+AZVknj2PyhOPqhpvUZ/Xk0BlidKUD1I9NApWeaNqKtITBmhIwHzB8XmMVdL
	 rBRSxn+wKx+yg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] dt-bindings: display: panel: rocktech,jh057n00900:
 Add Aislpc R36Max panel
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Chris Jean <gaarai@gaarai.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261226-r36max-st7703-v1-2-cf923fe4b369@gaarai.com>
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-2-cf923fe4b369@gaarai.com>
Date: Mon, 28 Dec 2026 13:50:33 +0100
Message-Id: <179846223331.103090.6686467249933278709.b4-reply@b4>
X-Mailer: b4 0.17-dev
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

On 2026-12-26 11:33 -0600, Chris Jean wrote:
> Add the compatible for the 4.0" 720x720 Sitronix ST7703 based panel of
> the Aislpc R36Max handheld game console.
> 
> This patch was prepared with an AI coding assistant (Claude Code,
> Claude Opus 5.5); see the cover letter.

You should not trust your LLM in such case.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

