Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98399606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 04:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4/4bIavm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw7KC8o7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gvkp9apB7bGSrr+A8ydDasHA4Sfjg5mgWa2Qki6GLA8=; b=4/4bIavmFACXLj
	QXdwP2kMTb1VCoh4rA+1rRCpGfPykFbOAe4XqIEEEsFxmZ1czFiVKZWz/VdvnNtHMXumUpeh4yht2
	cCuy9sIRlE7Yyqb0xZRSkeoaHOBTbGLHggdgApEy2mZwgtSaPc6/fRihB+zDIsQWdWJN+lAPOmDzv
	m0qT/J1CzE86ysTlvg8nQqaF8kwyAD5f5R3V4h/+GEe2dNSExWJoXC6U7Kyu1PHBmWLBOggaFqoxo
	puJrppDMG06FGjd8jqKVWZgPISFkK3XYfFfyYkPkMVZrFEVjgr7lD7z0R3LVLIOQ0pomuMeT1zyk8
	dpl/dn8pGcODxrqqs/Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQEk-00000004aH3-3fWs;
	Mon, 07 Dec 2026 04:22:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQEj-00000004aGB-0nCT;
	Mon, 07 Dec 2026 04:22:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4ACA661840;
	Mon,  7 Dec 2026 04:22:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350221F00936;
	Mon,  7 Dec 2026 04:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617320;
	bh=Gvkp9apB7bGSrr+A8ydDasHA4Sfjg5mgWa2Qki6GLA8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Pw7KC8o7gJK4osQYgyOAKWJY0ahbTHi7GaxuNYAB34HZgEYf2OeZtKnn6QoPuDpUL
	 iFjZT84f0E/VgzEL7d1lj+1fx9dm06KZ/d+DNxdItRDFunhlxTE+KBxmlqKFLzeQ2E
	 L7KivIfEnz9Rzgk9pf+21yejQn15R/R7coIoLxhwm6lyJfL4OG07EcAkgz2pKPtJYu
	 FEaHnJqR4WfqkKrTz9/ee155gR5UG+KRsTelGDAz5OHs61JViAG0x4kNUEviZLCKXr
	 l9ml2WGOmwZQh5x4cZT066JGDl8qDgqWFfb7snmRljoI5Goyzl22q8g96hvIXK7LVu
	 9YdnQ7PVYBstQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: rockchip: Add Seeed Studio
 reComputer RK3576 Dev Kit
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Zhangqun Ming <north_sea@qq.com>, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261205-rk3576-recomputer-devkit-v3-1-eafd1788c36c@pardini.net>
References: <20261205-rk3576-recomputer-devkit-v3-0-eafd1788c36c@pardini.net>
 <20261205-rk3576-recomputer-devkit-v3-1-eafd1788c36c@pardini.net>
Date: Mon, 07 Dec 2026 05:21:56 +0100
Message-Id: <179661731642.531324.17225552130314049375.b4-reply@b4>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-05 18:44 +0100, Ricardo Pardini wrote:
> Add the board compatible for the Seeed Studio reComputer RK3576 Dev Kit,
> a development kit based on the Rockchip RK3576 SoC.
> 
> Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

