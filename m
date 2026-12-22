Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF0A606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AMz0xWfp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYPzeQm8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MJ3qHsEGjbxa2coOGQhE3IScfEgcMN+MYPXkILAmhfA=; b=AMz0xWfpm+DgV8i4bU2wEPzwz4
	nZXzw0TA1FLCY3zsNuAG2aSR8XYWTv1cmstEYhkvLHqB/63PHjhI3ZJwI3GmVWooaAcWCQt5ez9Ax
	AP4n9ondpRUUJS3JYCBk7cPi0JLYsczyI7UkG6rr/nO0JQ5nk6plkREThc3+1PS/+kp7adkV80dSZ
	txqSVANGux8iQ/TNSssdg4aEyyrGWM1UsT24uzmOZHBo1yjkcqt/s62i42LEKqzvHuCUCoGRHZuf5
	1guNdfjlmtuS2/tyQz0MP3VMP8VWyjDGEmfe4wZKVebu33W/VoH3QOcCihzLxwHOerFGf9+nI/8a/
	A1YG0fFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxzF-0000000AUKE-1OfL;
	Tue, 22 Dec 2026 11:24:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxzB-0000000AUJJ-3SWf;
	Tue, 22 Dec 2026 11:24:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9467140451;
	Tue, 22 Dec 2026 11:24:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8BE81F000DA;
	Tue, 22 Dec 2026 11:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938693;
	bh=MJ3qHsEGjbxa2coOGQhE3IScfEgcMN+MYPXkILAmhfA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VYPzeQm8JVVYjgnpEXpywSQlWHkKl+WOkVaqRygBJACo1ZO/llxnHs8sEKd1smjpx
	 S1Mv4lD7PJ2EDF45MXT1YBW2c0di8Unup5R6fnTgPGPcKDuRwP7ecWmBA2bpYaQdW1
	 eFcB2iTK3NcKu0tETmaNmCkkXD+Dd4hw3t2+1r0lZCYP1lP7M903aTXzeu2WwhG67I
	 pNXYai6rmy9GrcW0EcYxtT/hSQy29MF5fbi/TFNx+93ZOFzTke7jYkKE5WgIInmrKr
	 2W2vdgiISqpMujryb5C4qHlBzYFgFN4FCIxZyfmay3belUD55CoqBSXUnelf+eDKFw
	 cMEn042OXjxag==
Date: Tue, 22 Dec 2026 12:24:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jianxin Pan <jianxin.pan@amlogic.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: power: amlogic,meson-sec-pwrc: Add
 SC2
Message-ID: <20261222-imported-slug-of-refinement-acd718@quoll>
References: <20261222-sc2-pmdomain-v2-0-9fd7065c6aec@gmail.com>
 <20261222-sc2-pmdomain-v2-1-9fd7065c6aec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sc2-pmdomain-v2-1-9fd7065c6aec@gmail.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:08:10AM +0000, Mayank Raut wrote:
> Add the compatible and the power domain indices for the secure power
> controller of the Amlogic SC2 (S905X4) SoC. The indices are the domain
> numbers used by the SC2 firmware.
> 
> Adapt the IDs from the dual-licensed sc2-pd.h in Amlogic's Linux 5.4
> tree, retaining the copyright and using the GPL-2.0-only and MIT
> alternatives.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>  .../bindings/power/amlogic,meson-sec-pwrc.yaml      |  1 +
>  include/dt-bindings/power/amlogic,sc2-pwrc.h        | 21 +++++++++++++++++++++
>  2 files changed, 22 insertions(+)
> 

You need to stop this threading mess. Review from v1 applies.

Best regards,
Krzysztof


