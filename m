Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A231A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 18:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PNWk6MTm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8ZR9oeQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b4NJZaJ917QdS4djUw5QLHfI48NYbk/O3eL333oyKyQ=; b=PNWk6MTmHplNrF
	Thaa5P3MCuqTPe1SFW3/OuGZ3xX/TaSKhm6JuO/V7Ubv6r3ZuBU3j0p8lIeX7pUxeYII+GWRB9zNF
	LYrAdxyI0FumlXQYfhL6072DeCr3HB4sYLQ4QundnXNrBuQZnMmYpmiM+VUyavoxcT5XfLeINV2Gu
	SGtVBjB6rmE17i4lCroA/8G27ODFZtLkVTyGrd3OwrhuUKq3Bn3t6b7c8sgO60vKLKzGJ4aQm3bmD
	vvyzuAxqDzOiUCCK1oFFN6/0uquYRZ+wksBhnF51TktWdZ7aR/VEwODVQJgtTCVH8mtzSH5M5kySt
	RgV/LGkQ3LV3zS7qT7tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnt8-0000000CKEZ-1IKz;
	Wed, 02 Dec 2026 17:13:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnt4-0000000CKDS-1WZa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 17:12:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 23E5344E15;
	Wed,  2 Dec 2026 17:12:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 320171F00893;
	Wed,  2 Dec 2026 17:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231578;
	bh=b4NJZaJ917QdS4djUw5QLHfI48NYbk/O3eL333oyKyQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=O8ZR9oeQ5EGDvoXoQ9RuCpOnN5EEAfqbqbQD1fB6GbtqJSYpncuKaTrYaVMypo1OZ
	 wvcjp5TuLHm4x3apwZexHJ2L4whZiaGEw40+UymgfFwL9kHyCj1lDpQ2HbKiW7szUZ
	 eYhYWNJd/DSYx5vaQqLXt+3DTd+YCys9FfNeDAuKhxJ2l46wFe6It1PIPFrW2GHMDZ
	 EKDZlKGR5NP30Za+TV3lQpGyh+mYvUDoGVZ1HzKZHhCuN9KH6IytVi+X+YnES9X+h4
	 PdpW2GLsMrAc6sIxFKeif0hQHVQPmmaRUvFENs79PQqy7jP+lqsJwLHJ4HMD65Q3GP
	 wdPCJwE3E7zTQ==
From: Lee Jones <lee@kernel.org>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Stephen Boyd <sboyd@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>, 
 Lee Jones <lee@kernel.org>, Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 mfd@lists.linux.dev
In-Reply-To: <20261121-t8122-smc-dt-v1-2-898f3f5d6228@gmail.com>
References: <20261121-t8122-smc-dt-v1-2-898f3f5d6228@gmail.com>
Subject: Re: (subset) [PATCH 2/4] dt-bindings: mfd: apple,smc: Add
 t8122-smc compatible
Message-Id: <179623157351.167.8704134528197013035.b4-ty@b4>
Date: Wed, 02 Dec 2026 17:12:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 21 Nov 2026 08:34:16 +0000, Michael Reeves wrote:
> Add the apple,t8122-smc compatible for the System Management Controller
> on the Apple M3 (T8122) SoC, which is compatible with apple,t8103-smc.

Applied, thanks!

[2/4] dt-bindings: mfd: apple,smc: Add t8122-smc compatible
      https://git.kernel.org/lee/mfd/c/305ccd9d991c

--
Lee Jones [李琼斯]


