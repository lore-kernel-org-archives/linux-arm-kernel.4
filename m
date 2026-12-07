Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FA8606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 04:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q8Gyp9OX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AB7m4aNp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5Y5vjIpPMKUJ7JvmkMH38ptGaDNVO2iOXmvFwvrGigc=; b=Q8Gyp9OXWEPT+m
	Wnk4YKpjCTQnbcSR3v02NrJkcXyE9QoqK6fDWIzh8AlOXemRz+g0FQvuLAm+vz2t52kSF4441ko67
	pboyIb/vXZYkjTydLPpqL2SHIFXnzxEykdjtpF3YkkLNqSkUnILWLkmBEY9fjCA4CZC/m1hTckWnZ
	Ek8yyCoL+6/rzcPJQ9Zm9m0pCze4wnJcw9ZjsLXtW49vS/VPRCHHkomirsDVnptgGRSoes/Q2FrKC
	t6QxgmmGauTiK0xV+uxtXxULt3oGWaaSfoF63+CmJF6mkK2iWcLAJUzN3sWZXm8xUzyA7xaTayww/
	Wt7ztl0+w78KcDlzq3zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQJr-00000004bA6-0a8G;
	Mon, 07 Dec 2026 04:27:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQJq-00000004b9a-0rvT;
	Mon, 07 Dec 2026 04:27:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F9C2601D4;
	Mon,  7 Dec 2026 04:27:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5D61F0093B;
	Mon,  7 Dec 2026 04:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617637;
	bh=5Y5vjIpPMKUJ7JvmkMH38ptGaDNVO2iOXmvFwvrGigc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=AB7m4aNp7H92+oAKSq3bfwcvd3h/fit2e/DLnmz39w7UxdsM2xpcyYwdQKPwyYB+1
	 bRK/OnzrkeC5cSdo2oBwerSnlK9aX2TL8nFX8R6Hc6zDpotasOJy7ZuzwkQciFiSoi
	 Wg7kaJF0pLVj6vBnHZ6bwr4CM3Ls75Rf92TjNTUQFalhq3uTz7ZvF8W7B2Kf+Bp6RG
	 r5KVpbP3tE4up1V6zILdLSa3xPgWicN7dYIWCswt7LrC1rWJxA/bCDo7DBJa6T6w7T
	 s7E9W2eZV7E/d6dtJ18tOrizyupYnf9tEN0bo4kb7uemhKklsTze7TfGzdoSKzsOiy
	 LYm/oTzy33jEg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Meibeike
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261206034545.183825-2-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
 <20261206034545.183825-2-jerrysteve1101@gmail.com>
Date: Mon, 07 Dec 2026 05:27:13 +0100
Message-Id: <179661763354.531324.4128070993843023598.b4-reply@b4>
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
> Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
> Co., Ltd., a company that develops and trades electronic, smart home
> and cloud computing hardware and software.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

