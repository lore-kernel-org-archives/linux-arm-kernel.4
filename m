Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414CC606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 04:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ff8kQfJh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey7SPEsn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pd8gUYRfGuhu7r7u3UlZIVkBQkviwnBjuuxGyna1tOA=; b=ff8kQfJhSOZbjg
	S4llAe0D+WwEHRd1SZg7bu14KhgwXCNcF63Hd1OClz/PowsCMxKK3e/PLbZCGaj5VVrrhZ6susAzl
	RasvWOfEH+eOdEpWeqK5YZvdzek6fQ5DG8O25rNcWWPWF5ODtT//g3cmjuDLr/DnMIpOh4BbpbHdU
	vQRUZLMoJEbQVUZK18uTmuhHkDnkKPeHRqCiUbuU2iWgGo45ZROU0QxNAMRGnNeor7vFP36Dxp+fQ
	CkilEMc227xxhYw97yrlDKRm1zTGHHYkQC4zrVC8T0TvYSmkIhS9boT1VWy55UGQRhWwDp1hPy3vt
	6qHGgPGhAUYfZfMwifMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQJz-00000004bE0-1FVM;
	Mon, 07 Dec 2026 04:27:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQJy-00000004bDX-0nZZ;
	Mon, 07 Dec 2026 04:27:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FC07601D4;
	Mon,  7 Dec 2026 04:27:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2441F00A11;
	Mon,  7 Dec 2026 04:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617645;
	bh=pd8gUYRfGuhu7r7u3UlZIVkBQkviwnBjuuxGyna1tOA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ey7SPEsnAtyKYnkt/ud8HLnEqrXihtgSwcEQkBUy5rqHAKxKWAADVs81f5WxjwhYk
	 YTWYfllnqyfoP8ddIquOLxLsJaacj3J2Qv+rK0nLpPjxj2DCMry93qEwRAVQqs51y/
	 N5Fs8/C5rnR4SS0NN9MEbA/E5tKD5PtXVPSnOyIS84wTQa/sHr5W1IWu1Q1te9cv6t
	 XYW4FAgIjYRRDaq4mB0eLt3T62+CR8wD1MVa2GVaYNvtT8L2IaFEDNOcYLi4x+JhP/
	 Uqql4cE18eunYYEYGGWrAnz1AaomILN/u54OGwc/14YJEfKBGqI9jeMeR7temw6RgN
	 S9Xks1bpM4Akg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add Meibeike
 BeikeYun P1
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261206034545.183825-3-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
 <20261206034545.183825-3-jerrysteve1101@gmail.com>
Date: Mon, 07 Dec 2026 05:27:21 +0100
Message-Id: <179661764195.531324.6384482858183497622.b4-reply@b4>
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

On 2026-12-06 11:45 +0800, Jun Yan wrote:
> Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

