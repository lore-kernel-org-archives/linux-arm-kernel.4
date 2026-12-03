Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9B7606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MY9rdAT8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVCaEM09
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uNZS0SgJIvQMKDcABJaftPVRiONjRzU/b3YM/DCaE0s=; b=MY9rdAT8YsO70e
	pc+49Rudoi1UCdQndA7aKs36vrGUHEltsJlANqnMwp5+Veb38IPy16xU2qno7zOpp4o/5BkfSRblF
	CIJleXMtvZ1vJEXUsEqXawtWDqJKb9VjCB1dSLZKeMJJ3YrqDj59GlhuC7Sw11HKSWLJKStSFYn1d
	nHQN83coZP4L086ZVFCXSsC8Nln3UH+Be4dEnGmC4eqg+Ba59evSU8UI/ThMCkNNB8fm2TuBf4i1s
	k9uT6vl+FgrCHe8qy8kjxvh2Kl1RGqJkORxLIdQnYKgRCmZhUtfevprFePk+m51sheQCEKakgDTUR
	bji4NmKjCOdDbZQsKbqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ75g-0000000EmnC-10TO;
	Thu, 03 Dec 2026 13:43:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ75d-0000000Emlz-3fAc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:43:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B72640C26;
	Thu,  3 Dec 2026 13:43:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F0F1F000C1;
	Thu,  3 Dec 2026 13:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305393;
	bh=uNZS0SgJIvQMKDcABJaftPVRiONjRzU/b3YM/DCaE0s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=oVCaEM096CgtavboehtHTiTKMpoRxqvwqtxHKqXNW2CpqixG3dIxOobK8FHfmWsvp
	 CTqpPP4B0lU5HEg952NKGBw2a47uaCFicMRkHzGRRyltIJXDI7mf21avojBT2O1o3I
	 xfeqWTuKzt5XDERDW5Stt0CJk4O9kigQcpWJGhOaja+A/f52w3UXPK28dgQiJmWLHy
	 aKS2knogKJEhNYOYA/0z2C0qnwyn3prNuGK0ntNynaC+E+hTaX1gH10u+QT+qjxGt2
	 z8+dfsLakAwHEEzlmLkT3JK6WmAeyJgh+9vgBDxoFZurOSBFdGltIwj2pTW+UsgJw0
	 lymc3RRAjsfpA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/3] dt-bindings: vendor-prefixes: add phytium
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202083046.13304-2-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
 <20261202083046.13304-2-idleassetsd@gmail.com>
Date: Thu, 03 Dec 2026 14:43:08 +0100
Message-Id: <179630538808.127483.18060937510239159834.b4-reply@b4>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 16:30 +0800, Harry Bit wrote:
> Add the vendor prefix for Phytium Technology Co., Ltd.
> 
> Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

