Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2626606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 08:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IwM8NVfY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hG2zoIti
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x+8aJS9YwcLVKNlvrQhZFAQRcA09SNCvdYeezgVhbFQ=; b=IwM8NVfYJ1MWgb
	5hLt3nkAIL0qWMF9M4lWUniWoLlkaJryvsKc8lmmkJR96ke5BM5tBmauwMcxTrpQCKA7Aptt7WkxV
	r8JHz0KVFiguPDUIoRQgoD0cdGEd2OX5bjfY1ghFT/uM5QyrgNpkrb+F7RrZmilQBV8MkDmV7dItr
	rZPlOu+DCwcAneCL+P4+cGnfSLrV7pdnK8oC+zFhKWybrhHb9zG2vFj3Z+Hznng7wkoH24IStnHco
	umjPJgoSW5/RWjmd5zDZl0iLKru7D0C7KjvxPryeP66kE3YJfd4VSywSi4iI9OnOhVnhezkwF6z6X
	eqzQ0N0ef8N/vs0rwypA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh0t7-0000000G97I-1r8b;
	Fri, 25 Dec 2026 08:42:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh0t5-0000000G979-40AX;
	Fri, 25 Dec 2026 08:42:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 54A0960CDE;
	Fri, 25 Dec 2026 08:42:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440741F000DA;
	Fri, 25 Dec 2026 08:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188174;
	bh=x+8aJS9YwcLVKNlvrQhZFAQRcA09SNCvdYeezgVhbFQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hG2zoItiPzvnXXhdcwhvBwCF5JSsmJM4mRx6RUUmLe5otmd1qAnl5OvjVvd/mAW8M
	 IzyKbrZ8/Zoe7oVEucw1wrp3cr95vgn9ZGEnRhMLCRtZscBfFX4mCf+E0HEvAFXLU5
	 itaCbfCKqP5f+BQFqQ1sTbELrTU98hn8Nn05JVM3f9ni+SezmIiX5+/e1UaJZBV6Yp
	 w8pKepgd+iO5/DmChTjhz5R2YQU+yKrKIm0nktWNYO/PfqwPBNrhTKth07Wf+/MSkI
	 ybCDXkZT4lJv5bAI0LqC62rZm4D43UiWMzj0lDY3npHc7lkj6fM0PzPLQiAu3IpvVP
	 dOY7/u52p5Lxw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/3] dt-bindings: soc: rockchip: grf: Add USB mass
 storage reboot mode
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261225-b4-rk3588-reboot-mode-v2-2-0135b767204d@vip.qq.com>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
 <20261225-b4-rk3588-reboot-mode-v2-2-0135b767204d@vip.qq.com>
Date: Fri, 25 Dec 2026 09:42:50 +0100
Message-Id: <179818817042.33409.33747274689612406.b4-reply@b4>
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-25 00:19 +0800, Ruiqi Liu wrote:
> Add BOOT_UMS (REBOOT_FLAG + 12, 0x5242c30c) to the Rockchip boot-mode
> header and allow the "mode-ums" property in the GRF reboot-mode schema.
> 
> The +12 offset (leaving +10 unused and +11 for BOOT_CHARGING) matches
> the fixed ABI already defined in upstream U-Boot

No, ABI is not fixed. Whatever bindings U-Boot contributors wanted, they
HAD TO consult it with Linux first if they want that to be ABI for
Linux.

rock-chips adding some random ABI bypassing Linux is therefore not an
ABI for us. Even if it was added in 2016.

You never responded to comments, so I need to keep repeating myself.

I will not repeat more, just NAK.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

